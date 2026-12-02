Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215812;
	b=zJeTBttMLAc/Cue8fjg7UQWYgs1Td18lab5RnKWFpCJEAKgW6MzLEcIQeCsm+p2U8xWx
	 +DHAooV8lt5JsI+I6B1Fyug6B4A5ihxqGZ+jQRkWBKfYtrGlEa62VycxMpdyOX0pUMLDA
	 hYoiQ8Rf2av8SU+Aw8cwajBvrsV6of8rXEwAqeJXiU5tJ61hxtgnFqj8rAVJEb9A/GMDd
	 AWP/bXJe3arRdHOYQgSd9LKoqbMqHo2VyJY2pCaqXcUQl0j6ssjbSipzOJr9GInAiqPZD
	 aUWd6QeB9DFLBwtjs4AkxiV+phZNN19BOfhj5WTF3ZYWldWbZmyqvkZKLRjmIiRVbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tiSXlCQP3MntqpR1k04cquf0nSBOPPxub/VzLUTGgTo=;
	b=LTlw0LBBR+C0mSU+99kVsH/QTPUhrJY0Y+8RRGykSaTnH3RwytyL+o19Y1a2YLOZurnj
	 b+pR2weqEolsF/fRFE1p6aemNvC1NDwP/SxaHDRURExVBLJs0W1955pu2bNV40Z9LxgFJ
	 hybDn6XdVnhhp1J4Tcq8lS8j78k9KdLJJSfevHOizeA9x+NvQso4+3oe9JP86vPb+KGn5
	 W0M2bC7aZyCPVXCnz0iHyxbUo1CVGg0FalPGP4AYA4X9kaaeFtxXaeXxdVnSSkSOZxo75
	 U38SRrVJ/pVEE10KIwKZxw3Bxb2cPghmU6zEMU/Uoc524Cd4XTa8/g0HQ2ELoqB2d0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXs50sc9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFC8606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFC8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXs50sc9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb606491faso66999855e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796215809; x=1796820609; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tiSXlCQP3MntqpR1k04cquf0nSBOPPxub/VzLUTGgTo=;
        b=uXs50sc9D5ZqvWgFYI8HaQhVsdOzZKQZMHwtKtH0IIbZ7V0cxdLy38jFIF5y91STxi
         ufHldIiak8gfjL/xcO4flFWG7Tt5qR4orBRX0PFK37dfZFAQcNWrRTnkG+akNVbp4ncS
         mxvaOTdx3Tb6XM911IrVZ0PMgJ8qKoCzVgQyE1fQQLPkfCa3+jwmNHB7zrwcPpFuxjGq
         5VTztvbvw/tGuuVvlIB6rhtB2TRy+/TzDheZmW9+9rclD/3Y99x9WZQkJ6aZzpQQ0bqT
         UL0c63KZ1lzVJnM7qa5fUj/7/JVXW+a06itQBVLjmCqPO1JHg9ySwyZcwyorFilJNyhB
         vitw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215809; x=1796820609;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tiSXlCQP3MntqpR1k04cquf0nSBOPPxub/VzLUTGgTo=;
        b=p8JuqQkwsYAVEYp5ziiGusAACD2B+Lb53aANOY8NeQOyEg3vrHoZ1U0gC8t3ZBcZjp
         +Fmm398JsoD8e2Hv/8gnoilxKuEN0t2anfpK9FMrM19kj5YHh41d/BjwP58vyUgXzlND
         uvXwbdKS8zPC1OeCWh46fbyyQpMBPKAES33NbXi/ElB6LsVIh0ickMyGH/VzFjeE3oFm
         2a7DOyclPL6z0p9fHfrN/UyV2mzK2ZJ4UxE7Jizz9S5pMkYommH4cGTW/zHtZbwRVneX
         ePzof+C7wVnzU3sIo5s74yfrPjWeWQ6/7xpEjrcdJsmO8UHzQUpKJ/g/DKG0o2WGPP5V
         YOFA==
X-Forwarded-Encrypted: i=1; AL+hErGwi+xKhTt4ps0mt+EnWMc1a7zun3CpJaoQ4KUas+Mk7vhrsM3xZ26NQn65Vg/TiCHeA0AXBifNxnSRvLw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oo8AvXUsqScw2Lexktvk1iFx7mEdZsR2VX2vQ4hVz5j5ROO/9
	yUzcaj7DnVeYHcW3uPXmUSHQKjYQyrhKsYwHEUbDFGCfPXgFTOGZNC5J
X-Gm-Gg: AZFdTZebOQEpHv3TQt3pDbGqWkRsmnHp47E0r6aFTXU2QdAkhwDDPW3jN+7h6LY7HjR
	Vg240MPznSu2Uz0zptuMiGFECq3uEptSFjD4Z9hlygSOEgpjNTgwNlCmwgyU2BWnn27W2RZUo4Z
	ezRz8waJQNu/U19qdfWxsr6+eDMMdj7+FPpvOobLxnF/7cJjFMXO2/daJ9JGs1k2ibbuzsxwNdC
	GxqMMDumx0RRzfqXMfzJVKJ6jENq4Dnt3vw1iOTYkItx6dxWCSBTFvMYF4eNqoITQF5a9/3D4WU
	zATct5wU324VxduvNLHbyyeqUnJK0d1eC5Ffu2vXYAOdvWGU2hGS57g201gKlG8IyvgF6TZuu+v
	hv8cwQccY+rTungjBJwbTPAjukK7C6v5nm2GV1ATLjU58IAfyfsvYqYwLPjXUYTyejxSO1jpaUt
	46Wxt8tWmGlww6a2Mp21HeRZKbDaM/OrfNPaW9ZaIHQwcX9H9cNVgBj/kCeNFwjLv01qZwXXjij
	k5984jPPBSNCO7CXRExFOAdwf1bWdPk8vvioYAOsqP2lB/K0XCl5RKm+vk8rkdSx9XwKy0DP1hv
	q/HgvU8U0Z5NQftqHUc0lUBNLouX+w6nEaS2lQ==
X-Received: by 2002:a05:600c:638e:b0:4bb:6c5e:b006 with SMTP id 5b1f17b1804b1-4bb887e265fmr757069725e9.3.1796215809166;
        Wed, 02 Dec 2026 04:50:09 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm53198070f8f.54.2026.12.02.04.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:50:08 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH v2 0/2] drm/vkms: guard the empty-plane path, re-enable the
 cursor CRC tests
Date: Wed, 02 Dec 2026 13:49:51 +0100
Message-Id: <20261202-vkms-cursor-ci-v2-0-210aae7dd3d7@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1gZ0HIbaqxQXbcy0aamWxBFBv
 LujXb7F/ysYq7DBtVhBeRaTcchwZQH0ug9PRumzwVUu1HVT4fz5GlJSGxVJsPUueLrENvoAOfo
 pR1nO4a3729LjzTQdF9i2HX0a3QZyAAAA
X-Change-ID: 20261130-vkms-cursor-ci-94264c8f9f46
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

drm_atomic_plane_check() rejects crtc && !fb, and the active-plane list
is built from crtc_state->plane_mask. That check chain is the same in
6.9 and now, yet 6.9 panicked in compose_active_planes().

vkms is not a hardware driver: the composer runs on a workqueue and
reads the state asynchronously, so the plane list it walks can differ
from the one the atomic check just validated. The panic was seen in a
worker, not in the ioctl path.

Patch 1 drops the skip, the expected failures and the panic blocks. It
keeps one skip for cursor-suspend, which passes on real hardware.

Patch 2 keeps planes without a framebuffer out of active_planes.

Changes in v2:
- ran the whole kms_cursor_crc suite: 62 subtests pass in vng on
  7.4.0-rc2 and on a cloud runner; all 63 pass on a real machine
  (55 SUCCESS, 8 SKIP, no FAIL, including cursor-suspend and cursor-dpms)
- dropped the panic comment blocks together with the skip
- kept the empty-plane guard and explained why

---
Oarora Etimis (2):
      drm/ci: re-enable the vkms cursor CRC tests
      drm/vkms: skip planes that have no framebuffer

 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |   3 -
 drivers/gpu/drm/ci/xfails/vkms-none-skips.txt | 678 +-------------------------
 drivers/gpu/drm/vkms/vkms_crtc.c              |   4 +-
 3 files changed, 4 insertions(+), 681 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261130-vkms-cursor-ci-94264c8f9f46

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

