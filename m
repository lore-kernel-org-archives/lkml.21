Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949420;
	b=ZeagqptnvSX68iLoBhFv6dC7yB42ypnae0TBSXc7TFiCOzEk9o6vc/vidm7zuGmLdfMs
	 SBEdpVFy9Zd2bJ9tWskNXb3AZ84K1VeY59lNuzKrtmrLXUxwgI6bQfgxWEAUjxj9XrDDT
	 aGPRIWTYdYmIEqT5brUp4xV69veT4sE4f5yNuPf72CKZtqjjbg+GZoE73GS/OB35ZeCXd
	 1LwVn7MHdJ75RleOhDv53h8thAFjqShGic8lSuYateo/oaetGuwibEcb2P8l3qs8AKYa3
	 rX8BDIHcQPC6yG/QLxhkNqZE+GWJeA5FYEMdO7tlB846H+RfEYXwldo6c2efehoz5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/vMFcBwt6iX30mT5jmegNb4t1Ho5gDg57kw5IYN0BFE=;
	b=Vkv86Rh3n5dvFT0IkPnYsKOiTi5hoxTBMuBjKAg8jYwzUasRvBEHrxqW6dQ9ziRvlTwB
	 MTj8m9aFBzLTjQt5Ni+3d2tSYA5aqReskQ6yl74x+oPlSbO9KZnC1bq3E8qiAg4XBdBO9
	 dEK0T+3fgFpgKcALfyE9tmfMHl3TRdtmjxE1fHt/9Ha5d8Y/uL68iARRcZTonS/vTOLkM
	 er4UBVWKEXM/te1ONHXSUiQ6pxqIwXA3B7ueBmYe2Bvb3Bgy7qnpVVTJ/Dl0Z1jw0xV0+
	 K3rBEfJKDWiKyldNv/IdP7WiLAU1W4y7J3dSAXbEu3EdFvippFOKrcDT1/AVTK9LX8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceNGX8zV;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC929606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC929606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceNGX8zV
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so54427b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949419; x=1797554219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vMFcBwt6iX30mT5jmegNb4t1Ho5gDg57kw5IYN0BFE=;
        b=ceNGX8zVdXk90wlc60+2sK2ab1q2yAtLbVw+WSmHrIVNi4mO2KuW0Sfs9zs8xVlpBP
         jR109Y1ig/dz5ndY196PhcAdGNcpSOuUU5Ughhs55UAUd8y1R6N5LlzSs9uc9mS6JQ/g
         DnrCCpjckD/QOT5niFbPs22Se227/a68yLg45Y1TUlMza0rH+ajFBFAFgc5bxA1YRjUV
         dD3a3HAM3siCHSSIWpUvu7eH9UqMDnY64ZZ+Y5VlQ+v86xstKVF9cOoSB5p6OcBDiXQ2
         mUIrlUfOTmbW/kIqcYOre7V23NYM0dIFNld87g+wlBm78csyO3cdWl1f6CrRAALSiOQd
         64jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949419; x=1797554219;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/vMFcBwt6iX30mT5jmegNb4t1Ho5gDg57kw5IYN0BFE=;
        b=wRwX64biB+wmYgab762vlEI50YV1YHTSjfRbA2JSw7+eJ4jDYNm0/j4tAhbxNHbEJa
         tdKyZ5V28V7Me6TdpdV7ymk1fEaTFh08OPxL/eo9QczZko2WbG4OnaDo8E8iBTI6l0jo
         rcfJwRnR2bgACH7DB910FybCMplutjinSgdtVenm/1lxQikm1RNwUu4Mv7t1yADtkjpg
         MAVGQ3f4/1sPEDjcmxh+dnanCk33evYJz5r74nIHSDOGBpMH4ZgCv6/znAXvbQOMw3Ao
         7yjMJdzUy90LT1QjK3+GyyhZ2S4DGUguzH0EHc12KdCnD3zV5vb0EJFCl9jKdk0g84kG
         YkxQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ4iCmbGht+NeqBPfZWo4pHOB3DIb8tCic88rDX74qBzuNcST9NEDsI99dOcd29pRlJ9qz/w6GijwAp3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEX6NUvNrFYupDzwn0nes41wEw+UFHHv6LHUSR5xeceIeS2sr9
	iWjxhWtsZyL7AJAm6m8PQeGlqzmpMWlZCFa++5EHI4GcdB4e52hCriZpuZBSwD33
X-Gm-Gg: AZFdTZeNfUgRAkh85BCYTEyORJrIuCUxmgZhA7HSl6Z73JBiB6zwgxa98UL/5boDIx5
	qYAs9BkEzLuY6QeJ5gfVWmEEojAbRiZTAJq6FlsBkRLuLLimROICwmukdKyen0FBqpZ+lnzpYir
	xOpzrgl0E7q/sU+/dlza5teG1MJNwPjrpg7RXqrBc1XJ7T9Rdedczyqb8pRM9Lrlf9ripmWV/Ob
	ZWn8J8erdjy0cOy/+G8nPdGHE5EzlCHR7JeEl0BlJaPzpAKiCmd/sa+CYNLHNGWu8NbZiHjJevR
	grOGplYjxB3/YaF2CauogTJPqgG41LN/Kbc/1I/JU7spD3h2FNmWV6sUNOiAnk4sqnhnOrPFXyA
	cMzCENijiCVneYYqLWOcab0SvnwZ18Xzon80tirt7FFsN17gS822wdO6Ej2onm24BwNwx42F3ZF
	GSun+P1YcMrtZxb5Jn9fKFSjWpMWoXp/9cVBmofyizwcKjUZ3dkt+Mv824n6BhRNnqyVqTVNRy3
	PyetcIyzr/CdYwLUTOkdqA9UjHlQsdT7QXI3IFEXU+2IZgCQlLMcrb+4aTFxKxWHfkHRXSjj+cZ
	6qVvyz9l0IVFZDdn1X3fzF4eEr2FmHNHLoDL+qJeMlPkSOaK9+NOP7lWj51MaD1qWfGLMQ==
X-Received: by 2002:a17:90b:4b88:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b8ba1df8aamr682024a91.1.1796949419036;
        Thu, 10 Dec 2026 16:36:59 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm423131a91.9.2026.12.10.16.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:36:58 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>
Cc: Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Subject: [PATCH 0/3] mtd: spi-nor: fix die handling for unexpected SFDP die layouts
Date: Fri, 11 Dec 2026 08:36:16 +0800
Message-ID: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

These fix three ways a die layout taken from SFDP can make SPI NOR use
memory it never wrote or erase more than asked:

1. spansion: the 2 Gb override raises n_dice to 2 even when SFDP gave a
   single die, so the per-die loops read a vreg_offset entry that was
   never written.
2. sfdp: an SCCR multi-chip map without a usable SCCR map leaves
   vreg_offset[0] unwritten.
3. core: die erase assumes equal, power-of-two dice. With three dice, a
   64 KiB erase at offset 0 erased the whole first die and kept going
   past the end of the flash; with a 96 MiB density and one die, a
   32 MiB erase issued 43 whole-chip erases on 32-bit and returned 0.

Patch 1 comes first on purpose: patch 2 alone makes a table that lists
the multi-chip map before the SCCR map end with one vreg_offset entry,
which the unpatched 2 Gb override reads past.

All three need an SFDP table that does not describe the part correctly.
SFDP die information is known to be wrong on real parts: the 2 Gb
s25hx_t/s28hx_t override exists because those parts "advertise 4 dice
instead of 2", and spi-nor has 23 post_bfpt/post_sfdp fixups that adjust
what SFDP reports. These patches make the code fail safe when such a
table also omits or misorders the die maps, or gives a density and die
count that do not split into equal power-of-two dice. I do not know of
a real part with such a table and have no multi-die part, so this is
not tested on hardware.

Testing: KUnit tests, not included here, that call the real
spi_nor_parse_sfdp(), spi_nor_scan() and mtd->_erase() behind a fake
spi-mem controller serving synthetic SFDP images, and log every erase
and read-any-register command. Run under QEMU on x86_64 and ARM32
(kunit.py, clang 21), before and after each patch:
- patch 1: an S25HL02GT-class ID with only an SCCR map reads die 1
  registers at slab poison + 4 before, die 0 only after. KASAN does not
  see it (devres rounds the allocation up to the kmalloc bucket); KMSAN
  reports it, with the origin in spi_nor_parse_sccr().
- patch 2: vreg_offset[0] reads slab poison and KMSAN reports the read,
  origin the devm_krealloc() in spi_nor_parse_sccr_mc(); after, the map
  is dropped. Tables with SCCR before SCCR-MC are unchanged.
- patch 3: the erase command sequences in the list above before; after,
  16 or 8192 4 KiB sector erases for the partial requests and one chip
  erase for a whole single-die flash. Two-die whole-chip and die-sized
  erases keep the die path.
With 42 public SFDP dumps from the list archive (sha256 checked against
the posted value), the series changes neither the parsed parameters nor
the erase command sequences (whole chip, one die or half, every
power-of-two length at 0 and at that length; 1172 erases in all),
on x86_64 and ARM32, and none of the dumps meets the conditions above.
I can send the tests if they are wanted.

Not done: the volatile quad enable and octal DTR loops would write
registers at the stray address from patch 1; that is from reading the
code, not run. Flash larger than 4 GiB is not covered.

These problems were found with an AI coding assistant (Claude)
reviewing the SPI NOR code, which also drafted the fixes and the tests;
a separate exhaustive simulation of the erase and SCCR logic, also
written with the assistant, found the 96 MiB case and checked the
fixes.

Eric Yun Lin Chiang (3):
  mtd: spi-nor: spansion: only lower the die count of 2 Gb parts
  mtd: spi-nor: sfdp: ignore the SCCR multi-chip map without an SCCR map
  mtd: spi-nor: erase by die only when the dice split the flash evenly

 drivers/mtd/spi-nor/core.c     | 24 +++++++++++++++---------
 drivers/mtd/spi-nor/sfdp.c     |  8 ++++++++
 drivers/mtd/spi-nor/spansion.c |  4 ++--
 3 files changed, 25 insertions(+), 11 deletions(-)

-- 
2.53.0

