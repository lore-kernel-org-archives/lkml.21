Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342219;
	b=zYt8wEgjby3Jut6r9vu+0Xitup2Yl4UpNUJnosEHIO4L6x3UWvvahJ7TXDlFpPI+gvmw
	 9QfRrCpYatdrv8I1w64xfXlGA2/AA7qwDZUbks5U8Cs4MULJiXEXMlTAbdKioIRr1IQ8g
	 43oIRITnnu1MeObIfjM02Wv1JWjYNnBk+x5YlSQ9SDztWyFlBw7C9qftXN1UD43Uv7zQC
	 3M/Dw5kcx/B1y2R43FH/Kpl5iCNKqrnBnzY7+F+7h7rVyb5QeVml0VX3Ch3+xlRWKyBgY
	 m6DL2sKmZBd0JNFjSjIopdeaWG2nthEBDLxMQW8zc2oQSOtHiRkKf4aO3d1kfWs0R7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PsVnTVjAXuFI4FsoXgBFiN3ezbpm2Wm9yc2XfgZSMpY=;
	b=MBmmeSpmPgZSL9wUvyd9et2XfDmnoSM3JuNVnbAYCUnvYdXKhfCCs2xjrd6a+Wp/mVHL
	 2RSGTb+PZonRik143TqVMXqF4QBCPEJIDY126NmHkgIao+UEdE1QHrK9YHeeTRO1FbBzB
	 RvT0Ps31bRx4uh4p2HIEfMBGd8S9hmAmB4y5oWCyyrVPCpYqJ6S2eLekVVCTuyVCnPDiY
	 OgeORlc6pagDO2XeskxdOaV+7int0NwuZBCmon0gjOl0mDiaz8z7IvbNbVt/cF7T1c+tV
	 rtctjc4OwdDCE0VLsFfbyBamSeFi9YepInrVRZ9CX7m/gXpPSEzsLjVsQNmqqdL3gTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=D0L5zPJH;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144A2606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144A2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=D0L5zPJH
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so2510075ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796342217; x=1796947017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PsVnTVjAXuFI4FsoXgBFiN3ezbpm2Wm9yc2XfgZSMpY=;
        b=D0L5zPJHV6VkTkQVszJR900nv9Ik5uis8GZJIB/LhekQAlOHHgqVD9MOEDBKNzpWm0
         aMhFQKozTuzelGtAnZIP5Rh3HZZP2br1fcbalw9FdM4DnBBangYPLRmKaaugaMYj1f90
         LpLsurbYzCWxFTwwoELily8w/I78D/NWci5i8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342217; x=1796947017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PsVnTVjAXuFI4FsoXgBFiN3ezbpm2Wm9yc2XfgZSMpY=;
        b=EkzEDM0IQ1KEVsePY1l78w2gug8pwwifiz3w5o36TPYxhfQpkZI4MeuBUBp5b1KITa
         nKY56SiKUJZjFWgGxCYdw+blusM7ytpdXywZxJNhr6fs+ycEFFZa7pfa9f5U6tIfuD20
         arqZGr/yDOF59LQqq1DiHuUEmNh9B6g4Y+9/ux/XCgm8XxCUQWAN6jLmIXXekf6sm+NG
         iktTV87rhiz69wNpPt7V6E/GbpT6diL+A0NSgdczZzxAzOzPLy94O/uEaHKPPBlanR2O
         IriIzr+pq+TjZoqYsJ7Gd+2GnePEGoSDgOTwBoVKTAKitFurzhpjpanEuAkDqFEq4Cv4
         LKZQ==
X-Gm-Message-State: APuU4Z+C4mSKNaktuWAR8GbmxUzJB4pZ+M7RXqNTJ/5TuHksSF/4DVfG
	oNoVmW/uNwLn7iTmqZcoCulaXiIxloogUcnYbtp0jFU5aSnJV2Usa8LXgjwMcz4cCfU0EjUEf6E
	D7Cl59gI=
X-Gm-Gg: AZFdTZfO1vrT+r7MeGlaw1DvFIEP2exTo/QI5lqgEIdTaZuteqPzkr7p7Xdkii8ZTK6
	W65rqca7LvczU4BwGp/T8PSrQ2QJu7bytNuSh62A2klX3kbBUry9CiweeovwOS1mAfJTvT85N6V
	cgaF2Ce4kYkkwGQbxarMERMCl1MqgM3zH6ljDsBu/AeHhWOLw2+MPrHbvgw/fHiJled7/iGYBiC
	RTVqRw88fo2EZaEJHmO27oHExP/RSwVhDXtgAhmxDg0fhFCYuVxX+WxUdkSDT5kV1oljQYPjlaO
	wmctDkcvPm8phVxtvdHCoIN0z0MUjEGh6ep1RIahuDyqrEwVzh7QfKUwwQUtertuRayiROQcdAm
	a2ZXFKlVi5GvgsUrT0kbf6uP5HFiv6kMtdnYhM//sbfK77jSqQ+8TwoS5G5NmRWBJfioh9xZsPl
	z0Hyli3gSmcdi2aaHVYWO6l9qDI4dR6W7h8dJ/D9H5QesyJc/klkgGogT6h2Dycn0jL6JBiAtDt
	OmECVvsp1ABe3os4krbZAaog0vwEUmQynYA2M2U6DMVuGEfKfGPvGH5G0UFHvW2EuE3Pw9+CRlg
	YwNWBQhIsyM7RDWkztfxSTNhwhwPpAKsNYuErgIb6IGst2AluZsdxDWm0id6/DSuED3Ep6yZ
X-Received: by 2002:a17:90b:562c:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b5e0636263mr132205a91.31.1796342217015;
        Thu, 03 Dec 2026 15:56:57 -0800 (PST)
Received: from shiro (p1721212-ipxg00e01sizuokaden.shizuoka.ocn.ne.jp. [153.166.141.212])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm934064a91.14.2026.12.03.15.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:56:56 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org
Cc: linux-kernel@vger.kernel.org,
	visitorckw@gmail.com,
	laurent@vivier.eu,
	Daniel Palmer <daniel@0x0f.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Denis Ahrens <denis@h3q.com>,
	"Steffen A. Mork" <linux-dev@morknet.de>
Subject: [PATCH] m68k: mm: Set min_low_pfn to the start of RAM
Date: Fri,  4 Dec 2026 08:55:21 +0900
Message-ID: <20261203235521.2914377-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Currently min_low_pfn is the first page after the kernel image.

Freeing the init sections causes some memory at the tail of the kernel
image to be freed and become available to be allocated.

Since commit b12d66278dd6 ("dma-direct: check for overflows on 32 bit DMA addresses")
dma_capable() checks the memory that is about to be used for DMA isn't
below min_low_pfn so if memory allocated from the freed init sections
is passed in it'll be rejected because it is below min_low_pfn resulting
in DMA not working for SCSI etc.

The kernel image itself is protected by memblock_reserve() so we can
just set min_low_pfn to the lowest RAM pfn without having to worry
about the kernel get stomped on.

This also means the workaround the virt machine had is no longer
needed so get rid of that too.

Fixes: b12d66278dd6 ("dma-direct: check for overflows on 32 bit DMA addresses")
Tested-by: Daniel Palmer <daniel@thingy.jp> # Amiga 4000, MVME147
Tested-by: Denis Ahrens <denis@h3q.com> # MVME177
Tested-by: Steffen A. Mork <linux-dev@morknet.de> # Amiga 2000, Amiga 3000 (FS-UAE)
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---
 arch/m68k/mm/motorola.c   | 2 +-
 arch/m68k/virt/platform.c | 3 ---
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/m68k/mm/motorola.c b/arch/m68k/mm/motorola.c
index f3efa0d13963..ad7777541100 100644
--- a/arch/m68k/mm/motorola.c
+++ b/arch/m68k/mm/motorola.c
@@ -511,7 +511,7 @@ void __init paging_init(void)
 
 	high_memory = phys_to_virt(max_addr) + 1;
 
-	min_low_pfn = availmem >> PAGE_SHIFT;
+	min_low_pfn = min_addr >> PAGE_SHIFT;
 	max_pfn = max_low_pfn = (max_addr >> PAGE_SHIFT) + 1;
 
 	/* Reserve kernel text/data/bss and the memory allocated in head.S */
diff --git a/arch/m68k/virt/platform.c b/arch/m68k/virt/platform.c
index 764f556b4b32..1b3b99dd9557 100644
--- a/arch/m68k/virt/platform.c
+++ b/arch/m68k/virt/platform.c
@@ -41,9 +41,6 @@ static int __init virt_platform_init(void)
 	if (!MACH_IS_VIRT)
 		return -ENODEV;
 
-	/* We need this to have DMA'able memory provided to goldfish-tty */
-	min_low_pfn = 0;
-
 	pdev1 = platform_device_register_simple("goldfish_tty",
 						PLATFORM_DEVID_NONE,
 						goldfish_tty_res,
-- 
2.55.0

