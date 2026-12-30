Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630627;
	b=gSRxnt3L7hOuj0HpC292PNKar6w+mERg7ZFohESO3GVKqYUWkY2GWZt7c4Oh1pgJ4WE2
	 1aEl27bAK/d2EfPkeiNMos+MDiuSuyHl6376SPeK4cIYydPeu72h/fLECizu8wuBiDfeS
	 wUBPqqrxRwbMwqrRd3bomIdEwOPznb2tpAGrBrKZRvIzBxWZMSuisfEp7VSQy2gpunQDk
	 b49jvdvnkLvLWRenuTdO0a8pPTMoMCanWulaYEfZR1RFeHJDVo1PCCvfWlb9u8gIDOpqP
	 xuAlQ7IFGOYJ2JaMkhncrv0GSvdsTrVRa8MQ+y86sWj26Zo3D9efKWDRQ99w2RcyTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
	b=NX/4Iur5u/igjRVizVgMoo1SfF7ZoMJvIMB4coxzrKWStKOY4nz4HYl2YBQFiVqZJ8dv
	 V0B56hJQvAolBLsBRvwvKwqeW54KgFkb8QaJR5qOmpxKuyEalhui6k0lXERuRD52fnW24
	 2MmQgHjDTfrQE62/C5W4BVjtQ7nBRZ/ZgetncZ8t9a74gibFYMegXu3wXYHIjeFdgUD/U
	 Yn2HcHPL99MlBsewDeGJGGBrnGAVgk6p7Ah0n0jYkwQ0uSFqPsxcZ4/HDbD1F8EduzW0e
	 JjqzdM9a4xwHueHd55QdWl23Cqb0fd7dozPZTAGnxKXaJ5Pq7e0HyVHAxpO4j0gGLPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MIjxIj/5";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E19060A380A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E19060A380A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIjxIj/5
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so44202735e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630626; x=1799235426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
        b=MIjxIj/50HnD2gCf1m4iYHK7z4z20v0kI5UZ6ZZfLNW7IRwo1dJ24fNPPE7JpMRDoi
         MF3pfHe/mD6EYsaTV/htj7iV/mEvZOIsOX1dalQxThNGR3YJTtFUrXkpr5go0OLT+v64
         cGfokGeugGdFJ9Oopqp1Vrq9uK9M64WjPa5pfGKdCloSxJA6QLoJvpBqnv1DpsG7k8aM
         vDxZjQuROFs4KFe6FF9zrocNQQo4rldg5bU8Kupisl5xsyvcaYGC8x3pYEr1YXPqf5FH
         PPAjpK7V/qhaBCILGeThCu7e4oIaRNk9ogrlTc+y2IaBWeZpfpm3FMrZqaUq7TXgzZBT
         fbGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630626; x=1799235426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7XXhQJpZ2kPCpgPQknKEApGjhgVGwfAFw0FdWsJg3Dk=;
        b=kx61veMRiMD231McR/ZpsXmz/GAohu5yMzdiyfddiCTk9xrDU/BGyZ8fw7cHwmQR1c
         GwiP4xp6GyeZ72AdI/TkY7UY7Dsl9lEzZqLll/XjzTfdSjH+ycFsXut30igwCk8HTC47
         ICakcbX8RC33de1frDquUf6tdslBRUAWd2gk6C6db4B8bIqzSAaQ5ivA0UO1xxZVUEJ1
         HeUFkghh8MDNSYlFHv4dZiMaeEMfebbvcMFsDYG4cnDCd9neT8BRL+2Cj7LyeBPLxmFh
         jhJjHHxaF0HKF+WtctZOZzQAaUU1ARo6RPSrI4rWyieGNIbENTM4B9AHgpogFij5NwSe
         tIGA==
X-Forwarded-Encrypted: i=1; AL+hErHJKC7zjeNDYHsOurIArsw3gmkeAxdWjFQGT5WBEeh5gJPu6M2If5ekIy+AVdxRmzs1b+2gCYFCOeLi6Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrzgz3sLJaZYDipuI3WwWQcyKJOY6VMUGZ3WV8CTNAurUQEac9
	43vdr+sBK6vPVVhxUIrqt3aW0GNxSXDEgTFxXBysFc7kMhwqXsfUStiu
X-Gm-Gg: AZFdTZdHTgV+YP34VcEMeHiQJEB5A4tMP1ZdC2zmIS2oMYSb1plqsSFzKK3IxcUkwnL
	uwcsxsfO19It20xW34WR3v0CRVl66JcUz+de+KVKFKxpP+BC576uX96dtmzIWohD0x23fNW8FGY
	EH3DvLFSAf6HPKilrvyNHhskj2HfLegF/VWb2CNlFkCC5EDSziGBq7TpFIFqmvD9zLsbGm3dnBE
	5RuHPLfi68t3QQ7tt4rXMAi9SVFd2dQVNeHMBHVWQ57JPkjM50z/JMaDpVq7Mq3CYLWRPxlesXO
	6f338BBAdBGcjKpS6UP4MSXtJj7c7zgDX1/HjnaiQ4mVR3bo0o79vx/Yo7RZOZDjDbx3C75B5N4
	25qCzHF6/+Uhg9sjqUeg7TcELhuwNdbEH9qaLL4WmC2hNDdF+1ScWbnXUyev8/Wcsa9q7uthPfY
	7p8+oF+fzphzV6R0HFdaTZ2+NPWBL+11JqybaVuzW7OSAtqfDd9PQ0k9+J0qAYR0W5mNOMPBfSF
	9eHeAFu5viLp1aIVhP8SMezmJR68I7zy7HzCbIKQpB9cPv8nI81hoZpg/Syct1oeshi3++KXDTb
	q1ItgyOUDi0z4yjfhCG82V6EYn8ZxVbHmlbp/ulucB5Kfq4G0cJFLrCToBuYBj9htdwmX5G5L2+
	9eMjVyfO7TjtksE0id2SD/XGqiHQE7oZKJzTtaAkezmMev9SqCliD
X-Received: by 2002:a05:600c:198b:b0:4bd:d50f:5342 with SMTP id 5b1f17b1804b1-4bdd50f5b43mr491018835e9.15.1798630625653;
        Wed, 30 Dec 2026 03:37:05 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm811057225e9.15.2026.12.30.03.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:05 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Dustin Lundquist <dustin@null-ptr.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/5] media: rockchip: rkvenc: Size the motion search RAM of the vepu540
Date: Wed, 30 Dec 2026 12:36:59 +0100
Message-ID: <20261230113702.1817047-3-b2rancourt@gmail.com>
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

The RK3566 and RK3568 encoder has a smaller coarse motion search RAM
than the RV1126, shared between the search window and the line buffer of
the down-sampled reference picture. The driver sizes the search window
as for the RV1126, and does not set the width of the line buffer.

The streams decode correctly, but the motion search is less efficient,
and at 1920x1080 its result changes from one run to the next. Compute
the height of the search window that fits, and program the width of the
line buffer, which only exists on the vepu540.

On an RK3566, with a scrolling test pattern at a fixed QP, the streams
get 5% to 7% smaller at 1280x720 and 10% smaller at 1920x1080, in H.264
and in HEVC, and are identical from one run to the next. For pictures
wider than 1920 pixels, they still change from one run to the next.
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../rockchip/rkvenc/rkvenc-vepu541-h264.c     | 20 +++++++++++++------
 .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |  9 +++++++--
 .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  1 +
 .../platform/rockchip/rkvenc/rkvenc-vepu541.h | 18 +++++++++++++++++
 4 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
index 8f3f248..87d5d92 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-h264.c
@@ -47,19 +47,27 @@ static void h264_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_CNST_MV_LIMIT, 2) |
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_NUM, 2));
 
-	rama_h = 17;
-	for (i = 0; i < ARRAY_SIZE(h264_rama_h_width); i++) {
-		if (w16 > h264_rama_h_width[i]) {
-			rama_h = 8 + i;
-			break;
+	if (f->vepu540) {
+		rama_h = rkvenc_vepu540_rama_h(w64, 1, 18);
+	} else {
+		rama_h = 17;
+		for (i = 0; i < ARRAY_SIZE(h264_rama_h_width); i++) {
+			if (w16 > h264_rama_h_width[i]) {
+				rama_h = 8 + i;
+				break;
+			}
 		}
 	}
 	v = 2 * srch_v + 1;
 	hc = (srch_h * 4 + 15) / 16 * 2 + 1;
+	if (f->vepu540 && w64 < hc)
+		hc = w64 * 2;
 	rkvenc_img_l1(img, RKVENC_ME_RAM,
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_MAX,
 				 (min(v, rama_h) - 1) * w64 + hc) |
-		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h));
+		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h) |
+		      FIELD_PREP(RKVENC_ME_RAM_CME_LINEBUF_W,
+				 f->vepu540 ? w64 : 0));
 }
 
 /*
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
index 0a6dea9..fbf2072 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-hevc.c
@@ -30,7 +30,10 @@ static void hevc_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_MDST_V, 5) |
 		      FIELD_PREP(RKVENC_ME_CNST_PMV_NUM, 2));
 
-	rama_h = w > 2688 ? 12 : w > 2048 ? 16 : 20;
+	if (f->vepu540)
+		rama_h = rkvenc_vepu540_rama_h(wc, 4, 24);
+	else
+		rama_h = w > 2688 ? 12 : w > 2048 ? 16 : 20;
 	s = 2 * ((srch_h + 4) / 4) + 1;
 	m = min(2 * ((srch_v + 3) / 4) + 1, rama_h / 4);
 	if (wc * 64 <= 512)
@@ -45,7 +48,9 @@ static void hevc_me_build(const struct rkvenc_frame *f, struct rkvenc_img *img)
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_MAX,
 				 wc * (m - 1) + (wc >= s ? s : 2 * wc)) |
 		      FIELD_PREP(RKVENC_ME_RAM_CME_RAMA_H, rama_h) |
-		      FIELD_PREP(RKVENC_ME_RAM_CACH_L2_MAP, l2map));
+		      FIELD_PREP(RKVENC_ME_RAM_CACH_L2_MAP, l2map) |
+		      FIELD_PREP(RKVENC_ME_RAM_CME_LINEBUF_W,
+				 f->vepu540 ? wc : 0));
 }
 
 static void hevc_syntax_build(const struct rkvenc_frame *f,
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
index cb44f13..c6fd3fb 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541-regs.h
@@ -144,6 +144,7 @@
 #define   RKVENC_ME_RAM_CME_RAMA_MAX		GENMASK(10, 0)
 #define   RKVENC_ME_RAM_CME_RAMA_H		GENMASK(15, 11)
 #define   RKVENC_ME_RAM_CACH_L2_MAP		GENMASK(17, 16)
+#define   RKVENC_ME_RAM_CME_LINEBUF_W		GENMASK(25, 18) /* vepu540 */
 
 #define RKVENC_IPRD_CSTS			0x194
 #define   RKVENC_IPRD_CSTS_VTHD_Y		GENMASK(11, 0)
diff --git a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
index 16fa1f3..11765ca 100644
--- a/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
+++ b/drivers/media/platform/rockchip/rkvenc/rkvenc-vepu541.h
@@ -122,6 +122,24 @@ struct rkvenc_frame {
 
 #define RKVENC_L1_CFG_WORDS		(RKVENC_L1_CFG_END / 4)
 
+/*
+ * On the vepu540, the coarse ME RAM (1296 words) is shared between the search
+ * window and the line buffer of the down-sampled reference. Return the window
+ * height, a multiple of @step, for a picture of @w64 units of 64 pixels. @max is
+ * the constant that Rockchip's MPP uses for the line buffer of each codec.
+ */
+static inline u32 rkvenc_vepu540_rama_h(u32 w64, u32 step, u32 max)
+{
+	u32 h = step;
+
+	while (h < 17 && 1296 > (h - step) * w64 * 4 + (max - h) * 4 * 7)
+		h += step;
+	if (1296 < (h - step) * w64 * 4 + (max - h) * 4 * 7)
+		h -= step;
+
+	return h;
+}
+
 struct rkvenc_img {
 	u32 l1[RKVENC_L1_CFG_WORDS];
 	u32 l2[RKVENC_L2_WORDS];
-- 
2.56.1

