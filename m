Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320511;
	b=L/TqSGKTOjmlOKY23IMH87Y2PwtOgqEABb9SrtnjtLT0l1NM8NltIOmZ4WO4J+4pdEce
	 EV4tnMnwGIXrkbUJ37NNTBmTtS/5qqMdUp+4KUWhDIoniRzzL9ytpv2Gug+2TEPYlpwzz
	 os+i0oX/zJCABGR4uq1L7wXgI+ZZ/84Zs65nYds7ZMmch2Bz2VibAGp1MMKSk+0g7y92D
	 QHBnz+SexMeg00HPsMsjjOd/2I6Hg27wizJTpQrStMI3L9Zutqid8RmI4RkcEkCNQaHdk
	 Sme3N/DJGeeLUqy7akntv7nRy+8XJ6zqEK9uVhfl7esBXbYiloRKSliT/BpVIFGI+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CCdx6cBLDM5x8KBcKQhgCqt55YtZnJYnpVY/JmnWHLM=;
	b=cIbIRvx4pyRrGrKKp6mYzqjTl+5+0tSkNJuHwfH/XGYd3xKfxku/z1fsHI+E1FqqZBD9
	 4UzRj42WJVl2h8AXBezPDUK7pNO7iEZ0RKg+vcDAbMtUMad3J8FGTAssx1Xe0pzIZUf01
	 Phj7tXkRHhSybHV6M/mk28Bp6euu2sOcpHsun/bwSFL//mi2/pow//IQ0N1DVaGUgGIJV
	 48kGaPbrAIQ8yJEXkYlO0dlIwhXA2ceQM/vx52YPvAr+/2zr24S67Fxuhfn6DejRwbZAW
	 S551TtjMS4aUe9UQCN5brtzrSiBwRTVwL81yHpW2sggTahDuLpdkVR9/LaoleDGhf4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aB4R31z+;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C54606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C54606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aB4R31z+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so155795e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:55:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320509; x=1796925309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CCdx6cBLDM5x8KBcKQhgCqt55YtZnJYnpVY/JmnWHLM=;
        b=aB4R31z+LiDOB/KE/d/KW+6l1EcwNXZa3/b+hsTUvgu4VRKiR+nkbgK2Ql+cDbNb0i
         g0tzLVBgc59N+KY0OWEZ5sHsY5ncCAw0M6PQlHouZ8av8YaZRegLc+7bRg3AIW08id1Y
         B34bA7Zah7lXG9BkGCHXVVHqtWXbfPat1kHjkZvwmeenfbar92w2JDduM+xtZhLYgzfE
         3ZmlEn6ASKG1PxUs+vLrG7+5yenpS8RD9dS9pWidIa1HeQylOh4bXjNKNV7jjtN9/bWP
         F4VrkgXqtBAx1ElwshKWRqoz6raFMuZY/LPBTXBkhn7M8cj2mwwwJ+WZHcU3QfigD6IZ
         eDTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320509; x=1796925309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CCdx6cBLDM5x8KBcKQhgCqt55YtZnJYnpVY/JmnWHLM=;
        b=UygAQheDjiLaEXytMFG1gg6e0BwBplOOVb33ozRw5ibtbJFT7p9GPtztYXHU2mK/Ax
         s83YXSBx78qnQ7qY9ft9tL53UmuxiHWT3c8HWw5xVZSQhl4jk5CV+PO+1wIBnNdRiLfc
         s8PucutMu8C3cpDhJTi9vXLruSroD8w9k7xDQRtCcRUco5Zle8F15QVoQE1VEGlUgSQ8
         QDZF45+M6/TePKlpLaTKrGaY1ITTfr4mzoQBj0Qf9+lOc9K8cMxmQ9SQ3L1HRDanyOCo
         sRJubUQzrAYgTf1roYh7ElDSOf7EfKXuYLeAMEgXDah0tyF77Dh4sLbNsEy3G7ye1W4/
         Og4g==
X-Forwarded-Encrypted: i=1; AL+hErG/rK7Rv0MUPpt0VnrGsbvf0JWk5J5DyJrS0bczNsXfdnVjWoAieWA8MOvczQyVdZFGwZ+71w6PlPfRp5o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ivAMjHK2VqEWPUsNI48YUk2xUNEX+VsukOvstAm1e86RBrcoE
	W96U2hsV3+JHhBSWlTzMz9TodlWU2hiF2kkRHxhKKJuFcbPPWiCsTmQEvVnrTVRY
X-Gm-Gg: AZFdTZdpS+ibQx0+1mZvI2PJb7st5XTVG9T3w5suTmTSWTDCL6JkqXLonN1bypoz4gJ
	hysDOcSvwCgi0cUw06VLmYYVm3ga3lOe7/GddkCluAT7ZaAJKncXEJI24MldCMLkVtzCETRRrZw
	GrPVqVYlwLWBJC4nV3SjCFcimSHg67gnXIKrA3e/f0MXEiUwjhAuPAr0HkUDBkekIQ7+k3MlHnk
	hXk/z9o1nh9YP8zPSQMOieGUnetF2rVCglF9s6DzH4tt5ESDGmbFAWAJAydCgLL+f5tqRiVlmHV
	uPz0AWpEiAbtjgBXaeByWtW/gdlTNjSjbZg6VBO1DTESk+hCrkIhcS7z+kfA9y4uVl0bMjbnlxX
	p5c8FE5dv/8CVJEzq6um8KIM3I+jKlXJW3P4DFuqgRF6fVSeyqe0v+FJ4iHX1lku1ZBN3xp6Sbo
	3o4OwQqhJgAumiXFbKjwuUBzC1i1NJ4maY5L27wMnk7RpsztUB+mUyyTnju+zVfoOLTF4eIGj4g
	pgPgVhP4fbsE+uHu0iHV/0hIqifsEvwlJwpTFe0s2Kldb0uvq0NfzMw4mLQV36ak6EhA5SBa5H1
	t7KL2u6ljAY4iA/Tk9SHM7iQK0PUhGLWEhHFCsUFv9vJEdL/hzjbQWbpJST4WCN0MqnNohyiyMz
	zINox+vLoARXePQih+OwSKllUZnfDYmKfNXVTb+X8LvWEqSEMfqpvX1+FJrH2zy7T1DImYw==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bb88940f1bmr863747935e9.34.1796320509043;
        Thu, 03 Dec 2026 09:55:09 -0800 (PST)
Received: from PC-Marco.local ([151.59.145.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm486985f8f.53.2026.12.03.09.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:55:08 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
Date: Thu, 03 Dec 2026 18:54:59 +0100
Subject: [PATCH 1/3] media: i2c: ov8865: Fix the VTS high byte mask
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
Message-Id: <20261203-ov8865-fixes-v1-1-2bedf7e05579@gmail.com>
References: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
In-Reply-To: <20261203-ov8865-fixes-v1-0-2bedf7e05579@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796320506; l=2277;
 i=rylos78@gmail.com; s=20261027; h=from:subject:message-id;
 bh=rJOGV2OUNrNIQNWWBjcBZPCgBHsRjSEUOwtB5OMjzSY=;
 b=oc86Oapze1mpztbRLRAc1S4PMciUI7WSvvfFpZeHCANnIfoVMEVLtcDy+qWUCSSKoLDsf02fW
 4IeiA/bybU6CiIuJ6PsU8XIdIpajZj+4ALtnLhGoCGI+Su+eitY7ecW
X-Developer-Key: i=rylos78@gmail.com; a=ed25519;
 pk=nXCfiK5yExPZCMp+lfKif3gdXkfjkUK2qk7bDW+ixMo=

OV8865_VTS_H() keeps only bits 11:8 of the frame length, while the VBLANK
control allows frame lengths up to 0xffff lines. Any frame length above
4095 lines therefore wraps around: the sensor gets a much shorter frame
than the driver and userspace believe, and an exposure that can be far
longer than the frame. The frame then stretches to the exposure and the
image is black, or the frame ends up shorter than the active lines and
the stream stalls.

libcamera now sets VBLANK on the IPU3 pipeline and its AGC raises the
exposure up to the frame length, so this is hit in practice: on a
Surface Book 2, with the 800x600 mode, VBLANK 14760 (VTS 15360, 0x3c00)
reached the sensor as 0x0c00 (3072 lines) with an exposure of 15352
lines, and the rear camera went black at 3.75 fps. In the 1632x1224
mode, VBLANK 3769 (VTS 4993) reached it as 897 lines, shorter than the
1224 active lines, and the stream stalled with CSI-2 errors.

The VTS register is 15 bits wide (0x380e bits 6:0 and 0x380f). Keep
bits 14:8 in the high byte and limit the frame length to 0x7fff.

Fixes: 9293aafe3745 ("media: i2c: Add vblank control to ov8865")
Reported-by: irishchug <75328733+irishchug@users.noreply.github.com>
Closes: https://github.com/linux-surface/kernel/pull/181#issuecomment-7234331346
Tested-by: irishchug <75328733+irishchug@users.noreply.github.com>
Signed-off-by: Marco Ziliani <rylos78@gmail.com>
---
 drivers/media/i2c/ov8865.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov8865.c b/drivers/media/i2c/ov8865.c
index 5a59cca8e..855da1d04 100644
--- a/drivers/media/i2c/ov8865.c
+++ b/drivers/media/i2c/ov8865.c
@@ -180,10 +180,10 @@
 #define OV8865_HTS_L_REG			0x380d
 #define OV8865_HTS_L(v)				((v) & GENMASK(7, 0))
 #define OV8865_VTS_H_REG			0x380e
-#define OV8865_VTS_H(v)				(((v) & GENMASK(11, 8)) >> 8)
+#define OV8865_VTS_H(v)				(((v) & GENMASK(14, 8)) >> 8)
 #define OV8865_VTS_L_REG			0x380f
 #define OV8865_VTS_L(v)				((v) & GENMASK(7, 0))
-#define OV8865_TIMING_MAX_VTS			0xffff
+#define OV8865_TIMING_MAX_VTS			0x7fff
 #define OV8865_TIMING_MIN_VTS			0x04
 #define OV8865_OFFSET_X_H_REG			0x3810
 #define OV8865_OFFSET_X_H(v)			(((v) & GENMASK(15, 8)) >> 8)

-- 
2.56.1

