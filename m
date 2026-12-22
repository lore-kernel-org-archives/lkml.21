Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916734;
	b=4lHNkg6XG+fo254NHI5LCcBBAuM4y77AGuj/1ZQ8tUL5jSKpQzW+eMY6tkaDRnNj/s32
	 bu5TiIIC2lrJbSFoHQ5N8GIFSxLx08KQ31rGiUZVyecksXBnr1KENU7i1HJSiNhofYKwi
	 WAysqkOmdlPBiu8hi8vGw+j6YrS12XUx8uAtp4hSr+9DT02Fc1ZlPIe6Q4h4fexPKUaaS
	 GtmdrW4cxpHCM9d7K6lifklf0VeNCKvhlHOU5cIzAlON0yvSy9WBSgRAqbqXFXfSgz1yO
	 fy2DfR4WjPIm0RHhYDHC0rjGTW/F+feuSzCUjqjePUqMo0Q5/cY6SNyD3+THyBFqw8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F/5I5STObX5NwLb9Gwhk4+QoCOAPgkaCR/as3AeJ/7Y=;
	b=jp34QQRtV+EiKu9EZAdJC+ybbP0usDctXtZq1F19rUEiP6KUoyTGo1yJkiFFGjlVCKPe
	 zKzyRL1OikiPplyG43+qSVzqxUbm2b0W+29ubFCCYgLcQ/cN199NiQV7P9ql+L4EvDsBZ
	 KNQT5dt2yXxxzKFOwx5QWHzI9R4SRbOYDocjB8lYHVeUffSPYIxGByr+n7ydT1F5GfRuk
	 q8Elkquu0Uvu6ewbw3ZIKjkYm9VMHZRjjnTg6FHsCVyUJldaKk/FcrdWDnWcCCBy5ODQp
	 U3y57Y7Iq3854c58sTH12J1upJqtVkAvooTZp3/BphJUiiiKDz4608NJHrkpUhOlRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb2X5Mi5;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42882606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42882606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mb2X5Mi5
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb9fa383c0so27786a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916733; x=1798521533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/5I5STObX5NwLb9Gwhk4+QoCOAPgkaCR/as3AeJ/7Y=;
        b=Mb2X5Mi5VC+XjTW7ZiDrMOOyRQ5VDz5vp1aEpVl2dEjArdND7JMHwYGKvopp/1hn6I
         g+NwDrUHfAWfM3jfd6MoVOgZfvbTFNzOOemjXBzTLgQ2ORWoPpyPK/BZEjL1dnpEm3j2
         CR8nQZwy3jWg5Ho1z3eDY6SY+NDCDwyPnihwy8dA0KHRui+U6Ziq9VyxRTAeZeHve9fv
         sCiJ2esA3EVKDsYEgQZyFdUpOjNq2nNXIS+G305yWT3GEVW/wkS1MOxp96CSIYN2CaQb
         cVeHGbLaOqhYgiWQKtiSWNRMleIIddLG5IcT7plDfPMePDwQKeFjARCwl8q+DiAe5Wnh
         CjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916733; x=1798521533;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/5I5STObX5NwLb9Gwhk4+QoCOAPgkaCR/as3AeJ/7Y=;
        b=hWtQtSqOntALB1PwT43bj55omwwDVM61g17mrjvIxEq6cD4w/c5a2SQLumAJ+y3x4R
         qme+/bHJGEkFlRh0AQeS/sSFOXCWvpuFP/qCJIou3T6wJ/9z9CNqMv71k3Ad8jp0cdLc
         jQv1+n7mqYbbKeaPxOP0JWi67b9kUMFF+wVyT6atjwFqye0lYRmJtTE3eLNwYq/N3u9w
         /8YxOOmAAM6el+q24eSntV9JHxiZ9mFTq3r6dMu6vaNV1K2OJHp73Pke1JGUqKL2avZl
         9ZPB2Ha0wIqSzFUBMrEI9qDTr/MXM9uyiiRgIdBupuoQS5j41CAl8108rhKgxxKxDdxW
         kZSA==
X-Forwarded-Encrypted: i=1; AL+hErEV6+ohnLfW70DyqKA27olNQ3uum1I6dItrj1mMOqCj3I5j07Al04LK0bKwbElIzUW8Y/P/ZGVUkTi7/8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPjth4SAhueVU+kYe/Q/4AGN55UWPefuPN8GupfOX2oVTZ5c2Y
	HB/B5m9I9ASzrrVLSP8Xs5RpKWhki2K1YS83iDIGtks81/nCRBhmGMdn
X-Gm-Gg: AZFdTZdxM+8GDH49SbTzm7BS572uES5tyrTRdL+m5tpnrp5ZYffuvVRS27nupBsUMNQ
	w4IvVbaRWZ56HInJnih3a9CGWtKjiyTG+/MENN/Ffw9IlXxZ0Gwa5Zl4CHic8v56twjCNmuBuxS
	XfU1m503RUEorQH6tYP6FNLijL79wpaoXVmvKlgRuNqN0ioNT/RV+qL8RBET6V8Wt+cc+iVTt0N
	VNGEy98rsN9YRVjte9UqcS8gpzOsnWUB9s7sGunsHe4a1ExKECF5/AICpaJys20ZaSKzy5PJYfM
	gh8+cP7eqbpvBqlP6mr8XUvISK5Avs2BICsVJ8x9RhQ+9AvLVf/HEGr4Oq7E3ZuL3zY8a8g2GlC
	uqHO95xIw7wBW5h7iUZ2xACeYkhi7HcLr9GHE0//+3/Z4fyeLSgmueHux8iLZykiXhEkk8T/ft3
	e3FF7RnupYkMzhro7umq8u0Hoh4RpyiusV3krBztf4o9ZOZrsTsNAzCSs027XTyMUqIHJLgLKBB
	VXu7JsD6ZScBzt7kAR6xJUHl1TiCIQh7Ykgv29Kn0vi5Mf/nC8P1gtYd1CQ6OpWVUVKDuyAcQYA
	dvMOdSBJhd+wxYUvBHAX8igB3V/xvCjjt+z2SGtmH5JAytbWgvTxgv/RPzs6gJ4u2DY=
X-Received: by 2002:a17:902:e5c4:b0:2f7:6c4b:e07e with SMTP id d9443c01a7336-2f771d4e23amr12187175ad.1.1797916733500;
        Mon, 21 Dec 2026 21:18:53 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm7101311b3a.0.2026.12.21.21.18.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:18:41 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] accel/habanalabs: fix offset + size overflow in validate_export_params()
Date: Tue, 22 Dec 2026 13:18:20 +0800
Message-ID: <20261222051820.2519693-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

validate_export_params() checks (offset + size) >
phys_pg_pack->total_size without checking for 64-bit unsigned addition
overflow (unlike validate_export_params_no_mmu() right above it).

A page-aligned offset and size whose sum wraps modulo 2^64 (for example
offset = 0xfffffffffffff000 and size = 0x2000) pass validation and reach
alloc_sgt_from_device_pages(). There, the start_page loop runs until
start_page == npages, causing page_size - offset to underflow, an 8-byte
out-of-bounds read of pages[npages] at device_address = pages[curr_page]
+ offset, and a zero-length dma_map_resource() call with a corrupted BAR
address before failing with -ENOMEM.

Use check_add_overflow(offset, size, &end) before comparing against
phys_pg_pack->total_size.

Fixes: d70885800c4b ("habanalabs: modify export dmabuf API")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested drivers/accel/habanalabs/common/memory.o (x86_64 gcc, W=1);
not tested on Habana hardware.

 drivers/accel/habanalabs/common/memory.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/habanalabs/common/memory.c b/drivers/accel/habanalabs/common/memory.c
index 361cff577..4be2e9b4b 100644
--- a/drivers/accel/habanalabs/common/memory.c
+++ b/drivers/accel/habanalabs/common/memory.c
@@ -9,6 +9,7 @@
 #include "habanalabs.h"
 #include "../include/hw_ip/mmu/mmu_general.h"
 
+#include <linux/overflow.h>
 #include <linux/uaccess.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
@@ -1957,14 +1958,15 @@ static int validate_export_params(struct hl_device *hdev, u64 device_addr, u64 s
 					struct hl_vm_phys_pg_pack *phys_pg_pack)
 {
 	struct asic_fixed_properties *prop = &hdev->asic_prop;
-	u64 bar_address;
+	u64 bar_address, end;
 	int i, rc;
 
 	rc = validate_export_params_common(hdev, device_addr, size, offset);
 	if (rc)
 		return rc;
 
-	if ((offset + size) > phys_pg_pack->total_size) {
+	if (check_add_overflow(offset, size, &end) ||
+	    end > phys_pg_pack->total_size) {
 		dev_dbg(hdev->dev, "offset %#llx and size %#llx exceed total map size %#llx\n",
 			offset, size, phys_pg_pack->total_size);
 		return -EINVAL;

base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
