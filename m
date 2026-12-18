Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618727;
	b=b/P8dWLv5FhQKLTkM0o+xiyj7bhieW/UB3cObJUX2i+UHN90r7vG8pHa2rQ6hUt8Wbdw
	 hXKhza6Ofq/SSEN0vcenHqiw5BDHI06TgBiBrQTBw976vlcbYWn9dieyAwKROzbYCh+Wk
	 IxBO9m87OrlvIARH2FCtQihdVqovRlE7a54tiF8orYnpQ8CgruweqnZ59mSBtz64CcuKJ
	 NsZg5sseQBtYlggVxbt58IfGkPEJGsR06aHUtZGmX6w/6c1y4h/BZ77vHhqnp1SxksAEv
	 v1znEO22fb3OZ2NeUwmPIr4VcTvYcKW8FDDhRbyhmnJb76CF+kUJjXTYif2/wmw18xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618727;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=Y9Dx5lNPHotH5LjF0iP4Md9yeou4APIyk1TFXAMsMFU=;
	b=022W06MR/sAQLBJGPA3hqyq1TwfvqCydvK13JtDBLMQ13wnPBup15fMX8KprtNz48d7J
	 bJcu522COMSvE6Ztj70ByXwoCKEyP88aj610Oukzcc5+oe1fzmL5eCj+6+Sc5cDa7cgl8
	 n8uWTk2tZ5DKpt3mqdUzHf3E7L5gaaH9y1pYwB6tV3Hf/enIyuQtyDz2RoY7xO29Y1WZv
	 W2mpyZ+yEJMbqjMA3lTUCQsoPzjuscVRKiWYiH5waY0S4LMTD8znGYg2kcTP+QxuA2dP/
	 02X/cdwDYnux5s5H1jHptvEtD01l/3l1G4uCRTZLg2xDpaGtQ482tf4oFfdFfWxYB3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OJc86i34;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F744606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F744606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OJc86i34
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DF4991A1B3C;
	Fri, 18 Dec 2026 18:32:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AF3966044E;
	Fri, 18 Dec 2026 18:32:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2E517103C1455;
	Fri, 18 Dec 2026 19:31:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618723; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Y9Dx5lNPHotH5LjF0iP4Md9yeou4APIyk1TFXAMsMFU=;
	b=OJc86i34GWLyZ6qjX7ZqbjB8ZnMg4eeuuuK5hY+Ms73V7FvZT707pQf3kePjngz9+0hlaW
	+ZmRQtvBSIPJCE0dKqY1wvipGqcFEYdMJBRjHymwUzmKNURT1ifZSwO2epHoYIIGKdEKZy
	mD3lyhhhhriCkDVEqv8t2CksLv475Z8RedDdr//ZJlnazNifD7aL+4bbkxs6YWps0/6ZJi
	T23LNlsoDBBCqIMqhnjEzSfWajcWLcJgADBwmCs37NTFZ8UKIJ8gtxtfLtp1uGKq4scgvg
	u1gDiRYgMV2URey42htPlbLPrUQUBAvtvNl+R9gEUSaRlrIgGzVON9TC6gcvkw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:20 +0100
Subject: [PATCH v8 31/42] drm/vkms: Rename vkms_connector_init to
 vkms_connector_init_static
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-31-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2848;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=0lLngUjkkUPc2SUlh8Bkjxc0gnQ4iZ8mk09IsDW1wNI=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs5rcimxfXIx89KbN41oaJlTWyz4g6QodZzg
 L9thll29paJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7ORsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLRQg//VKumoNOC/GdrxbyUofA6e4hxKHLCOf7
 4AMrx8LyuwLGeJmtIyPKSEj9gwR4QXRnP0lAjkOcEkIhlhIB4muTDMmdQ5NQTkjcgm97dF37OVf
 IMxQdb5FyhnDux44K79B8BHbrznEKoJe3gYLnrOqWF03Tp+mu4joizLhKoL/JVX1CjSmXDwRM33
 J5DbBHHJYsWNxAWEzut01RM0Sc/G/Ib4y6V3/ClvLyYejusQNDoWuiW9XUpCIZTA6dHGzvZKDaN
 oGRlemNmo85gAPY2KxwScrrZdwc/h0Dzz/AEp2La0orklQ6IQoQPzfziVtGNyA6EFuQZGhuhFUS
 KSwbqrrODpcrPbxiT7nOEHfsg3Ahf+xOOoHCdeEI8v6DaoCQggpgRDdYNsxGn1m37t0F0mbY33/
 yVcNaMPK+Zlz48gPYPeFPkN4rfyXorjvCLyF3lrTbIw5297yjRz9uHHYVyX5SIDK4uqsvpLJ8GR
 g/sbExXrJ5w21t3D8GjrS5Rnrp2XXioH0UvB/y//WiYeAW3nYGNZcR2Jctq22rj2V40ZP1/SfU7
 GgxUU0VlomEMwy8s7pMiZfgzBYjJqAntfvWbR6EPoCgIIqAO9sqPFNfmjE3AbtNnnhiz+iO65hn
 CPq8gVGI1FNGAbL3ClsC69ffgtYLWghS8+V5uqTLKFglTCYeezL8=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

With the introduction of dynamic connectors we will have two way of
initializing a VKMS connector. Rename the current function to clarify
the case.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/vkms/vkms_connector.c | 5 ++---
 drivers/gpu/drm/vkms/vkms_connector.h | 6 +++---
 drivers/gpu/drm/vkms/vkms_output.c    | 2 +-
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_connector.c b/drivers/gpu/drm/vkms/vkms_connector.c
index 84c49915ed44..7264ca84f910 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.c
+++ b/drivers/gpu/drm/vkms/vkms_connector.c
@@ -76,9 +76,8 @@ static void vkms_connector_static_cfg_release(struct drm_device *dev, void *res)
 	vkms_config_connector_put(connector->cfg);
 }
 
-
-struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
-					   struct vkms_config_connector *connector_cfg)
+struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
+						  struct vkms_config_connector *connector_cfg)
 {
 	struct drm_device *dev = &vkmsdev->drm;
 	struct vkms_connector *connector;
diff --git a/drivers/gpu/drm/vkms/vkms_connector.h b/drivers/gpu/drm/vkms/vkms_connector.h
index 89d7f3a15d6e..61a8dd55d7f7 100644
--- a/drivers/gpu/drm/vkms/vkms_connector.h
+++ b/drivers/gpu/drm/vkms/vkms_connector.h
@@ -23,15 +23,15 @@ struct vkms_connector {
 };
 
 /**
- * vkms_connector_init() - Initialize a connector
+ * vkms_connector_init_static() - Initialize a connector
  * @vkmsdev: VKMS device containing the connector
  * @connector_cfg: Connector's configuration
  *
  * Returns:
  * The connector or an error on failure.
  */
-struct vkms_connector *vkms_connector_init(struct vkms_device *vkmsdev,
-					   struct vkms_config_connector *connector_cfg);
+struct vkms_connector *vkms_connector_init_static(struct vkms_device *vkmsdev,
+						  struct vkms_config_connector *connector_cfg);
 
 /**
  * vkms_trigger_connector_hotplug() - Update the device's connectors status
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index a2117a5f8fa8..7dd06d8cb2ed 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -100,7 +100,7 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 			struct vkms_config_encoder *possible_encoder;
 			unsigned long idx = 0;
 
-			connector_cfg->connector = vkms_connector_init(vkmsdev, connector_cfg);
+			connector_cfg->connector = vkms_connector_init_static(vkmsdev, connector_cfg);
 			if (IS_ERR(connector_cfg->connector)) {
 				DRM_ERROR("Failed to init connector\n");
 				return PTR_ERR(connector_cfg->connector);

-- 
2.56.0

