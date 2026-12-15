Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319991;
	b=iiHu9k+2L7cUP5Ni3Ch1/gnuWK1kDI5epl4K9IBUw/u8kGKI8p2+IXjG7g6Y+1uFkAHy
	 TDSNbD4s/j74vJF+Vy2F8EVv4V8EuG+3mJcPKihAzGE35YE+xxal3pUVsj4YhJMzJbEVs
	 nWLRQjkEKa0YnFGYchx7wnAbxa9pUuZcUmInUhDlkkZVZ3KX2AckaajnDJwUVoo9YOkJi
	 sY3CERXPYXycuM48t0S7WeQatpiX3KrA8dyHjOQZ6VCGGQTFrZjTSX7EW3qWGRXjm5bRz
	 G7Wxt5ORZvafNxz8rNdDS1274Vj+UolXtW+2sHKZXeFwpRwTlMw9hiiYn/xEae3t9nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319991;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QVNvfpvWV2xsnnyuyM4c7hJHTlku0gc4dbIlayFNrJ0=;
	b=5rS1OQsT6gvJFMzyn3gBCEYTKVTHMrgtqDf8EEVvgu4UV9GZ7xOBlZL3gNDp5cmrXbO1
	 5CISeiVzNXM1GahkLX11cEc4uG31LexD06UQ+aqpyEBaie1NlR+HC6x/qfbt8l8xf2P7O
	 YlJ/wxEFk5XZoT9foBMDv9NYAwKMTg7iCR05iIxiEIgpbgMyfFgSwGYUd9fnSk1SzUsGR
	 bGcjZB9vCrL6iCO8zsFzII9kUguTIOsb4/gZkfyGkaf4PmiLq6rEMPC4ZuLjnlOuXAND3
	 KrOs442jNXzvBKYTsYTA24HK3Ft9MYhjUNu53jeXVMLBPXzLzzALW9ZDuElgBgIcDHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809A1606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 809A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c243d868f85911f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:6c77669a-de7d-4849-9717-16dbcc160e6d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:347a9bf595f4a44a4bddd59a6989e33b,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c243d868f85911f19a56ed5b684f684d-20261215
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 759204485; Tue, 15 Dec 2026 15:33:02 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: Oarora Etimis <oaroraetimis@gmail.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	Daniel Stone <daniels@collabora.com>,
	Pekka Paalanen <pekka.paalanen@collabora.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH v2] drm: validate plane formats at device registration
Date: Tue, 15 Dec 2026 15:32:56 +0800
Message-Id: <20261215073256.469112-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

drm_format_info() returns NULL for formats without an entry in the
format table, such as DRM_FORMAT_R16 or DRM_FORMAT_GR88. A driver
that exposes such a format on a plane without a blend mode property
crashes at device registration when drm_mode_config_validate()
dereferences the format info.

Core already rejects unknown formats at framebuffer creation, but
never validates the formats that drivers register with a plane. Warn
about unknown formats in drm_mode_config_validate(), and only report
the blend-mode warning for formats with format info.

Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format with alpha exposed")
Suggested-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>

---
Changes in v2:
- Warn about unknown formats in drm_mode_config_validate(), and skip
  unknown formats when checking the blend mode, as suggested by
  review. A plain NULL check would have made the crash disappear but
  left the invalid format in place unnoticed.
---
 drivers/gpu/drm/drm_mode_config.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 48a56f23dadb..9a6ffd92f11e 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -874,8 +874,8 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
 		return;
 
 	for (i = 0; i < plane->format_count; i++) {
-		fmt = drm_format_info(plane->format_types[i]);
-		if (fmt->has_alpha) {
+		fmt = __drm_format_info(plane->format_types[i]);
+		if (fmt && fmt->has_alpha) {
 			drm_warn(plane->dev,
 				 "[PLANE:%d:%s] pixel format with alpha exposed but blend mode not setup. Please fix.\n",
 				 plane->base.id, plane->name);
@@ -884,6 +884,20 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
 	}
 }
 
+static void validate_plane_formats(struct drm_plane *plane)
+{
+	u32 i;
+
+	for (i = 0; i < plane->format_count; i++) {
+		if (!__drm_format_info(plane->format_types[i])) {
+			drm_warn(plane->dev,
+				 "[PLANE:%d:%s] unknown pixel format %p4cc\n",
+				 plane->base.id, plane->name,
+				 &plane->format_types[i]);
+		}
+	}
+}
+
 void drm_mode_config_validate(struct drm_device *dev)
 {
 	struct drm_encoder *encoder;
@@ -943,6 +957,7 @@ void drm_mode_config_validate(struct drm_device *dev)
 		if (plane->type == DRM_PLANE_TYPE_PRIMARY)
 			num_primary++;
 
+		validate_plane_formats(plane);
 		validate_blend_mode_for_alpha_formats(plane);
 	}
 
-- 
2.25.1

