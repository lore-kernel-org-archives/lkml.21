Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242518;
	b=hj9tbV0jVKZ9ZjExW+zHZEUAf1IuIzACO7ZlmT8L+6j4ZKkUu2xOTNZTiEMAz+yak+B6
	 p5fPIrF5cuW2GUNuF92weDm9TFI8m9CYkXbcNYCPwDmGbBMkyLFRaprhcNT+oKnMiDxqq
	 Fq9c0KDniQZCAxo//cMdLF1mB3MtOYdB1vIbhyHtgM7SniZkrWNTZmJhgxk7oZxkuvzp1
	 jymtCQBopnu2XpsSQ4AKgbrkTaETlIx7tZ2zrx93Z1YYV4Fdyf0pVcE0GaAjnO9NRYka5
	 wDo8XsIAPBAWwJtEPDIpBc3zc4WdIjaHcmBhyiUHNnYYzUAKl/d0sWcImf65N/7ZqcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
	b=dIHqU3OLBtswp4YYBeFtLN9j+FCAlmuC1ogGqj2CieUny06lqu+vN0cEXt7FyR1AjGvC
	 eETi0f6C+FafSc1qiVYOCyN/P2QWAbF9NzFFvHJab65z5kAV8SmtRb4J/ps87bWecv9Ne
	 9Cx7E1IMZfr5M1+K74AjTXjfoLe/SFmhFxrR5TbGhnL0Zzx+1lZ2y9Aj7/wCENLI4FjJ2
	 ULp9fGBb8V7SAhtiWKbCsS+rs086oO3KvOjNVIUVlDcJr2bbHjpA4O1z5Gg45YT2qL/ub
	 KmNEWiBjWnLEXEQS6lLd0yOKLIFmJX6QuvV1fUeZxI8nyBDw2GL84FF+pKoTLAxHAnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPJBwUli;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85634606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85634606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPJBwUli
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67be1e468a8so13019735d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:15:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242518; cv=none;
        d=google.com; s=arc-20260327;
        b=jWUpXzxYhEHe21A1zi1R7V8COypk/JNgq8QbBbDoLiFNtr6NEiJZlEeT9JglksM9ij
         md2ATOy6xbKHw+lZJojh49Z0+/fDe7zGG8JyE0S+GporfVN3yeYjKhmz0H98pPMqUID0
         RtviaUz03zk9ud0VuT/ZE255eIszudClZlN53Yh2LjqEV8JetKxxgUPdqkns9zivxgG4
         PttE3Q40rTioK4rmWLF4AKVbzGRlPvnUFxzEAn8JK9roR/z6/zrRcxeKH5M6xs2nXeFL
         rfsdQLc3AFnNky2UagRiN2/oec6Thvio5a0+QpUaiwehgoM1nvzSLY7Zw0CdsmoFmCcF
         YUxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
        fh=oBUI1I/6OxOoOMPB1daR4Lde1OA6qGlbZPsq7L0urtg=;
        b=lHUxlvO/nrfbusUpGXrMqPkn2VcQ7TKDwXbJxfSL2t4hAcoJBdv5i7kk5nPWVQ5q3j
         fTbzig9xkELFA5dg5k5pBjwJ2wA/bXmS/BN/GF5Tqavf324zoKVyg2x+nciU0QaUMu2h
         hojMjzMCFxYrVMP7AIs6eYK3bYnHNpUYXY1465BSqg2yDodnSantoa245Jp78POuY7aS
         0ie95z4LTZtbKugxI14B8buMrWciKyKk7t+3Ub0nvV03Y6XCWl2QqQ+kjWZVHZ9HFF1N
         zUqRf+jiI1Z1Y9R31YafpbUegam4n4Dz4hwKOEg4d73HbmGAOToFLHETECeDTi41dg2n
         NFTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242518; x=1796847318; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
        b=TPJBwUli7Nc4c+P4pz1nTipJihFbw8wyPDG0ES2tjz2AR91eWr+c2COAcO75TL4F0b
         oo4yHAGH8Ssm+yLsdZH1T8ww+hqPZ0VuQCaQCPga6P2PoZXpdVEk2SefRRMTUEuDRlrC
         dbE/vDesLtV6aq+FoHtmcDWuNNoLxGCTGG5dpKbMUvafPb9ou2jNItYiT1Ptv35D3Xrx
         5dtU+eEI7CSeo34ozUtYoSWeLi0uyddfVTz1PagcuAMMD1JeB6kBOW7jGh0Kzi+8oNOO
         6t5jXlRR+0mSm2fUfOHNFao7xTahX5SiLHTjuwonwq2R/0YeG1Ia9Ekx4GZJeU3tDEuF
         pIFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242518; x=1796847318;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0I7xEYlOdQYuZrNbltRm2xHU4Ue0+Y7du06iacg0TI=;
        b=d2mxtjsrPXe+rwZ498SfF1QfZVRCLPPFEtp5FrIewTVdp+MVpTxcW3Z9PYUbt7vFcH
         Ze55IRvToJlpkV+OWyECwu8f4TA5Fq99Id0paqF+LZEI4ctVUvVWxrOy+PnPjEccKXcC
         wTHEgE1hU9zyvGEba/ktac7Gkl19GFXSzdtzRbPC931MYFF79HH2t8IBi3o+ZkqzCIzi
         qH5yGyklVJT9V26Obc1vfGRhz5dCs/A/VnPsODGlg/Je+OpD+Eyw+t+YA+UBcE70kMz1
         nxRwU9LnkkCHJ1WSVirkSTNH59pebem+A5hJTZ8V+sIU9RFCnysLP60MRESGx2j/Rt//
         ALeQ==
X-Forwarded-Encrypted: i=1; AL+hErGooXEvTv4PqIu3mMwpaxBurivbGjs4FwWRYiARV27eLVvRIoMfzzmr6S3M/cXY+RZmeIFkhZ08egUfqOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SxmXFOdBV0OcqxTmcFaXduKFWh6YyhJKZ3lgBJcXxF5cury70
	sX76+HWUWi3Mrf32BigC4QMGuqxuLi8VqFg+oD9bAbdnNVGrRiC8xWJolf43gXX8BQisjq3+q0/
	Akt3a9A6qzic4UNZM+hE0Q8428SWIiOU=
X-Gm-Gg: AZFdTZcGGpyV2lOUStYp6Ynvq18FdHmvFbdsLzah6DRGlLxuHDzX8jFTrgYx2FZxI97
	AVIaRVlGTAXRCG/YcVY/F678uPfEG7NFcBFP8Mh95Uq04zoIu1clcvBQx4j9XHw/33CYIMBShOO
	8abanOPTZD3liaQMGBeM3bzofrklEPKZwfyPF6ErJ6PH33z5NLkNz1NwhaNw8s+sLkraku0m7AJ
	K6u53qLJIIVQD8BdbnpyBvkDpcVmY93TY60mpt/Us9ssS0ZlMFpStQF8uf1hkBKzKh+bz3liZKd
	i8FxNMJNSAl4kyDLXpLSQYR5AOIC4/dyWswP2sNfSHCcz6UZPGAAhe9ve982LpmHrL9CUwS0hxw
	m48eslZNU5xn2rkIhrVLvpvnaK65af66cwQU8
X-Received: by 2002:a05:690c:dc6:b0:8b4:c1ef:9666 with SMTP id
 00721157ae682-8b520515e74mr192187997b3.56.1796242517501; Wed, 02 Dec 2026
 12:15:17 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:15:17 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:15:17 -0600
X-Gm-Features: Aa3M54oZPdkcaxO1KQACl-gwH44cTKZe4TuL_2hegi4vdWit1NWCcRMX9Wq7h-U
Message-ID: <CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com>
Subject: [PATCH v2 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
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

Changes in v2:
 - reposted with proper threading: v1 reached the list as six separate
   messages because the submission path assigned a new Message-ID to the
   cover letter, so the patches could not reference it
 - patch 4: restored a blank line before the teardown comment


MuXian Chen (5):
  ASoC: amd: yc: stop the shared IRQ before tearing down platform
    devices
  ASoC: amd: yc: share the ACP6x DMIC board list
  ASoC: amd: yc: ask the firmware once about the ACP DMIC path
  ASoC: amd: yc: refuse the ACP function when no DMIC is wired
  ASoC: amd: yc: allow forcing the ACP DMIC decision

 sound/soc/amd/yc/Makefile       |   2 +-
 sound/soc/amd/yc/acp6x-mach.c   | 958 +-------------------------------
 sound/soc/amd/yc/acp6x-quirks.c | 842 ++++++++++++++++++++++++++++
 sound/soc/amd/yc/acp6x.h        |   1 +
 sound/soc/amd/yc/pci-acp6x.c    |  29 +
 5 files changed, 883 insertions(+), 949 deletions(-)
 create mode 100644 sound/soc/amd/yc/acp6x-quirks.c

-- 
2.56.1
