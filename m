Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410789;
	b=heuPM4LuZlBGNIWvyzv0KYLlZk16x6005r5wJbgdwv1ErNGmqQxI+FFBNgkocRjmeclb
	 bRRJ9tOxmr9JP4aiqGlJ/5TSkzXz1GBepR3Dg2T+hHWDlPGXJVAt1BEZ3PTFag5BkA/qL
	 /WoE1SCYxJvEYqWDHBTA5YT9xuG8wsRtIn+s+Ii46+fUkwqgOzpjDYua1Ns8ev0GHiin+
	 mEJaE1at04xldAKnzS/q3rmtCCI5gfYfJDX0w3eJ+4L9JLTIPukKr37f8uoQUQ3l2oepr
	 E/Dh6/kHnWFqqohrEPp8i0RS9xb2rAC4ujHkYL9gSmXwZBAs1Do9JSMnAfxh0IxmRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=;
	b=H4/7PAioZE5w7OMCEtLG9v1DVrklWyoan1alkaWbXxRfLTfjXGXVlRZsGZnc0hJpS2yx
	 5JId5u5htobOwuBTvUtJQtIJssSx7u7PFqKpmAdHu7cErWZ7ynWO9EeC2A86iqUGaz9Ny
	 mowHgAFZ8vKSsXESCMLfq57P6Km9547v+ZJua4Vyxa6o/NI4Z2q+2qy9D2pslUEwHLhVE
	 uPHlGtq2snq9S2eSr6sGf/p+VtpRyqDmS2SBJuwrYA3kHxBp713ZPh822K1msaVtGloa2
	 1pdYdGl2p/BFMeq0/FZ9J6NZn5GrmSbVriKd/CaBBPTvAUktp8abDZaxBpKn56gZ7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QNFp+A6O;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FC8606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QNFp+A6O
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso829455a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410787; x=1798015587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=;
        b=QNFp+A6OGEvPEEimo5oGLMho5wJl4s+QnAfuA3MdpbFk5elzm+hsdG/u4d0jeTd8xE
         qNd80ShMs5PB2QGhaxuMNTnygtCGEnBOCmsEnMoJzugm3ecnE1o85sqUnqcHBLc5CCI6
         Cdv7GYp948A7vAw4kckdkUrrXLxGW6JACH07I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410787; x=1798015587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5RFiZF93B6anVbPFj1hbNDcN878vBdcVIYhTOcghrs=;
        b=baxJTuF25sprcgUCrq0myPv73hPEjR73KiraZU0XJzwISLgrUtSnPVqJLccCQ/tUuK
         Wae6xLAcYHBCLk6a2WuHGj21GLxX1Fqhnp81ErcKCArd60S/btLtD4Mbmc7UGaPXhhnS
         02Bfc9LxOBnaJy1erVJkTccH36sxa2BJLPdQpu9zravOLC6WHvuXsHPs5ABDWGn2AGCm
         NFFIVbKKzOCmD+R+GNkR/CubKLG3xc/b7A/vZwT0JGO5O0GDykdLmHdvb297NeXcInDm
         y+tI+HF+Up4NrcMvwr61KVv0QmVMlQY1288acqujPNDlZOWe21rm+gRHeHhhMvMyQ1n2
         qJfw==
X-Forwarded-Encrypted: i=1; AL+hErG0lAqPfWFYKzxArhl2IG4EyW8BKHtGfZPmLkbQrCfwnwO9poIWIhJwL5fI9ANMyiMwdoI+7kmQvCijxxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvqiFl0UdHieQpehWzpEhX2rkbClbKvEtTdjqWrxfsc92drUNY
	78PB+dXJjlMonVsUMAHIj8sfMS0AAZQOFJH6roHBTfLdkvAMTyPIZX2Ixoc/8es7xA==
X-Gm-Gg: AZFdTZe0l/LdjIEWvJ44sZSdN2tiIcCDjLz60FKf2g41SrLLhh+zGqaK0TdSBVZnZMs
	yG/wp6nGUuAL28RmdEyb4JEUPR+874A9AIHVizZgyLj+2eSjB514TgpkGolHDOJIHscruvkPTIX
	HFKPFZk91/rYGUa+U0J75jWhxJPQMAmCJJ0VejyLAu0mX5yVcEqkdU3+f+pC6dyXNT/gQw5hp3W
	ZcLdepBEpA64v+rEBm77+fgObv4a5NxKWbIRgM0ub75PtbWH76c5cYeoHDZUWaEfCQ5hmlxVwKY
	Qesww81IQA3yKH2diHehOlrfEgUu67RxIBrbgs+d9SzeD8L2WSnUy1iBO4/41GPJJ/JI0mcRJg3
	okOThejv4DTCSkC25H2vQZi1rwxtAnFFAnF/mr/D/yIdE477kaePT1NVgF+GbpYf68hhxUlHNQQ
	eWHNXxSCrQwjChfVyOQrmC0pyQNv/C57OVIwkGBaoBGvc3TIizg8ZT1H701HarG39mQq9E6BecN
	FlMVuwfV1kZ9RZQzLf+qSAdTB9vO6SDvkDgdU3EfuXISUuGWW4tnpunD86Mq/V75nT7BkqAA2Qd
	zxZwzyQTENce8/sB1jGm948agIxEeqUIfyfyb5GWiYNtckk8tdQCA/GAdJ/n/MW2HPwyNKmHNXX
	+LYVyXQ==
X-Received: by 2002:a17:90b:39c5:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b94c96d42bmr1145681a91.37.1797410787102;
        Wed, 16 Dec 2026 00:46:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94aee8acdsm1589287a91.2.2026.12.16.00.46.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:26 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] drm/exynos: Fix interlaced VP scanout validation
Date: Wed, 16 Dec 2026 16:46:17 +0800
Message-ID: <20261216084621.861491-1-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

Hi everyone,

This is v2 of the series fixing interlaced VP scanout validation in
Exynos DRM.

Changes since v1:
- Moved hdmi_mode_valid() to exynos_hdmi_encoder_helper_funcs and
  dropped the broken connector->modes fallback loop in Patch 1 to avoid
  desyncing the HDMI PHY from Mixer and to eliminate the unlocked
  connector->modes traversal (Sashiko AI review).
- Updated Patch 2's commit message to drop the reference to the removed
  hdmi_atomic_check() fallback and the inaccurate claim that exynos_drm
  does not call drm_crtc_vblank_reset().
- Tightened Patch 3's mixer_atomic_check() to require fb->height to be a
  non-zero multiple of 2 * fb->format->vsub (catching 4k + 2 heights
  with odd chroma scanline counts) and dropped the drm_gem_fb_create()
  description from Patch 3's commit body (Sashiko AI review).
- Link to v1:
  https://lore.kernel.org/all/20261215072415.2975393-1-wenst@chromium.org/

This short series fixes an out-of-bounds DMA read in Exynos Mixer's
Video Processor (VP) interlaced scanout path, reported by Sashiko AI
review on "[PATCH] drm/exynos: Switch to drm_gem_fb_create()" [1], along
with two prerequisite atomic state-handling fixes that prevent the new
validation from being bypassed:

- Patch 1 moves hdmi_mode_valid() to exynos_hdmi_encoder_helper_funcs so
  both mode probing and atomic modesets validate the HDMI PHY pixel
  clock and reject unsupported modes cleanly, and replaces
  hdmi_mode_fixup() (and its legacy connector->encoder scan and broken
  connector->modes fallback) with a minimal hdmi_atomic_check() that
  only updates crtcinfo on actual modesets.
- Patch 2 moves the MXR_BIT_INTERLACE flag update out of
  mixer_mode_fixup() back into mixer_commit() using adjusted_mode->flags
  and atomic bitops, and switches MXR_BIT_VSYNC in
  mixer_enable_vblank()/mixer_disable_vblank() to atomic bitops as well
  so all runtime updates to ctx->flags are atomic and MXR_BIT_INTERLACE
  stays in sync with adjusted_mode.
- Patch 3 adds mixer_atomic_check() to reject interlaced modes when the
  VP plane framebuffer height is smaller than, or not a multiple of,
  2 * fb->format->vsub, keeping both top- and bottom-field DMA accesses
  within validated buffer bounds.

This series has no dependency on [1] and should ideally be applied
before it so that the drm_gem_fb_create() conversion does not widen the
out-of-bounds read window.

Note: mixer_mode_fixup() also mutates ctx->scan_value during atomic
check; that pre-existing issue is orthogonal to interlaced VP scanout
and is left out of scope for this series.

These fixes and commit messages were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) following the Sashiko AI
review reports on [1] and v1. All patches were compile-tested for arm64
with LLVM=1 W=1, and have not been runtime-tested on Exynos hardware.

[1] https://lore.kernel.org/all/20261209092741.3169037-1-wenst@chromium.org/

Thanks
Chen-Yu

Chen-Yu Tsai (3):
  drm/exynos: hdmi: Move mode_valid to encoder and replace mode_fixup
  drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
  drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

 drivers/gpu/drm/exynos/exynos_hdmi.c  | 65 +++++----------------------
 drivers/gpu/drm/exynos/exynos_mixer.c | 56 ++++++++++++++++++++---
 2 files changed, 60 insertions(+), 61 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

