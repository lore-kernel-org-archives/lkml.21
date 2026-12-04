Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364155;
	b=SRQvybie6Lrww8utZAid/uytSTo0hc+qbVxkq4CetgmPr1XtwFqntdaGLqz/UjJtMqwO
	 njXud3Ot53nHT4uZjyQGTI8v6E99OeQU4thutZB2f6i3Hc4zOgMrrwKDBjW7Vl0CDuB6J
	 14qU90fOXpxI6YZKMAfbyqQz1ysJaTyEFtc1TQWtCyFMjQz0ARGkvIiJ4m0822O7Yr4JM
	 njXN35ove+3v/5uIiMPX0VcURN3yWZYHoq0yReVfj2QF0Hz43XkSQfZIG32yPOuugRpAJ
	 7c8+Na69wj+fc+BC1Bff/mqMb7b1iydUS97E44lZXxLRG5bZes4Ltzhr24h78H1NpoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
	b=ww+zdHNEpxsYpVV3zGP7csx0gJIII90Fa3n+VVFlwe0OZCp4c3Esd55U5Otn9DrWaiNy
	 8O6Qsw+QMp307LAFKOlhpV3xBzWMi6OGS8/lgD50dWnd/epvJdXFr76e2Vd+PPipIUW7V
	 x19AXp5p96owZrli+/vD9D/vN6DrjML3nFnydgphdQDIvw1ElnPqo5PLrbf0v1FeAeoiw
	 WzQVUuXk59bf3cGjej4Ek+BlTzEiEX45jHitnKDfpmI1YE7H5KRNakcJojuQG1Q+mTXjw
	 c/y7JydTcrtVE5PgUKCYCmgedg0LGo5+nKc61BzPctC0eHGpM4Cy+JYkokI/0BuA2qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNh8+bPy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6183606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6183606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNh8+bPy
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67da3d03263so569343d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:02:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796364154; cv=none;
        d=google.com; s=arc-20260327;
        b=boVkm8s/8W2inTFW+k61xtFUaTHr6Y68Vfv2G34mx7wmaVZPJo04BH6koqMzu034Pc
         Ck3xN9LeZ/xqa4EgFfDLvSWRIqYKSbtPPnX2H2DRiJ4mWnDcpfFO79NDNFAHGXI/KR+N
         T6ahmq6PJMusZItbKTydPv9OErfq+obiAHWvxBO/S8fm0gL5s1ywqL13H8XaeIeyRgsk
         cPCeHT71jv+TbAAIR5jmzLmi3aSTk29tAAR/a12KCpOH3SzPywrszfJTEuuk4VnTyqgy
         1LXavtnQ9E32h1Wy3jR7vtoDVfaeUnQ7G+IAjOHyycGXGwTRdJ/ia1v0OM3/tpr1Olga
         VsdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
        fh=L8vB1FWPK5wqc47eb9RFa4uXkmjg1DLVkN4G/5isiCY=;
        b=Rg9zn3Wbca9itsF+kX5K5MjFHvtNRJXmnrPKB9YZoEUhmX0fRj2A0MQn4daW3DHbPT
         0Lrj1hkEKk3Jb06Tzr6Qrgue59rCel+myidzuh3DpM6vjXIdlNfqmxNC+GpVnimKKhk+
         sjqj25GWkvPf2n/LIOLfW7HcmstIULXsN1o9CFaNOlzSQzOJPShHlwrQP9GE8PVgBhYZ
         HhPMQAYAQDNI/H/AzY0JKfzGfpcvaKJxarjSyc1Oc0qC0vfwFJdr1Dag+2mx31Vftt5/
         lsx+JgC+waWrKKewrNTUy4tNu3PlyRB47V/bNM8Yu2QS1lEIRPvb83iIrJxYfq+sYXQJ
         FU7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364154; x=1796968954; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
        b=BNh8+bPyTPLAblcveTXAkJzB/A2sV++LmJzOqBqM7rKTzfTBo91J3Yh8scQRbaEuq4
         3MNqrDpjf4YX2ClyBoO/rlVFxwzfEcV+loSgX7GsEuuk1ibRYjNnxyGOMiYwUFuTJQg3
         oKUcGg30Mbk6I6J01/rkNKhopQmQZl/reJy+/4BeyxQaBsVQ2opnfzZ/jDEp9oZETR8F
         jXSILIKfSVk0/9cNAJCo/sZUSmx8cSEf5WSfmn1d9Bhs3oyxokkAmbamPmtlBPCld5Po
         Q25q+HaHgNWG9xJn49XvsgPTNaG3MQRRobAjOUkQWYF+xlGqE64RHXh6mzkH5lod5R5L
         yUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364154; x=1796968954;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KVSTGEHPblM4lLSvmEAEfABXpNvGXHUec/wE9lcs9s=;
        b=AItuSya8O2Mo2e0Ron7O4Wn7fcTxbK1BXNxePAFZkYNTgzn47KQMDKv9zZfc49roNx
         IPCKwjwlwk/8QphRF7EBQaw46cjede3/FONCS2DnL9ToiOV0wOV7hmorN5A3a1y7CAeG
         ZtlwVyTiq17V/cyyUec19V4tEXC55859Jvj/ALfq0/2kwOffJm15CYl7bhaTZxn1D4La
         zTWQJDUtXeDjX57lMv0aR7yOiCN8XCG/zBG77Z8HhWidMstw2mGgR6AaJhb+3vIBeM8c
         0FbFAavK4+lj0Vhkj5KHGIgOOTFv6pE/o0vlIxRZqTzYE6T9m5Ewa0mgWE2WCxhZCv6e
         KauA==
X-Forwarded-Encrypted: i=1; AL+hErHxrfZVw3Sn3eHUm2YOg9HD1do9zduq2O7/s6NlTANFRIlAqqeEcngi0nMd8HMAes1KQ7GYNELuEIieM6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYOEHcFWPkQkwpybPLafz9WG6QuR6dIfPnJwTKHiHvEsIkdURT
	0hiqACYCmoWT1xr/ragWUGepSDSZ9VgREk8z4b9192+EbGRBNYR1XbGYyp74cIvmTEa5v5l1wtr
	9eYGuCDWy311ekcpw6ynZJEoMEgIjrTo=
X-Gm-Gg: AZFdTZcGu/A4oZyoLoZpIkAmcFQxPF8BYfux/v6nljiGnoCjBpBmgbr5Kf0DFuZOVjT
	j4Pplbid0vKZj3lqBKJAd1LVeNnPCmNLA2HtMwCWyA8VD+poa2FSxglAbeU/qx66oGnO6mFxZLV
	g9h397DwkW43mHJ9nuEu5UQ7Zok6BBVGeERDp1onM6Vz7PP+eZK82MM4ymSc8aTtCJt+89FqWRM
	wETj793UQvrT1w4z75cH/UcU+1EQube5viiaKVeEl2btC6cfb2yebt9NVlzDMOmgg8sTieiIYCT
	7Os1zVgnlN1I3OXY5EnCZVgt8/sjXLn7rcAVpgRBQ4BX//6l2CgLcrHqKlZRr2wn3ndMrXFX/EJ
	kGaHEWKM0NbxN4W7tXevHRbcYuf7A5P+XtA==
X-Received: by 2002:a05:690e:1442:b0:67d:af50:e541 with SMTP id
 956f58d0204a3-67f6ec5e37amr437018d50.29.1796364154004; Thu, 03 Dec 2026
 22:02:34 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 4 Dec 2026 00:02:32 -0600
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
References: <CA+gYdc27pKrwvs5CnkTq=+uHBbqNhhDGZJArH_FOiXQfFJK5XA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 4 Dec 2026 00:02:32 -0600
X-Gm-Features: Aa3M54pPLoR0L7Jv1zLb-OzIvbyLK5P6tjUJ0cwC9evI4zSq3wqqRi9cjPDgvkc
Message-ID: <CA+gYdc3V8SBjfcieBN699V=EqfB+5jOW-3L3jsj0VBEs=+Gzgg@mail.gmail.com>
Subject: [PATCH v5 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

An ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec
and no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is
a template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The ACP block
shares that clock domain with the HDA controller on the same PCI
segment, and HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in the
work item below.

Refuse the device instead, so that nothing is enabled, mapped or
initialized and no register in the shared clock domain is written.  The
PCI core suspends the function after the failed probe, which leaves it
in the state firmware configured.  Boards in the list keep binding and
registering the DMIC card as before.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529
Tested on a MECHREVO JIAOLONG (rev 0x62): two s2idle cycles, no CORB
errors, onboard HDA and playback unaffected.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 943ab3e304fb..01c2b2a3ca04 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -181,6 +181,17 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 	}
 	has_dmic = snd_acp6x_platform_has_dmic(pci);

+	if (!has_dmic) {
+		/*
+		 * Nothing consumes the ACP on this board: no DMIC array, no
+		 * I2S codec, no SoundWire peripheral.  Binding the function
+		 * would only invite acp6x_init() and the shared clock gating
+		 * in acp6x_deinit(), so decline the device instead.
+		 */
+		dev_info(&pci->dev, "no ACP consumer, not binding\n");
+		return -ENODEV;
+	}
+
 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
 		return -ENODEV;
-- 
2.56.1
