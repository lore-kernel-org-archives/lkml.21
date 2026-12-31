Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713579;
	b=LFE/RPV2CmGMPJS86i5MD9m4tuyPCqyuMtxdVHSIKGkbo1XrDQyVdNtoD6lRLkGUhj71
	 1fsR2ySMcxVLN24/ZrO65pUC04hxeYXVRQ0YWVnvcbPmHegIIXQJkb/GXs4qCfku9ZT2E
	 B9l0hFHUP667naunguJQjzZLnSOR1RWFcZXIrsHlgBwnlLOrNXdv3v3MOe2LtuOpaTgeR
	 waaZJ32o2qJZtrUrCrMmfm5t733rnB4/wtS+xUwPiSFheH55Q89Dj5CCqr9UF9kxo7npK
	 DRS/YWiLJnZfGvpwq9qvZGU6uW8rVST1ol70P+OOmLezALKJoq43WJSUduTohww6Hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=9xansLgoYCs4eNZGoAZvOzvGf40ipi/sIoaj4BuRf10=;
	b=m5zafCqvv8/xSwn/zPbkOMkGIPhhCNqK/vfKUmJWkklIDMQSsQJPYSWhavZA7A1WAu6R
	 YHKiKGHOjtQsZKBPUlQZsfN+SyQc7sOO6+lsdsqCD1C7hDzAuJpViIClzgT+tQCIwoTWn
	 8U3D5yxdK98YjLaJ3veeCarnHeOkpPveQB3qH30+qIpK4/NQiGMvMpzv9XOo4JxF+pwft
	 AG7QBiIbfxVHNQgUlKM2B9ZNltG5NCKxpmPK86+uHzcTTZVUdcI5XeuSFzH/uoGN6bFfq
	 HUUUDC9jVl1SBYx7iVtJRygdfSgpOXG9Z5UmxHFly38n6RKLMoOBei2jjeYECVHCj8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r8/OUjSW";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48C6606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r8/OUjSW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eff4679153so6815519f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713577; x=1799318377; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xansLgoYCs4eNZGoAZvOzvGf40ipi/sIoaj4BuRf10=;
        b=r8/OUjSWilpQuPXG9E28IPq/7+4yqrlfHHQqSGZpzSXrgQo6CgFyg1YRqp2g9Dd4iw
         fZR1/IV5EfrxhH0kr9efB0zv+2d8FG37vCDgJq4KvqzaCJGLizU5IGekpfBn3KUfQAxY
         nEdiw9gHpxgUVb37XAcYvR6i7Zc3JBHsBM5qUsifI8gm/8UnfBENnAPN7N6Q/IEF3C9t
         X4zkwlwN7eUrpmpbRKmYIgjCafI7Ok76kBpFX9Gbf3PB2pEDxsgvysQ8mH6BQOJkJiGr
         RcrjrGjDqrxPvBDIHvNV6AdROabjROyBlpxswku7uycK74ZCR1NUKEDXAi97Mk1nJROa
         6f0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713577; x=1799318377;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9xansLgoYCs4eNZGoAZvOzvGf40ipi/sIoaj4BuRf10=;
        b=VliJdKaZalUwjwoa/nEQDvwojp8yq49krpoJ6g/IYm1fl6wWNQhJytJdY9vs1tR7E5
         AZRUg7Fhtjq6F76lt2Zq0zStbOC5toTvC8T+JBoMNTcODVpGtOkG7+MdE46r9lLlatp9
         I5K1qN6TNu67klakDIX9XzhkKeaqRpfye/dDn1qALMEiyTXNszKnDGUVD+H4uaAMhsgn
         RNrNJF0X2hGPj09Z3sqIz6SMq7gSpQ+ZDRxIOPmgXdoB3qsu9RDQqUOjcui4iesiCGgw
         aXcbwozKxKqCWgUOShbIg/FNOTIDI+b5XzO+MvGD7REWvGyy5H3YRGNdlmJcH9vQoAds
         6NuQ==
X-Forwarded-Encrypted: i=1; AL+hErGjKB6QTsUsRjXyTp214oz3u3XMPeW1ZFllR1LyMjM2CJKWjmkUUttMmm2BBZe0DPXJYxuJlQctqrq/FxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhfA2AusjkBf6XOw1NTb0sr68V7e1zF03tPiaSFVSBYctQ2BzD
	4J3YJ8vEUyPt50lR/0g54ziR4dmdD1i7kCCgRQjqLvmzILoDNWsHUw6m
X-Gm-Gg: AZFdTZfjsIK6s6hWXmt+FV/kpzJ4CLwriYMqhLBrnRq4T+7z7GefSX/F0XMp+FnFBqC
	UTO5Q25+g6P6JMNX2EOqAC0tuw0rdNkauuEfvTC2um9uD7XiKo9F0AnzcroAUp6XuMMCpNKu3tS
	ufGv8O3CBMp42vHwmgCUZ0/hi+bs7T1ai2Jv9iUcJYC+eLEbW64Lx3Z/8V0uZu7BmUxbhdbv/ky
	9oo6e2qAlj4fPf/Vir/6N7YLz37tXeAly1etTtLrvMwCyXmCjx2BsRM+KJsMapBzq63jpuIBSdR
	j7FG33+s+2ZqmyCye43mnF8iKV7oolP1ZpPq0NZP4X5ZYYqpA6MqD/nWlsyn1GvKBPzeNC6248g
	Eydw0OidKYKsWoHbQ+P4iQIkT2EXVHfybRb/eh/rML6xrald8ICYgCnzb4R8xImfdun4o9NNvo5
	4OClM7kzLqyCOzDvhjbVtvWGVuazOUjpj0tWQYrXcn5t34LG7rfYusp33mjLErxl9VV5fNNA8Mo
	fT6ofrM8kxoqqkXtMSmacQpinGV5RjZunod5mGWK2aOL5VjNBAJb21UVdjVtXZmfUuBea68i29D
	L+aGIDMe4QIxrBK4gYpcb4Lw9KtUb+XG7BgDmWLbvZbB8VknCev4E/P5
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4f00e1d850fmr43989313f8f.55.1798713576615;
        Thu, 31 Dec 2026 02:39:36 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm40765745f8f.14.2026.12.31.02.39.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:39:36 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:39:21 +0100
Subject: [PATCH v2] drm/vc4: Fail async page flips on drm_crtc_vblank_get()
 failure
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
Message-Id: <20261231-vc4-async-vblank-failure-v2-1-59da3d314820@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNSw6CMBRFt0Le2GfaQgo4ch+GQX9AFYtpoZEQ9
 m5Bpw5P7uesEIy3JsAlW8GbaIMdXQJ2ykD1wnUGrU4MjDBOGeMYVYEiLE5hlINwD2yFHWZvkLA
 qL0tZVqzSkOYvb1r7Pq5vzZfDLO9GTfvf3uhtmEa/HO5I995Pk9P/mkiRopaEFFLwmuv62j1Td
 FbjE5pt2z55eyP00gAAAA==
X-Change-ID: 20261226-vc4-async-vblank-failure-028377b7828d
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

drm_mode_page_flip_ioctl() only checks that plane->state->fb is
non-NULL, not that crtc->state->active is true. Async flips in
vc4_page_flip() call vc4_async_page_flip_common() directly, so on a
DPMS-off CRTC where drm_crtc_vblank_off() has disabled vblank,
drm_crtc_vblank_get() returns -EINVAL.

Without failure handling, WARN_ON() fires and
vc4_async_page_flip_work() still executes an unmatched
drm_crtc_vblank_put(), corrupting the vblank refcount. Handle the
failure by releasing the references and aborting the flip.

Fixes: ee7c10e10b63 ("drm/vc4: Fix drm_vblank_put/get imbalance in page flip path.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
When WARN_ON(drm_crtc_vblank_get(crtc) != 0) was written, this call could
not fail. Later vc4 added new paths where it can fail, so the failure
must be handled according to the contract.
---
Changes in v2:
- Add the Fixes tag, as Sashiko suggested. The leak itself is already
  fixed in another patch, but just in case there are any paths I haven't
  thought of, let's add the tag anyway~
- Link to v1: https://patch.msgid.link/20261231-vc4-async-vblank-failure-v1-1-db004ba696d9@gmail.com
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 4b6d4a5f7bc9..de3782c46805 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -1005,7 +1005,15 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	if (flip_state->old_fb)
 		drm_framebuffer_get(flip_state->old_fb);
 
-	WARN_ON(drm_crtc_vblank_get(crtc) != 0);
+	ret = drm_crtc_vblank_get(crtc);
+	if (ret) {
+		drm_framebuffer_put(flip_state->fb);
+		if (flip_state->old_fb)
+			drm_framebuffer_put(flip_state->old_fb);
+		dma_fence_put(flip_state->fence);
+		kfree(flip_state);
+		return ret;
+	}
 
 	/* Immediately update the plane's legacy fb pointer, so that later
 	 * modeset prep sees the state that will be present when the semaphore

---
base-commit: 5fe591913550e288e3f19ef56d22f50481b397e8
change-id: 20261226-vc4-async-vblank-failure-028377b7828d

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

