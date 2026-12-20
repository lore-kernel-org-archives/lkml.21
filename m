Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747684;
	b=1rNbnVb/OxM03s18Pc/Js++j4gqoYHR57H5vES6qKWhuXy5WUFoBx5CdApBPtoFk7ip3
	 BYWjY5TtXzLt2Xo7LOYnRo0J9lcXoLelcFqh5W4MJFmSjwUO8qiiMvJ/6E6yTy3tH0D2P
	 /le3/NuGE2lfr5KG66F5mTuv+HWUv+CcFQLFwoH8EX26Jw3zroIUu42nZKqbriCHEXq4j
	 KjLkGACxONAOz/gmafBG2qh115zihuppKk4DfGrCRNPTc5RbDFQqCsre1ggdy2lhYJ9Xs
	 /wWeDzV6xVMFdSW/dpRcDT3ebiFO6wnkPzeBqHOftnUhkw/nVHGjApSX0d5DVZv1dXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SkjfmPwnb+8xVFZjjSPvgAEKLP4x1TZMi47kwAmV4gY=;
	b=DYy2RasExNfcYPj1oxkUXZfjZ59DMNFW3n1sVIiFqD6raHybNcLW85HQwg+/g1/hpokP
	 nSm4Mm+er7zlkR6dYXa6zbPt0ignCGsr8bxH3dDkdqr+OD2EWRfJnINkgFxRwWk+MyhzV
	 kRCd+Te0FtXPyN+okhZ+554y5lcW/PrtD8hOBzj3c+i/gy+uN+EFtxE9zSTsUpvigw6wH
	 uOxfZxLt4lUekdIROHdaTGluNX8/so9GDOyQ+YHyxLtm93AKTkeM0VSs7q+/mme6I220Y
	 ndwZeIfJM+cl8bu7vNhSYDPUzq6eNUFlZyIle0qLjckKlrHr7R2/DxHyDb0gy9UvgOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0pD36/an";
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE007606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE007606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0pD36/an
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7f44f6e3aso18454517b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797747683; x=1798352483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SkjfmPwnb+8xVFZjjSPvgAEKLP4x1TZMi47kwAmV4gY=;
        b=0pD36/anxz7lZ55cD2Tcd9TQZf1EMlhqI8u+fJxpPAZaztfT2ILrsqL83dmMkY8pO5
         7wFu9d2RlYNkdhs7AHeYDXh9iMRo7xh5ZZ3L4v7WoYfxx366JHt919ZJFhc0ghXYpBT6
         NbOuAZPn6EmEb8FjE61fnzx/Zh+ziVrx+b+VGoz85t51UOBbSAEY+X1LR3GFkKhEITOl
         AV5kaYMO9o3xnRV0YGACdb9HQ6FnLa9alj4rbluSJJw9RLCML3SOv1c7ivGvJdOLuFSt
         815h9ZbqyTySq158bm9dmoxJ/ASan1h7vih0d0V5M5jMsgNE1VP2dymYA8SMFdelHcxk
         Zsdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797747683; x=1798352483;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SkjfmPwnb+8xVFZjjSPvgAEKLP4x1TZMi47kwAmV4gY=;
        b=f7a0sB1MwDZ4+ur5pRAuVeRtOl3C4M3zuPnRdtDLqInURJktZo/ExItitjSHxFVatX
         OZjnqM3UUv0Y8c+0TndiKM/CH1DjE2hLoVor14gLEq4YA3109pANjIMUvULRVKFDHXG6
         NPDOUEGA+ioPz8jFdiVMWm4IP8P7GMm5o8Q7geUFjH1sf8sgI7+BLOKUeJ8fbQVe8Tgv
         qSAaITcum3rLF7Ang72xPAa5UB5B6CmkCrbgaQnDpibCm3q7mOep8gP1PfVVEAOJfbJe
         jiLEgPe7MOs0BOG300TPBOlWwtjvTZRpzlKxcvrAwyR5whyWnAoATOcuR/2bXQUA9Cdt
         QCDg==
X-Forwarded-Encrypted: i=1; AL+hErGUz06A1dx7rYXk53gJK4A6laxwkZajUqRf3qC6QrQqEkV3nn9h5E/IlMeu/pi1TykVzAHiQIWnDTHPdow=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxA1/Q6SGB82/+M/cjl7DXA4DKHKVYuDp38dZmjxqlLVzrqdJC
	aXK4rVYNCGncXqiWRgMt+bKNDZlUdbBDz4g4Bbsj87q5iwvZzUXGaq33
X-Gm-Gg: AZFdTZe+5DlyK8P7YjVNSvYEUZ4aNBb19vgBXGWLVPk13LSdyBHsb/BQouZ4cmQkyLc
	sQUnNx6VDmyxmn5rAdWIw4mkeD3omg+FPTaIdS3OnqWyrZxaM03bvYWEVf64uBRJcL/xNfeN1oN
	oJo+qdHbFKhwqSETch97rsCAOXAPvW3eae9gOFG02FOGz4y+Z6WSHwueD8yjIDaDm95Rlu5YZm4
	N6D1UBpbJbmxIi3df5Sk1poGgAiszvZbnfTMHjAW2+PuRHIdDrsPewrvJg94+agEX4Gt8hhe2WX
	EIdM6Djc6jkc+f7Hq3IoRlt4undRqNtcLOQqHX+r8SaekyfDrkjD86y8apQQszavYQoys56uQXa
	PMZXn6rN0NwJaD0daD+KQJ+NXA0YFdrihZ4LeoKbTuZXg3QhipgWfn4mPjriwu3I1TXWZO8gyeJ
	LtRtarL0Km/z99AJUY4Ojc6twbhFXD478w+LvjB4eXCfw7Ozp5RVlRJADqjsXR7SWWDBlgvKAUb
	r0WEKNWNkvox+srtOlfFTU9t6jt8TT0a4mM19O30KSjhWDJNG6lW/7PdAHsz8vMvmiR40xnRkK+
	UTL/WDyt89R48QvmI28W2VeaeOtN0cwSlV3RRjiE/tK7Y8ELy1HU+lejzqXVJwlo5GkAiQZQ8WP
	iyGbrgHqdn9xcIrOj+BlWrsAuyyxunBVyjwPPFS6ZSRsav3BDbw7iJSFBVuLiWbFyouhHk31G97
	3t46bd+gIG9f8/4wksrcVtUM0qILhZu21h/0yhAFEJETOxMzABYNP2aQAJOTMCvP97x+eizPd+G
	3NwRykCf/0Y5u7TYbw=
X-Received: by 2002:a05:690c:fc1:b0:8b5:cc63:8114 with SMTP id 00721157ae682-8b8e4dcf90cmr11575197b3.32.1797747682750;
        Sat, 19 Dec 2026 22:21:22 -0800 (PST)
Received: from localhost.localdomain (104-12-105-135.lightspeed.miamfl.sbcglobal.net. [104.12.105.135])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm17617457b3.4.2026.12.19.22.21.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 22:21:22 -0800 (PST)
From: Jason Perlow <jperlow@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/panthor: Unregister the devfreq cooling device
Date: Sun, 20 Dec 2026 01:21:21 -0500
Message-ID: <20261220062121.67302-1-jperlow@gmail.com>
X-Mailer: git-send-email 2.50.1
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

panthor_devfreq_init() registers a devfreq cooling device but nothing
ever unregisters it. The devfreq device it points at is device-managed,
so after an unbind, or a probe failure after devfreq init, the thermal
core keeps a cooling device whose devfreq has been freed.

Unregister the cooling device through a device-managed action. It is
added after the devfreq device, so it runs before the devfreq device
is removed.

Fixes: fac9b22df4b1 ("drm/panthor: Add the devfreq logical block")
Signed-off-by: Jason Perlow <jperlow@gmail.com>
---
Build-tested only (arm64, W=1). Found by code reading: panfrost
unregisters its cooling device in panfrost_devfreq_fini(), panthor
never does.

 drivers/gpu/drm/panthor/panthor_devfreq.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_devfreq.c b/drivers/gpu/drm/panthor/panthor_devfreq.c
index 8b215e24b02c..eb88f71d07aa 100644
--- a/drivers/gpu/drm/panthor/panthor_devfreq.c
+++ b/drivers/gpu/drm/panthor/panthor_devfreq.c
@@ -131,6 +131,11 @@ static struct devfreq_dev_profile panthor_devfreq_profile = {
 	.get_cur_freq = panthor_devfreq_get_cur_freq,
 };
 
+static void panthor_devfreq_unregister_cooling(void *data)
+{
+	devfreq_cooling_unregister(data);
+}
+
 int panthor_devfreq_init(struct panthor_device *ptdev)
 {
 	/* There's actually 2 regulators (mali and sram), but the OPP core only
@@ -261,10 +266,18 @@ int panthor_devfreq_init(struct panthor_device *ptdev)
 	}
 
 	cooling = devfreq_cooling_em_register(pdevfreq->devfreq, NULL);
-	if (IS_ERR(cooling))
+	if (IS_ERR(cooling)) {
 		DRM_DEV_INFO(dev, "Failed to register cooling device\n");
+		return 0;
+	}
 
-	return 0;
+	/*
+	 * The devfreq device is device-managed: unregister the cooling device
+	 * with it, so a later probe failure or unbind does not leave the
+	 * thermal core holding a cooling device that points at a freed devfreq.
+	 */
+	return devm_add_action_or_reset(dev, panthor_devfreq_unregister_cooling,
+					cooling);
 }
 
 void panthor_devfreq_resume(struct panthor_device *ptdev)
-- 
2.53.0

