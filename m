Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319463;
	b=TKEaefo0iK6jPRkzuBAH0OC7mLALb605GPNXrtRxdlPToqhDgJO4dUTbi6qqkRu2ZGkb
	 dEqPz0NFXtExVbifXLtzK4RiEW3KrMKqJSkvIuU12Yn0LjvZs+FxsRpybTMUrt39k+rUw
	 Yi55DbQaBte0hBRm/5IrtMFLRNWUcDcrs48VnMqihrLseKnVthb/O6QIv5BMEn3yOl0Op
	 YlYiZSfotDkoq2OJweQShP0NBR9tOclUNXhlxgPI9QUedj30ia5Gp5Qs+Ja27HQLrFRKJ
	 Db+ocHezX0X9pYVIoZ2Q8F2V6wY4d3gmrl8r4E/ebFQHEMRqorS8QcuYi8nGq+d+KQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
	b=Lb6YydQEITSQATcMlSlBEBgLlSrCsUXsye/PnJhEWPpvi4ESq7Uw6rk/oJjOtprk+nLP
	 3gCTZeDsyYUEeywrI5HHdfjSIt5QA3JizplzaTnlBtclYVBy12snATt8B3T/lPZXhfUZw
	 nRzlbJ4i9nkgzM165hggWYSWyfldNLyfF2pM0Ow7ZbHJdrpwS8KJOuhV8CPGR8xKIYmY8
	 5faoeEVB4rSTVC9RS114u6DuMdv/YygF5Om2kxf2FXXokiU3TIDJjowxvCzLLkU1tsbf0
	 s9JAcHhasbiOUSxf/mMSarFA4ZZhoNmz3b/aKxb6U9VUidk3l/knzvydVFFjOC5nC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="Ci/blWst";
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63551606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63551606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Ci/blWst
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b439e37813so256012a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:24:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319463; x=1797924263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
        b=Ci/blWst9p4DtwidW2MX42C6giOOxc57MrPENJ/3ObBJmukaGMR9kYRQN+BwdSQGsn
         NxZS1E+alc066g4YN41DrusHPsUTGIciFP6VmsCgAPMyqcJGlfY8P0MUB1bBQzPYzxpa
         XDwGhJMQqC3ceN9iOYKEDN+McSbFPXXcLsiqI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319463; x=1797924263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3s/c7GgR2tXHb/9oYUwGNMt8Bcw3iXMRSrLFyupQvdY=;
        b=tJ+9tt9f7RFFHhUuwKuM/EXno4JhfcTLsQsKA05gembINnstww7m3BcrakJMPESB+H
         4MLg6Jh/1RPR4M3C6wnuiG7LPYF+1cdjHTbttmlyLYXfxAjITxfRpXH5JUacKL0modSu
         z3mjaLCAABwd8AIlDCcH0CmIW4UKkVV85aLnKDsTVr/xf3xT3Fdawni8EG0gETdZgz1O
         XKKr56xXyYVQ3eFl/rX1dkAZamjKLwcJZk35sYbvcgE3kz5J9Zc3KIHOvBuhuNwCrIFu
         0SZ75EJ9JEn+pVgXPg5zhVS3E5rdFLT0oHYz0TSj1f8VRfPHyFU3QWKw6jI9KLvTgQme
         9ILg==
X-Forwarded-Encrypted: i=1; AL+hErEOlroBGQO9dWmyh49EsXpCglim8Rj6M+hAfMiGbHTlpEWRdtcbZ54vG/+u53q1vNmEr0Cuhu+2IswTb7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgo2xyMAeLaYSSXVHRwSUXUNrgHLChQVJTgMbwhAn7vRR6QbGn
	LIcI314sHtkEP1IX728p7Yn980WMyVQW2Ai2Y3b9BqH9XpsngiCEEWMrlrQSacbfcQ==
X-Gm-Gg: AZFdTZciYM2ItWAmtoymascXFzgFfE12LnYC0nFESowviFjxHf2Jc68hsE6WT6nDv/1
	cux8+fG6zqV2lR+jY2jZgjxdHEHctPlGN/Beiob/BMJN9eR0TmALrzE87e4FcsUwGCRn/TPzRB8
	lOldY3cu7mHTaC1mjqh+zL038qOVHMcBOw0aUheo0Y5cWxt91/jBPam0AVa+uHgFy8ZeMbv1siE
	wQ4jgwoOWUPegf0VOKhQFxbAtifOOeaG/N76cmxztDQyvwAi36+IhPmFL6b70twuws1YplQLtO8
	1n7BSZPa52mWaC+WEedwaXqmzxaMQGxo3FNW19+RxQzXi++Q2hfx8xmctK5Cqrh+dG2+nd2QExW
	ywnQGgSmopKNNbpnTwS82RW++Nyf7VqF3plTT1pNjzls2IcVLeGFADfQhrlUwVG/H3U+nodT3Fe
	eEzlxkq5WTmHX1rDilloawiJtyocctu6ngibtYqm9jk0BLkKp9NjoYO3NKxZLhMgPnXd8oCAcQX
	QKLWtAIsgCtSCGAquYKGD5b+Kw+QRiu1N9QJS0M1nMBzOO1i0sUAqqNY03c3xwb1xb7Ygq4J7h4
	Z2KuBW5ByZnh4Vq/MDSdKTelnSW4tqIo/MubuXM9SMf5rrdCY6R6jX0v5Ivx+Qi7AcFBT2dsZ7b
	N6YWiF9Y=
X-Received: by 2002:a17:90b:1643:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b9314e8893mr1273023a91.58.1797319462534;
        Mon, 14 Dec 2026 23:24:22 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509cfbd50sm9803115ad.73.2026.12.14.23.24.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:22 -0800 (PST)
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
Subject: [PATCH 0/3] drm/exynos: Fix interlaced VP scanout validation
Date: Tue, 15 Dec 2026 15:24:11 +0800
Message-ID: <20261215072415.2975393-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This short series fixes an out-of-bounds DMA read in Exynos Mixer's
Video Processor (VP) interlaced scanout path, reported by Sashiko AI
review on "[PATCH] drm/exynos: Switch to drm_gem_fb_create()" [1], along
with two prerequisite atomic state-handling fixes that prevent the new
validation from being bypassed:

- Patch 1 converts hdmi_mode_fixup() to .atomic_check(), using
  &hdata->connector directly instead of scanning legacy
  connector->encoder pointers and returning early when neither
  mode_changed nor connectors_changed is set so adjusted_mode is only
  modified during actual modesets.
- Patch 2 moves the MXR_BIT_INTERLACE flag update out of
  mixer_mode_fixup() back into mixer_commit() using adjusted_mode->flags
  and atomic bitops, and switches MXR_BIT_VSYNC in
  mixer_enable_vblank()/mixer_disable_vblank() to atomic bitops as well
  so all runtime updates to ctx->flags are atomic and MXR_BIT_INTERLACE
  stays in sync with adjusted_mode.
- Patch 3 adds mixer_atomic_check() to reject interlaced modes when the
  VP plane framebuffer height is smaller than 2 * fb->format->vsub,
  keeping the bottom-field pointers (VP_BOT_Y_PTR / VP_BOT_C_PTR) within
  validated buffer bounds.

This series has no dependency on [1] and should ideally be applied
before it so that the drm_gem_fb_create() conversion does not widen the
out-of-bounds read window.

Other pre-existing issues noticed during review, left out of scope for
this series:
- hdmi_atomic_check() still traverses connector->modes without
  mode_config.mutex (which cannot be taken inside atomic_check due to
  lock ordering with drm_helper_probe_single_connector_modes(), where
  drm_mode_sort() mutates the list after dropping modeset locks);
  exynos_hdmi and mixer_mode_fixup() also still read crtc->state->mode
  rather than adjusted_mode in several paths when a fallback mode is
  picked.
- mixer_mode_fixup() still mutates ctx->scan_value during atomic check
  (orthogonal to interlaced VP scanout).
- exynos_drm does not call drm_crtc_vblank_reset() at init, allowing
  vblank enable/disable before the first CRTC disable (mitigated for
  ctx->flags by Patch 2's atomic bitops).

These fixes and commit messages were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) following the Sashiko AI
review report on [1]. All patches were compile-tested for arm64 with
LLVM=1 W=1, and have not been runtime-tested on Exynos hardware.

[1] https://lore.kernel.org/all/20261209092741.3169037-1-wenst@chromium.org/

Thanks
Chen-Yu

Chen-Yu Tsai (3):
  drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
  drm/exynos: mixer: Update MXR_BIT_INTERLACE in mixer_commit()
  drm/exynos: mixer: Validate VP framebuffer height in interlaced mode

 drivers/gpu/drm/exynos/exynos_hdmi.c  | 40 ++++++++-------------
 drivers/gpu/drm/exynos/exynos_mixer.c | 52 +++++++++++++++++++++++----
 2 files changed, 59 insertions(+), 33 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

