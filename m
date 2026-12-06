Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796556294;
	b=ZG6qN3M1FfNRRMocVB/CeljvLH+eVZCYpoqhRx1LMxPS6Twis/WZ+8B7D7k9HlLdLvNg
	 P+Hh1UEpFOkNZg/VzPjwC/yrNqkcWce15VaW8lEk13mO4jqk/E2xvAX0BFguoL05xX/ju
	 t6RfJz64OW41LbVWMtiIm4if82xE6EXkecXksw+YjAXKc8odRrlmExGcSYkPJ5OaZgQpL
	 2RzwD6Eqjtpjn0JuHGAX40TNlThh4fx5iRopjokhygq9rZfw+Owe4y3APB7VebzJ+Ruws
	 4d/ti/GhTEjhY0V7dkBXLI/MirNQz7VvF8qegh1uEABaBVhrYg+/75Yx6J3jRNCkvDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556294;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qks+Z/em9nbTj5JViBzHc4+FMC0Sj6CJl1iv2sSYsYg=;
	b=rbLdEYZEKX6GpVyO8klztpsi9uzYyT7PnkYTcKEB3VI6SF53XqdWPWwMsd2WtiGUrPVi
	 ZCkQvFLs6I/hRA+9fvHbvITxktwZEqOM+OfS60MxaI7c9VuaOkhscEGoutf2XfYWZsfFg
	 03BxnY2LSYtWyTHUhb8O4j1+XcqBmejRsPCykABMAfssEdcpWBcP8ToJGSKWg2Fgq42+n
	 4xLcmHxQgM2GGAH3UMYB6uzxInepFls4Y2ptoB6qc2pg+0NSr9cWpY3XjPK6eK8itP+PH
	 j4oI63cmqMFOrx+uxL7zMttRKaUoCEvivO28vHMS8zjUQW0ZDDPNTW915Y+Su4S/eHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOphvD0s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E72F606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOphvD0s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796556293;
	b=u6C7AXf6f+/i8yXRgH5ZqfxVV0d1sluMEM7isQLk/ZizP7h1uCYcsD/LfDpmXmTnSuTG
	 Lp0inWsJ/JN6ZozOXMnhO6O24T4AJbrBxp98Fif+SOnXnR0aornPSwjI5x0w9A7feG8Qj
	 fzhNP8jtP+1mcQc7Q1ND+WA1SpsczjNjDk13rp2SCgF+FwJyv0gRD96/YCN3hFd2/3Yg5
	 88kEZUtUTafJ/p1Thi+EMDN9I7JeRyycaSlIFQaVOXeZBl/ofj36gj8Yhy5SeePXceLYG
	 MgtJDury8CEbkSrk4c3CS7hJ4Q87M9HKMjIpTb6ETl4dS3O3YraXj19V2Fx8iJBdkCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796556293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qks+Z/em9nbTj5JViBzHc4+FMC0Sj6CJl1iv2sSYsYg=;
	b=o7NxEl4O5AiN2feXLygV9nHxTcSp7GCQLxYWEhAuKdq5mwSV0Fw+qQZFmiqumHLUuXbi
	 nkTj8sa2f5CBqMU4S/T/ygLNX0g/ywxtJLNGYh+Rbrgb/p0ar0p7jsGww9wCehWWfScQF
	 FUeGF64RhLhIfIHbOwfDC4drjC7VRQgrJcJiybtDDvwp8EdeHc8uzTSO6cWQ2a3BmluQC
	 hReLqvMClVXEWIMOMSp91h4zJrwM0GiTD5Ci28JFeALTAq7DbxPFienfY9OYEbArYBqWu
	 OKxui6xHT+V9VufOv2ZFJAalsX/kj+SEe710tBtkanWPJRLFQrUi4oeuuUwVPsQqF5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 194681F00A10;
	Sun,  6 Dec 2026 11:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796556293;
	bh=qks+Z/em9nbTj5JViBzHc4+FMC0Sj6CJl1iv2sSYsYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UOphvD0ser+VnpEd3bF3sY0eJLFo0WB6y8QBs+DIK0IrqubiWaGEAeJpaWth7FJlk
	 hvHgtxG6TT6RyKkpGzK0adfFi4HbTuwYYBqNjqQ0W8KYeEZB6aHw9/N5EvVhN/xRCv
	 NCsCV6DgWAOaM+CZAl3WpXRnvXYRkY2Hdy4JxWf+N4FqmnrSNjgR3u5LueD2U05LZI
	 3o5xGGjgM3CYJ55rWt7c74oXwqkprUCZHG7aGfX2psYdO4YdD/HUPw+vcnkwA8fSKV
	 tmao9xxZLWAHq98MTiGlyPzLtBg9wwjWWQ0sj/OwT4vGtdCrLJlo8sVd9sFRCHIBzu
	 HPNaYZXlQnKmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A8FF5074E;
	Sun,  6 Dec 2026 11:24:52 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Sun, 06 Dec 2026 01:16:45 +0100
Subject: [PATCH 2/2] drm/nouveau/hwmon: hide pwm1_enable and make pwm1
 read-only when fan mode is unavailable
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
Message-Id: <20261206-fix-gp100-hwmon-pwm-v1-2-62f07d557329@tuta.io>
References: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
In-Reply-To: <20261206-fix-gp100-hwmon-pwm-v1-0-62f07d557329@tuta.io>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796516212; l=1498;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=W1LWfppzmr0wNHpwJTZNNxjbrVbi6rlez9IHxsz68TE=;
 b=k3vocuSMZOfYHVvwl+6P2iQSPFLG9VEh60N1AXnQlSNvOgb/juwlbadYbGsQXvLW+rKAq/k+K
 SL0Ui1q/iPmAp60omJwENFscRAJRU3i+LWIZkQ8qjcAjLrf5RXQeQf2
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Reply-To: jakub_ludera@tuta.io
Content-Transfer-Encoding: 7bit

From: Jakub Ludera <jakub_ludera@tuta.io>

When fan management is controlled by the GPU's VBIOS/PREOS PMU
firmware, nvkm_therm_fan_mode() rejects software mode changes and
leaves NVKM_THERM_ATTR_FAN_MODE at -1 (NVKM_THERM_CTRL_NONE).

Exposing -1 through pwm1_enable violates the hwmon sysfs ABI, and
exposing pwm1 as writable when mode is -1 causes all writes to fail
with -EINVAL. Check NVKM_THERM_ATTR_FAN_MODE in
nouveau_pwm_is_visible() to hide pwm1_enable and expose pwm1 as
read-only (0444) when software fan mode control is unavailable.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nouveau_hwmon.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
index 726397ab035d..264b1f028d47 100644
--- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
+++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
@@ -297,15 +297,19 @@ nouveau_pwm_is_visible(const void *data, u32 attr, int channel)
 {
 	struct nouveau_drm *drm = nouveau_drm((struct drm_device *)data);
 	struct nvkm_therm *therm = nvxx_therm(drm);
+	int mode;
 
 	if (!therm || !therm->attr_get || !therm->fan_get ||
 	    therm->fan_get(therm) < 0)
 		return 0;
 
+	mode = therm->attr_get(therm, NVKM_THERM_ATTR_FAN_MODE);
+
 	switch (attr) {
 	case hwmon_pwm_enable:
+		return mode < 0 ? 0 : 0644;
 	case hwmon_pwm_input:
-		return 0644;
+		return mode < 0 ? 0444 : 0644;
 	default:
 		return 0;
 	}

-- 
2.56.1


