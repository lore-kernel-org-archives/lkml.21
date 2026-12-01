Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117079;
	b=YV9jLx+uQX3EtkQhhtNw2b4b4of2MAh7RZqUwSNG1xycHEOaUFknmYmFbRB4C3q/F755
	 lI9HYOJsH4SfxV4Sb4dB5KJQgtCfACyH+PdNylrt1Ir8SVsqfJNsnUnmwqsIX+LCstXTT
	 Nn+pyXHRy/4usE38wVPyEe39laMz9zftrkS1QQsQReYmBT2+1A5Fa5sZ5MOdNn45ook6G
	 k+HaQbUxhp/GbONaxO4K6H/XZfd7buWgLL8riHFig1JIoH1D1ypxMluJomx63N37EnWTD
	 qwyl4Wd8gdDaTWYUSsx8og5d1TLsetAH+3JOlVKaC18ImqSOwhXT+YOocLpnI2QHPWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117079;
	h=DMARC-Filter:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vmxXEg/3gWjHExN3Hqrl9Nfg0DgJqHRgLV3irKIjzlM=;
	b=GTb7dAbDzuXJLn6SvbCF/kdrvCqafy1skpvgZdOL6t0uMziuiDkIx7qSThOy9AJna0Qe
	 rswJgtKiPnXBJt5Yd8zfQ1zK0UKMnKL5LJ+oEVvubYaV7EzG3apXbstbw/uwIxR9euuze
	 6iF8HpnCNqfNLNVd/PDV3OqL3578ADpL6Y3dzjeFOEzWXi71NlmwvuY3B3IfsBUPuT1mV
	 KQ2y6btfBepRxyRFGByZPp8JsSCyokxAEQYcwXFvsxLY3RKpBBOdm51sEl7Shw9aAfbL0
	 pXjnRrEwZaGNbqOmgZuYJR7OEhU/dvCk16QwHBUUdH4NvmQvi6WCMwQb1MWrNOfY4LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.126.135
Received: from TYPPR03CU001.outbound.protection.outlook.com (mail-japaneastazon11022135.outbound.protection.outlook.com [52.101.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12468606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12468606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C6azfjDYzdedaUoKqnOZ3TL6IHf6+EvbI/WlffAAuZBk3N8WzCysyNN0HIxB/JPPVMbgH4E14tpShJaHssRRJgainlEq2xgmS4VxAGyc8jLeSuJQWQ3En33QurzoI94x84JaaQ45xW97Orgbc3WB5V8L9+n7BFZURZ10szF9zioGT1AUWvdg5AeFJ12/TzMokRpstWB42ttI7l0dBu0iqQ1GKPnvoSfzmVBPc9yte1NcWvUYRjHO/FZ+lTcThyxkagl5Dk2jj+RN0MA9SOkl3r91BZluBEdW0tF7VfP+PdvYwT8E15c/nG1te9D4xTTOv52t8lw0wtfoDTmxScgdBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vmxXEg/3gWjHExN3Hqrl9Nfg0DgJqHRgLV3irKIjzlM=;
 b=L3EHqm6RgkSUL2kv4Ce6Aa6tB7Ss4Tjthk5yNSKUHHkZsUP33QVbhNfyMi+g1gqmui7vz72NpP/mHAg3TBGqzEOF+SnoGE9Knd1Hb0EEG8g6YYXGZFS8Gb/7+FGmoOgmjaisfqJUCaa9Rv2S38z3sMu7IipkdSShbt8jtPDA9Ld0GPkbh3ew+ppgDPVHzQvNV7LeZ0fMl9ZE1rFFBbElSR5EcXo7iFthxDxyDRWUF96aHY3dEf5vZEhDPCV1xBjNFLp2lvtIxbtDixBNjamJ5uadogzjOUHl9lPtde1jtHWReNVuYoueXhyl4k6hywKt8jfxdXuyQ4QAM6sRpLA6qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=arm.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SG2PR04CA0204.apcprd04.prod.outlook.com (2603:1096:4:187::16)
 by SE3PR06MB8498.apcprd06.prod.outlook.com (2603:1096:101:32d::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:24:35 +0000
Received: from SG1PEPF000082E3.apcprd02.prod.outlook.com
 (2603:1096:4:187:cafe::a5) by SG2PR04CA0204.outlook.office365.com
 (2603:1096:4:187::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 09:24:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E3.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 09:24:33 +0000
Received: from localhost.localdomain (unknown [172.16.66.33])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id CE5F440920E1;
	Tue,  1 Dec 2026 17:24:32 +0800 (CST)
From: Luo Liu <Luo.Liu@cixtech.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Russell King <linux@armlinux.org.uk>,
	dri-devel@lists.freedesktop.org
Cc: Ayan Halder <Ayan.Halder@arm.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	Wuyi.Shen@cixtech.com
Subject: [PATCH v7 2/4] drm/komeda: Use drmm_mode_config_init()
Date: Tue,  1 Dec 2026 17:24:30 +0800
Message-Id: <20261201092432.387696-3-Luo.Liu@cixtech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201092432.387696-1-Luo.Liu@cixtech.com>
References: <20261201092432.387696-1-Luo.Liu@cixtech.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E3:EE_|SE3PR06MB8498:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a5ba2cd8-8c44-48e6-638f-08df4f8ce998
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|42112799006|82310400026|7416014|376014|56012099006|10067099003|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|261009223327099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	vcrvzugxSmHYls1bCk60kFaGcN2WHWXnTilxUpCBQlqoNv3wehDljfvibjhbZsnTSi28uzSivCFUcEIng3Hj2cR49j9QLAoI9tMOnXQEx2CreV+3GsS6RbHXyo+5fO9VKy4MyPALm5HS7B6bBL41BuMR47kIEB1zfg/WGS7CkVvr2oIZ6F3jdGQ0OrDKOi4poTtVs0+8ab/5p42YnzYT4tZbJX4JkymIRqIgQ0dzUvq7+RLenNCbNoX09h5BBmgOmdspvotNPulTBaA36VxNsuMYpk2ZO82U4DX31NyOHh4q4tk8W9RKviPW0Hwm8S14AN6M4cFclFPQdJH+bOEyECH0WT6wYRPgHdeoWV4zcEEnZ82cuBYnigX6hZ/RUCQN6dZvHSf8gq7CWVD+8c5d1asGvNrIGM/9dCUBPr4Ya0wunPBlvhbHGqt2Hedbzh7jLAR0POI1Eyn0y1qAwBkz7m51s0fOfvBjIWrSl5zAt4e1qasVXiuQG/xKhVsebD2xJayd8IcP4tOVcV5hnOcH8KJ9klPcS8VJUo5bngtDNZIWzBpWAodbHZ/mEdyW+EFk8DgvxK9wlHdCm9sX3Yn76kMwoAZlmZTSfuEl01kmllC/XTpQVcyKrQc0wr6ajRiWZpWpBylwwBAoiOklzRTLON7LyMB7xqQEjoDDCm75SABxOwDJ6WXDvMd56Reft84PMGuiRZ9MSFCNbiOteUwIVQ==
X-Forefront-Antispam-Report:
	CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(42112799006)(82310400026)(7416014)(376014)(56012099006)(10067099003)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009223327099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yfxsHfn51H97/9moD6fTVIeYZWah+BbomEhYbefkmjv6rHgOLa6mgc4bYU4odTzMXhKcos5GCZ49eb6cLgFKPQNQtOEMKP/E5HJhe/i9+ARemRIDgsZWMwHtqhVic9AQbinE1MpiK0Irxtrqk7axFwwW9fRojpWC9qXj+oWQMoUGpe05dlxzH6YEcJ6bl/Z+FX4izAGRsvTxr+H9G3DfOPAnM5/EA0qI3UiNPLcmbSHGYo1UQi0CJhW+M8FXkeKbfmU1s2dxudjatUdgzSCX4NFwaL+ZIiXPebOnKi1vaYGs7I5lD4X/zGjR/XIfm+IXXAa3DHzXtSDMNTD9vGj6P0CDNHLIdJO/IjiwBSldvJgfVokwAviwjOph6CRbZm6pRu2Yw3wM7iIyLVWQGfKQDRhZ+Y7Y3xTkBJKmdC0OulyYpeZBjLTKrbZup+dW+s6J
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:24:33.7690
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a5ba2cd8-8c44-48e6-638f-08df4f8ce998
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SG1PEPF000082E3.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB8498

A later change converts komeda to the bridge connector. The connector
created by drm_bridge_connector_init() is allocated with
drmm_connector_init() and has no ->destroy hook, so the explicit
drm_mode_config_cleanup() would drop its last reference and make
drm_connector_free() call a NULL ->destroy on the komeda_kms_attach()
error paths and on unbind.

Switch to drmm_mode_config_init() and drop the explicit cleanup calls,
so DRM releases the mode configuration after the connector cleanup
actions.

The mode configuration is now released after komeda_kms_detach()
returns, so the bridges attached by the encoders are still private
objects in privobj_list when komeda_kms_cleanup_private_objs() runs.
Finalizing them there would make drm_bridge_detach() finalize them a
second time, so walk the pipelines instead and finalize each private
object once.

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Luo Liu <Luo.Liu@cixtech.com>
---
 .../gpu/drm/arm/display/komeda/komeda_kms.c   | 38 +++++++++++--------
 .../gpu/drm/arm/display/komeda/komeda_kms.h   |  2 +-
 .../arm/display/komeda/komeda_private_obj.c   | 23 ++++++++---
 3 files changed, 41 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
index 66854c6cc03f..f55770511276 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.c
@@ -253,12 +253,15 @@ static const struct drm_mode_config_funcs komeda_mode_config_funcs = {
 	.atomic_commit		= drm_atomic_helper_commit,
 };
 
-static void komeda_kms_mode_config_init(struct komeda_kms_dev *kms,
-					struct komeda_dev *mdev)
+static int komeda_kms_mode_config_init(struct komeda_kms_dev *kms,
+				       struct komeda_dev *mdev)
 {
 	struct drm_mode_config *config = &kms->base.mode_config;
+	int err;
 
-	drm_mode_config_init(&kms->base);
+	err = drmm_mode_config_init(&kms->base);
+	if (err)
+		return err;
 
 	komeda_kms_setup_crtcs(kms, mdev);
 
@@ -270,6 +273,8 @@ static void komeda_kms_mode_config_init(struct komeda_kms_dev *kms,
 
 	config->funcs = &komeda_mode_config_funcs;
 	config->helper_private = &komeda_mode_config_helpers;
+
+	return 0;
 }
 
 struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
@@ -287,37 +292,39 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 
 	drm->dev_private = mdev;
 
-	komeda_kms_mode_config_init(kms, mdev);
+	err = komeda_kms_mode_config_init(kms, mdev);
+	if (err)
+		return ERR_PTR(err);
 
 	err = komeda_kms_add_private_objs(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = komeda_kms_add_planes(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = drm_vblank_init(drm, kms->n_crtcs);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = komeda_kms_add_crtcs(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = komeda_kms_add_wb_connectors(kms, mdev);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = drm_mode_config_create_initial_state(drm);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	err = devm_request_irq(drm->dev, mdev->irq,
 			       komeda_kms_irq_handler, IRQF_SHARED,
 			       drm->driver->name, drm);
 	if (err)
-		goto cleanup_mode_config;
+		goto cleanup_private_objs;
 
 	drm_kms_helper_poll_init(drm);
 
@@ -329,9 +336,8 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 
 free_interrupts:
 	drm_kms_helper_poll_fini(drm);
-cleanup_mode_config:
-	drm_mode_config_cleanup(drm);
-	komeda_kms_cleanup_private_objs(kms);
+cleanup_private_objs:
+	komeda_kms_cleanup_private_objs(mdev);
 	drm->dev_private = NULL;
 	return ERR_PTR(err);
 }
@@ -339,12 +345,12 @@ struct komeda_kms_dev *komeda_kms_attach(struct komeda_dev *mdev)
 void komeda_kms_detach(struct komeda_kms_dev *kms)
 {
 	struct drm_device *drm = &kms->base;
+	struct komeda_dev *mdev = drm->dev_private;
 
 	drm_dev_unregister(drm);
 	drm_kms_helper_poll_fini(drm);
 	drm_atomic_helper_shutdown(drm);
-	drm_mode_config_cleanup(drm);
-	komeda_kms_cleanup_private_objs(kms);
+	komeda_kms_cleanup_private_objs(mdev);
 	drm->dev_private = NULL;
 }
 
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_kms.h b/drivers/gpu/drm/arm/display/komeda/komeda_kms.h
index 1cd6fdd1f22c..e9ae30d782bb 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_kms.h
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_kms.h
@@ -184,7 +184,7 @@ int komeda_kms_add_private_objs(struct komeda_kms_dev *kms,
 				struct komeda_dev *mdev);
 int komeda_kms_add_wb_connectors(struct komeda_kms_dev *kms,
 				 struct komeda_dev *mdev);
-void komeda_kms_cleanup_private_objs(struct komeda_kms_dev *kms);
+void komeda_kms_cleanup_private_objs(struct komeda_dev *mdev);
 
 void komeda_crtc_handle_event(struct komeda_crtc   *kcrtc,
 			      struct komeda_events *evts);
diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c b/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c
index 77b3f361091f..51be98ab570e 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_private_obj.c
@@ -502,11 +502,24 @@ int komeda_kms_add_private_objs(struct komeda_kms_dev *kms,
 	return 0;
 }
 
-void komeda_kms_cleanup_private_objs(struct komeda_kms_dev *kms)
+void komeda_kms_cleanup_private_objs(struct komeda_dev *mdev)
 {
-	struct drm_mode_config *config = &kms->base.mode_config;
-	struct drm_private_obj *obj, *next;
+	struct komeda_component *c;
+	struct komeda_pipeline *pipe;
+	unsigned long avail_comps;
+	int i, id;
+
+	for (i = 0; i < mdev->n_pipelines; i++) {
+		pipe = mdev->pipelines[i];
 
-	list_for_each_entry_safe(obj, next, &config->privobj_list, head)
-		drm_atomic_private_obj_fini(obj);
+		if (pipe->obj.funcs)
+			drm_atomic_private_obj_fini(&pipe->obj);
+
+		avail_comps = pipe->avail_comps;
+		for_each_set_bit(id, &avail_comps, 32) {
+			c = komeda_pipeline_get_component(pipe, id);
+			if (c && c->obj.funcs)
+				drm_atomic_private_obj_fini(&c->obj);
+		}
+	}
 }
-- 
2.25.1

