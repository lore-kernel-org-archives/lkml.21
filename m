Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056883;
	b=LGuqNN/9jxfQSX8QLA1Z7osjrIvrnZQPv26dsZvEaQai1yqgACC51mcpnWijVzv8iNUB
	 nhaJnnpOpLS2YXhoiJaZsELKM5/BRQI6ccXB67geEEoWeWs7iS7GOe5W90bnQgXSOgc/R
	 EFNc5o+q6et8jybtU8kClBQ1njJkC8Ec+ZnK/9ZMzJCRs9mb5YOdguHb2tvYZEkeZmi8/
	 zzOZnenNzLl0hzQcDLdoYPlHN8ZWrdomTMBHhkN2pLgtl/O8r5FWkhrWH6C2tgNwDcPWu
	 G02RhEV0BQfoyNQUUJd0U/BL9lDWHGPdPMGvX73pbNIfPT15w1zAY1FamJc6dbMwPfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vF+FmqM5gXzXyswpILwANISoVwBxdwgivsuDXye6MFc=;
	b=L9Z/wqg4E0noBWvyJs7IMJ+4cbeXyzDMmQ+4LxenKcoetHHEteQKzwWlXyhk3woviI6J
	 tCWejGfNyZ98qZZt0oZw4ZrKQ2hOEc+6tgPQ6kddtTnEoXGN562fj3paAPF/8VI4dcYK7
	 WvJjqyIhZmoOEmbEOviGtk1tw4eLb7NYJE4okgPnSQKW07o5ZL/hDugYqTi4Qc94JWNPg
	 zZ7SBDm6U1rwkK6qHcb+OmeKPBmGP7+cFXtFk7U9lrYmUOCVh8Ye9qFs7QnByR6ID5Cn0
	 QSxmQsqyiOnZ98f+5/fyuFjWOTPh6sP8N8AJOPVnX+ZtKo9wRNGIMWZinMJ5/i5GwBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOlNVu4o;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B94606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOlNVu4o
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efce28383aso1394020f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056881; x=1798661681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vF+FmqM5gXzXyswpILwANISoVwBxdwgivsuDXye6MFc=;
        b=MOlNVu4omlmkaasGegxwinNpH/MUCDpFVjNoW3gbGWfarmHC0lOZl9OtTiKo9U4cga
         CPOqtsrn35VewDO2J0kXpLqC2I7c54s3REJN6bDSDJX9r20OGsHEeT6/RQOldIHOCgLw
         J4YueR19YDV8z9cxwC7DQFF8+Wq9XwG8i9XWLd3s+B+ZOjHY9LpPrht9E0f4WfMtNa/b
         imXTFq9PoS0XJVyBEQa+TH8ps0dPADY1B1LalWFNSGpSdm0NNTYw1rjmhFCvZQ9RUQpp
         e3LaoXU/6yUkxcVEC3LicPo2YuRF3D3PoFOJpZmZg+Clzw+9Gf6rFZg/i9qrbRL3VfgE
         S+Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056881; x=1798661681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vF+FmqM5gXzXyswpILwANISoVwBxdwgivsuDXye6MFc=;
        b=KlOOOGSnPZBjf54cI5ekvLzeN+ec7WRwfk7/A+hkqIqsEm+GMA57+qcaiRnKgHZkKc
         awK10L1BShoifqLK1gKeRBGMoIMUjnr0Hs2E8108LjeXoxqlXtgqZC+f6bRTOSLuk7HJ
         VTZ+E99vidbHWmzsLHuLrn85soq4VwuI9S80Kb5Z8c35KNQQzwkgBocV2pCDkizt0THl
         KBS4YPR6fuKXR1ta/ZflhEdHCdqNfQhG/3aao8MsYLR9Zttx3narFGtw/iuIrVeDLGXU
         Bleza6bykfJkVljL0p6LBAPp1GZUUbCaiyoKXtnI14jzSjA74ATOSreTD81T1tZpDulQ
         pm9Q==
X-Forwarded-Encrypted: i=1; AL+hErF4VyjYdrmJEP5FO0ak7uUf/FhYOkFpIBCbU2dnxgJ/q3l1+MGOACFR1Tv4gg1LciOmCtB5L4PjLi3ql6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKyduC2596pvX0X7XBZmFnF3nRppuQmP7E/OVJJVsGyUuZlKC2
	DMtZ0lFm8nJ1bJbhYLGxbS2gaMA5hENSYV/+SHp0KLnDPVSyCn19utOorYU6Jw==
X-Gm-Gg: AZFdTZcT0ocEhxE2XyVubjoDQURkDHOj+7jvM3ZeygQlnM67wQE+9LrfDMdqZZFH8/3
	S6DTpE7dzggnFHlwe7O6bdtU7nxQrMQ3zS7sORIMelyf64ZR8LmNtnHBqyFVA/aowA+sTvJ/WDC
	WVDH+zcQBYXymJM2A9SE8tkNmEemv5dJ3OPDhgDksV7Mbhf6cseyr8C9VcAp1ROHChHhaBOiqsj
	X13YWa7BS1eDi4g7p2aBgIZ8LP8KCkz4TtDrc1yZb/PS1GaumsB0dnBSXc6/2NW5FwsK1SnhyrX
	l7geldcT/s16YktGH21DEWJsPfGcJ4VzDOpo2P3Ek37PVshm2Khj9Zsyk3M5R3s/Ow7fqnyTBd8
	7V+qpLcr+JP8M0k5Ara8fyDcUay4pAuLYeZBCyIGi4QbQNkQ7nvdflK2JgbxzTMRC5aiyIVm7HC
	CAFvqDis2iaZCT7TdpLHX/jImhTzNOfy14PmoKA2D0ENSTeniOirxmAo7yZi+XaJqdW1MjPXwzK
	XC5p5tgcbhIMRcrgGppPi82xoR0srGOJXrJ8YMsndyZX4dPZtq+qo7Kd2k76lsZhrx3QRP0RofE
	rr12Erl71Qur+VAnJ+mbU1VxNDoBjAo7ks46GlxLifKZ06HKdaE5kAgZ67VsesvAHT2sKBSx
X-Received: by 2002:a05:6000:26ca:b0:4ef:f30f:28df with SMTP id ffacd0b85a97d-4f00def293dmr13100733f8f.56.1798056881360;
        Wed, 23 Dec 2026 12:14:41 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm32835867f8f.23.2026.12.23.12.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:14:39 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] drm/mipi-dbi: Send the damaged areas separately
Date: Wed, 23 Dec 2026 21:14:38 +0100
Message-ID: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The plane update merges all the damage clips into one rectangle, and
sends all of it. When something changes at two corners of the screen,
the whole screen goes over SPI.

Send each damage clip separately, with the damage iterator, as many
other drivers do.

The X server (modesetting driver), Weston and wlroots already pass
separate clips, so they can benefit without changes.

Time for one update on a 480x320 ILI9486 display, RGB565, with the SPI
clock at 20 MHz, best of 20:

                                   before      after
  2 small areas, far corners       144 ms     2.4 ms
  32 areas on the whole screen     114 ms      36 ms
  7 areas of a user interface       64 ms      43 ms
  1 small area                     2.1 ms     2.2 ms
  whole screen                     144 ms     144 ms
  32 areas of 4x4, side by side    1.7 ms     7.5 ms

Setting the window of each area takes about 0.2 ms, so only many tiny
areas close to each other get slower.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Tested on 7.4-rc7 with an ILI9486 display on an Allwinner T113-S3 board.
Compile-tested on drm-misc-next.

 drivers/gpu/drm/drm_mipi_dbi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 1583f7248573b..81a185cedbcb8 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -357,6 +357,7 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	struct drm_atomic_helper_damage_iter iter;
 	struct drm_rect rect;
 	int idx;
 
@@ -364,7 +365,8 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 		return;
 
 	if (drm_dev_enter(plane->dev, &idx)) {
-		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+		drm_atomic_for_each_plane_damage(&iter, &rect)
 			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
 					  &shadow_plane_state->fmtcnv_state);
 		drm_dev_exit(idx);
-- 
2.53.0

