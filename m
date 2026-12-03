Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322641;
	b=U+/FpY4+wEGdWwUs50bKUKNPTzIm3nLmJacccFI6+HWlQ4WLdHgL8wRmG+66OsYIEhFW
	 JCLBPJ8WGKSo1PRHzwKvnZ6CvuLqLrFShtGGBhJW+miNb6WdHWSFQ7y1aQU2yw4pGbWb6
	 0RMFPibX712N3eHJm5eLpV+up6U5abRFh4spmTpJhOInicEC7uiqIvSkEJ9VMExmN3tfa
	 6zSFq3tO0lgut63tdqGwZ/TKkmNZLgwxGFZ+AQ+67ytbm2+la4DU52cz5H+Jok6Z33RQu
	 1RC86b/lmzLJZ7hgy76wDp0vqODOsMjlO4SjQoQdZ/p3iBB+eTcqMw9FjYeBCBawa3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
	b=pvSQ+pZh1c841NmHKZq2V2aAlt5G3qIFzNIF3/oFecEOwurbk7+UiSIw1pwP/rrBWG9y
	 64D84/TGKNldONHJCNKI8Oz1T3T0skeLwr3YlE8W+GmYwD/SI1M14P3DxtDfGgumf60Jm
	 TEj9dbkfuwMllh1VmLvFImlySXA15WZ1LBf2dynbdMJvrUOC3nazSw7LIVvK2G+fnVlmk
	 Qfxq9qtj7jXNBOX9iAv76QyyFUrg/74wAtMvOiX98K5JwSCNEi2iXeWOAhoHmo5xqFOxa
	 v1+Y1T8XEGxboc7cOIrpJTtCGDmWGmQtYtdLTe2RVs8PKBz2WU0kIL3exoa7tzV4zHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0cNYpBc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16D2606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16D2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0cNYpBc
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da3d03263so109707d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:30:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322640; cv=none;
        d=google.com; s=arc-20260327;
        b=joUgm5MK7szwrUTDqnRolEpbgelKhCtG6VbQcWO/ArliEzg/+3CldEVPk7RzfJit3p
         MNlx/sfMl6haZs/+BDdlwAeiOfGSbzse9gmR+3yYC6VSuALEndOUkuVcV5J4Xw9Z1NV6
         vzoBMePRD5v3UQTDIxhU6lbuAfporVuoyz+dbWb5sy/O1NJulhObtRE3L6r3jRPXz1la
         0Sk0FlCPiYZCSRJ2hOgKlqMbokP92hNML0wVe8a/RMXwyUahYmLd8k+erhxF6fYO0+Mt
         mO3lRCaoa630TtMkVxJZRHRSkKHsXG0j9nCN+GNfpr4YJA4HDHFmqjBM3z0g7cF1gMGk
         8iHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
        fh=tGy2JbVW3VCZGT/15IPJmNU45oz0yjgINI8QbgQLYmE=;
        b=EfeLjglQfA9IizZ3VJMRtE/XcYu6Stg0TztZ6pK6pxUW1D7ZKz5oAcvpCfpg6AeyFD
         dZRDCu+5r9RjBu4Q7vdhcZz2/5+e0t/MyTQg16ik4c2MDfVrCFMlKC8/OAGGxTuuuET7
         kCojma1A6z1Jq+9rxwFIfcxOaiiakGaKb9qafRqjBx6wjpTds7h1e3ZI7s5K4KnpxprK
         o2IOMMvFaCcL2zA+nNGs8/p1Fvxsgx/cSZh37aZebi3jLYAIgJzyzbeeGIYn7XaGtM8J
         L7bF+tN235rYPNnUYi1tnMRt6/Vwihi1YcwVWjshNbobQmW1qmQk2fwiO8TaLEAe3Gfq
         vlag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322640; x=1796927440; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
        b=s0cNYpBc4Fd/7qJqHP0qWXFoJu/0/lWZFF8yN/Kk2qByc/H3fxIr+tL8CuaRli3d/9
         NwpctCHGKfE8sapKotypezwp3YeXa6BvmUfL/U+k5FToWpgh2VtYyOKM3Fet4aVoKewV
         nwprrurAE1OGvoZcWX0CDgIi8XQKcszjVzw1dd3gL8CYISjKiabM2yoHTzzkxgdgjnpe
         lvPRSykY+JK+Fc+8db+AhMFGPG+m4PTGcHg76STyR8RUM8VYhUSuzx8NatDB1hCbmyll
         3ypsLspRKQXTn2B0OmKxpvunDOyMHKNAjR2bBZRXMx0dK+FKkg6QQSKWtqSeEqzMdBkN
         SJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322640; x=1796927440;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHtyLjgJ150ZjSF/ds3rBAquAr2GpGsFkp5vTki9mPI=;
        b=crhH5fnIngfspzLgBDYvzgTsYHqH7FbI7MnRo5pfgm/ZRQbiFaC98ZnrC82JAFl87x
         TslQwQLZu7/EAecXthugR6eN2LDZ9XPyeHoTnUq5toqOqTnVOkCOONFVZDv1tNeokasK
         GNn4NPu9IMHXnDo9cCpdq+w+wcM8VPKzoV8VlTc23uP+N/8x0CdnznldnPM7p9bDiyzd
         xwYjD/MDaan0eiEjaW+llkCNPXby5WT++baUd+hxsiGw05pqX4cGgzkq1S6AVtT9qHBO
         4rXhPTHXZsyRDWyBunaVrMEvRK2tAj+0GYJNoLLfMUpVOs99syY4VgPxD3edodVbEnls
         GMbw==
X-Forwarded-Encrypted: i=1; AL+hErF6uaXMt2+iF9GI6SoQbGcBuUKebFP/phvH9IZLYf2pkWgBl62Z1YL8teJu5FIyeONsQwdardsBLwxae3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MEKZsYb6bPk1hyRFQWlQAZlM+XTtRK+iOjtMabm/6b8wXA63M
	bfh4p2aHqOYDxKU0Mt4DeFB8qnv6asBMArvZELEsNyWyixYMXBbEU7G8NskhGrVBINr4yYu7Hgr
	+ZLwxtekP401urWlz9RgXbI3mBOfey0c=
X-Gm-Gg: AZFdTZdUOdDQZuQ/ow5FSLkSMH5Tj7AGSo1ZgmgtfqbD6xDodx8u1kCO8nPtv4ZSKF9
	Gx+13hiolnqsXeDgF7nX4z72k9ScU+3/vJD0fr856UlUvEp9S6uhk6eWVC5/KUloyN8bkYzrQOo
	JnQmTh5PBjMjLHyUsSCsJllYlh8OlT63G8BhgCDaOqzWAaGr2OyOXaPIRDjxVR9GFayZlc7PREF
	qqPAgoaHpCDuZIs7beqB5ghlDTknKeIqb0xVjVZIY506QCVlrd7cwEyyqgTPhnMEp71vUgexbrn
	7L8yk5KVjiQGEWNkRk3Gt8rXp0NS7L3PE8eNmdf/fFwVI9glbwqwvGGe+saZcfKRqUM0K8inC9q
	QXtVt8u/9dhTvgzuYjI6QD2+blIOBp7lclA==
X-Received: by 2002:a05:690e:400f:b0:67d:b7ed:26c8 with SMTP id
 956f58d0204a3-67df42b5a37mr18589000d50.8.1796322639778; Thu, 03 Dec 2026
 10:30:39 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 10:30:39 -0800
From: MuXian Chen <a18165943161@gmail.com>
In-Reply-To: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
References: <CA+gYdc15PVpj_DvmnN+mEutMj=k4QXUwRZbOpk4=ioh-tdPi0A@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 10:30:39 -0800
X-Gm-Features: Aa3M54rL-Whh-uqZVt0cHouv6SdZ3JBMbbC1b8xA7rp8Lsj2iojs2CXfIhE2etA
Message-ID: <CA+gYdc3iO+NfCnWHKn3RZwREfMd5C7E9DqTgLWhkHgJokoWt9w@mail.gmail.com>
Subject: [PATCH v4 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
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
index c987f6c365af..5566b860ee12 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -175,6 +175,17 @@ static int snd_acp6x_probe(struct pci_dev *pci,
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
