Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299917;
	b=ceKmZ9dmqbPl3gJqEFPxEbnNZK5DfZXVIyDvfkk2JC0iKOKldYe0K9SleS7KnK98zRlh
	 bzNhRNIPdDSqPKnKgA7VS3ffqbc8O7L4nf8ha7Hzt++wO8rknWbi52qHnz7mp+ZPW7YOM
	 +l2tvydQfo79rYC9QKIHNhbPb10jRu5BoxDX1co7fMZQtkua44IVhpvgIxkJLc8i5wIQl
	 +j0+keKFuqZa14UGdCB3j1eTAnISelqE0ac1pDghShtLtc6yO+5uVIvZ9cm2M45z6iJEZ
	 JgeO79B+ZvtTrwBYszGkZngnQaRV9M6+Jk9XmO2Jt1ksJ6K1M+YJZYEBc03orwM95iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
	b=kkdPSui7chLLx2tcDCDDBxSpWtWWC/5lXWMycEC4jBjAYyDSEy1PyAn8Qd5qXywVmji/
	 Lw7yGVnplYRSmvWJUNh/GohIgQnjf0OBeoeFxgZQnCxeV3kmb2kvF2PmWQzu0zBuERAJh
	 A975JH8bjtUor4kLsIUqQvKgaarVpe8BGGBBhcgnBJBI7fc0Y14gfieZs43pxr4/1bFks
	 AY/CWjzTAzkSKm36JOcnDXS85mzM719FVRKItzMG4Stb22qqdU7iUrYxdEqr6njKCl5+U
	 JVAO2GXF9jIFJtPPwYlMtre1ZmPix/hbxHIMaGWan0CxKUQLaa8CboLVrgig8Ea5M8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnp1dN9s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9E9606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9E9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnp1dN9s
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67da7d18f2fso1085659d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:11:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299916; cv=none;
        d=google.com; s=arc-20260327;
        b=aFebywvRTEa1GsVKgzJCvAUuxRbTSh7XRfmEtJP8lJISlRwTE+nYSNycoPNaZgtnJY
         21+maCsPKBzXew1iTQah0fZD7eUMqeYSD6cQrKjD0TAJ4/cdDSoWePoulynAArPD9Hlr
         08QwSGL75LhG8Tpsek6mMPu9oLvMq+XY2xgh76E1NGqaSPf6ChOWho4EodB+Gg9tYtNU
         sNlQVWG0f7WIhiTiTx6RnFuhvmThQbp4ymhNPB06b4dmQKl7hVv3HPG07+wjCh+A2bJ8
         A7Qy2M1CDy1sTLtBS/X3rctRKC/pdZkKMwDHHuq5S8aibMCJbRjkpC5alHv8ODbq1/hA
         wp2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
        fh=RDkwIbEeTeBmTORHXZjd8SwUaEKZyYhFq1v1+GkNQUE=;
        b=CVOpdZkBxjNk4lLAa24v6lapExLpP7BlvctO+Bi9zoAaP+58GtncyjqxQZH4hn8Vqb
         7KyjwcY/Hg7n35/VYOyxQrL1e3oHYwW3a0uesYKvjc64MiR6wzvdBToIs7phYosGX7KN
         iXyBexTM6y9X4N4jBaMLSjAhJg5g6k2S76xDw7JERkJFMj0yuW2+/b39tmTUbrzg1ipp
         KppXcjAIHGkeUb38uB7GmKlK227VUoaT0E6k2yyRGNtPEyBfnjeQh0UZ0GSD+/nWBaXX
         jeGMyxTxrGaR8Pv9sUgcgSfcaDDtEtlQo5ir5cTL2bXOstajp6gElFUDVFbd8bTrCUIa
         8ycg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299916; x=1796904716; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
        b=rnp1dN9sZYu0QEJ+y+tQaYI81GyYZrkPNp6r1FK/Ai5xUqcoNxNny6AHxleARn+WBG
         AornRY3kGyi8T7r0OkqKKTQ3G8SnCzTVhyQRjWuRx3nZx9AUGm7vUwjEHSGPurK9HeV1
         LVsksSYHerqh0hKKvw9n/o/Qk9s7yx7S5GuHxH+/bTR9MWpU4DjarKClGWn4oG1BnBJs
         ViUWSlwVRak3Ef4GD+uy13OxQnYjMaLh79R6QXWzW8AGEMhCah0iDxJYcbjeewFjcjpx
         H3KqfvI3IBsW5EI52bxt28NvRIdQHVPSumnl+6YrBl1M/ehiD9hVqWwtZCCgATyebY5t
         A2vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299916; x=1796904716;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LeywoOzuwef3in+T5XjfTNBimP1yDhKsP/RS+x2swng=;
        b=O0zBiA5JNQ66FAqJoDuue83I7zW5Wuh0eNphs+oCQJdt2CTE67xG1q0jusAsIOlQtE
         KVCQHK/uo7uRpiNvqTiqZ9dazXJDh/QtU3ipuBJw5TfL0yEU+yf3v666Lr9Utmr8ABB6
         aJP31LHLz3T+UdlcQBimWGtk14euxpvaqkDFlJ6pf/bSkPw4ON+dlWE/Z/5ADnmAwgnZ
         FakvaNlN/NngR5JIp9PJvQ9PUN5e+YqKRb65+boyKXQpw1kJD9YkhUA4HreyzvAjQOhR
         Ny88lu/im9TOtwsloBiusV8nH0xb7z91s1IUM+Jr54vfvkk2pXwxyxl9/LsJ/dpuN6Rx
         hquA==
X-Forwarded-Encrypted: i=1; AL+hErFrk6B9yumutbGK/a99IxY8qbbMPUTOUTriFzOAfkAVwLD4X8EzXE+r6U9QdIfPLpPJ3LRIj3Dx4d7RTk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z91AxtqR09Qg4UGb1XagLhQbniIHaSaZwQv7L0qDZEF+IZokVQQ
	G5GSR85cSrkzzutTEVl/DP5E8P45w0ztL9bOoNGY7OFJxavDrrdY0aasmJQSIOoJuVDnXN33Yaj
	YxdHm5uZKrPpX8u33dWWiux4WQ9FFZH8=
X-Gm-Gg: AZFdTZcxsz277fI0OmWbfCC+XjdOay3LyRDch2DDOfjeQ80d+HdHD8WKG5hkXGS0zSR
	UhlYXQPvBB6L9R7mGY8fjCnyu+ENQrfU7UniY81i7bv6k9Se//9ecVwKnyV/1qTQDLdxuhR2800
	pySr5qNW4N6L2Ar6usCUuEXykIuSfIKNvH2lO1BK5Hz7H2W8CRZ6Hm9hCEg4VD+lyx/hSmyjiKr
	sb/xKF57o6NFNKsCXiYEMbJbQojmGZlo/308WsY++PXAM3DvE7LHywiPuSnH6BN9AUWuq8ARueU
	bFvB5ePjP/DrEkWMa+o0MV9i4CI6m37OPRE8aMycQOVHoqFY3bWwk+1Ukyvbl/CsM/z172TKfRB
	AJMOPAe58nXJ+qlLjSay085eQBzKkT+lK9hKU
X-Received: by 2002:a05:690e:144d:b0:67c:7c1:bda6 with SMTP id
 956f58d0204a3-67ece04a0ccmr1187398d50.47.1796299916445; Thu, 03 Dec 2026
 04:11:56 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 3 Dec 2026 04:11:55 -0800
From: MuXian Chen <a18165943161@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 3 Dec 2026 04:11:55 -0800
X-Gm-Features: Aa3M54oz5ZKuGhz_9Dz1Xbs17cRNqXp9VO2bfmhXniVI_HGWCV_F4AfeOyLEwI8
Message-ID: <CA+gYdc1KpQwGfyd6zftf++yTSu3uQxdqCt4rh7vua9OKQR=RVA@mail.gmail.com>
Subject: [PATCH v3 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>
Content-Type: text/plain; charset="UTF-8"

The ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec and
no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is a
template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The block shares
that clock domain with the HDA controller on the same PCI segment, and
HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in
https://gitlab.freedesktop.org/drm/amd/-/work_items/5529, which contains
the amd-s2idle reports for df4148a5a3cf with and without the commit on
this exact platform.

This series makes the existing board list -- already maintained for the
machine driver -- the signal for "a consumer is wired", and declines the
device when neither the list nor the AcpDmicConnected property says so.
Nothing is enabled, mapped or initialized and no register in the shared
clock domain is written; the PCI core suspends the function after the
failed probe.  Boards in the list behave exactly as before.

Patch 1 is an independent use-after-free fix in the teardown path and
can be applied on its own.

Patches 2 and 3 are refactoring only.  Patch 4 makes the probe decline
unlisted boards.  Patch 5 adds a read-only module parameter for boards
the list gets wrong; it can be dropped if it is not wanted.

Tested on a MECHREVO JIAOLONG (rev 0x62), which has no DMIC consumer:
two s2idle cycles, no CORB errors, onboard HDA and playback unaffected.

Changes in v3:
 - rebased onto current mainline; the board list carries the entries
   added since, and the PCI driver uses the devm_kzalloc_obj() helpers
 - followed the current machine driver behaviour where _WOV evaluating to
   zero falls back to the board list instead of vetoing the device
 - fixed a missing blank line in the teardown hunk of patch 4


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |    2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 1014 +------------------------------
 sound/soc/amd/yc/acp6x-quirks.c |  885 +++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |    1 +
 sound/soc/amd/yc/pci-acp6x.c    |   30 +
 5 files changed, 927 insertions(+), 1005 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
