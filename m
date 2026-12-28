Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463812;
	b=jlMIQLn2lzIfcNozgNzdr5bDpMTJE8aox9JED8NoYVr4CjNBteGjhjA6fm+goCi93c1/
	 b4by8n6bbXwjhtcMz7WiXHQTwFyVftR+is+Q6Cm1tSVmNAT5dzs60FG0Be4Ebi+JGFrbr
	 SEA7Gp6JkBbmYtsc7aNKTt5qmsL37MAhDgdNZE7ooaeEPgQmEc5WuZdvBCUlY76FALnxy
	 Zb7feNVnkYmDhL6O2GIR66MQ+NMNHgsd4/uWz8hDEvYoP2zLVpV118WCD/vKoB9DSY/YU
	 kYWi+KghEqWpsUqvvKyefQhFwUfARfaKEQBV5dD7V8YvQuCRM/vDeo63JoXUjU2jGKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
	b=WsMlBtPOJtXWsAeHohs4ebqD5pzZdpRz7qDD4uFhRCP+5kELhBaf7kWa00DC2tnQukxd
	 VXPd/2B4oMz1rcGy7PfpL5fTTpscmPQG6nc6JuHJ331dyAsKZLgjxMSBlT0UkBEvlrVfq
	 aKMDF05m6Y8rmKPfkb8x0ahrqP//EaC5a9FiX+3QE1+VWnXYFURRDB9XWBU84/D6WWG8U
	 sFOAbf/pxfVZt5/6LrQAFQjwSr/Iy/fDSB2iDUjVdIkDTVGCFX0e+Pcysaq5AKFBBc36y
	 O6CmrNkjpSvjfa6Dv+OMz0XTPhmw1pr9Us5olWTl5dq4ee53b1o8FAJkDAGO+90lcIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFVH1A4z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com [74.125.230.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C1C606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C1C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFVH1A4z
Received: by mail-lr2-f11.google.com with SMTP id 38308e7fff4ca-3c4c70879c0so26333081fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:16:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463810; cv=none;
        d=google.com; s=arc-20260327;
        b=hNqIB8U3QmjEiJoLcYR0NVR+9cveaC2wbqav7ouc7kyWSgzVqNkBK192owHXV2cpDD
         n+9KTFRJ2LzDfmouRAwDiUIZFNBtyVHSRLoMchsFyJU6oBYarNFUlPvz6Tr27W4KSazz
         T123qrewkAIy2fPlb/9heq/QUeE0534/jvoFH7jufrThmHjuglhApoTLL0tIbWM2pK5k
         Ufg3iKSx7q44VhtQQWhsipdQaxlT/OM4y10h11VIGinnjLOmESWYTnZZqeOW7+QRqSnb
         u79EOnT6wLXbHnQ3LMy7p2IrOPUdau9xI9Nu4+fCg+7t5X3vw1lZatvGZfhI4TCxFK+4
         AOnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
        fh=CvXaHknQHi5EuxXSgHDp2VKyVt7hkzwdqe3KJi2awYA=;
        b=o26/kYfCg768VwwPd4niRVuQXA0aQQURmDKw7n+dc5YJatM4Ww2Pi6Y0xNojGSE4ki
         1/i/z26eII/SUyBq8VFAV9SrykMGbJwchvSyCi9xu+zI6KzkQMz0vqc1l7kr7VihivYa
         in8ENRjnBQbcnFXjpEDoQl0aEu4v8xvTMlXARVFNjwpEe+FZWc9sOerDYm0PnUnp2ov9
         VQN6pLpbnkU60fC+eVlKi1GB46qE/r4b/+gc180Lb09KceLx31bAOZWbefx+Q4G+Rmk6
         OZjh2gShQdzTI+d4geQzaADw+JIBr1n/G0iY+BZevqshicUFQNnAIUZbxJQUMLjMwWTC
         PQ6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463810; x=1799068610; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
        b=uFVH1A4z4AgysdQu56P0svg5HItl2BgsfuXWAwd33nwSnLIkHC3NjgP7X9bt7xVgE7
         KMrhOKU7NEn5kj91/2iNZO1PYUv4iG/ixcDxqWHdPV8H+RaFFXDc3uS9Lygg8zDZzkmy
         22crPUICI2/lNvr8oJbIOA9s+iEFI2URwE0gRxAo/q245SWfBQR1JyX27eNlWFW8I3Vl
         84O1kzpMzQv70CDMoAnF9SBio+7V9638Neu9h+HrTccPIYkH5BwKdR1S7pRqKzYZh2J2
         jgkt2FpBBa2H0z4SwOYRhZfrMJYzI0ZdXJf/TGIzukIW7y7dvWDTnlVr2RYKemTRW7Hr
         DaGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463810; x=1799068610;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=45ZeRiwcjhG70JYaNn7zdHKTmi+L/IsxCaeimdudZjk=;
        b=TwZIqFJU1zdCLjFSEWFOMDjJwJAfhcQvXsV3OAX3+11rJHj9igWPlRhXUdxTt6POcY
         9mav989F9sIpQ1Y9AaaFPYKpPYJLGreUqXq5hfhAI6T2SF8Cypsgdpnn271CJ6sBS62e
         Zipx8ufdEhzCU9n1kCsrodqgg/h56CjAzjkOBa4hUSYuTy82q3yna4eOO1vHaBynmDD9
         DlOdX8jQFHYPjp0ZC8Ke5J3xF1p5h2K0VvQmgHVALUzRJM8MytaSKtjwwX0Oj+NyShtB
         5phDNKBQDVsImEO9Z0SxQm1poDMtbNDVhnWqH+avJ26b6BoH0Uua/GlUfwUy8XMKFngi
         qAWg==
X-Forwarded-Encrypted: i=1; AL+hErFnB6UqOaYqcjQbOhUMFzFnx1pX8dgP4YYv219jwt9M5wxLMhFGtGNUqNwjJtUIKU37bvqrkiFnxaRTBXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAj92ow7txuHGxJ6dgWZCogJ5eeRkwGjTdlNPwJ2w1TQoZ116w
	lfd+zNKH+XMSExtTSOT0oQ6IPzvB/839JUi444aT/GQDCJCC0NQ5rjLDkJr88WH8ap3FptEoZxq
	By8FfQGnW4DYm+Nku18GW5C1tQMfNwyk=
X-Gm-Gg: AZFdTZdwaklbIh2TxVg9wlnyCsHMGkDFRVxMkT3KTlzZqNqwmigmMhHHG4Qi/1CPmEo
	csM6GOoBD2Qr0b54ShIC1IIrupPtehKUFe7i5XDa0ygob5OKfgqiVVOMHmjJ1NEO+XdWkTo4ZZ8
	Ju+hkYUaujBuFWeyOl1dmv/Skf7EZW9V+rcnA5n71h4JHHhxRu0Pdiw9EmnMQ4MNUP7CpuYjeWx
	KtIlJBTeA3uNDHoWpoTKl7nxIgjyGv2rtf9w8khW61sq1CYdQKfE/CJKcdfOFteXVGkav+V4Rp5
	r/ed9L2TTrkDZjVoZWxyNjYUOVQxa8wDYpqo1GUXxQElw/l3EN89iDFa/W90GFjl8HxawjisYYD
	dSBymBV/msFZcYeGyBOUS/tRX3XGtTQPwAgYXGvsf7YpH4/1TcsTvpxS17CoIw2v9gDDZpopM6X
	VOGC6WXioT2xRj
X-Received: by 2002:a05:651c:1508:b0:3c5:2a2a:125b with SMTP id
 38308e7fff4ca-3c52a2a1bfcmr28890441fa.13.1798463810332; Mon, 28 Dec 2026
 05:16:50 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:16:47 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:16:47 -0800
X-Gm-Features: Aa3M54oZs3vumAQpoecCVDtZSLFnA3dTqtJXBOWU0LwSCrg6Ja-VFkK4LvzD3tY
Message-ID: <CAKoTxXMPe0trm=0esM5dgoZ+F1vG6+7tbeejX7zk7bQfbygTdw@mail.gmail.com>
Subject: [PATCH] drm/radeon: use TTM helper for dumb map offset
To: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

radeon_mode_dumb_mmap() duplicates drm_gem_ttm_dumb_map_offset() for the
dumb_map_offset callback.  Use the TTM helper and include
drm_gem_ttm_helper.h.

Keep radeon_mode_dumb_mmap() for the GEM mmap ioctl, where userptr
mappings are still rejected.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/radeon/radeon_drv.c
b/drivers/gpu/drm/radeon/radeon_drv.c
index ad5dc88fd9bb..bc310b225054 100644
--- a/drivers/gpu/drm/radeon/radeon_drv.c
+++ b/drivers/gpu/drm/radeon/radeon_drv.c
@@ -42,6 +42,7 @@
 #include <drm/drm_file.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_gem.h>
+#include <drm/drm_gem_ttm_helper.h>
 #include <drm/drm_ioctl.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_vblank.h>
@@ -1300,7 +1301,7 @@ static const struct drm_driver kms_driver = {
 	.ioctls = radeon_ioctls_kms,
 	.num_ioctls = ARRAY_SIZE(radeon_ioctls_kms),
 	.dumb_create = radeon_mode_dumb_create,
-	.dumb_map_offset = radeon_mode_dumb_mmap,
+	.dumb_map_offset = drm_gem_ttm_dumb_map_offset,
 	.fops = &radeon_driver_kms_fops,

 	.gem_prime_import_sg_table = radeon_gem_prime_import_sg_table,
-- 
2.98.0
