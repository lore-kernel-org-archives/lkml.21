Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957233;
	b=C6Gg4ELmv9Zdm9cbbgbSwf/gQUhTYeQ5V5qpseuPqmuJ4sAWexPmScaMDApB31N0O7YP
	 xt/E5ALyCdKUcq92AeaTfkgYvlc6xAvr8YfpIboEHEp4IScCRXUHyv4h5wkznZMcMUxpd
	 ItdLyiRT5a+jx/Zcyuttf3P1vFW5kC/wQKyqO+Qf99aKZRYEMXRl+9zXjNnJlAJCRggQT
	 KbndRWIGboJSKC+Fxbo+7wvfFjFwxde4WxXZMNjVZWtuYRlEm+ZL2w6kvJsQb+lrpfsOY
	 hFHpNzopKVn/Rnhpoj3pGBE8ei4SnBQGxtqG7tAj4aqxsL2D6XlzdL77Zw8qv8Q9c6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
	b=RoT5EVcdSE+B6Knhf6MBEPuNHKWJTPUJMpjnp8LZDx+poEvEu0IWqKb2kJOlzGYcD8LC
	 DfdTi108iV6l+cFfpozbos1YHD1Fs2JlEcfdoSZgHD+WkRE5/OWEg5x2AvupCXQqfVgP9
	 Ax65FrItsMMkM8q8IyjKramAk9G2UK0f+zcCAsUd739hrHumdAAFjpnfR5x/eMmyE2tlK
	 5JDTaNXWHWbN5znX1DKwnn0wdGLAY+Lz2ryDaAvuLSsP9CGTNIeegEwF5rC7rNPyQfw7i
	 KlNTaZEgpjGoH4nWMNrBLy3g1yoKIuPkVyUizcNtj2ffBPtd7uy4DiTMDugiU+dF9gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6WXp1F+;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9349C606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9349C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6WXp1F+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so74698325e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957231; x=1796562031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
        b=c6WXp1F+p9s9niLI47cIvNDcBc5o+SNy02EjrGVFt9Spv8HzaxhSRAc57/TDEnlAp/
         KLeDZ+cIs2ggd3PkZ0RctK5VaMc9NciriFbKpJ7PjJPaSIKl+NiBN/UUIW9zWv43Ll+R
         FG++n+o96g8NKNaL0ugcuOu1M00BqCvuNLJbXN2V8rGIUOkMcuAxqQ5apMkeTBxIeMqI
         arq0CV0QnVBYxerAzP/OjxOsYYaV84tIIzssyhBh/ilJp4nMWcMKki68TznXJ4n9YJ6a
         gDY17jMJIF3hxTN2oeOaTXI0QW3lj7Y6nUuWLTpgVjGZDHg3RSdG9PYRm0/oNOxoHEZE
         353A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957231; x=1796562031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
        b=YX9dKWSVSi+nwqQ3W2fu/xlnsZ9/vHI6ciQb1AAPyr5ubuSYR/AMjOq+68g1zpNvw8
         8uCqloX1Fu30lyQSBTWkpImnUyjT1P60mqbC3sCy4ZnC8t7uGAip/0JzjuhbaXmBtntO
         ldjp5n/BjdZ0cAebJxxtInSPYOdeB5wen4/kpMeOjx81DFNNwtmKOoUoWvk8XFWWSHyV
         AW0tnQFwEE8QIW2oZGGURHeW81RqHGlleMwd8WyY0WO4obNHnzAsrNRDetOE//16zIqO
         BGZOgX6b2bNJEBM2uhlqvr2WTGAmgv+a41zRS9f37vw53//q+q1qNlI6YYNHaf7TPg2T
         52Zw==
X-Forwarded-Encrypted: i=1; AL+hErHzW2HDbudTt5rEhxZ1LToljEFum/Hc6wGC855cGd1Zp4N/g5stpxB4wl7v4/hIH1osTlm1Q253YPrOxkE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QgKEbL0I4DpqijKKoXb7Wd2qHsmcaCTEPQgiMat7gaLf7w9PD
	MJlWFC6TbFdfWwgbPMT2oMdyU66m99+xHR8SsCgWLhCTHNrXQa/Yl6WM
X-Gm-Gg: AZFdTZdvo0Rga4MWhtfDET3viBRDl/Qvcnx9OPnSUUmb5A0WfpMslYTwxC9B2v3Uf5u
	8voobX8qsZF2WQsI/FlPakUcBbEaQ/gSZN78lSE0WLbCAxDg6vZjq5CI+lBWC0uMyI6gwgaGL6/
	kM4JwaUzpTNRNWwQoy1XvPZDJ9K5ZzQ9hPPNl+HQ1xyMX5NO2zPDqv1h4tA7HGm6GIa2p1gJWqs
	GqYdc+hBCmgXZy7hFUr0M3bENVYnVJxbzUNmMjzqT+OF8f886GHq+iipTFonCmYwOuoJ3i1dB3+
	5WPjSTzlnFLpk8bihvD+G/Zj3M+89S0VT2rsS1CY+bgYLt3MfnPcUbNatP59JxdeClTQdSBeuza
	WhfmvPO8HvStANNOp7kSYcXPKmKAmZRuakgr0gAzEKFyo0xe2SFMHYtRd4Wfwasd3KISvwBPdjE
	QIq+SPzCy0AFhwy2yxhkkUgMNEK13jVWoT9jdQfmiaW+tEKQ3yjl+QwiLLrm/cKX8skVvE6QTc7
	r2KgZqRnM3lqmcDwZgFjuIpx/OyUXjRhcEUQ/wpirdwkesKbjr2aYd/tvaGZXRAHeictsUmg7aq
	HgXSWQaVuL/OG7U6CaJYlF52855ta3hnaYHiGmzHphMshKITATMyo4ehKm6NjpMPMXESL01h0dr
	Y
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr647839025e9.15.1795957230745;
        Sun, 29 Nov 2026 05:00:30 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:29 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/5] drm: mipi-dsi/msm/panel: add DSI batch transfer and s6e88a0-ams452ef01 backlight
Date: Sun, 29 Nov 2026 16:00:21 +0300
Message-ID: <20261129130026.581466-1-vlwwwwww@gmail.com>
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

This series adds multi-message batch transfer support to MIPI DSI and
drm/msm/dsi, together with its first user: Samsung AMS452EF01 (S6E88A0)
AMOLED backlight support.

On video-mode DSI hosts that must synchronize command transfers with
blanking (such as Qualcomm DSI 6G < v2.1 without hardware DMA line
scheduling), each separate mipi_dsi_host_ops.transfer() call waits for a
full frame cycle (~33 ms at 60 Hz).  Panels whose runtime brightness
updates require multiple DCS commands (e.g., Samsung S6E88A0 sending
test-key, AOR, ELVSS, gamma, latch, and test-key-off = 6 packets, 80
bytes total) consequently take ~200-230 ms per brightness step (~4.5
updates/sec), making slider drags and wake fade-in animations visibly
choppy and spreading AOR/ELVSS/gamma writes across multiple frames.

Qualcomm's DSI CMD DMA engine natively supports chaining multiple
packets in one DMA buffer by setting BIT(7) ("Last packet") only on the
last packet.  This series exposes that capability cleanly via an
optional .transfer_batch() host op and mipi_dsi_dcs_write_batch()
(falling back to sequential .transfer() calls on all other hosts),
implements multi-packet CMD DMA in drm/msm/dsi, and uses it in
panel-samsung-s6e88a0-ams452ef01.

Patches 3-5 supersede the earlier standalone panel series [1] so the new
mipi_dsi_dcs_write_batch() helper is submitted together with its first
in-tree caller:
- Patches 3-4 are unchanged from [1].
- Patch 5 replaces the 6 separate mipi_dsi_dcs_write_*_multi() calls in
  s6e88a0_ams452ef01_bl_update_status() with a single
  mipi_dsi_dcs_write_batch() call.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, DSI 6G v1.3, rev C
AMS452EF01 panel): 20 consecutive brightness updates complete in 705 ms
(35 ms/update, ~6x faster than ~200 ms) with zero DSI/MDP errors and
smooth slider and wake fade transitions.

[1] https://lore.kernel.org/linux-arm-msm/20261129002512.993570-1-vlwwwwww@gmail.com/

Stephan Gerhold (1):
  drm/panel: s6e88a0-ams452ef01: set prepare_prev_first

Vladimir Bely (4):
  drm/mipi-dsi: add multi-message batch transfer support
  drm/msm/dsi: implement transfer_batch using multi-packet CMD DMA
  drm/panel: s6e88a0-ams452ef01: move display off to disable callback
  drm/panel: s6e88a0-ams452ef01: add backlight support

 drivers/gpu/drm/drm_mipi_dsi.c                |  98 +++
 drivers/gpu/drm/msm/dsi/dsi.h                 |   4 +
 drivers/gpu/drm/msm/dsi/dsi_host.c            | 187 +++-
 drivers/gpu/drm/msm/dsi/dsi_manager.c         |  40 +
 drivers/gpu/drm/panel/Kconfig                 |   1 +
 .../panel/panel-samsung-s6e88a0-ams452ef01.c  | 833 +++++++++++++++++-
 include/drm/drm_mipi_dsi.h                    |  21 +
 7 files changed, 1165 insertions(+), 19 deletions(-)


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.43.0

