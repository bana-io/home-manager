#!/usr/bin/env bash
set -xeuo pipefail

systemctl --user stop pipewire.socket pipewire-pulse.socket pipewire pipewire-pulse wireplumber
sudo fuser -v /dev/snd/*
sudo modprobe -v -r snd_sof_pci_intel_mtl snd_hda_intel snd_usb_audio
sudo modprobe -a -v -r -f --remove-holders snd_sof_pci_intel_mtl snd_hda_codec snd_hda_intel snd_hda_codec_generic snd_hda_codec_realtek_lib snd_hda_codec_generic snd_hda_codec_hdmi snd_hda_intel snd_hda_codec_realtek_lib snd_soc_hdac_hda snd_hda_codec_alc269 snd_sof_intel_hda snd_hda_codec_intelhdmi snd snd soundcore snd_hda_codec_realtec snd_hda_intel snd_hda_codec snd_hda_codec_realtek snd_hda_codec snd_pcm_oss snd_seq_midi snd_rawmidi snd_seq_midi_event snd_seq snd_timer snd_seq_device snd_pcm snd_seq_device snd_hda_intel snd_mixer_oss snd_timer snd soundcore snd_intel_dspcfg snd_pcm snd_hda_codec_alc269
for pass in 1 2 3 4 5 6; do
  echo "Attempt $pass to remove sound modules..."
  for m in $(lsmod | awk '/^(snd|soundwire)/{print $1}'); do
    sudo modprobe -v -r "$m" 2>/dev/null
  done
done
lsmod | grep -E '^(snd|soundwire)'
systemctl --user start pipewire.socket pipewire-pulse.socket pipewire pipewire-pulse wireplumber
