Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970854;
	b=IAy2NSwQB2kck2Wl+RAgvHEP1y7fwDlNla0rtayJKDqvCZ2J+8uxvkCqMSTFELo3jx22
	 tZVFRYHgwN/eiqBgBCCHeMXJ5Z1nei9+Lu/wXPNCOUvpeOs/9eXzgvNmAcXaw2VwwWYTw
	 gjwEARRpgqIUeaKqR1nRtd9IGLjFoAHEy4HINnQN2uOSs04GKB29EJ1Istm85rZx9Inpx
	 tl9Hbuwt/wYmLSDP4kc2XWOye0W1UdPZ1knsYpRviJjyRmv5ZV3yR1aYM6j18hmUB8v2t
	 IOhF2OprECvha9Lt4aMLGBCiFHxc7f1F95yyDMX4h8mXQWBd+X1jXW+MnLWGew4kD4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=khPTPoz/eCHiDb2bAK+EdrIcB3wm4wh3utQqVCpMuC4=;
	b=22XeFFlTkOGQK8biy56FcAmG0wzws6ojhX3zuqjMyNYaf7nnA5k9rAHZ4dB3Alq883xx
	 Q+8JtXFB0T0XWp33paTqRvhgMlgtn2j54tnnBP4uPgkX8HWLkdcT3qSGogSfxArb4oL3m
	 FkHxAaoDCCZZTDTuMrAxef6YkiPMMmM6GsHVd9P5B+oM9hYI5DF07lc8fvb9kn7JpNFRG
	 JiRlJMSjSBetWGtHQhvwmFwZSeu/rcsTQwbSsuB8Lr5SIOydR4uX8tsQ1d1DuDayKlcLJ
	 wUZIK1CYW9C4edmXleyIBbvke0l+me8HA/mhP0MGHkS2H8gN0D04fUP42awUZfu1P9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gH757oNT;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B7E606A6B4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B7E606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gH757oNT
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681fe3918beso1128413d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970853; x=1798575653; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khPTPoz/eCHiDb2bAK+EdrIcB3wm4wh3utQqVCpMuC4=;
        b=gH757oNTjFxX7i8UGtFqBwlVdE4hGQoqNtshnM3BkF/JSg9iKz5Zs4L1Au46FNGtiG
         y9qElLQBjQ69AqadS2kskNjFLQWZbdbNI11ngZS4OwiXQQ8fEGSeVmOHjLHDnlUJY3HQ
         7En5IGyt0X5RkKGaUBK4MiDx6Thowaw6bNxhO8J7UEP+r1oJkLfE9Y8jYdobewx6vztj
         CRHCldSKqJDHu6w7oZ4Zyc9vEOlpm/mDy+x1PxqH7EHbU46NhCWfl13Y8iIzMN4IMnak
         hYLyxgrlquYxXYaVGYZjeLj4K4BK2JaihpWFo86JSjEZPNVpBzQIQFVprQewLujbR/wF
         7KkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970853; x=1798575653;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khPTPoz/eCHiDb2bAK+EdrIcB3wm4wh3utQqVCpMuC4=;
        b=F8iS9BIzx3A3bYlLTChjNdLWjQ5NKnIyxfxzZKmzW+oMDC1NuBSe8EOj/OJQTiZkI0
         Ck3eBmmLoPbrVthknS9uWq0UW94WE/NaE5+zoXEIYr4DsD2bYSsTgL3WrMtfYXJnV+KS
         YcdwGQafsqOgbd+XG8R3aHbJ32as92GtCcEMgbTaO/9nQN0sOPPixIyQcXDTxSkKVkAL
         dpz6unP7nDlH/Q/2w2MHLr4QhSbVrXZLJacK372tdgNBNsv8N++ti4KhmLdIHkK3Lvpu
         sZf/vQ6+/EqAAEg+VGKZIBp248Xo5/LPz+7hjqyNj2GmhKysazzG8Nk/xsFrAAy65kC1
         1i8w==
X-Forwarded-Encrypted: i=1; AL+hErEOvWGHhjjF33Zpn7NyJh9bXoPZ9M2EnGrZrFsKUU40/Kr/71x2CY3Xp5asB0kiBgesfEoKkl9CYwfCl7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhojpJ+nyJspvb4ANaXiSW/MC9nAGHgrPkE8vwvtEDGOQ8ZMmc
	a595HaZ0sI7uWCnBIeeu8NFGGTjLu4vDj2Rdx8AL6bkaCvnwh2owpbyl
X-Gm-Gg: AZFdTZdWU4337S6U5QSzYKdkobJ4XN/yQWQXHQXG0eCPgFDK/gPAazITZALNE8krj5N
	8ynEReluP86e56pNqHw7EW5PtPZ2kTH17SHYANj6tKxmJtdF0woZv/g6sBHLxHBGNK6xwHflwm1
	4W9ETZrXm1EO7N+34HX5sm8dcfP/fyI7FCQhIpl6PH3QAPqr5mpMnf52l3RG5uqS5VyNDbEYM18
	Fb5IOtA1tv9O2VTwMtc3VmsMpVXMRU4jihIYgR8bHzBB9kdfo/1KnI/8OoGa7sWhl/ieLMMvgl2
	lqnb330Oh/0KotH+u5TbnPwBU4OGwQQx0AlrTIQCHcHdF8JGJU3webfOYrNfd67rLH9HiEKxhUT
	WKLMyOwCj66naxB5jRd4kS7O2a4YwCPJKcZxn3NCitnNnYybR7MbcTiiFRpQtOqptrChcVYTS9X
	4grYvWiu5Wb7d2i5oPadG5aD4nbAA+YpFyYyWobFc3hgV44DSie8kNZAldhocfTNeu3y3pL19bM
	+w4PkiCl+yxy48LVFARrOhA4qzBfr23Sxx+KdaqIsyS1TN394u73kGFwMuuq0PzgXTNDJbaG6Y7
	1wSqJepZxIq6ELwoVK4b92aPAgSyTw0H5AGOMO6b/hDgZpSH4HvP82SMzkiIZK6xlKJrh4EkpR1
	S7DBr8bGIPTNIRvhu7s6/r140AZKVfP9jpq0kEPESUjczorGNQjpA1z21nBfWrCSPqSW194s2hT
	OPJX6o6Dv7
X-Received: by 2002:a05:690e:12c5:b0:682:a09:a1a with SMTP id 956f58d0204a3-6820eb87108mr1158843d50.69.1797970853101;
        Tue, 22 Dec 2026 12:20:53 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5551sm4487406d50.6.2026.12.22.12.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:51 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:50 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:45 -0500
Subject: [PATCH 4/6] drm/radeon: always soft reset GFX when resetting an
 r600-r700 GPU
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
Message-Id: <20261222-b4-radeon-reset-v1-4-7ad648958880@gmail.com>
References: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
In-Reply-To: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1947; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=FiACYFNstvIKo+izvXnGSsGtpGWoffe45xuFARw+AeI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs92ZS1UmLrsBpOoTeCCw+sfLvvZXHb5p3H2u/Cdl
 /ZquW5f3DGRhUGMi8FSTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHSMGLk4BmOoX/xgZ7u35EGYXt0REZyXT8UT1Y/v21stNbn398szl2oC+h2s3BjP8D117efa
 L5wqtB8oS5Za/DErPNtrh+F73ntTKuTu2W8Se5QQA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

r600_asic_reset() soft resets only the blocks that
r600_gpu_check_soft_reset() reports busy or hung. When none are, as
with a reset requested through the radeon_gpu_reset debugfs file or a
lockup that cleared before the reset ran, it resets nothing, and the
whole reset is radeon_suspend() and radeon_resume(), which re-post the
card and reload and restart the CP.

On an RV730 (HD 4650 AGP, in an HP C8000) the GPU passes its ring and
IB tests after such a reset but no longer renders correctly. Textured
draws in new processes sample stale data: piglit's cubemap, texwrap,
texsubimage and fbo-generatemipmap fail every time, and a shader_runner
test that only draws a rectangle fails about half the time. It stays
broken until a reset that includes GFX; a later reset without it does
not help.

With a GFX soft reset forced into the mask, all of those pass after the
reset, and also after a second one. A soft reset of DMA alone does not
help. I have not narrowed down which of the blocks in
GRBM_SOFT_RESET keeps the bad state.

So reset GFX on every reset, whatever the hang check finds. Only
tested on RV730; r600_asic_reset() also resets R600, RV6xx, RS780 and
the other RV7xx parts.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/radeon/r600.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/radeon/r600.c b/drivers/gpu/drm/radeon/r600.c
index 8b62f7faa5b9..57c351887e27 100644
--- a/drivers/gpu/drm/radeon/r600.c
+++ b/drivers/gpu/drm/radeon/r600.c
@@ -1892,6 +1892,12 @@ int r600_asic_reset(struct radeon_device *rdev, bool hard)
 	if (reset_mask)
 		r600_set_bios_scratch_engine_hung(rdev, true);
 
+	/*
+	 * Reset GFX even if it looks idle: restarting the CP without it left
+	 * an RV730 sampling stale texture data.
+	 */
+	reset_mask |= RADEON_RESET_GFX;
+
 	/* try soft reset */
 	r600_gpu_soft_reset(rdev, reset_mask);
 

-- 
2.56.1

