Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644398;
	b=yNw5/vkXbZjGwbTRRljGtIxnU43HBllokTFeDGQXlh4csYY7RAufBHzrFGtkKm/l7+sB
	 kOiIDzcUlqvYCfFmjbVhprWwsY5n8j0GDf2yGvKbbkvpcGY3UivbHQQ4EacUlFl7DXGqo
	 MaG+7u0GnG8eIxYy02BdWmylPas+V5utzl+GypMfwrp/XZgZS8i9Yb/I4QbQ1K26BqB3J
	 fPKUSi4k5oJpzky6MwRkSY7tehcqkilgihXeLCYYCIMwsrAUJd1KMB9p1drsxi2kK0zW/
	 DzlN6jKGofsntYn1afhTEZHifjwc1e24homl9Sfp6Uo/C5F+CLoMV1Cx6rS5z6V9gpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j6oZWOF8PqcnXrLhCZ2b/018Y3P0VPQX1y9lxV5/MLM=;
	b=ZczdMYnFDF516b7ZFZYxceyOsgRMPsyT9S1t0xxzchyyR7k3wz1ks+3jtUdRwX6Jyn8q
	 3baXcJFc4Dbm3MJgl3hrvaFCT5771FGyavK8tyM2cAl1EHKl/K8sYOAaMh8PlAX7khQJr
	 lM6J+3wxa2eslxZ8Dns1WI3K8SDU5KEegFDYxRpdsIwVHqY3S0GzpmYgteueMcg/WO9t3
	 JyZoN1BFviM5uixG9KXgK4hu4+IWtuYrp0epFYl5sx0+n7mxZ5pjMfxNlRegR66p6RneS
	 a2RaDb2YU4BrJkXEo/F3okj2oY01/7LZ1rXbuRL/Vgsq4pr650nI1fDfkWjLKDzbz6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taRBbuQV;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE92606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taRBbuQV
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14634f546so445886a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644397; x=1797249197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6oZWOF8PqcnXrLhCZ2b/018Y3P0VPQX1y9lxV5/MLM=;
        b=taRBbuQVF2LiLpaltjP5eeaOtyHQ2Fc7V/28lyBYsuE/HWfUU+YiZOg4MXvuXDQ0EU
         mSO4ZBAXLY885TwnHwhGDBA5e+EH1+90YFqVCM6dS0Vtav94mbfZvZyXUmYmSREUivfA
         SfL+lTjVcQ0qhIC3q5I05BT3C/8sI0FrtoWF9NFi4go8a0vqDC0n+kdQlUveGviUV6XR
         9u91gaD5f40pdKVktM75LaneSSiAY5Dyv8JmNnGQTtt9YxE1Kk++YRdpLeDkUweCYb5q
         vedDUTjSceYuRxhh1ijtY4QGtnkzyzt1GrTKUsFyKURH2lFXz1RNdqGDmsWh/Cg0UUbw
         zdEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644397; x=1797249197;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6oZWOF8PqcnXrLhCZ2b/018Y3P0VPQX1y9lxV5/MLM=;
        b=hzPbi/m+HBN9SmK7ja2klxGGI3W6p+dk68A/TyTNWS+SrVwunno+8qL3Oac0UpZxOD
         ItAEhys1KWnT97Xt8p+8ulLpmjvPsioU0xFUeRXFdCNbiuLOCgoVB47qsZIZCzLrq1DZ
         3KkDOGHv+n06653i3BOe2p0b3V6dcV00WGn1Oy1Efn2RYiDl8d96GMRDib2Z8SqA1WCp
         CPD+SBJRCYMsxE+KCKj4tA+LVxBJi/VLLV3ezBsDy9tc5wKCUMKBxLpuj0cWtIgMPifw
         /ciUR0Oldbfd0hqfJFVL6QKmsgzhs3aSm3BES3OcK+hX7g7HadKwl4hkCoSeuuCWuW9A
         HMSQ==
X-Forwarded-Encrypted: i=1; AL+hErGBGvmeSMmX4YYTGJrYGROFQLeUCjv8PqJoQPtIf5mj1b/8sKX2qJqbxdCv72HkZqy18A3rtpTmilcRidQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+T1lW5mMF1VMsggcr8Tav5ObEEC3fAwF/YWTP2h4mkKpvr2+EJ
	IazdojmBPG5d9AtT3IQuimqZaiygKg1Vj/Xr6i7ffo6daS1PZ/2/d1/R
X-Gm-Gg: AZFdTZfKTqD6jiTiEjR603HIpdzF7xpyyKzrDlXR2ZUEZE9BU29zy64pa2GcQSIInz9
	BwyvEX6RWO0SipBX4hz5pbbNbCYqHwj3CE27XyWhhiNpwUcVxpK9cw4xC3iF3J6fBfa7IZlf6L8
	RR4LDNH63681UR4s05yIQepLmll7fpz4Qgpgq7VIAwkz1U8JDhIeE781puvqd+MpZderbrgeQas
	RyJ3oz4kSKn3qrPcr72tb08EvzbzfbbykRuU6uv/U3h/0540eW6L66DobNzncm+XLaHt728Cork
	WevySWwrcRWhUTAqwV/vYpKvv2zujDJ9pMOZax1E7o1aJFaRUNgjUdmwQt530163kYUH44qj1VV
	ATRyBdS9gaGqg1De0OUE1wg6MvQlVyvoS+g7cSXSMnM57LXjgQA5X3nK4pEdi+LggBqEIBYvrfg
	f0qAhhSYUwf04bh8Q4dr859RKHSGc4EO11sh+SD1cctC/xEkrBl7/ipVZVmWWbiaHpFMcOnLQ3I
	7nrHS6fkBfyPUNIYPfZPzKEG03SEZ29sN8qsDru7hYFP1GBx21P1fNViI5GWnOhY7CmoH4QGQP1
	b+9k2oF2dC4YDrYMIZiu7RBKqZWK/Zg6QmVe1T6VfGmGhyMc+kaE
X-Received: by 2002:a05:6a21:38f:b0:3e2:8b7b:ba77 with SMTP id adf61e73a8af0-41561939f88mr10330263637.21.1796644397427;
        Mon, 07 Dec 2026 03:53:17 -0800 (PST)
Received: from mediatek_vcodec_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237f8df2sm4764451a12.28.2026.12.07.03.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:53:17 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] media: mediatek: vcodec: guard list_first_entry on empty fb node pool
Date: Mon, 07 Dec 2026 19:53:10 +0800
Message-ID: <179664439031.26828.7276152799574239356@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Fix a possible NULL pointer dereference when the available frame buffer
node pool is exhausted.

vp8_dec_finish() and add_fb_to_free_list() call list_first_entry() on
inst->available_fb_node_list, which returns a wild pointer instead of
NULL when the list is empty. Switch them to list_first_entry_or_null()
and bail out when the pool is empty, matching get_disp_fb() and
get_free_fb() in the same file.

Found by static analysis. No reproducer on real hardware.

Fixes: d1fad85f5af3 ("[media] vcodec: mediatek: Add Mediatek VP8 Video Decoder Driver")
Link: https://lore.kernel.org/r/20261023075633.3662574-1-lixicaicai@gmail.com
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v2: add Link: tag referencing the v1 submission, as requested by the
    media CI. No code change.

v3: use the "media: mediatek: vcodec:" subject prefix and shorten the
    commit message, as requested by the maintainer.

 .../mediatek/vcodec/decoder/vdec/vdec_vp8_if.c     | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c
index fd15d462b168..ba34c71f7423 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_vp8_if.c
@@ -308,15 +308,23 @@ static void vp8_dec_finish(struct vdec_vp8_inst *inst)
 	}
 
 	/* available_fb_node_list -> fb_use_list */
-	node = list_first_entry(&inst->available_fb_node_list,
-				struct vdec_fb_node, list);
+	node = list_first_entry_or_null(&inst->available_fb_node_list,
+					struct vdec_fb_node, list);
+	if (!node) {
+		mtk_vdec_err(inst->ctx, "no available fb node");
+		return;
+	}
 	node->fb = inst->cur_fb;
 	list_move_tail(&node->list, &inst->fb_use_list);
 
 	/* available_fb_node_list -> fb_disp_list */
 	if (inst->vsi->dec.show_frame) {
-		node = list_first_entry(&inst->available_fb_node_list,
-					struct vdec_fb_node, list);
+		node = list_first_entry_or_null(&inst->available_fb_node_list,
+						struct vdec_fb_node, list);
+		if (!node) {
+			mtk_vdec_err(inst->ctx, "no available fb node");
+			return;
+		}
 		node->fb = inst->cur_fb;
 		list_move_tail(&node->list, &inst->fb_disp_list);
 	}
@@ -352,8 +360,10 @@ static void add_fb_to_free_list(struct vdec_vp8_inst *inst, void *fb)
 	struct vdec_fb_node *node;
 
 	if (fb) {
-		node = list_first_entry(&inst->available_fb_node_list,
-					struct vdec_fb_node, list);
+		node = list_first_entry_or_null(&inst->available_fb_node_list,
+						struct vdec_fb_node, list);
+		if (!node)
+			return;
 		node->fb = fb;
 		list_move_tail(&node->list, &inst->fb_free_list);
 	}
