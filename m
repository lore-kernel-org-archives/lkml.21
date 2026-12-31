Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713724;
	b=1jX/lvDbFSZll6pqqUJxy4KMLFK5lk757RMuL7DbhvkpvF2GQmXFytPxhQ10JPxSIwkC
	 px0Frc887Zq2YqCloL8Mwk5kbpJRy3F+ZMPqDvHEZZEf/uq61jOcOW/A2ZgUsyW8efmlg
	 E/Hb+AFmZYVnvgWHml5QHMVMUi37FMCsRi6fLga23bye/qO+lEVZ23rHGNMbmt/WXL/pp
	 Acwi7PSDLjqBp018EqyL6T9NYjAJncODrJHIJwPmQazti0cDA+HvNJ2CJayYUEixCM6QU
	 Du/9sKatoeiAjDM2o7jdtMcw9rbCtHTncJO90gPACobyuejXm8sY5VTw4pA+jhCPFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wDIBkY18agAv4Pks3xCMALRLn8/dUIqedRTmRG8Oi7I=;
	b=xl3gf/Wx49SZPElb8kmu44Ao27rnmfY6o+NDyybYgIwFApxoW37cCemqx7rPJhf6Bdog
	 3611crOra28Qlnw4/54KR+cg53sah/kIaZJPYfOS49/c5KY0IG7QQzB/YXKyBZAlqbIHq
	 nnwea3PhinrZHttiLTpJCxZ2cQPYAdLXyO7qs54KRQ5pb9atXIbtHfSx+UCfivqk/xEhE
	 +rooWas7NKUnwUq17E9GrqKBPRR62CiQTiqp10JgwbNlGVsZQeqTa/DhHvsuafaiLAzXA
	 k8g1v4Tz8U96vSHnEH6nsvsGLUM8huw8iT5f5cbbURqFaBmLo45etuHGYS7YJXdafNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGb+tzR4;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35C9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGb+tzR4
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so71831155e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713722; x=1799318522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wDIBkY18agAv4Pks3xCMALRLn8/dUIqedRTmRG8Oi7I=;
        b=aGb+tzR4M7bPU/aKYnozLFBeMzclX20zdD6s2/85jKk3cJSnXkzRaG1YgCNcOWpQdP
         4MMu3H+ulEZ2IVgwvhmCwMVDSHD4rhb0sSGMqMa3aMOv8HKR3jY+OeVGUqnNJdiH+8se
         GIBweJOdBIfqMfDQQdZd5+ktnhE5MBCccgu3KxV0LwZvlNAS0PlOFjXvt6vyA+r/TX+L
         RW9K5YPWMaNdPu/vP/6BAmZY87gqZQy+3S5ZgnIigwpJgY4lS5KcyRcGtTKiZN1V1NwE
         /jaFBQMS6PhWY+kz0IL5EY913fmzaqdJD6PfgxY8HbtAjcx/fCxpOX0wsJr0KKV6moze
         aSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713722; x=1799318522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wDIBkY18agAv4Pks3xCMALRLn8/dUIqedRTmRG8Oi7I=;
        b=tGpntUIwG6OQdfALtJbkltxQLXdRXQdmBTwEZ5gdxKLbCnl8AYUrJXAqVBHuZnCNUx
         NSSBPPRwvoBRbKfTO+murlDiWj2jl0kAohyzZp/fu8ggN16yfpaLii373bIuKSaDGWrB
         b1JHOKGqBBOsY4Zjwpd9OQyqWPelMHIIwrwxcgBOgmBkIlSsy1ZJL5mPC9RR7NwjFwHx
         tgMsguV446v0ZoWjj2evvGgDRJwf8D8op7HvPEoFM8Uzg/6dLHs0p5lzwWjepV4dZGj3
         hYX4I1X7dHOayEiIit88++aGdSN1kwI1yMb0Xtgwm3bKI/+eXIEttcyNnhkAudXqOCue
         9Twg==
X-Forwarded-Encrypted: i=1; AL+hErGJ3R9JmNOEKzC9DsOlMoq7o1Ik50yvm8so83axuK6LfPNcyxPg42II1TbkiNne0wZjKyS0Dz4VM5oaxNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEahMi78lGToJQ2evCd/XjeicmEefDiPDcaT+/02cqEJBikO9cs
	Ro3Hm39NqeMWLNJgtujqRt9J89ozRzSuo59MyZXYQnP/PpqvnKv3P6GA
X-Gm-Gg: AZFdTZfWn/Ou2T5tbz+PT43L5wTxJAYgFxJgvTYqZ6DZq8GqCw45Ja7y/TXJVUKF6FA
	dzrBKYZV74y4Zp40ocTvQVwsYStLURBkJZ9sksdEyzYqU6LAiaTMLyDIilutdmyHxJSx9LS26fr
	L8BqhEIuelldRH5Z17SxAssHAj1uYGgzzHE7jgM+uAW4/HKls3ClivCkMm8gAuE553fC58V5rPh
	ACRv7gufoNpDwxWEAYl6OgfGgeGWs1D3otuElM5GyVSsZoJDdv1VrUPuHcMvmRKNFTE7CHq7iY1
	0JZ4np9Q+Y4/s5eVLVJNyTtC7200ejx3Zkw5HM7J+sJBH4nLRUsy+8C0OAIlKu1z1O9E2/yFjy2
	H5IOAgFIVK0FgtvVugW639iKMkNP6bXFS9xQ7qgdpmUi5OPl6XCsnGcm24TmC9fw+ksCfzBt7cK
	dHBZLSYt/aeZjw5ybdQOdPVTqABa3Z/7kweGyirY7nDlcfljYqEgdsXgYXra9IwmvQGBN6ksFur
	90y16wZp3W0Com4pZJ/3tbzeX0THXuecLApUfd0wmnU/KZx5csDwKegTDycT5ukwogDuBV7Q3u9
	J/zfro6u+p9CdRtAvBvbT30Zj3xPKl8XP8JWDI0nNpUBz3Hw7bnIUxi/zUBkdNQsIGfmqlLdJqy
	rnA==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bdcf8c5864mr441646805e9.33.1798713722079;
        Thu, 31 Dec 2026 02:42:02 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:42:01 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:09 +0100
Subject: [PATCH v2 5/5] drm/vc4: Reject async page flips on inactive CRTCs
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
Message-Id: <20261231-vc4-async-flip-fixes-v2-5-a1f55b96d443@gmail.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
In-Reply-To: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

The legacy async page flip path does not go through
drm_atomic_helper_page_flip(), so it misses page_flip_common()'s active
CRTC check. On a DPMS-off CRTC, vblank is disabled, so
drm_crtc_vblank_get() fails, yet the completion path still calls an
unmatched drm_crtc_vblank_put().

Return -EINVAL when the CRTC is not active.

Fixes: ee7c10e10b63 ("drm/vc4: Fix drm_vblank_put/get imbalance in page flip path.")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 8dafa81d6985..1515652a810b 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -1108,6 +1108,10 @@ int vc4_page_flip(struct drm_crtc *crtc,
 		struct drm_device *dev = crtc->dev;
 		struct vc4_dev *vc4 = to_vc4_dev(dev);
 
+		/* The async path bypasses page_flip_common()'s active check. */
+		if (!crtc->state->active)
+			return -EINVAL;
+
 		/* The async path only updates the HVS pointer word. */
 		if (!vc4_plane_async_fb_compatible(crtc->primary, fb))
 			return -EINVAL;

-- 
2.56.1

