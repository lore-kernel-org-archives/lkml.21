Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756852;
	b=eFsUCriNl9w9DEQFUqaYhx7wasBmPCzY2Zi5n0sn+HFxjePxn2E6E24GTptk6g2Tlpp0
	 cdWtRKQbv+acjM+NKvWyBjh6FsRVeyhmBsa3/XV1wPs4YHVrRsjBTvmm580fiWbSVXTyF
	 G4GoRmwPWDu/JLOaNOd+IaJ0tnoHsEj/W/oSuSEs+7yckdKpBdaT16ts3LaH8IAKLRsee
	 BhhfdnprwxW77CIr7UXliKuZZHbP2yaJF+Id9WwIqW/ehJzGfc10vCSlgzQ/ziYpuGsPU
	 S/AXfW6gW1JyVees9YaqwTa6DSdQgQYvUwRn7ABjLYuwYx9YWAEMMypoAcHYLKly3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
	b=bssnM4V5Bh4yWTxuT8r9Ml17yIjMULdteyL8wtkIAo1SSMbTVY+WHeNgk1FeLYnmrPA1
	 PHGmRD8/YE9TqOuVGatmQAwwui5d2Nds/rDwfeyhbX9/aLz4L+Mc8mpWDXWOOdkr8vJiA
	 R+jn+L01aPBmG9oHfiYZFHcdndtShGTgaapyUqRrDygwo7Q0XAxtEsJKW2T3k6YpOX3IK
	 qUsnarosrCN4m0Y5rvpkF3Qek6ZJp+cseisFgF6VkRuZFcvImXxeyQgx4ctV5f+BpiXWc
	 qgGd9kBwTo9E5gGDVSePFjz+ZeXVEEEjMqVdj00UV3Q1MLhPX2qA1lQ5p16trRK1ynA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DZz/M8Ry";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F379A60A5BD7
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F379A60A5BD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZz/M8Ry
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so6780466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756850; x=1797361650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=DZz/M8RykY+6vVVm0A9kAsKsMRA2qBp74NGBE2M4Lir32wj7uU47DjUC8CMNd3Lbj3
         +3Tr/FFfEDbaxFx18cGLVE8Fnz8xf+5zepP4gu6ELtuc9gzsx1aTKesX05hb0t958WvV
         s4bcuhPM0hXKCBbXaJzVRpM3rgSdcQIm7m4Xh0MUOPyifMZI3+2lTKvygruRHwkyn7sj
         R+81qVnbbsf5BrtnwKuFNsjd6BEv1ebqhLxqMyy83jY26KoypT/zgT1v/TXAvbCYe3LX
         TnBIGqf0M7nHYUAvJTS28vImZ4kzjt/K5zrPYIeP89Riix/RI0DM+xbIaORmup/D+tii
         Ob3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756850; x=1797361650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TD0E6fUOZZ13OjMPNgtpOnqeVrYSrptZUPxVVkZzKFc=;
        b=jPeHwH+d4dyxMohCakJVS0sBb23gLhYVMOtIJgMyVpv+4e7WB/Gr6BpAdOdXH6PFMG
         0TrzeHsd5F0sszzUjJW/xh3UbHJehmC59U451M95SE0ePX8B0VJkf98aL4vRI5z3SKQ2
         8FH93e8pM0CSKXx9J9ucVIwk0sleVCxGk5BkDJNZyzt3nU/XaEq4tukO9CCNp91mYeIz
         cSSVzgpFhgDi/mEh/mcscofyLeT6Of/WTmp3usFKrPU8aK5WTj/7qGxEmdLmzFhXaTd9
         hv1Y6MdTpJOudtW/LcAOzQiS0cmDbTCqO8XTRrsPRO3uhb+Jr7EV+v1Di6WYAKl3utdb
         WHqg==
X-Gm-Message-State: APuU4Z9ZnGvyF5QwaWk/Sdp0VTpBqtk6cN/WNdRwrck+hLqYTY5Q3Fmq
	qBIdocB7m4NMRuejXWR1OwScWkVzRwdaxrH4vqDqnrgrah5qO4TC6MvB
X-Gm-Gg: AZFdTZcB2osWR6tx/DvK/tUiygDXk1HNAxKlAlI4pRHneLqWkTE0DT3W/jwHIKlewbp
	fptC8ewCYcXie30wuoNHcLH7ykLURdT3U2VwStkVbofmp1RlN9gveAoEB+w5iWFA5VJ5m3i/Inu
	RSYF9J+iH4N1b5/agRFKFezPmRjgYPvLXAliuogL6+JFFo/PuF5QteuIYTkl5LIT2j99k0u7Exp
	95oibqaQUFrE2bIjByqrzy0dbxZmykNaCEI+Gk1p8DgpPICIILK+MtQWGHrF8R7p7y3NBOuSIDY
	803RIMq1to51u72a8MWUicugPDietCwhtWGe3uHiNgRO5wy+0XoD3DrGw6kef9rZQWFyuPSDrci
	zG+gaoUhxRTQpGbLFkSw362k0ZC1nnBkoVcp9ndhwL0Bmdl2Ooj5KCbKVrBVp6klSUE4E3WNQWK
	jtJqWmyB7rhdIyS7U8W/pEKcy9OXbOZeC9xAmrTdyhpdsEMgsjlvENyVNReSw9Eq9qfnTg5BAEo
	v43jCqn/rjSKCEuA4fpjmyrIAmscPMaf3EhmZQ2b6yW7Yp7HTC3hQ0rcDk8dwpHUf5YFDloRjn8
	l19NDONsp7WLaTe8AYtAq9nPNpLl1MTCRauDj8AdLoo1am4CMUV+wj/T0r6mhWV9Q9COijQNQou
	b0I0qae8MdQbOm2WsyduCLQ+kdCHm/XE=
X-Received: by 2002:a17:907:3d44:b0:c44:9a32:b27 with SMTP id a640c23a62f3a-c55962ce017mr31621466b.25.1796756850418;
        Tue, 08 Dec 2026 11:07:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:29 -0800 (PST)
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
Subject: [PATCH v3 16/16] media: tegra-video: vip: Add pad and media operations for VIP
Date: Tue,  8 Dec 2026 21:06:45 +0200
Message-ID: <20261208190645.69219-17-clamor95@gmail.com>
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

Implement pad format enumeration, format negotiation clamped to SoC
limits via vi_fmt_align(), and v4l2_subdev_link_validate() for VIP bridge
channels.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vip.c   | 105 +++++++++++++++++-
 1 file changed, 104 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index 040776775aacc..27001a8e01ded 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -21,6 +21,14 @@
 #include "vip.h"
 #include "video.h"
 
+static const u32 tegra_vip_mbus_formats[] = {
+	/* YUV422 */
+	MEDIA_BUS_FMT_UYVY8_2X8,
+	MEDIA_BUS_FMT_VYUY8_2X8,
+	MEDIA_BUS_FMT_YUYV8_2X8,
+	MEDIA_BUS_FMT_YVYU8_2X8,
+};
+
 static inline struct tegra_vip *host1x_client_to_vip(struct host1x_client *client)
 {
 	return container_of(client, struct tegra_vip, client);
@@ -36,6 +44,80 @@ static inline struct tegra_vip *vip_channel_to_vip(struct tegra_vip_channel *cha
 	return container_of(chan, struct tegra_vip, chan);
 }
 
+static u32 tegra_vip_get_format_code(u32 code)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(tegra_vip_mbus_formats); i++)
+		if (tegra_vip_mbus_formats[i] == code)
+			break;
+
+	if (i >= ARRAY_SIZE(tegra_vip_mbus_formats))
+		i = 0;
+
+	return tegra_vip_mbus_formats[i];
+}
+
+static int tegra_vip_enum_bus_code(struct v4l2_subdev *subdev,
+				   struct v4l2_subdev_state *state,
+				   struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *sink_fmt;
+
+	if (code->pad == TEGRA_VIP_PAD_SINK) {
+		if (code->index >= ARRAY_SIZE(tegra_vip_mbus_formats))
+			return -EINVAL;
+
+		code->code = tegra_vip_mbus_formats[code->index];
+	} else {
+		if (code->index > 0)
+			return -EINVAL;
+
+		sink_fmt = v4l2_subdev_state_get_format(state,
+							TEGRA_VIP_PAD_SINK);
+		code->code = sink_fmt->code;
+	}
+
+	return 0;
+}
+
+static int tegra_vip_set_format(struct v4l2_subdev *subdev,
+				const struct v4l2_subdev_client_info *ci,
+				struct v4l2_subdev_state *state,
+				struct v4l2_subdev_format *format)
+{
+	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
+	struct v4l2_mbus_framefmt *mbus_fmt = &format->format;
+	struct v4l2_mbus_framefmt *sink_fmt, *src_fmt;
+	const struct v4l2_frmsize_stepwise *stepwise;
+
+	if (!chan)
+		return -EINVAL;
+
+	/* The format on the source pad always matches the sink pad */
+	if (format->pad == TEGRA_VIP_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(subdev, state, format);
+
+	sink_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, TEGRA_VIP_PAD_SOURCE);
+	if (!sink_fmt || !src_fmt)
+		return -EINVAL;
+
+	mbus_fmt->code = tegra_vip_get_format_code(mbus_fmt->code);
+	mbus_fmt->field = V4L2_FIELD_NONE;
+
+	stepwise = chan->vi->soc->framesize;
+	mbus_fmt->width = clamp_t(u32, mbus_fmt->width, stepwise->min_width,
+				  stepwise->max_width);
+	mbus_fmt->height = clamp_t(u32, mbus_fmt->height, stepwise->min_height,
+				   stepwise->max_height);
+
+	*sink_fmt = *mbus_fmt;
+	*src_fmt = *mbus_fmt;
+
+	return 0;
+}
+
 /* Find the previous subdev in the pipeline (i.e. the one connected to our sink pad) */
 static struct v4l2_subdev *tegra_vip_channel_get_prev_subdev(struct tegra_vip_channel *chan)
 {
@@ -104,8 +186,19 @@ static const struct v4l2_subdev_video_ops tegra_vip_video_ops = {
 	.s_stream = tegra_vip_s_stream,
 };
 
+static const struct v4l2_subdev_pad_ops tegra_vip_pad_ops = {
+	.enum_mbus_code = tegra_vip_enum_bus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = tegra_vip_set_format,
+};
+
 static const struct v4l2_subdev_ops tegra_vip_ops = {
-	.video  = &tegra_vip_video_ops,
+	.video = &tegra_vip_video_ops,
+	.pad = &tegra_vip_pad_ops,
+};
+
+static const struct media_entity_operations tegra_vip_media_ops = {
+	.link_validate = v4l2_subdev_link_validate,
 };
 
 static int tegra_vip_channel_of_parse(struct tegra_vip *vip)
@@ -165,12 +258,21 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_vip_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
 		return dev_err_probe(vip->dev, err, "failed to initialize media entity\n");
 
+	err = v4l2_subdev_init_finalize(subdev);
+	if (err < 0) {
+		subdev->dev = NULL;
+		media_entity_cleanup(&subdev->entity);
+		return dev_err_probe(vip->dev, err,
+				     "failed to initialize subdev state\n");
+	}
+
 	err = v4l2_async_register_subdev(subdev);
 	if (err) {
 		dev_err_probe(vip->dev, err, "failed to register subdev\n");
@@ -210,6 +312,7 @@ static int tegra_vip_exit(struct host1x_client *client)
 	struct v4l2_subdev *subdev = &vip->chan.subdev;
 
 	v4l2_async_unregister_subdev(subdev);
+	v4l2_subdev_cleanup(subdev);
 	media_entity_cleanup(&subdev->entity);
 	of_node_put(vip->chan.of_node);
 
-- 
2.53.0

