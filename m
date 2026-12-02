Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238944;
	b=Fk6KwOWtczvg+xNikDXxJtDb0DZsFIQmc7/KQXWzXf/fnKdHjA7GcHpIieE05z7f5+1f
	 D5q1S2WnPlSFrf255GY8plG3pAx89b2c80JQcv4yIAQi2GBlkxH1ZzBd1LkIn1EOxNm90
	 1CUs+UJOu4rhwz4DvVlxz8HsjQN4iTlqjSqBxUeYHHKGzdv1ooyEre3sP5kbd5yWFDjK2
	 vy3+NGxcJZucd95lJrzqcyTun9tZq3ER2ER+cJb0zgdry1rLFtoN98RGa6sypkO0/e/Xo
	 /uSl74pFhU1Cn9/rcjArssayXCU0n55iVOn7oWE3Ox5dHM5LRC2kM2Iw8mZ5PvHOxbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
	b=rojDy/GA9VEeVGwRg3h3mI0IcuOVMsvFsD+/gafWr7MY6nmya/vvmQtLFUvWHii+K1LK
	 f4a+OuOccryX17LEJaPK57wj6HUBvpv8OvAJosbA0TpSdQ9c9a22d9ERzXbxEpWPvBKhR
	 rZ8i7UFlcvpDuvX3YP9QBCPEeU0i481m62GauOJLan9zLvWddZOE+YBpfgcW5eJD5gejc
	 MF6KlGxapYXHsvbrDdBfHBh8ji5fFU5RU/ZcRSfK22/fP8VGimzDxXiqWcAhjry7HdmLp
	 Of7Ju8lOQwCN6Tf0cnVbcufjlGrFdE+tlglnz5KKCdp63WeVuzjFT3ID9cPIQ38FJtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6V4xpkZ;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8078C606A689
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8078C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6V4xpkZ
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so8678314eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238943; x=1796843743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
        b=R6V4xpkZ4fwBAKb2XJWv23prTdrF+RxWfw5dBnOp+k3anJWl89HahISO0I6ymALOSb
         +EYamcXmKP3AjfCwrGlRbs9IO9iGBBwUBvxLuQnpGbGu3cnryVaHO4q2vwzXTZrrDae/
         xJ4MUqElHGBiqyKe+PsbMxYzOP1yCettw1y5zhrYCUijpW5CZgXgfwCyEXPV8R+v3DNd
         JfX4B6VLBkZG3Sd3Rl2G0LfjRx+cN2/MClhsZA5oLQEPar+woj4+c42g9gJH2mZrDkv4
         uny8UK9OupvfvTAov6CEUYP9Jsq3yVtcUej+lyWjEphp2E/RmN9jnwFIHtuxNCYoS0iI
         BzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238943; x=1796843743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
        b=ACiHfOHEmzFdqElWz7CYb5F0iiijw3M4S7qJYFTCB9tMO5syFgdkKeM6wjfGHTReGB
         gTpHQRE59TRWXKAXgmTTBrgs3izQB6xEj+kpfEqBboWbgvr2Xqp6wPylRUjOq94aVqvM
         UeJnGe3yY4tJpo5SruaVPHqsNEdKGYam5cFDP3gLzu2X/4E5Mw7hNyG+g8cbdyb34P4I
         pSdcVoJZkMOxAwAdTLigzXtk22ZE+7nqJd1FmpIhv3C4cWiGTqubmCPYMzwEtQd0yXS+
         G/nRUtJcT6cbzGOZSbYsgFjCHp0iSyYCIL7nCM1zSrtcXfOi99GSWkq/nA5sayUWRub/
         Fkzg==
X-Forwarded-Encrypted: i=1; AL+hErHjwbk5tRDJ/e4jcwIZIReLs1saWfpu/UfYfYw2LFpdt26Zz7G9yJgynmFgO7fbhb/W6VeAwBxgNfOvAkg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8ZfTd0Tolr1ImGDXt7tXxuhwwDeQYgkZMuZDaKEEcbqFEZRPg
	QMbpKbdiB8cjxunu3wbyGTJQumqA9nHMg8fmCIE30K5nRUgJdsk/VkA=
X-Gm-Gg: AZFdTZdGg3HTuDmAJEnVPVwIHgF4CqtXdNib9IYz92jC2yaLB6JHVam3YwB747tk9GL
	QS7O28beXGg2reK+oDWRyyAL3EcyccNTSdE6PeA09d0EPaJNSzZtyJ9YgqSCh1s7HyMcHTIFmC2
	Rp/dY8S43+n7MJPbcq99+B7YJPor49qYLzwzogv4bEybh8plbadX0pCErysApbTSOzk1QZLuXev
	qtAe7l3JTYlc+PDRGnBH1MNFeks7hzllYR4WTYoVTvzGtsHhhBJO+XZ7QX8ATn0xI5Ek9BYu3Mt
	PfWobbzl/SC8ujL0S2TfiFLJEhu9zLfqRxHpbTjHJhrjWN73MNcJJRdOFCEq2PowFkQMl5ekJ/l
	6EhpccgLkcnHUKoLRB/l3nvKOMJ3gzmvpg0FE+QwGbYjmbtCTVJDt8WwdK+nytyk/uJleL5qp5u
	bWZ0kVbXEJlGGqq9mk7GgwIbbj3CiQoXC+jBhs113yhHWIHfRU7WQ+WZHlK/D563Z+Dx9v+h4FJ
	zmK2wK3V07iSnKtsZAwSTYzcL7dFqRSbw3gXShLUO+0Myobdq8S2NYA14f8TcKF2iNIjY6C9fF8
	5Kd9bjZEKiTMS6KjgygVqc006kJLUiWTEeMrwGWjWHXFNrpoxV6yUdRjKWR+ciEH/Pot
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr39569718eec.33.1796238942422;
        Wed, 02 Dec 2026 11:15:42 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm43986270eec.12.2026.12.02.11.15.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:15:42 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sam Ravnborg <sam@ravnborg.org>,
	Tomi Valkeinen <tomi.valkeinen@ti.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/panel: panel-dsi-cm: Fix double put of external backlight
Date: Thu,  3 Dec 2026 03:15:33 +0800
Message-ID: <20261202230210.3dd14d92d006.panel-dsi-cm@gmail.com>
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

dsicm_probe_of() obtains the external backlight with
devm_of_find_backlight(). The returned reference is released by
devm_backlight_release() when the panel driver detaches.

The probe error path and dsicm_remove() still call put_device() on
the external backlight as well. These calls survived the conversion
from of_find_backlight_by_node() and cause the same reference to be
dropped twice. This can free the backlight while its provider still
uses it, including during backlight_device_unregister().

Remove both explicit puts and leave the release to devres.

Fixes: 1efa9eff7b94 ("drm/omap: display: use devm_of_find_backlight")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on drm-misc-fixes-2026-11-27.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched panel-dsi-cm.o built without warnings.
The driver source and code diff are unchanged from that build.
No hardware or runtime test was performed.

 drivers/gpu/drm/panel/panel-dsi-cm.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-dsi-cm.c b/drivers/gpu/drm/panel/panel-dsi-cm.c
index ae6e9ffc46cb49ddb53981815ad248953bb37fbb..499ee6a43d8eaa68358d6a9a59745e5b893f7240 100644
--- a/drivers/gpu/drm/panel/panel-dsi-cm.c
+++ b/drivers/gpu/drm/panel/panel-dsi-cm.c
@@ -571,9 +571,6 @@ err_dsi_attach:
 	drm_panel_remove(&ddata->panel);
 	sysfs_remove_group(&dsi->dev.kobj, &dsicm_attr_group);
 err_bl:
-	if (ddata->extbldev)
-		put_device(&ddata->extbldev->dev);
-
 	return r;
 }
 
@@ -588,9 +585,6 @@ static void dsicm_remove(struct mipi_dsi_device *dsi)
 	drm_panel_remove(&ddata->panel);
 
 	sysfs_remove_group(&dsi->dev.kobj, &dsicm_attr_group);
-
-	if (ddata->extbldev)
-		put_device(&ddata->extbldev->dev);
 }
 
 static const struct dsic_panel_data taal_data = {

base-commit: bf57105b00e32d37b666c029c8c6b8708391da20
