Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630630;
	b=WbsJOl/A2iIRr1qpADrvdQ/gQPYMcdOYlMy06Sb5lnqWztrx47NTX8p1RoKUpTuFPyG2
	 UewT2mI720tZA6ou9PsFp7ySZjQa8xweFELzLjGA0k8G7Rv6pJaP9Sr3MQI/1uZeYLiak
	 wZNcXaLE6bNk/Jp8+GkPs0Ylveq4K5NzaUINFDBkgq4rQPsYjc5EteahutXqkW07GES01
	 3ZgsTqxzIEmNYoNVuhLapJJYA5iC72wdZRnRAXqeKTeYyhzZXdVswzR3jhrjgpN0KHZTl
	 xxyMBSqpUGag9VZp1oOyIl0ofXVE/irpl2WzIkAN/N9miUiJ65zXsew5sEtj/3KflLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
	b=OuwynjCRiw32vUoDCOECGIVjlE5w+P4U8ad99WGVlHppHS1hV9Brbd39+BusD3FpakYl
	 8dglsDbmaEzl3B5f+a4ouLCyHrVoDR0eg6XYUNgOz3X1joC6pTilYpqyvDQM1yULUvhnU
	 fFYcmANiHC0SJ1LJCt5MFfWBN8A562UFeNj+JVhQpumlBtgETTGQBJfv+2oLj2wgJeGpa
	 dASFaTWq/A2+R56lVnJhjpw0GQSrep73MHSPOPzK2MepQFShkhBFROy69h1XRZVYv523A
	 Zy/aP0O0mQ4QsgzjwzgRWwe7ZHFLRvwLTDyWTPTWPtuiJsRPYNE81vf/7QeeD8p4MGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZVZJ1+;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E46606A6AB
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E46606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZVZJ1+
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so49353885e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630628; x=1799235428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
        b=LyZVZJ1+viY/D0bB6g24UC8nfTAkf1EDtHYQK/OoI7sz6QmqRcngR6DQJdVVDyTpC1
         2GDpoC2wMNJWEuHFYvDneTK+LG48uhnyf1+6imbJkl7HHWdYot/H3Cgrq/yIZ7fdnXd0
         FswTQmJFEOPmaMqwFpDvqOgoZi2rtNdLFeig0WeOYTlaIZ5TOCG25YUFv6pLWJwSb+Z+
         s67nuDQ4ZQ4vtoo5/k4kP6zua8udMMy9iwQkMyteEatoiV9SC6Gxa5370whZjWRssYwX
         crydKQCYR2B9TbnBtXnMJ0ZOBX/aNlH2KjthdewtIMkJRF86T3jAlMWgh1gaP6/f25NQ
         S6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630628; x=1799235428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymBbmC/KD4/P/ZmFeWTW4sxJEScaWd+GeRij5a0rTLY=;
        b=BPV7T+iKDmc1ehKcKKIR2N2nEFsRFGNDFsPtpdzoXJT92ZR+G/CuURYIt/2/l14+Bj
         8WLMMhH3+a1zqaAByCJVR5aCvJuI5Z7LAGHs3kv2OYEDP+VTvuwUzHM6Ak9uouzrYYfp
         3nzh1J4eaqMIPKdU2Lb1pJk4Js5bixiqhi2YV2eG5FZE16fzKhQby6IcDadetwN0G98s
         tRLGB4W+KMEGfmUEjEbtUZqoA9NshDel3bZGQs/GEBmdGt51jNAPa/kPKL0xhPvqNkr7
         frMEED3xXIi13/0ZY8sjh6UuCH3PXrlv+STHKm9sN1fg+XxiZXgVi+LYUEwjIov0t/VG
         NNvA==
X-Forwarded-Encrypted: i=1; AL+hErFN46egDHaRjROEqXCAwLAbAtJ7uWqP1FL2vt8GuSB4tuSt6xzGJOsmESznyPS+sqmTeYLCEtFjgpLOYyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgqvAGTN+QN4jjhvs3ahrySE53yTBELnNHrcCwZCh6GiAytRHy
	2lHJuZt8aHJDenVNJxrKZMqNCDshIC8FMJijReP7tGtDVOZDsYq51qKY
X-Gm-Gg: AZFdTZc2Y1SUrkbIngFr7/i1zxn+hEmK6h7yIEicS8RxXJsBrIkPMvlawBjXNM6N2Ga
	GOasfdMIMd81KEbSSjzev6Qt6u6iPlx9H0saCfWn5DwrywlXBVlsC/04pEJ/5pKcAwu6WtPs++J
	IGYnGGp8xvhWL01GkhnM1/XxMRgNL+OYDI5c7EIAiaXMRUKDPygyV6RgYffAM1gpJsK20EkfNpT
	oJzlGwPlgOVe5XjDt5hY6fvToG/JiKwJl1ESMq6iGm9dL3wxf7Fm9b/cuVQm9I1vFBgjyQoQXaw
	oCTIyMi4WPVx6TBLlGQrA+N9or5se9tqhfFDpzLkynvuOPJCa/cuTCG6uLpsmC6aJyMOunVvkCT
	eIBDcKDMm7SI1sTEsf8kLyIyOoRr5yPxoQ/69+8RU/LSyEhwWFSgF7/bxU0yylq0AACmUdezJni
	Bw8vkmxw5NUdo9Wv5AMBfcuJc2P5OUyGhXdBJ5ZEynMMBN0xpyM3+mljRaZkoYh2uvBov3guOnj
	Va1v1YNNqzja7GXgWepkwhDi4mzK20Eap9FPGbUrPR8IY8+v1i3x9b4YvTauKfCAH/Eq/2n5Q5V
	CpJcg2XkUclGfmzhhnYaLU7Mx8BvP0j0AZykrI9wkaGyhY81bzm9s4Y0NcqIiZdj5NwT15WFwgn
	bY1GEGuSQMFjar8Lz1t9lA4OS4fKqzV8e2u4rA8wf7YcGPZ7SeWw=
X-Received: by 2002:a05:600c:4e02:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bdcf8bfbb0mr439472955e9.16.1798630628487;
        Wed, 30 Dec 2026 03:37:08 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:07 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/5] media: rockchip: rkvenc: Add the repeated header control and constrained baseline
Date: Wed, 30 Dec 2026 12:37:01 +0100
Message-ID: <20261230113702.1817047-5-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
References: <cover.1794666330.git.daniel@makrotopia.org>
 <20261230113702.1817047-1-b2rancourt@gmail.com>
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

Applications written for other stateful encoders ask for the parameter
sets in front of each IDR picture with
V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER, and use the constrained baseline
profile, which the stream writer already handles.

Accept both.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
index ab72dc0..f0a565a 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-v4l2.c
@@ -124,7 +124,8 @@ static void rkvenc_apply_ctrls(struct rkvenc_ctx *ctx)
 	c->i_period = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_H264_I_PERIOD);
 	c->header_mode = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_HEADER_MODE);
 	c->prepend_spspps =
-		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR);
+		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR) ||
+		rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER);
 
 	if (h264) {
 		c->profile = rkvenc_ctrl_val(ctx, V4L2_CID_MPEG_VIDEO_H264_PROFILE);
@@ -617,11 +618,15 @@ static int rkvenc_init_ctrls(struct rkvenc_ctx *ctx)
 	v4l2_ctrl_new_std(hdl, &rkvenc_ctrl_ops,
 			  V4L2_CID_MPEG_VIDEO_PREPEND_SPSPPS_TO_IDR,
 			  0, 1, 1, 0);
+	v4l2_ctrl_new_std(hdl, &rkvenc_ctrl_ops,
+			  V4L2_CID_MPEG_VIDEO_REPEAT_SEQ_HEADER,
+			  0, 1, 1, 0);
 
 	v4l2_ctrl_new_std_menu(hdl, &rkvenc_ctrl_ops,
 			       V4L2_CID_MPEG_VIDEO_H264_PROFILE,
 			       V4L2_MPEG_VIDEO_H264_PROFILE_HIGH,
 			       ~((1 << V4L2_MPEG_VIDEO_H264_PROFILE_BASELINE) |
+				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_BASELINE) |
 				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_MAIN) |
 				 (1 << V4L2_MPEG_VIDEO_H264_PROFILE_HIGH)),
 			       V4L2_MPEG_VIDEO_H264_PROFILE_HIGH);
-- 
2.56.1

