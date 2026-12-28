Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461725;
	b=Cd7crp08XmRAH6rTnSssczq9+YGSBNQHo0OYCoM3y4vjatASsx99Ak+aLJioKRVJNmz/
	 cVz+sWNYQDVj2Zo+DD9PPkDmdnJrU5CGYLsbHfroFEOoNxh4MH6SOT2F0Rv+D0NkgIwLZ
	 VXNpX8jO7dhkfZ6854X9TbxK7WTlFzdbVso1kSyNLA9ADNITOeGBM3bZYhGvE7xg8GlKo
	 Up29a3gltuipMIpNu/GdS8d/rKiUVNhFgcfOvtsUorCACytovZYeSHzNX4PgVOejY5LpV
	 G969X2thbpiKer401o5oHTmHRDR+kIQzec5lUlTk1jAdJjz6GwTjWgS4IsWS766ELkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
	b=KT5DN67YLwgbWQedN6H3TwABOltGVSGLb6IMHt4l9lbTMzEPcbv6iF39tIhEravbkjHN
	 rmtabGzNO2hDahClEPWHnBPHq4BJWerEyUfvX59sgUL5rK3nfW5dkEG1fXrnMSfzHIWCT
	 jEiDI8+2cCOh04D5k9mbKK1qx2+6R1a8ApUTZGKcjbhL3UmVlOypcpeG+pzVqdB9WOlhl
	 w2Caf4FQov5ja/EolP1ZabK4Xut+xK0aMdTu7qm0NR5NksfFCvfE4ZmifkzcnIBxkO5cj
	 XrLfg6Gra3HQ809CYxyb4IxidaPkn9mYzBsoy80DO7cF6j71DsWY2GZdteQmtYy094Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ib8NoWCu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.66
Received: from mail-lf1-f66.google.com (mail-lf1-f66.google.com [209.85.167.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C62606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C62606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ib8NoWCu
Received: by mail-lf1-f66.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso4756169e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:42:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461723; cv=none;
        d=google.com; s=arc-20260327;
        b=PGkTFzWwU33qu5+IZfK9ZJQefs3ds/5/G/AvdXivA+Az1/ARwaYDemUzRgKzfOArVH
         8tMNFNvAWzR4uJUz2ohNQa8WMev8d25fxQs5flO62AYcWh1hd01z2Ya8Kd559DXRqYtt
         Fs63mGr0UcBetn03tMgpc0QeUZoxYFDZhMJJyQ2oWQ+jhV00UgVy3BjBfs1EyPw4LjQ/
         d99Adn1gpTLl6fIcbUwMs8/HPFV8PaIbSIKq+0S6HUusf8T4k/6yR8BKkKj+PJYekFUt
         oII4P9mhR5mGT8nFmD2uyqFw6MjcnZBQv+4eafTftIUIvxc6SZPeIGiMDI3E90TgjiNw
         qc9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        fh=Pva9LVOdI3J3T6s+n+zUDq0DiK/TwzOW1bb19v/QKFw=;
        b=JzBNZx2XGxGk30UfY9bAnfGB3tVNySPX8XWuhIFD0OQX2fdWr978uiGod/R5u2D39i
         2DaJ0yvb2BBiJ8UEexDT2tTehlVeJvKkniha6B28I0ESCFnqQ+tAaEufM5nLGvO/ZwLc
         PXzySQ6zuZygXr1bNN2Rq4vcjMis9l1hqsNDTVvlJaClWOFj5kskOz3teZVmnaCA3+cl
         ir7HM+yP6d+1TL8fej9oFGh1xfQsRt/6r1hay39R+rgnum3HJZjPhGvIdozLKvxike6m
         TltrI+EWRWYgGOGaU1MxkFyaOuvSlpnCrFT4bG/fvgGBV94h5lK2alFu63/O+lJZ7Ogb
         vE1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461723; x=1799066523; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        b=ib8NoWCut45KsTRHvyDI43qkiWUYuDQzzfc5G6k4bbNLYz4HT6OLhBjF08Tn+WyC3c
         /gDdMxzoGz2WYQETh+mlz7TQ+jKKYs7PIRY2jhXypNV30Hqz35RN5DTFOqvka6Tm9e5g
         r5jv2uViXLkIvzitWulVLoPATpl7OYvsPuxd8y5GWmfb9U54s/X22lNt9/6tixghx5ur
         K+4MKfvbz7DizP2GuL5Of/FY2GedVvyPOTiS2MEWew4d/JtE51j4VxqN/WWmp3QeJtIj
         3cGA9spIJW43vZ+v7S7ctFs4mv9DZKoV6GsCRDMObhIBBi83J6yrjsY00zIS8kRDLBrR
         EoTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461723; x=1799066523;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
        b=AsCyravZn7jLQZBs92iateaDwFRFUkoN97T97EFO/P3FwIYJaONZTMf1iTLfoilMWR
         4XJ89nUUDVmizcWAAYScJhpEsm7skRMf+X/CfW4rpODuPa7Bmqll9sI11k0pzE8GCToj
         72nWCtrY414ccDXd3M7NC3AeMCQOK8+bmoOxY2Cq2xQOUbZrbof+JgrEXea4YemAPgzX
         +wPFpstJBbKkLLHr6E+lqV5alC7i/QIG4qWCkgFGuytRVOGxpfTPyloVeSpCnvfnfUDr
         t6RkVtmnAz685EA0gihRmh1K3QISY7UpQe124OCDus8m5sbTg2pmNIz09HvpUOu7X32p
         cBGQ==
X-Forwarded-Encrypted: i=1; AL+hErHdUSt5+12z5NnFL/JmQ4q974youvIUDapvqvRwe7A6giOhvEHHfCTd7E8d2opWPhe1hv8wEqiQSYyvsX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMFGWu6+tPnfBMDnmzGz0wLe3016jtIKqRR+wHxKWbtRP1muX8
	2kmWDSibcjHZP1dfxmEdfruvyMhpUDN0+ug8OkdSAhFEsvOwPfMa+x4b0UNZGE31yEXhp2CkKpQ
	oFWHTBsE5QGrhroWIPV/5RNYIdqX/x8g=
X-Gm-Gg: AZFdTZfFxbgFqyp9Zv8ydi1YwkXfmCetdENbR0atu8hgSlF4ms9sY9eor0F9XRZQS8B
	MCcOWF63Tn+QVyWtMfSd+Z19fdFgNIz6h4xtKsfkCXpL2w6MLsHIJjO2pqxiGLeQRB+ZPwIss9k
	axoyrug23Kmaaw8Lxq3VOZKQA1VBTYNhmRezxMWsAYoRSdbh/c3t/M3x0za7Bn4JzdIrg/2IkpP
	3LBCp6gOSRQ4+pX7+3cF8ae9du4Ovmnay1gbD/HDQWs4n/qatIwaVkSXadSoc7SylXWtPynRx1d
	DZAqms6DjZ4cqZ7zNOdCRmIvqZwDKY+CojkowEyUTT7QV/dQEyVz3jg9I2xy19+/xuBrbCYEVmV
	48twZETW9KiGIUgza+ZdB996NDERtTi2VyD0QtGP+eOK5fnJZjxnxcjg5KSryafRfrGrdrNWv4X
	Y3WjBr6mENex+qPA==
X-Received: by 2002:a05:6512:1106:b0:5c5:9f56:dd99 with SMTP id
 2adb3069b0e04-5c59f56de8cmr4516603e87.3.1798461722727; Mon, 28 Dec 2026
 04:42:02 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:42:01 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:42:01 -0800
X-Gm-Features: Aa3M54rfOO8SBj6kEgqU30bRxKTd9Saei0bEEjil1E4zOB-fQQnQTtYYi4oko1Y
Message-ID: <CAKoTxXMOZPVn=-gfwvQ8Qh9eTG=1F0yrXmUmqBWkW6qFG91QYA@mail.gmail.com>
Subject: [PATCH] drm/imx/dc: use clipped framebuffer address
To: Liu Ying <victor.liu@nxp.com>, Frank Li <Frank.Li@nxp.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dc_plane_atomic_check() calls drm_atomic_helper_check_plane_state(), and
the update path already uses the clipped source width and height.  The
framebuffer address is still calculated from the unclipped source
position, so the alignment check and the programmed base address do not
match the visible rectangle.

Use drm_fb_dma_get_gem_clipped_addr() in both places.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-plane.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/imx/dc/dc-plane.c
b/drivers/gpu/drm/imx/dc/dc-plane.c
index 62dd0576fadc..35eb5039f5ac 100644
--- a/drivers/gpu/drm/imx/dc/dc-plane.c
+++ b/drivers/gpu/drm/imx/dc/dc-plane.c
@@ -65,7 +65,7 @@ static int
dc_plane_check_max_source_resolution(struct drm_plane_state *state)
 static int dc_plane_check_fb(struct drm_plane_state *state)
 {
 	struct drm_framebuffer *fb = state->fb;
-	dma_addr_t baseaddr = drm_fb_dma_get_gem_addr(fb, state, 0);
+	dma_addr_t baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, state, 0);

 	/* base address alignment */
 	if (baseaddr & 0x3) {
@@ -146,7 +146,7 @@ dc_plane_atomic_update(struct drm_plane *plane,
struct drm_atomic_commit *state)
 	src_w = drm_rect_width(&new_state->src) >> 16;
 	src_h = drm_rect_height(&new_state->src) >> 16;

-	baseaddr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);

 	fu_ops = dc_fu_get_ops(dplane->fu);

-- 
2.98.0
