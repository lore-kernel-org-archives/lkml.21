Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638986;
	b=UA4uXPbsubc1rlSjSRMf29LqMYTUye0T39UcWqnju8z063qsrPnYHG8a6RXGBIh1EGhU
	 0UsC6uztahVU0+Jn/MV6PGLlDMmEStf48V73RvwGszOlQHk3MUT7yvaivcULQv3sntB37
	 oMh1NW0DOOPQRHXgcil1YgaOwZg6swQd9V3JHK9slPB7eJqG6btqjiWGxkAWJD3ujT2ks
	 y9ROR4RMo/3kHW8Cy4xWJPEubue6flhEatlfsJ/FK21Zi1jDoiHBDQEK9yZKCGdeUrLBB
	 ouEKeJNBFKDuBCk7zKegRJmcdRw6EEVnxi99VJ371fuceJrwNXok/x3AUcWGGVuusuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
	b=cluu2RrVdVkYL3fBlOCZGRw51Rug3ch/nLOSpizAy/zw59+o2jY8fcrs28slgB1tKMpb
	 oL9NTg8tDVQhFKkPoceQE/skpfRxdE4i6y1T8r1MLyN9Xxvvl+7/CAGq3Sz3+OW2GAiFk
	 SCcMvncsD75QiOgzr44Fi/UKIEwgfMe/gPPjmcxo5ehkoxAnC3o4xUinfBJrni608n4an
	 CsEXkW7dOggWZo4DVDxksKynhpf9kIN+pQ7CFSXAVIQhSFPZe53aNCEqOT1ETvxBG7ZAh
	 yAIT501ul116lPhcMYmPbJO73PftHO62xXVyWw4wI8A4AW++V47tLqznhHRh2HWq3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBDdklCi;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2AA606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2AA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBDdklCi
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3384335c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638985; x=1798243785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
        b=ZBDdklCiIvRHsYKLQUvfBwQ3pOKZVQ8t3mWIkgu8FjTBRlTPo1p4DHJARRlEOGoFF0
         Fe3RCWx7jIr6orfSzGRbTDuWoBwd/UPL6mpyvOB8X1p0yYPqaNhOzaUrtFeVZtkUnsRu
         fTQkdwF92zZMFH0weq8hNERRtPkGKb4v40KhSGU+6BAH/gP5wXxvO1eYI641BYYFIYzA
         zrXYtcTvfrOQ6fI9vLzSnLl2ssMOJNARn0TsjKEDjtk53IMFWvAMJJZsdGDi1tx2LHBe
         uyMeOjTAmlPKqF2n1QtdSxljWVGoncRWlTw/TkyQbWOfGPle+yce8+I52d7yXDiJT/n1
         PmdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638985; x=1798243785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
        b=Vc1gsiP2OI45CTKdvR95E743n7SHod0MJPTEqmDJ1u4ufI9IBL+cNrjYH8friypP6c
         YH0mTNC3Qhj99gTZdrX4JZiRzW6RkDX+xzs+JwH4YsuvnWv7gq5I2HgT4nvhILn0HhEO
         A3HjNZbNE8k8plud7xdjovOnWLLNhxqEejbfLBZSgqo7+w4cdUBpteQe/rgwfAJUnVC9
         kjkk8qfS2jBJt+UyCxf+1/zvNX4/Uxs9MqHKfiBgCNaxRg66k2VQ9QoUr9+hcUesTdq3
         EV9N4Bz9Kmm+eL96rSj0CEJRqtlvk2RF3u0ZAKNeBfEzgAnNBySJD4RmLtWKKcEkMmVP
         mkJQ==
X-Forwarded-Encrypted: i=1; AL+hErFHO0ajbnc0qN54YFGZN3w8xhHmpT2hJypIno33GWTnw/PGs/RcyUhcZ7A1k+dkt/mQ6ZP3kiUV+2KdPPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJD9xmzAtN+MM48hwa5pXRB6nIvg9QNY3bP2vNAAMS8+6Tbs6b
	sx4IkpwnbvmSTC8zTDtzDm+RKZ9CGixfpImvZb4tEoEccMYHM2U57xPJ
X-Gm-Gg: AZFdTZfwfrx/0+PiUe5ru+7kD5uU0u8VXixvmvz8yssIM9rzy1phTBAIDCmEXT4b8jL
	Xcv4HI7WgtWJSxnmEkvfL2GCJqtrpDm2hfICY9gKdK95WausrUQcfSoZooHqoF3PndPgbGcJaTI
	ZvaZabVKdkwJJXGj9yNpupG2iUVBmMts/mTNUonhOg2ux/U+lH+/aZI+DKse8HDZ+w7WnTnxjb8
	RvPqA72vVYc+4XalSL7ZYyE03JX5whWB5UAQpGGFysGQkQ8sweVtWoYUiptfb2905sW/hcm79oE
	qRpv2iSoGxRJi/cQu/pEkfKbfGnMhCQdPRZ86x20rBcGVwzRRWDgwg6ZrepHAsvWMh3ukCnCoKx
	8IcGT7xFqu/cAllYL5Dalpvr3sNYzbwXCEmEtnTFAAWlApucpZZMqp57te72rtA4lC1GGWL7HVY
	yhJ8YZQAg22sEu4CvVLPv6sySV7oyuDZECw2fKZdW5lXMzsw85Z3Kldz0YuRUdlQ8TmnjFrj8OE
	xMZzPDtWxbO/cUfG/06KSxOnQk+HlpBWOS7ft0NUPBHs+vnjAY6A3GKA+WhVDVFVVTURh0GuDVE
	SVgtBimiVXSYm/lz15pnG/IuJl/geI1CLmzDA/IiYqBJ19yjXWCy6uCITvIv2XVyLUejnPA93Fb
	VFAa/VpoDkgU=
X-Received: by 2002:a05:701a:6949:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1c1498d58f8mr339414c88.2.1797638984748;
        Fri, 18 Dec 2026 16:09:44 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:09:44 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 2/2] fbdev: tdfxfb: Boot unbooted Banshee cards too
Date: Sat, 19 Dec 2026 09:09:24 +0900
Message-ID: <20261219000924.53230-3-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261219000924.53230-1-clemens.zangl@gmail.com>
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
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

The BIOS of the Voodoo Banshee has the same OEM config table as the one
of the Voodoo 3, at the same place. Use it to boot a Banshee whose BIOS
didn't run, e.g. on UEFI machines.

Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>
---
 drivers/video/fbdev/tdfxfb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/video/fbdev/tdfxfb.c b/drivers/video/fbdev/tdfxfb.c
index b50a2a4..376be2d 100644
--- a/drivers/video/fbdev/tdfxfb.c
+++ b/drivers/video/fbdev/tdfxfb.c
@@ -348,7 +348,7 @@ static u32 tdfx_pll_to_khz(u32 pll)
 		(((pll >> 2) & 0x3f) + 2)) >> (pll & 3);
 }
 
-/* Layout of the "OEM config" table in voodoo 3 BIOS */
+/* Layout of the "OEM config" table in Banshee and Voodoo 3 BIOS */
 struct tdfx_bios_cfg {
 	__le32 pciinit0;	/* 0x00 */
 	__le32 miscinit0;	/* 0x04 */
@@ -372,8 +372,9 @@ static bool tdfxfb_get_bios_cfg(struct pci_dev *pdev,
 	u8 *image;
 	u32 khz;
 
-	/* This only works for the Voodoo 3 for now */
-	if (pdev->device != PCI_DEVICE_ID_3DFX_VOODOO3)
+	/* This only works for the Banshee and the Voodoo 3 for now */
+	if (pdev->device != PCI_DEVICE_ID_3DFX_BANSHEE &&
+	    pdev->device != PCI_DEVICE_ID_3DFX_VOODOO3)
 		return false;
 
 	rom = pci_map_rom(pdev, &romsize);
-- 
2.56.0

