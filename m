Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060680;
	b=JTQkLrUxoCMBmjMNF7vp5hBRmrA0MA6LtTmHBxz3HtWSGJO99xYKegGDxeIr0qGXWpDL
	 xz7hkdRMxb/LHAgW9c6HjrJsNThDVxnnLZ4QqqIiHyTvuh7HCiukeHmivOZf84OEIP080
	 E57Qv5lxxog1/VMfisvxFuCrDmWwHRIeRmCQH2L41kASTbyNs80jj2/w4IIQ9zR63ceAh
	 djPesC67vrAhk4lRNHgvdLoUiCuWilHm2FjatlXxvo6PT4b2v1ibwvaNhkt3fAL13O40o
	 xvPCimkFZkNdlQXzWQWetUKlxrTqWO+8wTiGmta7wHH8Ay5ZSS6LhDPS8fF+/AAry8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HQpslgna64kYKDM2vauowcQsBK0INxIcWSZUOT9RaAg=;
	b=VsBp2UdxTd9yFBsPYW5ZvUwnip5/IEx32z61OdTTgvPl4hVhB2vD5NGuux29YufDCqlq
	 51F16RB1r4n5RWnpKZvi48Nviap4FlmkfKneUD1O+2qvV2Q4J30A+M/J+GSAlpj0+U4dW
	 NjO7WHisIf5HJPTUMOiIezl4YTm21ESGvbKz6anrE/enDYuMHVvNORk0uHJjsmmoevB21
	 xmVAvHt5AewnfaCg+CMFt08jsSzQGTDjrhcCKrSjCB9MjfVGNFEgMYRvGVYM8kXubR2tT
	 PMPzkyZbtYTz2j+/E6Gre3MPTzD4/Ky48kFhjMrZbtYijVlYE469YpFu5H5h00HVukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyZ+waoD;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F088606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F088606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyZ+waoD
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so2496082c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 23:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797060679; x=1797665479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQpslgna64kYKDM2vauowcQsBK0INxIcWSZUOT9RaAg=;
        b=TyZ+waoDSgRiOWBAewITuYo3LDYy93uzWsgqf5JHxiCQYXNW8/DEM3Pbt9RqHj6mnA
         wtKw4IJIfikJ+f0/5P3xE8JwPOK5WgGsmXfK658hqDmrbaHQcdAD4S+yHdqnErUek0xb
         yZ9zH3ANkmRtIvB9rM5ypRjRO7QQGToDWSE8ribsCA8+IY5VudF4iHutVusIB1NKIRqi
         5NzkvSc/7sPxnhH98FsRQ7M7Tpu9MzSNT0pObkxDkX3uNWGhLUEmeOpdkMMxr4Lem+dM
         MPwBwYraz04/Kx2uGpgaMiba83DEBpIlORqxtCLHVwJxsOYUQXmXuuLZWgc2qV095evr
         GbfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797060679; x=1797665479;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HQpslgna64kYKDM2vauowcQsBK0INxIcWSZUOT9RaAg=;
        b=Z695JESbEub1WeVTD5nN4nkpdcusgI2558vjy5hvRd6pBORprcD8liswA2M9Mxij9W
         sIRzUlei37GO62Dw84QWrlMfCNNKA8wC9+Geom/18Pr1X1uRROqeyUksU3LpJ2n/aSh4
         dZdryXpxpPkVnxIKavC9MOFKPIGfz/OWFqf/g9VvIcQmhmzER0qsnFsaFbNuZlXRoj++
         2vdoHZx+sNzsS4Hq0VYH2V7Gn7nVqmrHIsRMbkdZ721XJ4ObBs262V01T6eO+GaqUIGm
         2X2NaCyex2p63CT7zjk5zoTo0k/8d+HtheYMUssiK4/4pKE4tz1nvH9NSPzROCfUEjh9
         naWQ==
X-Forwarded-Encrypted: i=1; AL+hErGidLRowUCM5bjl/GzzU1ltDSdUwtVMnZ3NGKzmUCBP8FkMiYHwwYuHwvQY1ClHy80myMcCeCteiOKbvxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/M8hiFPv0+VwNDtwFkyLbr3jWAuiYxtweHl7iM+nRTLXSe7ZHo
	hnzPtWrX6ciWWz2CQuF0TuJkaWsWMe+r6Zc147/hOttev6IkupIhblO25d/1Pg==
X-Gm-Gg: AZFdTZcQvib3ffUpUCwD8CKvauznCjl6qtdJdgZ7Qpcj5f/+kEFNNIDd9QW6Zi27VKK
	9h388+VuVFuzwrmP1omh8xuo8l0NlCqPaJDj0ns64SgSqA3FltFz8tVHArxNrtkc0P+QHTTf99b
	ONoh3WULOtH27P5UnuoTU5Sa48/IdGR4kCCtqD72lfPa86krR0mATwYPLWy6The27cbHS9smnSZ
	1jlBqdC5GG+Jj+0CE4BYMicNvbw1m4a5Fn/u8syBaTzZZ/62O+0NwTdTxRleEtCbPA/wAmIEYFg
	fTWSVrP139FWuX3KujdePRhF3CEDa23arnvqphnAcEP2TDFaONYs4IP6NY7CQd/WX8l2gxTCR9p
	wo1qg4TkqLzbOvkPYd6KhIvh+/Hps/qxnYVlqo/X6xPo2VIBYBhODROOzP8jtEGHFoekR5bbdOn
	rBLD4SZw0P4Mf+y4Cd0Ths0nOAw61mqAD1DFfAo/UhKhEq6slsMVdsWH8SCbPDOMOikeEwfYzzf
	Z/xO4C/LnMHYd+BlvSXj3+XYQ/3f5zTYUI4QE6ptOUHaiz/9R/P7RHwEH550NQQe5mYZnUCNUMh
	mIA7+NHgcc+aL3LObqqGjvoslVkb+fTwp6SNq/0QZlzlX05PWc3FrFx0
X-Received: by 2002:a05:7300:df08:b0:386:964d:45d2 with SMTP id 5a478bee46e88-389fc90bfffmr182976eec.11.1797060679239;
        Fri, 11 Dec 2026 23:31:19 -0800 (PST)
Received: from archlinux.tail748631.ts.net ([182.48.213.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm7774401eec.14.2026.12.11.23.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 23:31:18 -0800 (PST)
From: Gururaj Naik <gururajnaik166@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Basavaraj Natikar <bnatikar@amd.com>
Cc: Basavaraj Natikar <basavaraj.natikar@amd.com>,
	Sandeep Singh <Sandeep.singh@amd.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] HID: amd_sfh: Restrict DMA to 32 bits and add Dell Inspiron 7405 quirk
Date: Sat, 12 Dec 2026 13:01:07 +0530
Message-ID: <20261212073109.16992-1-gururajnaik166@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This two-patch series fixes 64-bit DMA corruption in amd_sfh and enables
working sensors on the Dell Inspiron 7405 2-in-1 (AMD Ryzen 7 4700U
Renoir, PCI ID 1022:15e4 rev 00, BIOS 1.20.0):

1. Restrict coherent and streaming DMA unconditionally to 32 bits
   (DMA_BIT_MASK(32)) in amd_mp2_pci_probe(), avoiding >4 GiB allocations
   and memory corruption in identity/no-IOMMU or forcedac configurations.
2. Add a dmi_sfh_table[] quirk for "Dell Inc." / "Inspiron 7405 2n1"
   calling mp2_disable_intr so MP2 firmware acknowledges sensor commands.

Both patches are based on hid.git for-next (commit 563171caffa8).
Validated on Arch Linux kernel 7.2.9 using an out-of-tree build with
these changes: all four advertised sensors (accel_3d, gyro_3d, magn_3d,
and op_idx) enable with DMA addresses below 4 GiB and stream cleanly via
IIO with no MCE or memory corruption faults.

Changes in v3:
- Rebased onto hid.git for-next (commit 563171caffa8).
- Per Basavaraj Natikar's review, changed Patch 1 subject to "Restrict
  DMA to 32 bits", removed the mp2_ver >= MP2_VER_1_1 conditional so
  DMA_BIT_MASK(32) applies unconditionally, and updated the commit
  message to reflect the identity vs. translated IOMMU findings.

Changes in v2:
- Dropped the HID report routing fix already queued via for-7.4/amd_sfh.
- Replaced the global intr_disable = false change with a targeted DMI
  quirk in dmi_sfh_table[].
- Added Fixes tags and corrected patch formatting.

Link: https://lore.kernel.org/linux-input/20261127044717.129941-1-gururajnaik166@gmail.com/ [v2]
Link: https://lore.kernel.org/linux-input/20261113213533.13139-1-gururajnaik166@gmail.com/ [v1]

Gururaj Naik (2):
  HID: amd_sfh: Restrict DMA to 32 bits
  HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405 2-in-1

 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

-- 
2.56.0

