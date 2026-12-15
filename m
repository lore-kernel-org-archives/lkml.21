Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298925;
	b=fCLLk6R/fNmIBwP8nUMISfFbSm1Lk7BRlsyYgM8uyT60a/Go/PikhSBKtMBqOb7yZff5
	 fdpUNGkXh6n8k/DQwQhsP6BZUH6bSSTrpXe+PTr8Rc8ZZ+zH32cvrOOJcws7kyBv0goIe
	 1GG33ocS2N1BNSFlmy+GJywektdyXVGlCIysDTfeCcTS1gtmWgGwJL6UTbhklMNjdRlyY
	 yTbqj02+RWlil6bQoTNo0i4UhfHtYnN4Ll7Bs3dqtpO0nrBmgtnDT4H7yEOBOOfaj6+u0
	 NK6kOrTbdRjuDZR47iqPzfhM/+8n9K0fonZB/K+MwKyeurRnmBsgElZ3qTbr/UNR33Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298925;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=11EETQV32Or9H5AwsyWp+wY1MXp8Flknt6Ki+hYI2V0=;
	b=uK79Vqn2hq5R++pb9D7WPo3X8Z8czYgK0BJBAhNxHjis/cfFxfnjSPBjvfIXRaKid48D
	 fE5++i3Fg6jYHf2mANyym5P9/xZjONpVqe8qs6NxphsXrm+Nla2sazMYKSKLGovnNAKXS
	 scNITJvo1zQ0q4dROb8cTV7PFJ2yK/33cg7lrQ5BQ6cBj9D/j5wpCJA4gMG6gV9HhhDly
	 lWaJ4jPpjNOLYh//qyk528Y34XmpYurxGEPe1uNx7SICipvoyu7wBXJZB8EB07hrLt7Wf
	 37pWm76dih3Sa1fOEVOq8rdkDpenrSExD1bsQWeLwKpFsaWoaaz5VSN5bCrx2mG8Q8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CD5606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: b843fcfcf82811f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:e0e4e5f6-73f2-4c68-9bad-fda4e36ff452,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:005b84b74a44b313dcfd364e8b1b46cf,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: b843fcfcf82811f19a56ed5b684f684d-20261215
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1638232492; Tue, 15 Dec 2026 09:41:59 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Leandro Ribeiro <leandro.ribeiro@collabora.com>,
	Daniel Stone <daniels@collabora.com>,
	Pekka Paalanen <pekka.paalanen@collabora.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>
Subject: [PATCH] drm: fix NULL dereference in validate_blend_mode_for_alpha_formats()
Date: Tue, 15 Dec 2026 09:41:54 +0800
Message-Id: <20261215014154.106346-1-yanglinlin@kylinos.cn>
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

Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format with alpha exposed")
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/drm_mode_config.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 48a56f23dadb..79c796453ffb 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -875,7 +875,7 @@ static void validate_blend_mode_for_alpha_formats(struct drm_plane *plane)
 
 	for (i = 0; i < plane->format_count; i++) {
 		fmt = drm_format_info(plane->format_types[i]);
-		if (fmt->has_alpha) {
+		if (fmt && fmt->has_alpha) {
 			drm_warn(plane->dev,
 				 "[PLANE:%d:%s] pixel format with alpha exposed but blend mode not setup. Please fix.\n",
 				 plane->base.id, plane->name);
-- 
2.25.1

