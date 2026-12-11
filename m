Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023486;
	b=z4VaDclFJjve5S+gqXBScgyz0bYPBuMYWRu1JhmDDvbeEEqTHKT9ByQv9bs7l7K3mfRg
	 PP2PzObye5U+VHfoSFfahvkg9+m9591i0cMCBJ1rk2KzMtFwGckPsq/Xr7cmdSTrkunyk
	 PclnXeoYUON0mHQ0C4hHp3U9SW6APfd+IS9OuurV6F7VKX/aJqoZ1MShk411W5LDKq1SF
	 owdvZ2cdOEZcpVwsySTqfVc6m831wdjf2xBl0zAmHxjXdZemb/lBK0XH1ehS7moCsHdjz
	 eTLtyEKxDhWET3SLycjO2yMa26sU0uNJgPXq/zE6lghpNL5RDKwf1ICuH8Th1JyUVWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KLq9CM6LKMcVo3klLbXBJeaIz9GPRgGOIX/5uLdKXmE=;
	b=pmOnblahX3/DosyJsbp3unTpiHTqtbGNAzbLm9xRWtWF0YLeIdSChqa43UtsGCMrJIqm
	 bk1LowOEkPbNYFLAjjsX+HnXSd/yHnqQglHJ7GTLnpnfIAzUbhTIMYGlfsfsjAV3wgfse
	 dmQNciV7Rg93KmnRbhALxXBSUYbpW8TwcBnF2+dLq/UtN3qZc9aWV3wouhzPOBjphjo0d
	 jFyOnZZyV1Chz5Nh3MvyIF5dNoZValeNi24YVKtNKGq4tUHF0eSqGfs1KhKx1tVL5Fi7q
	 OE3rVfAtT4AAp9BBmYZQuJpZnOkvweDpZvmY2Ntectkon9es7W97NPH4tH68Y3wYuRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="RZP/HhW5";
	arc=none smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0B02606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0B02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RZP/HhW5
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99ac154431bso261788241.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797023485; x=1797628285; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KLq9CM6LKMcVo3klLbXBJeaIz9GPRgGOIX/5uLdKXmE=;
        b=RZP/HhW5A3f11ViI+zFsAfYW0pNiSHeZdlzlPxaXkr0PxiSgIAODVWn+kuhbPknYCO
         tlSv7w1F5gq2JJLD++EmKDRakyn3rTgTi4DEPkLhxXMRnrk2/fvbjjpmgGr+T6YLXwjM
         1wtFe5hHcHTBuCUcx1s8Tlv4h2pDUzJPozfvk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023485; x=1797628285;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KLq9CM6LKMcVo3klLbXBJeaIz9GPRgGOIX/5uLdKXmE=;
        b=OiHNSxF1O4gUNUzxU+450D2BMComaLg1eIoqKD81n3Y+oa91Ll3qgzrBVRpnsQgvop
         NnnUsapk1vMM9G+hxwKPJeuoE4WiRNTcznjhSSmyyszhH6gnTh2lH49Bau2DylDaveOC
         dd1frCIAZtDcKSqMvLBHA042nRkSFAGLGUAF2zUTJJHYmB4YQkZsQA7oqXpOJGbFnr3z
         KRaR8p3j85m7XYnvOMoKmjU1GlMwInyZAoqMtD1aUPhnpttioEbKq2A2vhNhqRzb+oOp
         u4Bogox19ZK/9p2+TzvXV4xzyyrPD1b8ykeGs3ORQFKDcIlXoKhkyvwurkBiGfKJh6LU
         O3zw==
X-Forwarded-Encrypted: i=1; AL+hErFAuZCpFGrUa/hn3F97FlyQ3ZjfHdB02f4hJ8OBLp/VZAJGToFiMz6N9Fn+It06qnUS5+Ek9ZgERWevd68=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ9w6PefSzhXwPRjDpd34dGQpM3mjT7nqsmaufrWVAzHYFwsV4
	H6ldgV33bHJOm9Gen8VrUk9Tcax09mJirbydxTEzFpOFCFqbtVfZ6GiLdpmRy1SmUA==
X-Gm-Gg: AZFdTZcTJ/HMUhT1pLRG150qcDzD5nM4oXLc1P3NibQ9tO/5j7C0eylPiYmNB2LwU+r
	/yDY9CsXcracA9sxy5vrLhFrvDSrtehpJpncXW0YEjWt9mxTxtkwDObwlnTDLQh76/bJwAZ965j
	RusVIS+6ZtiChVIHUDGz1j63nuY0g3OcvH84kIvf84+XDFvY7p9TQCMtPSNm8R6Qm+rpNcZ/IvQ
	sWEjltZq/yWpZxw6csrobE55Qc03Qdhx+nXBts806x1embqsFuYUhb1MhfV+yUGBj7Fs4zfDZqQ
	Lq1+NT7LonX0uZT48ghoKM/SPYwaJWHughTynszoRXQ+AT3Kg7BuJAup13MAVd+lM2cFPeSuL8M
	hXOXcd3BqCbB8GS+Bw/sdko3gsPFnsNBL6LMbshFsDuAmzFOi+kVNnoqdMLFfdHSYWuyZxqGwqE
	pXUrzSWioP7bu0EDvLBDCp37HBJVOes7ofUOIyVcOhJo43pHhky8XR38ytO47rdjpYOjMSCuu01
	dZlfoEIKHfeKU7a1cxb9svkyjE4Ei0VYulpQnBZHp0ufdAKA3B6xdnaOgEbuU12eK8yFLlhDtzJ
	M0x9pWGAnQG3fQT/0q0IEppokcsAJYEm4/Kruh2UopQr357GobwHhoKtAiGQ9kv1pzgVp/95mGR
	BmT2w7XpGoAEdsNzzdDI=
X-Received: by 2002:a05:6102:a4f:b0:7c2:635a:4f4b with SMTP id ada2fe7eead31-7db732f6a6bmr3165076137.29.1797023484655;
        Fri, 11 Dec 2026 13:11:24 -0800 (PST)
Received: from ripwilburliny3.c.googlers.com (237.250.145.34.bc.googleusercontent.com. [34.145.250.237])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72a4f2f7sm1451177137.2.2026.12.11.13.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:11:23 -0800 (PST)
From: Steven 'Steve' Kendall <skend@chromium.org>
Date: Fri, 11 Dec 2026 21:11:09 +0000
Subject: [PATCH v4] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
X-B4-Tracking: v=1; b=H4sIAOxmHGsC/43NQQ6CMBQE0KuYrq3h/0pBV97DuCjtL9QoNS0Qj
 eHuFlyYGI0uJ5l5c2eRgqPItos7CzS46Hybwnq5YLpRbU3cmZQZZigBYMNr1XfU1lz1xnmuTyp
 GHqnjmEtbyI1WINYsrS+BrLvO8v7wzLGvjqS7iZsajYudD7f5eoCp9/tlAA6cSjDSGomZMjvdB
 H92/XnlQ82mowFfFGbldwoTZSuJCEKp3MIHSvxJiURVpYCMQOoipzdqHMcHgYWj6GkBAAA=
X-Change-ID: 20261119-gauteng-audio-class-set-256f769ca134
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Daniel Baluta <daniel.baluta@nxp.com>, 
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 sound-open-firmware@alsa-project.org, linux-pci@vger.kernel.org, 
 Steven 'Steve' Kendall <skend@chromium.org>
X-Mailer: b4 0.15.2

Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
(HD Audio, no DSP) on the Intel Apollo Lake audio controller
([8086:5a98]) even though the board uses an I2S ES8336 codec with no
analog HDA codec and the firmware otherwise sets up the DSP.
Consequently both snd_intel_dsp_driver_probe() and SOF's
hda_dsp_probe_early() reject the device for DSP use and fall back to
the legacy HDA driver.

Look up config_table[] before checking pci->class in
snd_intel_dsp_driver_probe() and bypass the PCI class check when an
entry matches via dmi_table, then add a Gauteng W3S Apollo Lake
ES8336 DMI entry selecting SOF. In SOF's hda_dsp_probe_early(), only
abort on PCI class 0x040300 when HDA_DSP_BAR (BAR 4) is absent.
This fixes internal speaker and headphone audio output but not jack
detection.

This patch and its initial changelog were generated by Google
Gemini during an interactive debugging session given
dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
laptops to diagnose why SOF failed to bind. This change was tested
on physical MODEL-W3S hardware.

Signed-off-by: Steven 'Steve' Kendall <skend@chromium.org>
---
Changes in v4:
- Now based on the logic suggested by Takashi in response to v3
- Link to v3: https://patch.msgid.link/20261208-gauteng-audio-class-set-v3-1-b8310e16c75e@chromium.org

Changes in v3:
- Fix Signed-off-by line
- Link to v2: https://patch.msgid.link/20261208-gauteng-audio-class-set-v2-1-fb62213aa5f1@chromium.org

Changes in v2:
- Move the DMI quirk out of drivers/pci/quirks.c into
  sound/hda/core/intel-dsp-config.c. 
- Link to v1: https://patch.msgid.link/20261119-gauteng-audio-class-set-v1-1-e81d6fd620ad@chromium.org
---
 sound/hda/core/intel-dsp-config.c | 23 +++++++++++++++++++++--
 sound/soc/sof/intel/hda.c         |  4 +++-
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/intel-dsp-config.c b/sound/hda/core/intel-dsp-config.c
index f0a44fd111f3..de0e76d8c3b3 100644
--- a/sound/hda/core/intel-dsp-config.c
+++ b/sound/hda/core/intel-dsp-config.c
@@ -139,6 +139,21 @@ static const struct config_entry config_table[] = {
 			{}
 		}
 	},
+	{
+		.flags = FLAG_SOF,
+		.device = PCI_DEVICE_ID_INTEL_HDA_APL,
+		.dmi_table = (const struct dmi_system_id []) {
+			{
+				.ident = "Gauteng Education Dept W3S",
+				.matches = {
+					DMI_MATCH(DMI_SYS_VENDOR, "Gauteng Education Dept"),
+					DMI_MATCH(DMI_PRODUCT_NAME, "W3S"),
+				}
+			},
+			{}
+		},
+		.codec_hid = &essx_83x6,
+	},
 	{
 		.flags = FLAG_SOF,
 		.device = PCI_DEVICE_ID_INTEL_HDA_APL,
@@ -703,6 +718,11 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 	if (dsp_driver > 0 && dsp_driver <= SND_INTEL_DSP_DRIVER_LAST)
 		return dsp_driver;
 
+	/* find the configuration for the specific device */
+	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
+	if (cfg && cfg->dmi_table)
+		goto found;
+
 	/*
 	 * detect DSP by checking class/subclass/prog-id information
 	 * class=04 subclass 03 prog-if 00: no DSP, use legacy driver
@@ -719,12 +739,11 @@ int snd_intel_dsp_driver_probe(struct pci_dev *pci)
 
 	dev_dbg(&pci->dev, "DSP detected with PCI class/subclass/prog-if info 0x%06x\n", pci->class);
 
-	/* find the configuration for the specific device */
-	cfg = snd_intel_dsp_find_config(pci, config_table, ARRAY_SIZE(config_table));
 	if (!cfg)
 		return IS_ENABLED(CONFIG_SND_HDA_INTEL) ?
 			SND_INTEL_DSP_DRIVER_LEGACY : SND_INTEL_DSP_DRIVER_ANY;
 
+found:
 	if (cfg->flags & FLAG_SOF) {
 		if (cfg->flags & FLAG_SOF_ONLY_IF_SOUNDWIRE &&
 		    snd_intel_dsp_check_soundwire(pci) > 0) {
diff --git a/sound/soc/sof/intel/hda.c b/sound/soc/sof/intel/hda.c
index 9fc95806697e..fc537194f4eb 100644
--- a/sound/soc/sof/intel/hda.c
+++ b/sound/soc/sof/intel/hda.c
@@ -766,9 +766,11 @@ int hda_dsp_probe_early(struct snd_sof_dev *sdev)
 		 *   (and may be required e.g. for DMIC or SSP support)
 		 * class=04 subclass 03 prog-if 80: either of DSP or legacy mode works
 		 */
-		if (pci->class == 0x040300) {
+		if (pci->class == 0x040300 && !pci_resource_len(pci, HDA_DSP_BAR)) {
 			dev_err(sdev->dev, "the DSP is not enabled on this platform, aborting probe\n");
 			return -ENODEV;
+		} else if (pci->class == 0x040300) {
+			dev_warn(sdev->dev, FW_BUG "DSP BAR present despite PCI class 0x040300\n");
 		} else if (pci->class != 0x040100 && pci->class != 0x040380) {
 			dev_err(sdev->dev, "unknown PCI class/subclass/prog-if 0x%06x found, aborting probe\n",
 				pci->class);

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261119-gauteng-audio-class-set-256f769ca134

Best regards,
--  
Steven 'Steve' Kendall <skend@chromium.org>

