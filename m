Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756848;
	b=OsEI444IbO9pAE4pprjJbqo/jdiR9uV5R6UtlX6nQ4NUn3aML8Hn5hdrCrmbNMMzwR6L
	 wgHcEwbs8WE/U0eoQ0Iq7I3hiznqXA8/fcoaO1REURDjfbF5+6kNhxGzu7cIO4nSSCNTs
	 S2xXOkfC7jW4LbF9ZrUIj2OZE3zf8NK38V7WTxuVWPIQVDw0yAa7ojK9csaq08My7j01L
	 +O2KN7Hdet8ROUWLV4PmAC0jYcVYj/Ukr+ML/Xm2kvl4uF0TX3FhdnG1MDLf5d8lSA782
	 8+4IUoU3D/c/IivlO6w6DJ572mRAEDdRhbaJR4lsvGHjf82MIv9bBoFKBV/Xp+WpZ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
	b=zo7n6AfvYWVe23u/Ixef7ypIdS2GBSXtE0qiSgtKvNWpKeMvoXkn+qckLWpGtEcTER+U
	 ufhmJVtnEVCF1HdCpdOTt99xchle4tSMLSsleV4tZ0D5gzUDnYldDoOqTP3VE65wWW5vJ
	 gvu149eSn/1O9+eb9yRUFhofehxZZr3nFphASsBc9hxGlO0CcmKou5kDomF0S9xGhyMnY
	 qYE4JtvoanvY2idqloEB+60PQHO23hWr0w3GG6hOD7BS5R3s8i5mrTGpI2l6hkIAuiuMT
	 nhNm5gAdpGZU3LWK5cBNO44t/uDGuP2W3DwO/LYs7nepwvOYPjfab1YVuIsXeCGAkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6iAkUp7;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D7960A3833
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D7960A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6iAkUp7
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55633f9a1dso6991766b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756846; x=1797361646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
        b=h6iAkUp7OmqufcdwFSpbrNDDwruCx2cs28qfuWd8gdqFdczHWC+IkF0XPhhorlvfSS
         ITpYmFzaI7VlBQH6QwhuNe5nQrfzxst/qfEIcRv6O2fYL/k4Cc9Sjiqi9pQkDqp1Taws
         AwxjZotB50ZrhCCHjPKRsY4FXUmfCgtI+BEy07ER1mMybyyFysJB5njxd9Yyd5Rw+Ocp
         WfhRrOr7+A6Set4XmDzhbGii4QTy3LtWppE2t02jBGJbzOjzpw/N35MbQHqudJ6WNlgm
         WbPFFSizLtidLFo4409xUw1iojFP2IipTTawPGVCLlegLHtAH4L7nl/00GXo/NZbk9Ae
         EnaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756846; x=1797361646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Edbc8B3wamoMxKH1bE85SuwpDixjKkS60olIIwx3sns=;
        b=BgHNZFwvhVr8mALFuarDZ1abhJzfcx9YOqLuAWVYxTlUX6wuYWRMro3D1YXFWZ/1Ns
         s1VCGtLgjeWZuPh36LVRFPoM+wfSNGosLxmIHB+u9RTdPfsmvh4+2Qu0bJMrQlDRsStI
         EVlqigtjSAt2uyZw5f8+5C1eCAOw4SUCOKYMuhCjQkiCOxAjmxHuk1sjbzzQvyDRVMpW
         If12dRrNMeq70PbePg6C0pd6P347tgAkjdVLa2MjbpR7D251CT49TafsGhsPIh/fXR6Q
         a/j9X7UMCKOZRORM2NC86CcVr2Qlkd1OLj8fvva50wNFFpmP5UgPbZoBUCg/+vv6VUJC
         eLGw==
X-Gm-Message-State: APuU4Z+PyMWxIydD38rQQv/2WOrbjJCNTXdxredFT/NPTYc9JPDWSgA+
	22bqtLqug5/hAgkYKoCa96rwU5Ag3mc+XYVUW7QSyMAfla1995EHteFS
X-Gm-Gg: AZFdTZfhKubA2RkGEvZjmtDinzzTM0hY04aZRV9SsI52ouKmDy+6zMm0t9f57LNGWK3
	u35WA7+Ef7QmaMrKxqnqQAg9JIj6sSM/8bteUMzJmRA/R+ZqFLPDTnIWHVReg7vNB2ZnewSoDI7
	BIPlNCj9xEpcVxO956aLg3hK22jVdoZtT9rO8QrglYjL2MvayDVLSsabVA94tk9h0PHAggivjRU
	tIPMcBaelxWo0A4s32oCTVqDc5s07pZdKqNmfv6IfKZRLqOeDPUgD4Mc13EedRRQr6ab+OQOEOI
	SASzPitkbPFiEgAIqctjsDTz4qFbiYoQ0qi0seeKWEb5wNX1sNgoHvyj4vjsIopnomojn0N/h8D
	ANHZjwohG+LhZJ//sxZ/GvJ9gj+gTvV6Fo+IChb8jbkRcyXrxPgl2flHbIH7v2IoH+vi+I8RUEK
	kDo680KN5Q0CX2/hW71J5wTokgxDLCQS/mlDbJKfLp9qlGjSZIorMf74HiBC8Nvvidwa5xPzvOy
	+wHoT3BOn1xZ76Czdb4wSdFb4dz6skE1Q7kTmESkA/dQ5ztr2Fs219J70TUrctCNSmWGCJXNBr0
	49d9i0Ha5c5b1jEpMm9xUpVWpWSsdfarGDQLbY1tzTP7L5KQ3a/nxJVwjpbauLJiLQZ92pSSbOv
	M0GZyS+IdIPgzbJ72/YdNIyglGNmhaMQ=
X-Received: by 2002:a17:907:3e0d:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55960acd73mr41639666b.20.1796756846305;
        Tue, 08 Dec 2026 11:07:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:25 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 13/16] media: tegra-video: Remove remote source subdev helper
Date: Tue,  8 Dec 2026 21:06:42 +0200
Message-ID: <20261208190645.69219-14-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

Look up the remote source subdevice directly via
media_entity_remote_source_pad_unique() in csi_get_pixel_rate(),
tegra_csi_enable_stream(), and tegra_csi_disable_stream(), allowing
tegra_channel_get_remote_source_subdev() and its subdev hostdata setup in
VI to be removed.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 38 +++++++++++++------
 .../media/platform/nvidia/tegra-video/vi.c    | 30 ---------------
 .../media/platform/nvidia/tegra-video/vi.h    |  2 -
 3 files changed, 27 insertions(+), 43 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index add526de536f9..e67f57d41c7d8 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -282,12 +282,18 @@ static int csi_init_state(struct v4l2_subdev *sd,
 
 static unsigned int csi_get_pixel_rate(struct tegra_csi_channel *csi_chan)
 {
-	struct tegra_vi_channel *chan;
+	struct v4l2_subdev *subdev = &csi_chan->subdev;
 	struct v4l2_subdev *src_subdev;
 	struct v4l2_ctrl *ctrl;
+	struct media_pad *pad;
+
+	pad = media_entity_remote_source_pad_unique(&subdev->entity);
+	if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity)) {
+		dev_err(csi_chan->csi->dev, "failed to get source entity\n");
+		return 0;
+	}
 
-	chan = v4l2_get_subdev_hostdata(&csi_chan->subdev);
-	src_subdev = tegra_channel_get_remote_source_subdev(chan);
+	src_subdev = media_entity_to_v4l2_subdev(pad->entity);
 	ctrl = v4l2_ctrl_find(src_subdev->ctrl_handler, V4L2_CID_PIXEL_RATE);
 	if (ctrl)
 		return v4l2_ctrl_g_ctrl_int64(ctrl);
@@ -383,6 +389,8 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 
 	if (csi_chan->mipi) {
 		struct v4l2_subdev *src_subdev;
+		struct media_pad *pad;
+
 		/*
 		 * TRM has incorrectly documented to wait for done status from
 		 * calibration logic after CSI interface power on.
@@ -392,9 +400,14 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 		 * CSI subdev stream-on triggers start of MIPI pads calibration.
 		 * Wait for calibration to finish here after sensor subdev stream-on.
 		 */
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
-		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (IS_ERR(pad) || !is_media_entity_v4l2_subdev(pad->entity)) {
+			ret = -ENODEV;
+			goto disable_csi_stream;
+		}
 
+		src_subdev = media_entity_to_v4l2_subdev(pad->entity);
+		ret = v4l2_subdev_call(src_subdev, video, s_stream, true);
 		if (ret < 0 && ret != -ENOIOCTLCMD)
 			goto disable_csi_stream;
 
@@ -425,7 +438,6 @@ static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 
 static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 {
-	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
 	struct tegra_csi_channel *csi_chan = to_csi_chan(subdev);
 	struct tegra_csi *csi = csi_chan->csi;
 	int err;
@@ -436,11 +448,15 @@ static int tegra_csi_disable_stream(struct v4l2_subdev *subdev)
 	 */
 	if (csi_chan->mipi) {
 		struct v4l2_subdev *src_subdev;
-
-		src_subdev = tegra_channel_get_remote_source_subdev(chan);
-		err = v4l2_subdev_call(src_subdev, video, s_stream, false);
-		if (err < 0 && err != -ENOIOCTLCMD)
-			dev_err_probe(csi->dev, err, "source subdev stream off failed\n");
+		struct media_pad *pad;
+
+		pad = media_entity_remote_source_pad_unique(&subdev->entity);
+		if (pad && is_media_entity_v4l2_subdev(pad->entity)) {
+			src_subdev = media_entity_to_v4l2_subdev(pad->entity);
+			err = v4l2_subdev_call(src_subdev, video, s_stream, false);
+			if (err < 0 && err != -ENOIOCTLCMD)
+				dev_err(csi->dev, "source subdev stream off failed: %d\n", err);
+		}
 	}
 
 	csi->ops->csi_stop_streaming(csi_chan);
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b8be1d1c4c47d..d18765189f493 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -181,33 +181,6 @@ tegra_channel_get_remote_bridge_subdev(struct tegra_vi_channel *chan)
 	return media_entity_to_v4l2_subdev(pad->entity);
 }
 
-/*
- * Walk up the chain until the initial source (e.g. image sensor)
- */
-struct v4l2_subdev *
-tegra_channel_get_remote_source_subdev(struct tegra_vi_channel *chan)
-{
-	struct media_pad *pad;
-	struct v4l2_subdev *subdev;
-	struct media_entity *entity;
-
-	subdev = tegra_channel_get_remote_bridge_subdev(chan);
-	if (!subdev)
-		return NULL;
-
-	pad = &subdev->entity.pads[0];
-	while (!(pad->flags & MEDIA_PAD_FL_SOURCE)) {
-		pad = media_pad_remote_pad_first(pad);
-		if (!pad || !is_media_entity_v4l2_subdev(pad->entity))
-			break;
-		entity = pad->entity;
-		pad = &entity->pads[0];
-		subdev = media_entity_to_v4l2_subdev(entity);
-	}
-
-	return subdev;
-}
-
 static int tegra_channel_enable_stream(struct tegra_vi_channel *chan)
 {
 	struct v4l2_subdev *subdev;
@@ -1301,9 +1274,6 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 
 	v4l2_set_subdev_hostdata(subdev, chan);
 
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	v4l2_set_subdev_hostdata(subdev, chan);
-
 	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
 	if (ret) {
 		dev_err(vi->dev, "failed to register subdev nodes\n");
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 8788a88b9528f..0e2a32ecef7df 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -303,8 +303,6 @@ extern const struct tegra_vi_soc tegra210_vi_soc;
 
 struct v4l2_subdev *
 tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan);
-struct v4l2_subdev *
-tegra_channel_get_remote_source_subdev(struct tegra_vi_channel *chan);
 int tegra_channel_set_stream(struct tegra_vi_channel *chan, bool on);
 void tegra_channel_release_buffers(struct tegra_vi_channel *chan,
 				   enum vb2_buffer_state state);
-- 
2.53.0

