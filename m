Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756851;
	b=df/9cpSe5o0PL2BLxiZotydQhPdAbjoI25IB6RUtLt6QhD79Tas2EZzriGpZnT7SIvKa
	 IMlElrkv3XCDv3J/KYfXIQ+GQBzJpYkiVl1gCfQEFEhEpS0uC1pCIXgpBmEGAs2XDd0rO
	 4tUwRzNURhqAPok6/2vbsFCPwVkHsnUqbxLBz5MhWUThMnWQG96RtvYQVshRxU3D8HdZX
	 /1l3G0Jmz12da8yupxICNJ19u17kuxFLa7F+R+Rm13Vp0UpFybZ8kJQ4X0bHRcH7s2P3D
	 bL2dYP/lPFZIle5vldd45hSBAx0VD0mVaAgzxVsejPreK0u/2coZgRSw1CryXhuni5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gihwffPJErCUX4ajd9RzBx6/4bejYewvzmwEfdCtzew=;
	b=J5iPxzr6MvOOVLtrx3NgB84bJrSbF6CjZEF3zvLjoA+jWRygPbypymddoyajX/KixRG6
	 j+yovMagMvov0qtNCRC73wpdao+Zcl+4/bmlfYMvYp3oG34tBiAVC8sS8Wwqp2leTTEBU
	 vK5Gihrz0efi4KiWXgZfx4z1gRLlfV8rPkHdJcKMN9UGF3/wItF85Iekj5u1h+l+cu63E
	 Fi9Gb1FMZgOaoag9qOVqJmat9HTMdXySFQ5vMVlixVocXRAyJjfJLmUrNl5XqqeBP99ZT
	 Pb9+awiEasTsgpQ3RZ0GZNerQZXRMoD7OJOMrAQx/sVLUtWwe2EIWVaJCrodLVdqgyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrJa7X2r;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B653760A5BDA
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B653760A5BDA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrJa7X2r
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50aaad19fbso7816266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756849; x=1797361649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gihwffPJErCUX4ajd9RzBx6/4bejYewvzmwEfdCtzew=;
        b=WrJa7X2ru+9yE14ZPC59kHvkZM5yB6TYj6+lTpAU+KF3Ol1L7hRXjO4+V5hvG+OJBp
         uBe4W7w5NAivs8GB6tCmrn+DDa04tCPO1qusxTQJBhBIsnNQ9W0eK4uzxQKLHUHLrRIm
         SCjwaydwuJVjZzQVrBM06RXiZ+fMPlMWu27R7qwtu5TkhcWVk8nq+0mwEthbBFlNQKsQ
         leleeZp4WTyluhbhnoZSbzosuWfOEk1vwimqkeJhRAA0KoJDzSaK/Nf/1pIpbjYzfaD5
         I8cBXbrjy+TCsuGVdesLT5OH66fH9VC2geekNVJQ/iDoobV8AbNiARrmKARsnUgfyj0m
         kv9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756849; x=1797361649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gihwffPJErCUX4ajd9RzBx6/4bejYewvzmwEfdCtzew=;
        b=EjafXX1U0rJZlc0CFekGs2EZj8H3O52rPbjuIVSXWNMUP2HlAdhJA1zCbViZNvsp7K
         bBJnWrb6PW6rno29HYq8ANPzgxjkNzBRXj9OANTkv4D6eRX2YoHucrcLPw5YdfLpNN9P
         AjD4l/VXwsYSqDKmF7Wc1oJBGugFR/Kadm30hb5RpiJXCxprvjx37DY1AXFrpRUfwmdp
         h3XSgMvdZyTZGfYPYSvv1YspWIU9Gd6b9VjPXEj9c6zD+Y6sIYAgBaMi56DJlaB2ykTp
         fIBh5NAYaQJh/pDnw3+xZ1TpJSSvUwC3EfZrdwhESQu4vZ762V0TW4RqsrkDMVizt/ll
         pZ7w==
X-Gm-Message-State: APuU4Z/xuOwovBNkO3IFczNAQwRf/etAmpoBqTaYT3dRAEhnPjbHt8jS
	4zlFvWw8WIMfw9CFPZuu5DpBa1dN7/Y03wZ4xG3Mwx6eSLI90ZfWNuZb
X-Gm-Gg: AZFdTZcrKpm9oHCvj7EEqlVBacuDp7hcvevg9WvBqOCHXVgWJhbvlz89hST+ZQGva0n
	ZJPI8mE1nuuEl2oNiY28Y58eRSRc0tgzffLlbakJJCO9uj086VFlQLAfXzFsOT2Wci/gEeorlU1
	rLxYe2xA8HjWXdOr6fqFjG4/y46wW2n4C5JryF3EMpWv5KvOT7QQoG6BeJVBem022CV2GH9FqXN
	wolxWqXPPS6gcxMm11bXHIkyz3RDw1lOUgdIQzQJ3FBgV7xcckZuxGRs+h2EkmNPEgVO4dRfryT
	+CnPLPmXAj8o5gavMglVjKebVANHJeFMHWyrFCY5ZH3xUfDHp70D5i9zgTo1uDNCVZGknH2qjhk
	yIjRvi3QAvRc/qY0rDoqiGhmxcwXCmxP5E6b4AbKwlsxwXNASqMqRe8YLSz10bKcqQ2i9OqtNFW
	yXnzwz/YXW7v/vjtFLqmceH9/cVBOmGd6WHoe85bBAOVCnZrHLs7zMTLQz1gulSqYJuY+qkFhF8
	MdSjNusCpD0xJhHXI1TYInmvjoZmpegdHnj6EFhU78j2CoPdlhjcE6FjQ7qFc3tY5jbMPUuBgGe
	UEPNDkRBIMDSUpCVwVDn0mp/iP5q0UNjz29BxpRRh0YeyUjo5WDoIPDc1ycQ25KZPUkUv4L9trh
	Yxfd1/vg4DQ==
X-Received: by 2002:a17:907:e888:b0:c55:5775:26fa with SMTP id a640c23a62f3a-c5596236b9fmr37316666b.9.1796756849028;
        Tue, 08 Dec 2026 11:07:29 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:28 -0800 (PST)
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
Subject: [PATCH v3 15/16] media: tegra-video: csi: Add pad and media operations for own CSI channels
Date: Tue,  8 Dec 2026 21:06:44 +0200
Message-ID: <20261208190645.69219-16-clamor95@gmail.com>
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
limits via vi_fmt_align(), subdevice state initialization across sink and
source pads, and v4l2_subdev_link_validate() for CSI bridge channels
when TPG mode is disabled.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/csi.c   | 152 +++++++++++++++++-
 1 file changed, 150 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index f6cf1481fc9ba..3211d96cd1120 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -323,6 +323,136 @@ void tegra_csi_calc_settle_time(struct tegra_csi_channel *csi_chan,
 				   / (2 * pix_clk_mhz) - 5000) / 1000;
 }
 
+/*
+ * Proper CSI configuration
+ */
+
+enum tegra_csi_bridge_pad {
+	TEGRA_CSI_PAD_SINK = 0,
+	TEGRA_CSI_PAD_SOURCE = 1,
+	TEGRA_CSI_NUM_PADS,
+};
+
+static const u32 tegra_csi_mbus_formats[] = {
+	/* RAW 8 */
+	MEDIA_BUS_FMT_SGBRG8_1X8,
+	MEDIA_BUS_FMT_SBGGR8_1X8,
+	MEDIA_BUS_FMT_SRGGB8_1X8,
+	MEDIA_BUS_FMT_SGRBG8_1X8,
+	/* RAW 10 */
+	MEDIA_BUS_FMT_SGBRG10_1X10,
+	MEDIA_BUS_FMT_SBGGR10_1X10,
+	MEDIA_BUS_FMT_SRGGB10_1X10,
+	MEDIA_BUS_FMT_SGRBG10_1X10,
+	/* RAW 12 */
+	MEDIA_BUS_FMT_SGBRG12_1X12,
+	MEDIA_BUS_FMT_SBGGR12_1X12,
+	MEDIA_BUS_FMT_SRGGB12_1X12,
+	MEDIA_BUS_FMT_SGRBG12_1X12,
+	/* RGB888 */
+	MEDIA_BUS_FMT_RGB888_1X24,
+	MEDIA_BUS_FMT_RGB888_1X32_PADHI,
+	/* YUV422 */
+	MEDIA_BUS_FMT_UYVY8_1X16,
+	MEDIA_BUS_FMT_VYUY8_1X16,
+	MEDIA_BUS_FMT_YUYV8_1X16,
+	MEDIA_BUS_FMT_YVYU8_1X16,
+};
+
+static u32 tegra_csi_get_format_code(u32 code)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(tegra_csi_mbus_formats); i++)
+		if (tegra_csi_mbus_formats[i] == code)
+			break;
+
+	if (i >= ARRAY_SIZE(tegra_csi_mbus_formats))
+		return MEDIA_BUS_FMT_SRGGB10_1X10;
+
+	return tegra_csi_mbus_formats[i];
+}
+
+/*
+ * V4L2 Subdevice Operations
+ */
+static int tegra_csi_enum_bus_code(struct v4l2_subdev *subdev,
+				   struct v4l2_subdev_state *state,
+				   struct v4l2_subdev_mbus_code_enum *code)
+{
+	const struct v4l2_mbus_framefmt *sink_fmt;
+
+	if (code->pad == TEGRA_CSI_PAD_SINK) {
+		if (code->index >= ARRAY_SIZE(tegra_csi_mbus_formats))
+			return -EINVAL;
+
+		code->code = tegra_csi_mbus_formats[code->index];
+	} else {
+		if (code->index > 0)
+			return -EINVAL;
+
+		sink_fmt = v4l2_subdev_state_get_format(state,
+							TEGRA_CSI_PAD_SINK);
+		code->code = sink_fmt->code;
+	}
+
+	return 0;
+}
+
+static int tegra_csi_set_format(struct v4l2_subdev *subdev,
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
+	if (format->pad == TEGRA_CSI_PAD_SOURCE)
+		return v4l2_subdev_get_fmt(subdev, state, format);
+
+	sink_fmt = v4l2_subdev_state_get_format(state, TEGRA_CSI_PAD_SINK);
+	src_fmt = v4l2_subdev_state_get_format(state, TEGRA_CSI_PAD_SOURCE);
+	if (!sink_fmt || !src_fmt)
+		return -EINVAL;
+
+	mbus_fmt->code = tegra_csi_get_format_code(mbus_fmt->code);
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
+static int tegra_csi_init_state(struct v4l2_subdev *subdev,
+				struct v4l2_subdev_state *state)
+{
+	struct tegra_csi_channel *chan = to_csi_chan(subdev);
+	struct v4l2_mbus_framefmt *fmt[TEGRA_CSI_NUM_PADS];
+
+	for (int i = 0; i < chan->numpads; i++) {
+		fmt[i] = v4l2_subdev_state_get_format(state, i);
+		if (!fmt[i])
+			continue;
+
+		*fmt[i] = chan->format;
+	}
+
+	return 0;
+}
+
 static int tegra_csi_enable_stream(struct v4l2_subdev *subdev)
 {
 	struct tegra_vi_channel *chan = v4l2_get_subdev_hostdata(subdev);
@@ -485,6 +615,12 @@ static const struct v4l2_subdev_pad_ops tegra_csi_tpg_pad_ops = {
 	.set_frame_interval = tegra_csi_tpg_set_frame_interval,
 };
 
+static const struct v4l2_subdev_pad_ops tegra_csi_pad_ops = {
+	.enum_mbus_code = tegra_csi_enum_bus_code,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = tegra_csi_set_format,
+};
+
 static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
 	.video = &tegra_csi_video_ops,
 	.pad = &tegra_csi_tpg_pad_ops,
@@ -492,12 +628,21 @@ static const struct v4l2_subdev_ops tegra_csi_tpg_ops = {
 
 static const struct v4l2_subdev_ops tegra_csi_ops = {
 	.video = &tegra_csi_video_ops,
+	.pad = &tegra_csi_pad_ops,
 };
 
 static const struct v4l2_subdev_internal_ops tegra_csi_tpg_internal_ops = {
 	.init_state = tegra_csi_tpg_init_state,
 };
 
+static const struct v4l2_subdev_internal_ops tegra_csi_internal_ops = {
+	.init_state = tegra_csi_init_state,
+};
+
+static const struct media_entity_operations tegra_csi_media_ops = {
+	.link_validate = v4l2_subdev_link_validate,
+};
+
 struct v4l2_subdev *tegra_channel_get_remote_csi_subdev(struct tegra_vi_channel *chan)
 {
 	struct media_pad *pad;
@@ -547,8 +692,8 @@ static int tegra_csi_channel_alloc(struct tegra_csi *csi,
 	chan->of_node = of_node_get(node);
 	chan->numpads = num_pads;
 	if (num_pads & 0x2) {
-		chan->pads[0].flags = MEDIA_PAD_FL_SINK;
-		chan->pads[1].flags = MEDIA_PAD_FL_SOURCE;
+		chan->pads[TEGRA_CSI_PAD_SINK].flags = MEDIA_PAD_FL_SINK;
+		chan->pads[TEGRA_CSI_PAD_SOURCE].flags = MEDIA_PAD_FL_SOURCE;
 	} else {
 		chan->pads[0].flags = MEDIA_PAD_FL_SOURCE;
 	}
@@ -679,6 +824,8 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 		snprintf(subdev->name, sizeof(subdev->name), "%s-%d", "tpg",
 			 chan->csi_port_nums[0]);
 	} else {
+		v4l2_subdev_init(subdev, &tegra_csi_ops);
+		subdev->internal_ops = &tegra_csi_internal_ops;
 		snprintf(subdev->name, sizeof(subdev->name), "%s",
 			 kbasename(chan->of_node->full_name));
 	}
@@ -687,6 +834,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->entity.ops = &tegra_csi_media_ops;
 	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
-- 
2.53.0

