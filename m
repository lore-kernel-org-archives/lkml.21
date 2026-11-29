Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975671;
	b=rrpnAPxlembH1NMDIKlArwr5DyDELJhs3RRBJQK26tWSr253nFvyEdRyJ1A2wYORmKvW
	 0VbHDgFyveHobDK4MGNwqk829z+/iOUBMWnLtjxtM5i4R0auaIztrDWiQUWcJWiT7l94T
	 P7DOhDFOKPas+tLDzdTJoJafB0FsFSjflnN1zeZkQ6sr3JHdMHed0M9HD2b9UY5f81dSH
	 d/+uLd2MXENS3fncl4C3E6ko1kULtb4PtXABzB8e9VOyCNjatQh4PJTaxtfYamLV5ofZB
	 RPKY17dL7RpbTLTL/nkY3z++z4wWVq+7gxuscqNBchvODc9XOMwO1+BI6gVvxMRgExw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=lX8daWPBFPy5QPbRmuQ6peg1MnbZRhegVWZzhU54/XMTRolapYNnIgm1Uvdc+N68h80P
	 PJzPAq0DuWM/lQBre5RfFIBWsAE3U6vZKSbEVyj5vC0Txsg4ky5TruktrLERg2feuCD2k
	 8+n0zlNi+vQSqBQDi/ouKc0HMnUViWm4kFY/4oBd/8Ynial01/xWxs+L7UXUTr6tMct6a
	 +NiwCH8rbLwEXUhyeTSH7RMRblKhv0YmEcAd8oVc8yZTz/39NXRN/ew+v9sot5SDTh4b9
	 mMkSKUPegoZBPBN4bgUtwAeve9M9lqQTYzD0FbF950bAIzXOTZYrfC8RBxn9cwjUGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnnVyFg;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B44606A6A4
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B44606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZnnVyFg
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bab10844b5so12019334a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975670; x=1796580470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=vZnnVyFgptpu+Q4QIlYLWMU3I5IbjjRXzJoPCTwvBXnNhjvcg8i/eoe2qvTWsH41px
         is6Ec43tcVE2XbeXeeXC6caHxZSMvOOOm0zNn13UOSrj9s8eSAHYtypYhum9NLMqa6Ij
         1BhOhO9rl94ZhI87/wCxPmswR2o69Ek5YhppA6QzyVDJOgdVegn32ux4SopXEOgMaQmP
         5vrBA/ZyfwNkoXQwPQsfLy7KaD9pki6Tkhayly2sFkN+r02FJc4cON5gVhtAj7eIEzb0
         klNylFaxYHhed4mmBIlYJv1lTrbytC4P/zHfV42kW20BiNMNn071gd4YxbXD1J0MGQjQ
         m/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975670; x=1796580470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=Ul91g3X2l+1x1DlzBr1DGRzxRaCuORzRS8UdWY73qOT+EE6Ks+YnzGRwOp2T03RLcv
         Qxs+lYRvbNM2ChOJ5B1wC1sq309bS78MknxgpT6GY81lpA1zrdnQtOAuboZLunL/DRXl
         nmPv2wUoyoX6DuNpty13a+fas9z6LpqoYJmvj1xBCk2gndc4tZ3xXUPfOXD2yFjvWZeZ
         M8aGDmw5nFCBENaIWBJthd9Kh/W2Oual5Lo2hapxbXDfSNeSFed38r33ONQ+VvynUs6/
         rOw7aOEIFAvDRGtj2AKLtushql7DhKKSdcknAWzhQJSUtLRFhwrp+ZGLSUv2yuA6g07N
         6pfg==
X-Gm-Message-State: APuU4Z93OJ6Zom5Wb+DiU7TXGHXCjWkfNO8jT4/O1syPOp27YYl4EC3j
	rcRnvra7zExKLJ4AmetF1eue+5A9aFuS2XchHMd+IOkMXPvoxUYx3CmG
X-Gm-Gg: AZFdTZd1IfLX9RxV0djcg/biap4V7oghqSqOLJq6Vd229HzYDi3ErRhI1uC2K3qMpQ7
	huCo5fgJFcjD5cYv7VS/BAzlKGhQi1VGEHAFEOHmxSazLHphsKHnq74PPTIoz1GkxcxlhPkMSl4
	OyQ23n0Dc8WcvXw6A3vJ+F5ysDWZvBo9HXK+lzkpxtshRwOrqktMbQbIp/1gpIUFD5fgjdPpFea
	inN4kfHuAZzhqEuTxfYxNiKkxSRJkQfjPGgdS0xgotX0EHNJskxY6WdmCGc22ZL2mhzmnzNLbuQ
	mkNu+qrhjDncah9fzfmjiW4Ua87lMqHwmJpJdaH3b3TLhtYP1V3BcHjP9ZD9nhjLAgsMoJgnx4R
	BaImy5dq6QPuzzR6z5xLG4MEsAks+Q5eJNRG5J99eACRxmPX7uVqi1KS2qcogFWHYXUippB5Ihf
	NZXbQpGSKvr011AeA8k465c0xm97dVb76wR9wAjGsRcs/LwW6nW2WqCxQjb8IjL+smAVINWXb1s
	FiM+bgDc/GdYHbSJpvou3Lz4581VNBYV70FYYtDEswig1UnI1jIoIS8qcd2330CooRFJbzJJIbC
	dn380CDaS+ris7Pe5aHt1AmjcNSwO8HlXVKhzRgwsVFnUMqr9yjNqkdllALknY9z0rHZ/Vo9sSM
	wQUMZyPtbhGc=
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id a640c23a62f3a-c519d9cc960mr1356112266b.13.1795975669734;
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:49 -0800 (PST)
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
Subject: [PATCH v2 06/15] media: tegra-video: Expose SoC stepwise frame size limits
Date: Sun, 29 Nov 2026 20:07:13 +0200
Message-ID: <20261129180722.142186-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Add a const struct v4l2_frmsize_stepwise *framesize field to
struct tegra_vi_soc to define Tegra20 and Tegra210 frame size limits. This
will be needed for CSI/VIP and VI frame-related operations.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/tegra20.c  | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/tegra210.c | 10 ++++++++++
 drivers/media/platform/nvidia/tegra-video/vi.h       |  2 ++
 3 files changed, 22 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
index cdadff98eae75..e2f808a0e51b2 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra20.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra20.c
@@ -809,6 +809,15 @@ static const struct tegra_vi_ops tegra20_vi_ops = {
 	.vi_stop_streaming = tegra20_vi_stop_streaming,
 };
 
+static const struct v4l2_frmsize_stepwise tegra20_video_framesize = {
+	.min_width = TEGRA20_MIN_WIDTH,
+	.max_width = TEGRA20_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA20_MIN_HEIGHT,
+	.max_height = TEGRA20_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 #define TEGRA20_VIDEO_FMT(DATA_TYPE, BIT_WIDTH, MBUS_CODE, BPP, FOURCC)	\
 {									\
 	.img_dt		= TEGRA_IMAGE_DT_##DATA_TYPE,			\
@@ -850,6 +859,7 @@ const struct tegra_vi_soc tegra20_vi_soc = {
 	.nformats = ARRAY_SIZE(tegra20_video_formats),
 	.default_video_format = &tegra20_video_formats[0],
 	.ops = &tegra20_vi_ops,
+	.framesize = &tegra20_video_framesize,
 	.hw_revision = 1,
 	.vi_max_channels = 2, /* TEGRA_VI_OUT_1 and TEGRA_VI_OUT_2 */
 	.vi_max_clk_hz = 450000000,
diff --git a/drivers/media/platform/nvidia/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
index 82d054c9c34c5..6501229bb74bc 100644
--- a/drivers/media/platform/nvidia/tegra-video/tegra210.c
+++ b/drivers/media/platform/nvidia/tegra-video/tegra210.c
@@ -705,6 +705,15 @@ static void tegra210_vi_stop_streaming(struct vb2_queue *vq)
 	video_device_pipeline_stop(&chan->video);
 }
 
+static const struct v4l2_frmsize_stepwise tegra210_video_framesize = {
+	.min_width = TEGRA210_MIN_WIDTH,
+	.max_width = TEGRA210_MAX_WIDTH,
+	.step_width = 2,
+	.min_height = TEGRA210_MIN_HEIGHT,
+	.max_height = TEGRA210_MAX_HEIGHT,
+	.step_height = 2,
+};
+
 /*
  * Tegra210 VI Pixel memory format enum.
  * These format enum value gets programmed into corresponding Tegra VI
@@ -815,6 +824,7 @@ const struct tegra_vi_soc tegra210_vi_soc = {
 	.video_formats = tegra210_video_formats,
 	.nformats = ARRAY_SIZE(tegra210_video_formats),
 	.ops = &tegra210_vi_ops,
+	.framesize = &tegra210_video_framesize,
 	.hw_revision = 3,
 	.vi_max_channels = 6,
 #if IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG)
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
index 46328e488aa38..8788a88b9528f 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.h
+++ b/drivers/media/platform/nvidia/tegra-video/vi.h
@@ -71,6 +71,7 @@ struct tegra_vi_ops {
  * @nformats: total video formats
  * @default_video_format: default video format (pointer to a @video_formats item)
  * @ops: vi operations
+ * @framesize: frame size limitations
  * @hw_revision: VI hw_revision
  * @vi_max_channels: supported max streaming channels
  * @vi_max_clk_hz: VI clock max frequency
@@ -81,6 +82,7 @@ struct tegra_vi_soc {
 	const unsigned int nformats;
 	const struct tegra_video_format *default_video_format;
 	const struct tegra_vi_ops *ops;
+	const struct v4l2_frmsize_stepwise *framesize;
 	u32 hw_revision;
 	unsigned int vi_max_channels;
 	unsigned int vi_max_clk_hz;
-- 
2.53.0

