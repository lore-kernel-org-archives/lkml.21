Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569785;
	b=nJ0M4DMRWe2NLozIHFP0Nkeupw9Posm0D07jKExvcgiCe3BQHOHs7DTxZk3urio1Ma7T
	 FVPxDMrlyp72pWI8celFlKMKCzNijarpGYI47fvO0/Yh6L98ZcmPgjy7i3oipiYYmHyg4
	 1D58XKmL2UQUMJSbIcj/PzxiyrcMVr/GbyaBRmIjzo9vtPdzZJ9gD9IV38x3/B17AFns4
	 18NzFiKkv8pqQQjzuiiD7Zf008a4XoytcCzdL2GY84N3lMU5clE/Coy0EZq2Fst/6w70Z
	 V06ZazLkj2rXa2kFdjrfcPUahpx6KBQRCi7PZdCMseVN7woWKst4+LT1nvHcHv6XkxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
	b=00IynAh+SvidefnyLsZC7b4K3eoMX0RXNbOb+2ecga1SwmZuee8ucGoiq0iH5WbjRa2+
	 QKSYfG3JXC9QCfNeAocslSjo1+DQhJe+yAW6VPg03D5lXiHBTSLFAS1mzVWvhBiRIlnQE
	 40CcIA04bd+4cKRyNQ4T2wkoA5ZPgDKuoztkVOeCQuxesn0L3pFxjhDlsS/w+vjxdyBr9
	 V7kRuZV+1roM5Hmz84TOYxuSoOjYH0gKySusiBABi1nbe1nYo2D1ww+om+jp0C+/VpeBb
	 QNHWaKyjFPFtUYoBzF2bEXv7GzcWMarR7ejOZrsaMZ3TStO6Q/0IJVRn/Sggi6JctLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vso/CtVU";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4749A606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4749A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vso/CtVU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so10440655eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569784; x=1799174584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
        b=Vso/CtVUK0N21ZrcQIzCw9gayTo7F1Lf4/NVkPpSxJzCwRShzH97eertFPrGCT18QB
         4qxSOLh3qpyDQ/zeBSlulDFyoe8w02UjtiP1wQszAqr2jbzloR9zR70Z8aIwFsw2PdYe
         YscK1jkYWOolls7j8p1Uyl2vRrO6Cug1FPx1538v0sYFKPCleX+BbgdKdw/N3h+tZkPy
         ELmGEi1u0P7MDr30FDEAuYOxMXC7Gc5EPwGet1MPLR0A/CqfumF4mQdKaxNdC5XrWEFE
         xAA4l1FB5f8czIGPjtsbmDZ8XYJVwAuOmdWcGkPY5wEopLT/DnibN4F9DpLVH/GgTZe+
         Ea2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569784; x=1799174584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
        b=ZpPDhR5hGwGKQcS3T+aU5ND73EwF2WDnSjop/30zbFJbfBnTXu1IOj61YgmqO6iuHL
         mv4RYOS7XmD9GEPktFQqhWAQFIRjYM7j1nJWOgX3fMmiOlb878E45CwLpEr8g2jSkzI/
         cB7602LmqmKXCwssHYNXwhC98V1YrpamYToa9eHIYMTOIH0Szus/HpX+D0Nserey4E62
         9PMlzsOR/qbdFtTpOB0FoOy4IFAbUuXR4Zlt5ZJsMsQpd/pDftazxK1H3QrrizI1mjhs
         ow0iDuA4FEY+8zjux9maBO51vTJiAYkc/JVEtLOwyGqWLmELZfEhA+dQzlNTWTWWdEXV
         Ixeg==
X-Forwarded-Encrypted: i=1; AL+hErH5Y80++b3sTKOYeVWu1DmfqsrvRXnwJruJKRA9QNY1vnot4hb+3aoVbf4h7SEiWTf2h0yXYmp0Aiitk4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHelkr5hfxWnXqGZk0MaQIYsdUTHSHsg0jI8mqDZZoPyLtBsmKo
	jc2hL/1oxxvqbFKforb0SK9BCtq81WFLsbEACyVE5lDnRCSg2lKPNrU7
X-Gm-Gg: AZFdTZfN4/Os1Pu8ziN257f48u8SFF+laQxJzp4s9XV0MGhhy/K20+hdQx/8/dY7ilE
	oH/m/jh0NEYeisMFagr6CdEkmqY1BmwWmTatSVaSTH6vjMBqnW4ilr34k9PnGF0Xiz9ZGI6BBUO
	k30DMYNd2PFM68kGyNG1snL85vcMFDZWmBoCjeT4OcABYr/cU8n5G8SUFUQyFIwNvi/LbiKV6n4
	FBk5quMYf7ehLRPDQJYmHMqeIh3SHzxTh2+fg9/GPxwrIbmL7nhIqPtpT0M4LdZ7vyfetY9HgRF
	YgGsxWlqI+wgLqtf7dyP49jlf2pbPkE3JRuzfwNMJYQ6VlqXlHzr0wF1n9vbnBWLxYH9c6S3YnG
	02SvQ4LCqdN5IQzQb30JFdbPjWsNqMY87Zk5EcwpAy0GGXUXYolHLM2DWmJ2lZ3A7bXSDpyD1Kr
	AiWpe3hYxrXjMOwntgDU72zmSANlYQQD5Hi/Y0nGcaiQoib7jjUa87eOnUnFaM1JtbBxBXXZEuX
	CezBzoAC0yLwZflm7SXtdIf+XZcz7ASC6dobdiA70/wHsMNsvUuk/iuUcA/7t7ITctNqimKLp0U
	EAMeAHkjhQIfAI5gR64pwwTYWwKZGDRERW5pcs6x3uqNPLbTZkmOLtEiykTBXd16E6fqiymFlWa
	JeM5q3KenI2CZ
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr37570719eec.14.1798569784219;
        Tue, 29 Dec 2026 10:43:04 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:43:03 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 00:12:36 +0530
Message-ID: <20261229184237.3310076-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. If the resume fails
before that, unbinding the driver leaves the reference in place and the
drm_device is never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 09b0d1bf5ba..969cfb0a7e5 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
-- 
2.56.1

