Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573405;
	b=LymT+9n/ZrfBOw0DOdLF5x7esA907pzQk7JOfRS9cMftYyPKpXLGr5ZG9Jyi8PX5ow/D
	 uWOI8/FTEIfRjL9ra1lcGO8r4x2yCfoAly018hUqwYaN9MvFKjbqHNT4VtXfcCgBe8koJ
	 i3QE7oJNZcJB87eryIst3rtvnxQv4Yusro5h5MFZ3kvOnsSFw+0QXtx1Z9QUMVr6+ZanT
	 IE3ZFeUs/5YEGJ9tarElLnve0aDYegsMSKbfCx58w3E7VHjCtLD6jYB2kaFHC+8lJ7wu1
	 YbaAsXP1xC1GjsOC+BYeg/HZNvts2IcVI5dDULIBWIYYoNYzWpJoIOLpfVlb9vExrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
	b=meR/gL/P15iJoHXaK2LVS1ngkZdXbPduv0xoy+o7amGRN9xlatP0Q+WYZ1/IaiH7g7iS
	 c5Gej6Nuw0GI5IXhboceT/KeZ/thEc+eNr9zJN4QTsLiZXXHpDYZLKuTbr2iRqb/q4dMJ
	 LrEt9G7z6/g3ne417GGfIcyeCDxsJmpCp9ObxuUTO4RHEEQgJ0ofdhHWuyOhrMDkpvHdu
	 E4tDWoXGZqEHFhCHQz5d1vPIz15wRovvQP47jFnvHcIf2mChIKr9AIf5ZZv1fs1AVhGPQ
	 O43dPSncG1t7t8mgEZ3L3W6sA3YOwCPleP+7zpEIgmBAoOymXUCdfr1MvZ4zu7qYOag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3G0GmU3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E0C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E0C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S3G0GmU3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so1208411eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573404; x=1799178204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
        b=S3G0GmU3f7tA3R6C5xkW4f9ebb4ERQjX8xO3a5fvdkM4YCowDDPoYUYFvjFKmZLjnh
         fVuE+YMtBxog1nUuDCaDwvrdyX2/HIHBqfBXvB0LWKk3bQ7XwquNJPA4juRyhxML6MKu
         fyJtRj38ok9CGr53Nqcro734pbcDLjG9krX1+0GuTBs932NjIWsjvQxo76QlHkPxs1JU
         1sTiTnB6FcbnWQoNJK9+r8KePIMQCA5F6sYMbrSKbnzN84w7wxvZueEKUYqMZ2EOWIfM
         adDLxUL4w+Ju/ujYEIJz6pwcvLy2D11nzwVwcFleLhaph2WbtyKfeHmwsG4MT5MP6gzb
         pKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573404; x=1799178204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
        b=FJS94r9dHzIJChHtl28raB3su08qNHB0Kuh+R+cEEccbV778iPOomYTJeYKWc39UNw
         bz1Jslrlg1PId8i/zvwNXSd2Trcg7mi3HLxtMAjAAkWEEO4HtnRJTw2eBg3lgRAl7UAr
         /cXKW/JA/UxooljaxfoZvyR93/jt95gAS/Kh5D5fO9lUW+977mHG8NaYJp7WOZwcIJJZ
         lDh62BrjtY/j8sDjvUa2SkO0Hx10QML0MWnmdvJ+IkzKL5/ivLXDgh2WCIB9d/5FFzZV
         t5OosFNeRuN4dS9K4G06cxBy35Wf3gO2ssq7N/vT0b31fY68VVdiKQGL1ySk0fR++rxx
         cY5g==
X-Forwarded-Encrypted: i=1; AL+hErFyBIbmE4ZxdqirDQh4CoyED9RG076o0H+cyDR1Bm9KK4whY1sz54QfaYYHCILq1/3ltBiZVMjxYsMCgFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeeyNEdyYhZKfSS6Qxt7ZznkMZVX3RLrNmQnZN2ducssHmMim1
	D+AeC7p3dStw/8T7xKY32bWCjqcmDcCREKqWwSBYIgf7Y4M0djgtFPhN
X-Gm-Gg: AZFdTZcQUYuO+RWJKNKQrgFDHPRbxams5J1syYafj7Bjy3A0q9n4SwYabFgP8/nbBW3
	VQ/jnlQ+WylyYcTKd6Ch1ronHY3h8uH0Bf0v2BRdgir7I+xtiFlB7LnaYGo2vd3UWLK4HaetNUd
	pSXKf4zKB9/ai1lws1yxiUsEDKb5dZwD+c2WCNQSwmaiPgYNctnlOxKVNH7tDt66OfBEjO5CO7g
	bZKMmzr0rSQo2BAgRu6XBz3nNDh/U6nmNJszqORaVQb2GMpso1iF8TeBgRJekTLfsQ88+xSnzPJ
	kX+b+ja8jBJN9Z28Y/FWN6RWgMmp///WzKZG5haakPHPlsXsZ+W9gEsVMTTAEKPNIeHfovHH4Z+
	3IrqBJe5yvIwpT3OVpwb5lwGeRGQZQcGAuQ2h5Uh42mWcLmc4C+JAf8qYBO1XNTVbO0FaSLKQWV
	Y0Kr9u8FHPm6eudgagT1cHf0IAPIOpHoKSlCQuAvsKGqazza8MJasKqQDjwOCfaK3c/lwPM8x9B
	G1dCKur3K0iXIHpCLWWExyLkJb/0JIP7JeeH/vm5V9iICi8fEuJzaL0+D1GAPX+hOEVf1JYPoMP
	CD5euoGjscdlLMLG8te8m/7PvgUuFR82x2NuYJZ8IU4NqFI8XikgzambgyaKNLqVxL5LvWUR+9y
	2hOVEn8Qr9lBA
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id 5a478bee46e88-38b182e03c7mr32934476eec.19.1798573403751;
        Tue, 29 Dec 2026 11:43:23 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:23 -0800 (PST)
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
Subject: [PATCH v6 3/4] drm/atomic-helper: release the suspended state on shutdown
Date: Wed, 30 Dec 2026 01:12:58 +0530
Message-ID: <20261229194259.3341229-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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
it. The state holds a reference on the drm_device. A driver whose device
fails to resume does not get that far, so unbinding it leaves the
reference in place and the drm_device is never released. virtio-gpu does
this when it cannot set up its virtqueues again.

Drop the state in drm_atomic_helper_shutdown(), which drivers call when
they are unbound.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_atomic_helper.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d50..e0bffd56e79 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3694,6 +3694,15 @@ void drm_atomic_helper_shutdown(struct drm_device *dev)
 			ret);
 
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, ret);
+
+	/*
+	 * A device which is removed without having been resumed still has the
+	 * state saved by suspend, which holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 EXPORT_SYMBOL(drm_atomic_helper_shutdown);
 
-- 
2.56.1

