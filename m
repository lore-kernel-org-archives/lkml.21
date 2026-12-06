Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796556299;
	b=MYHEh77WfAPPAXzwTSQ515+HLRSlFly2irHGUpSKTJ1+BTI2fVOF8NdMUeXwNh9qTywg
	 GMOyKq5lnGcxNn2zIu7mjcvkmLytvg55TSX5V1fZ+uAPYvvCbR/ogAiLsPR73iA8SI+B4
	 78XVsYKs6yrSf77kJAQouMyZmB6UExYqA/7REf4mHycTwotjEKCNaPI5HgNAChezLCh5A
	 WzH4joupZ5GbCzGgzRje4LlynsjmSxk4pVBzwaSwcoQVaSEdE/J1HM04qNmwJD2mlDXLT
	 dabG+IrnFu2QaXvJ15kpwg+pKtwcDsg1fVw4kvlbWM+kxpIjsc3Mb1xmFqZiE2zcbsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556299;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OodnFJPxgw1GehrfB5xvfCSiQA/Vktz4bDZrqSt8pZY=;
	b=P0UH3rTf2Ko5ZRS0kzXQVdwT13Y5I0W4IzZWGamkYG5OXGvz61WVZv2pd0iQXw8PMFaw
	 JnRhDDVhRcfUlqaWiAONBis7y2OWRo4I1AjyOqsf3W8dxZJBGpJ6aw7fx9Md0K6z47BDc
	 zfVh7wqc0r1Gq1Vh0x7VlEXRV23veE+3va1YPvk9rbY9AeYw9VQ/xDLWb/PR/0qHAUw9F
	 sE32S6a6/BcMowSPXDqr+HeTIkk6Kv4J/sDrTomXSsVVFakvDSbKjnE/xWOik9nAHLoF8
	 R4uBAB+GGeJGnBb8qwlPSk1P8Af5+xp9rGJ0ygrWbmj3muRvijbOHhP0u4TUy6OQwIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0486606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:24:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796556293;
	b=PoUg+TA7iHMFZpedRVGJJbd8fqT7uvhnsigfuvCUuXWmBn6t6JrKehpBTffAayvxGAMa
	 Uhj1ZeYuo2H8t8RBYuKN4qgg5iXBrZtf4UqsiyZcGYBNoY7G8AJl1vLBymrq/0nsXymy9
	 Zaf04c3F0BnNFcsOevPPDR7ixoYUT9/W7tEumarlao0FBk44ZC8HpBlTZU4HNPa4pqYOG
	 eFLP0Wk0jNjjwdSe+xYgqBVkeOfkc36ycBIIxFIBEIXO46BUfnaVz3zP2k9tcBQl4yBNv
	 wNKcDVi9CWGPNNoimITKTQjubYjpq6+WoGe/WX+/KBC5eCPlnl4HqKiT9S1gKt3Q5Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796556293;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OodnFJPxgw1GehrfB5xvfCSiQA/Vktz4bDZrqSt8pZY=;
	b=FbxrZ/BZOvTz3kCewvgw1m+opHqOKVy8m7132V1w89Cll42auuKwrqTJto36mSWzLv7X
	 6uRarP8hJ8ylZHuqiReoENhKG/Fz9PB0Qk3UM/dybcNjOGBNIEIohu9TLk8cTYiZZN3/c
	 dfT2OZWTHN3XN5xJtqZlRxRGVB7qrep0ulmfXoknf8R+MolD748x8Qp9wJhYZYb0xrcZq
	 PDkviqqxrNYzpcjLgLBs9nInVEzlPc3XUWCXSU7+8nL9NjRwROmm+nAP7Fq/NJ7eSoiwz
	 FcciYck+DXMWLDBW9Adp8ZwUf0zKgbfAwJz2omAuj0dTZnvXNcTVu3SofWNO/cK/5Og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE15B1F0093B;
	Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796556293;
	bh=OodnFJPxgw1GehrfB5xvfCSiQA/Vktz4bDZrqSt8pZY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WaRqxsR4Q79/OLQHq6k5+y5SWrM6qcykkZiL6t8m5YAn3DWAEoZI90GZbQlhDwl/V
	 b9uvkmOy3Z3Phms3r6wqSxmTiPwIiodjuNY5Lnn/TWXulVspi6xQoMiuUuAhyeCspH
	 NjlMbsKlDyWL1WIpm7wjPyYxn//R8r/fo37ftZPKxarbTLfF88W17En78K6KrKgq20
	 0mZmC+h49pdQkk/DHXsK9hZ5/WLBJ147VH8+9TSL+fi/J13PyXRmveCY5z63EgsNSc
	 R5iCvSMcJnYw6dpDnbS+GYU+HwIQu2sHh4IGw0HImgTPnJ7y31VvuF7z0ZFVI85yC8
	 w/xt2wEMVEhYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D0D350740;
	Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Subject: [PATCH 0/2] drm/nouveau: expose accurate read-only PWM telemetry
 on Pascal
Date: Sun, 06 Dec 2026 01:16:43 +0100
Message-Id: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBCF4VeRWXcgmUWQvoq4iOmoU8iFRJuC+
 O6NdvnBOf8BhbNwgWd3QOaPFImhQT86cKsNC6O8moEUGU3K4CxfXJJWCtfqY8BUPZLlqXfOkrY
 G2jNlbrO7Oox/l316s9uuFJznD/biY893AAAA
X-Change-ID: 20261206-fix-gp100-hwmon-pwm-2aeb8cca21a6
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796516212; l=1299;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=Poimq5MI5PJuPJuwtM27wH/m1g2N3OX623UsX/GMBmA=;
 b=b7pmCioN8Grx6V9NmQKFqjF6Vh0rrXtAtcVwpxPd89icFyYNaWAyFmG7JgGRjgvY9H8XNgOWt
 Z7J4FuyuMl1CUqB0JKWuzs8YxJLlrJ98cS+HLUsX8/lME3u9h2KOoY6
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Reply-To: jakub_ludera@tuta.io

This two-patch series improves hwmon fan PWM reporting on Pascal GPUs
and aligns sysfs PWM attribute visibility with the hwmon ABI when fan
management is owned by VBIOS/PREOS PMU firmware.

Patch 1 exports the GM107 PWM helpers and wires them into gp100_therm
alongside gt215_therm_fan_sense so Pascal GPUs report their true
hardware PWM duty cycle rather than falling back to the dummy fannil
100% value. Patch 2 updates nouveau_pwm_is_visible() to hide
pwm1_enable (instead of exposing -1) and mark pwm1 read-only when
NVKM_THERM_ATTR_FAN_MODE is unavailable.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
Jakub Ludera (2):
      drm/nouveau/therm/gp100: wire up fan PWM and tachometer callbacks
      drm/nouveau/hwmon: hide pwm1_enable and make pwm1 read-only when fan mode is unavailable

 drivers/gpu/drm/nouveau/nouveau_hwmon.c           | 6 +++++-
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gm107.c | 8 ++++----
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c | 5 +++++
 drivers/gpu/drm/nouveau/nvkm/subdev/therm/priv.h  | 5 +++++
 4 files changed, 19 insertions(+), 5 deletions(-)
---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261206-fix-gp100-hwmon-pwm-2aeb8cca21a6

Best regards,
--  
Jakub Ludera <jakub_ludera@tuta.io>


