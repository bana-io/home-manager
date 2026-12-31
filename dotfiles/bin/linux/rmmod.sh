#!/usr/bin/env bash
set -x

# Does really work, I am afraid.

systemctl --user stop \
  pipewire-pulse.socket pipewire.socket \
  wireplumber.service pipewire-pulse.service pipewire.service
sudo systemctl stop alsa-state.service alsa-restore.service
sudo fuser -v /dev/snd/*

sudo modprobe -v -r -a snd_sof_pci_intel_mtl snd_hda_intel snd_usb_audio
sudo modprobe -a -v -r -f --remove-holders snd_sof_pci_intel_mtl snd_hda_codec snd_hda_intel snd_hda_codec_generic snd_hda_codec_realtek_lib snd_hda_codec_generic snd_hda_codec_hdmi snd_hda_intel snd_hda_codec_realtek_lib snd_soc_hdac_hda snd_hda_codec_alc269 snd_sof_intel_hda snd_hda_codec_intelhdmi snd snd soundcore snd_hda_codec_realtec snd_hda_intel snd_hda_codec snd_hda_codec_realtek snd_hda_codec snd_pcm_osssnd_seq_midi snd_rawmidi snd_seq_midi_eventsnd_seqsnd_timersnd_seq_devicesnd_pcmsnd_seq_devicesnd_hda_intelsnd_mixer_osssnd_timersnd_soundcoresnd_intel_dspcfgsnd_pcmsnd_hda_codec_alc269 snd_hda_codec_intelhdmi snd_hda_codec_hdmi
for pass in 1 2 3 4 5 6; do
  echo "Attempt $pass to remove sound modules..."
  for m in $(lsmod | awk '/^(snd|soundwire)/{print $1}'); do
    sudo modprobe -v -r -a "$m" 2>/dev/null
  done
done

lsmod | grep -E '^(snd|soundwire)'
sudo modprobe -v -a snd_sof_pci_intel_mtl snd_hda_intel snd_usb_audio snd_sof_pci_intel_mtl snd_hda_codec snd_hda_intel snd_hda_codec_generic snd_hda_codec_realtek_lib snd_hda_codec_generic snd_hda_codec_hdmi snd_hda_intel snd_hda_codec_realtek_lib snd_soc_hdac_hda snd_hda_codec_alc269 snd_sof_intel_hda snd_hda_codec_intelhdmi snd snd soundcore snd_hda_codec_realtec snd_hda_intel snd_hda_codec snd_hda_codec_realtek snd_hda_codec snd_pcm_osssnd_seq_midi snd_rawmidi snd_seq_midi_eventsnd_seqsnd_timersnd_seq_devicesnd_pcmsnd_seq_devicesnd_hda_intelsnd_mixer_osssnd_timersnd_soundcoresnd_intel_dspcfgsnd_pcmsnd_hda_codec_alc269 snd_hda_codec_intelhdmi snd_hda_codec_hdmi

systemctl --user enable \
  pipewire-pulse.socket pipewire.socket \
  wireplumber.service pipewire-pulse.service pipewire.service
systemctl --user start \
  pipewire-pulse.socket pipewire.socket \
  wireplumber.service pipewire-pulse.service pipewire.service
sleep 2
sudo systemctl start alsa-state.service alsa-restore.service
sleep 2

sudo fuser -v /dev/snd/*
systemctl --user status --no-pager \
  pipewire-pulse.socket pipewire.socket \
  wireplumber.service pipewire-pulse.service pipewire.service

