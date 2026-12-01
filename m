Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103517;
	b=WcQcifhHPqQFloA5Jjvl2Czl2MyWGbEAlzrrPyRz8vz0aTzKFi5FbVVkRiqInv1p/Kt4
	 TLCG8jT/oO+Of3YmzjBiL48LAzbwwRTOY+PX3F136letK+mdhklju9HvbIUBbPY7T5Orc
	 C7oSbeT+4F1Vy/uHYY3uv2m2FZ8jIuChg0rpzNs3u4rF/SwCUJHEgRd8olHBKXABS6JB6
	 A8tm9Ii5//y2HLO1PAER5trssGCKz0PJVcbhRufdrbXwF++rAkVeZsHPgUGd0EtckS0R8
	 AhQYA5h+bymtD4pLlpb5f3Hn4AmgsudRBE/P6kqOnIU/uvCyKmJjUQVAYse6ybHsCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103517;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=skwZe5Jq6bAbO7e+QR0jxi1JA5cUNUz6yyOU6HsICms=;
	b=aCKQCAhNoSEPKo6eeIAwmb2hedAvp/VO/Kfjei6cZoIkq7orUrg3372t8b1Ew9GfUCZ6
	 IBXfu9EgZ+9TuaL74hDA5jQypk0/BdVLM5+SVlE47oR260enfoGze6THp2rCpW13/siiT
	 JDXymGKNerJMdfYC32zx0xCYsjNA40EAhX99CBpxjpsVCNZgi8+QQhMNSdGbJ9nYLhYdc
	 EIH7HQ9sfPlIQN7GympBPeZacHCW7sYqOlwoV3eDQ6cC3lpJFjBKJTSrojGFxBc+7zl9H
	 lRhZNbYkTaHHgFKPWYEYhXOmnrXRS+vJGdM/FuT1QMN0muZN3AXPH+MF3RkNF62Vwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkVHoBMS;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272CA606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkVHoBMS
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so5511674a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103516; x=1796708316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=skwZe5Jq6bAbO7e+QR0jxi1JA5cUNUz6yyOU6HsICms=;
        b=gkVHoBMS94MmSnQffHu/4E4dGzYKhUNdAJnmZuYvp4HrHw2LOllQGyrWjecudWVK8G
         DiN+fAcecNzcFsGybNCPn2rw0YJDaBw9YBvLIlVgHHIh9yoRzJrBC0fWc98iAArqQYKM
         6Ojzc6N2OrkWOH32arFZxFXiJOYBg2RFWd3Bjv9b9MBkPqwK3rHjmoaNwqLrTsQJ7lmY
         4rswTuGtDfnHgjzxtcUZA+5XpfNrEMP67eDNLwHdZCpZXJ+Q6xDLW8oZBgtWYUdIATf0
         Ms+NUN6KQdTtKd+7XTa6/lm1ugb2lMe4dhGCns6uCf3tEoO1fJXh7YuW81vjn3obL8T+
         vVaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103516; x=1796708316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=skwZe5Jq6bAbO7e+QR0jxi1JA5cUNUz6yyOU6HsICms=;
        b=YeDpWCjg0yoMOYHZjuceYTcwtAljDSNfmXoB9k6BSF+Js01dGOBu40JfOeAPYDSQ2e
         bfMCAy/TQlCuF2c18thMQybzI4R2uHUXhRQFNwzsEbO5eod9Jz8nAfsTfOOnSjBWo1Yx
         gF25GCGiy+bh2LpYcwrOns6kBdpDsYOafCJV7Z8msSfqc3ksrYSUA4GruqqncYfI5mQg
         H++TmItJG6Y62gy0uZ9//X7Exxs8PwsNQI0bXpTejySzICPX19XBQ7lqlAm1hewOO6MK
         lVSmgdvZlDYzTjeBkxs9vzdY3x1tUy4kuc72RJnOo+Yo38J07KvA1ClS0kI/abAxNHNT
         OJ4w==
X-Forwarded-Encrypted: i=1; AL+hErGHg3gD4u4mMVGDgN+1UP7GGM+eeV8sVXZy43I85t3nd4tX3LYy9TnV3TUzchuramdUMIcODa7k43Z5Tak=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K99Aj9TJ5VdHiJBUpTAJXqpTChHqr7NrbhUT+5vWMW32QrtFi
	LFhzQHpLRVAlfC/bNxVPzbqPDQ4jp6gimNT/RixfbyVR+bLCOLrEVKaj
X-Gm-Gg: AZFdTZflTg+I/vVdqfZ04fBcOaJOC2G6QV/40CgBiivCzmv3tJDJHy+wDu7eqGCuQmb
	z4AjNMbFNLTf0iYewBQ3mniWiY7NaI3iy8Tmu0x6j7yuySgrMlDpqQASNJtXO05uivxWPLhkBEH
	1lHElk9bRVEWa3yUYeBrE74sdvqxAlv0krCRGP4flL6c5OialoZVzVCLUh0iEU7fA+QxMAfCDbS
	mDeR1FgT9ZfUqHxTveBNCS7owORszV7uA6Q609NcNUo+De1jAQJi8RP/upI3b6ioljQ68vwuAKF
	nZcKm4OaS+prP+p1FyT6nvrG+1GYUa5FdTN2VjclJJcYvJ76dmXmrxm6EGHJowwbl6qjtIxCkz4
	uVlyT8kVd0h4l9KH+5jjATQ3qJkX4zvxIA6fzkNJdJ+KWcy9rohLs3wZEINl75TmvYeG1GfCeFc
	97SgTrumOhuFV60rxWkFmTkMF/DPDPiiCIEHRPf8o1S+5SVndFXp9X3TPrx2yprtwIbcOVQXT7K
	6vjgNybYWXSMAo4nhfpio5d0Gb+C0KbOVZDOuaAJHipWK2bMDMol00hfmt4VvRoU4y22ut57Gsl
	bU/H3o/JhjSBGZ947ONgt8wWPv1AKpGkop/SrolX2Z6o4mveLvxSnZ60x9CInL3Qak7s2v1V1Xj
	H8m1XncM=
X-Received: by 2002:a17:90b:1d03:b0:3ab:7031:d962 with SMTP id 98e67ed59e1d1-3b41caecd21mr34911111a91.41.1796103516217;
        Mon, 30 Nov 2026 21:38:36 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm13440089a91.12.2026.11.30.21.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:38:35 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Louis Chauvet <louis.chauvet@bootlin.com>,
	Melissa Wen <melissa.srw@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/client: limit cloned connectors per CRTC in drm_client_pick_crtcs()
Date: Tue,  1 Dec 2026 13:38:31 +0800
Message-ID: <20261201053831.878886-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

When a device has a single CRTC, drm_client_pick_crtcs() lets any
number of connectors with the same mode share it. A modeset can only
hold DRM_CLIENT_MAX_CLONED_CONNECTORS (8) connectors, so with nine or
more such connectors drm_client_modeset_probe() hits

	drm_WARN_ON_ONCE(dev, modeset->num_connectors ==
				DRM_CLIENT_MAX_CLONED_CONNECTORS || ...)

and gives up on the configuration.

This is easy to reach with vkms, which allows up to 31 connectors per
device through configfs: one plane, one CRTC, one encoder and nine
connectors linked to that encoder trigger the warning when the device
is enabled and fbdev is set up.

Stop offering a CRTC as a clone target once it already has
DRM_CLIENT_MAX_CLONED_CONNECTORS connectors, so the remaining
connectors are left without a CRTC instead of producing a
configuration that the probe code then rejects.

Tested in an arm64 QEMU/KVM guest with vkms configured through
configfs (1 CRTC, 1, 8, 9, 12, 16 and 18 connectors): before this
change, enabling the device with 9 connectors printed the warning;
with it, there is no warning for any of the counts and fbdev is still
created for each device.

Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found while fuzzing vkms through configfs and the fix was
written with AI assistance (Claude); I reviewed and tested it. The
patch is against drm-misc-next; it was tested on a tree where
drm_client_modeset.c differs only in a debug message.

A related question: drm_client_pick_crtcs() tries every assignment
recursively, so its cost doubles with each connector on a single CRTC.
With vkms the enable time was 0.4s for 16 connectors, 1.4s for 18,
5.5s for 20 and 23s for 22 (KASAN kernel), all under
mode_config.mutex; 31 connectors would take hours. This patch does not
change that. Should vkms cap the connector count lower, or is a
non-exhaustive search in drm_client_pick_crtcs() preferred?

 drivers/gpu/drm/drm_client_modeset.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_client_modeset.c b/drivers/gpu/drm/drm_client_modeset.c
index 67f90e5d15..847ac02a9d 100644
--- a/drivers/gpu/drm/drm_client_modeset.c
+++ b/drivers/gpu/drm/drm_client_modeset.c
@@ -583,7 +583,7 @@ static int drm_client_pick_crtcs(struct drm_client_dev *client,
 	 */
 	drm_client_for_each_modeset(modeset, client) {
 		struct drm_crtc *crtc = modeset->crtc;
-		int o;
+		int o, clones;
 
 		if (!connector_has_possible_crtc(connector, crtc))
 			continue;
@@ -599,6 +599,13 @@ static int drm_client_pick_crtcs(struct drm_client_dev *client,
 
 			if (!drm_mode_equal(modes[o], modes[n]))
 				continue;
+
+			/* a modeset can hold only so many cloned connectors */
+			for (clones = 0; o < n; o++)
+				if (best_crtcs[o] == crtc)
+					clones++;
+			if (clones >= DRM_CLIENT_MAX_CLONED_CONNECTORS)
+				continue;
 		}
 
 		crtcs[n] = crtc;
-- 
2.47.3

