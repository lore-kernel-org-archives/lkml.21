Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043472;
	b=AqzsJSfxtAKqjz9kgZ3nbx1/Vr7sUNADVXmprRu4kdqDZQ69OIHkrYD4Uu+8jaYsZMCu
	 eL67zOuxiiduLfy6BJze/OGst3+IYyChJDymtj6ZgdaVhqGNyx7OGtF21Fk/geCmLDZFs
	 fCFu86azhNnhN+plg/JKk7vLahrqRKEr7NXMEhElhbKfdUb7GTHKHuU3bhBku2ctmGDFa
	 4px7AckquVfbkBcKI37GrN7wR8PIVZ0ExXQg/YzXjdyJhtzJOAsoxqtHhEAcRQ4UBkkz0
	 7/xmLg5ibMy7tqe0zDVgoJpTEvY37a6+6G6XZVrDPBhhLJNfkQDMVm8yg0x33M1Jo3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
	b=dJ4bYB6qhuTVF1ug8vHCDGmBa7DhlqRNF6EOs72XH7V3I/GhSaFeuGqJhSXHliEDwTSc
	 DYgCQBRna31L7zfk1OvsDImKEFv1c7vy1GaHHXtHAjmzogTPCM8usGkf/Ln4tMAxKj9Lb
	 gSPmGY7Kqca671OIhaOzvf9xBzj4FByFVLNpvPqF4emR8MZI4M2ByMPxt3ISJJaf7cM3e
	 yQu2CVPMtKARFOhCz8lPkp0BnUT0fmMMbBETQfT3bZ10KDKs/NLUZaJDzPhut1M1+P08a
	 9Eq+HDTjaczpp8UGkyKlnQQuYHgW+ykj7n1pa3v5/UKno8JjO0Kgn7JPwefPcyjiPUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9vYW6qn;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2CB606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2CB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9vYW6qn
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8665653f0b6so1293360a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043471; x=1798648271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
        b=w9vYW6qnv9fBQVt0cReuEfALFZZzk+OzPbESQ8uB4ZKXQ+TERsj6W03a4HDf9n47MD
         6Qy2vJn+jNQsdulhp3MRZH9e4SCd10hooNeNjfZ215mH1lTtNcfwqkFhPnUn0GKH/eoo
         IYeq8KEoX2DLtM4GeXU+3Jis/lnlfrYnFXuQv+7lRyuDvDvtFndGLjnpmUZ+Iq+HArme
         nEcSyd9e22cIBV2q6M6Pjl404dEhvRT1lIZMStTU0VpCExxMMalUDkxp0wMtwH3R53ky
         PYRmjW3+DUeYfvHVm/gFdi6O2NCSNUkMA9M4BkhFDfkcDU5inctBaDDqOv6ffHtYKK9h
         luVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043471; x=1798648271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2uMI/2VngWXidm/4Yu4kIGWhFUz9TN5v/gz8LjK5KKY=;
        b=Drdad7r/MsiHBm4/4YDTPkpuugrAipRkuxxh0hiS3d06ntBeMf/Sie8/USNeUdtXGm
         7xwB4oOQd2W+7UIm/wmPv0aMM6UxPbdJqhrMKAvwRpTWu7kHlUluXy3ABmYPA8SYC2rX
         wvhWH6Q6/dowtNcEQpvkVKKohEDoOKHCKFhUp81IDnMmn0Yl6gW49fOrrOISOdpHDjjT
         2q8iSJoCiatw8UQ3C+SC3lM8+wJcuUnEvts1L5CX/Ms2dnv1FxcKgfF78hFgainZbO+F
         396z8+rwgqeqTokjE1RYeHw1J/4iiarlywKolQj+bopOjBei7t1gA5AtAohuvZVNBNp5
         fFow==
X-Forwarded-Encrypted: i=1; AL+hErHpZNR3K42+dq5m5itGKcy/Jk8j+wUkzC2R/2iXrOgsMXrdGPy+WtfWbT6qAT7GT++A30w7vTYb548Uh3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5eEpN3+bhjJgXL/zp0zHPmhIAtq1kTmfTWHKLWbLdS50gW9wK
	rsBXXUTl0mA1edYBCDE9UCZGfUZafgIyI1LZpUCHx1996rc4PIBxNKva
X-Gm-Gg: AZFdTZcIesHrMq5J3+uVtHzdrt63rywPgReBYbC9e0pvItpysHkIfWl+dFJwM0ZfGO4
	XzrKiWMbbeE+5hXAyQ4TdeIIAcMiZxmgFWBj5SSg7aZoedllUbZh+3awNyzr0/H/oj7fkPoBS4T
	0WF7g9E1qQMZhVnR4UxU71unJKWyy9njVc8yKVkbICLI77tlCPM8jm5OAcgu3HH0TO34vIUtDhj
	0Rch2CxHMw3ZT6g/P1cT80SAr5M6KuGdbB/1fyWjU2sU017hppG2ZkTOHEezPgQPTgM5A0DqEDx
	jGNZcxguNoREQBOPGryaN9U9P8k/59TUV73BiBpBN0/dplG8X+m/NN7vtpyreeEc4nWsy0afnxr
	nDweIVjhU4M+veHfTz4zsRWt+y5ShZ95KSveAhwNtjKckdSwGua5qzPdNOazOIZViXxwZ75jXyg
	4HPpOgYDnwYQ2UFJPagasQhcTYKBRd4qAUfeVkpd6Ql4F5uwn63iIKaZlbxRqgRiLwaqhJA8Fx8
	AFCcDc5CkKNF97GFlHbiPCkG+RThN0ugGj3e50mTeYRUDXftJTnv2rY0eYULDSJRYeFwOXpVCrr
	Zm6W1+JeC9fPq9j9INlpJOhspNMn4YU7C3uJPTUvdQc5y7UpFgHwrdrQ8tAdhJIVrzHSYoUCqHy
	G28s/D4bquASJG0VU/2Z9gS941SC/UVP4p7fCABxjlkTdThu/GJeBkz21SbRV
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id 46e09a7af769-86683fee3f5mr4930049a34.8.1798043471037;
        Wed, 23 Dec 2026 08:31:11 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm14525555a34.5.2026.12.23.08.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:31:10 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Joonyoung Shim <jy0922.shim@samsung.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: fimd: Check vblank support in IRQ handling
Date: Wed, 23 Dec 2026 16:31:07 +0000
Message-ID: <20261223163107.3461293-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

fimd_bind() sets ctx->drm_dev before it creates ctx->crtc, and
exynos_drm_bind() calls drm_vblank_init() only after all components are
bound. fimd_irq_handler() checks only ctx->drm_dev before it calls
drm_crtc_handle_vblank(&ctx->crtc->base), so a frame interrupt that
arrives during bind, for example because the bootloader left the display
running, dereferences a NULL crtc.

Only call drm_crtc_handle_vblank() once vblank support is initialized,
which also implies the crtc exists. Commit b846350aa272 ("drm/exynos:
exynos7_drm_decon: add vblank check in IRQ handling") did the same for
DECON. Unlike there, the wake-up of wait_vsync_queue stays outside the
check, because fimd_clear_channels() waits for it during bind.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU on x86_64 (COMPILE_TEST) with a test module that
keeps the registers in RAM and raises the interrupt while fimd_bind()
runs: without this patch the handler oopses with a NULL pointer
dereference in drm_crtc_handle_vblank(), with it the bind completes.

Fixes: eafd540aeaae ("drm/exynos: use KMS version of DRM vblanks functions")
Cc: stable@vger.kernel.org
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant; I reviewed the analysis and the change before sending.

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 1c78a3a0efab..5ba1998cff68 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1097,7 +1097,8 @@ static irqreturn_t fimd_irq_handler(int irq, void *dev_id)
 	if (!ctx->drm_dev)
 		goto out;
 
-	if (!ctx->i80_if)
+	/* crtc and vblank are not set up yet while fimd_bind() runs */
+	if (!ctx->i80_if && drm_dev_has_vblank(ctx->drm_dev))
 		drm_crtc_handle_vblank(&ctx->crtc->base);
 
 	if (ctx->i80_if) {

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

