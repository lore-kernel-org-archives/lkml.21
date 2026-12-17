Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509134;
	b=jijIlNxGNui31uMqJ8Fsem14P3UMm9gTm4RV2hwpysAY3NjbfQGvMmg71v/hNma5xCrn
	 b21lg56pXqDLEOVuXDaAr5jqgqYqFnCS8UKQ9QXk1ADgYfDTVq1SXsJDAVO4pM+pPY5A8
	 06gM5IBPgX/2QvV37KI1IOxyNc0kM/GIWh4/Y6B3/0q32WpkY/mILyPC0dIjw/bCJcutn
	 EXPzPDqb94VKIdqwhJJo50lLrPtSxmjA+fFgGCHdTwSyPP8YtpX98Vs2ICdT/EiqdxfwY
	 LlGl/5y8Vf1DYireeozGpDhLMPqWOhncN6QKOMKVTxGmZv8cqKJ4O4MDf8o3oVUxF2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509134;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VPOWbUWTA3ety2yOBX2FBitPGXjdr4Nwnv++z9Wq/n0=;
	b=GeKT2upWCAxWaKVKVt4Jkhct+3Ltd6M1lQsXhk0iACRW5hjZRLF99S/neQfliXgwVxRn
	 XwZnohEp6esjPNVwDOgLMD2C15LUHV1hi2AlWDkJyFZQJb79CPCKHpWCaB6sHR8SBuI15
	 h8hwIrz3JHazyqEasS/58pXfWldF1boo2l6KSqVFjfKv1HqwPZk3ms/7EFkkFbSzBLlyT
	 GcqoS4CTV9kDTBvuFYDWurQ0L2epcZBSEab/pizppG6HZOqJ1IdvAd69hzGKizwqIA2vm
	 86VkAaVwhWN7sx2ZvhHGbhINacWRF2JPwQHRcbGow9v24wmHlQsOXeNIuGrENvE2EBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84084606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84084606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 25063824fa1211f19a56ed5b684f684d-20261217
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:7eda05c2-04c5-4f32-82a5-dad7b5b07c9d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:9a6bdd942e83069e02ee698667c6d998,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:-3,I
	P:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0
	,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 25063824fa1211f19a56ed5b684f684d-20261217
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 865887416; Thu, 17 Dec 2026 20:05:26 +0800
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
Subject: [PATCH v3] drm: validate plane formats at device registration
Date: Thu, 17 Dec 2026 20:04:48 +0800
Message-Id: <20261217120448.790271-1-yanglinlin@kylinos.cn>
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
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>

---
Changes in v3:
- Drop the redundant "Please fix." from the blend-mode warning, as
  suggested by review.

Changes in v2:
- Warn about unknown formats in drm_mode_config_validate(), and skip
  unknown formats when checking the blend mode, as suggested by
  review. A plain NULL check would have made the crash disappear but
  left the invalid format in place unnoticed.
---
 drivers/gpu/drm/drm_mode_config.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 48a56f23dadb..b8a0edd9766a 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -874,16 +874,30 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
 		return;
 
 	for (i = 0; i < plane->format_count; i++) {
-		fmt = drm_format_info(plane->format_types[i]);
-		if (fmt->has_alpha) {
+		fmt = __drm_format_info(plane->format_types[i]);
+		if (fmt && fmt->has_alpha) {
 			drm_warn(plane->dev,
-				 "[PLANE:%d:%s] pixel format with alpha exposed but blend mode not setup. Please fix.\n",
+				 "[PLANE:%d:%s] pixel format with alpha exposed but blend mode not setup\n",
 				 plane->base.id, plane->name);
 			break;
 		}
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

