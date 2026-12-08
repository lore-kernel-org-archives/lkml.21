Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756838;
	b=UBspOyGGL98jonYIJhh/3A0GqWrAbYc1JGOJbeyJwEIHU6UkEbZCQUqvQTQYGY1zmisY
	 cQkzXIMHYPiI1IZRJyxZdJeFD7fWkm70KzjKRf0p0mSv9myqpy2au6mIxL88xmrx6ji3K
	 xmKIKGxmXnjRmQ4PmW/NAq7GOC8jFJGRBCMCW5WNauF48pjvn0alFAgRjkZ7TqnjpMPyM
	 FQ7byBT0emfnU9WCRq4rHAQltG+9DSd5vDA8zqXEdLV7r6v5JNOn7ivL1mJE9XwsL/ZGF
	 K4l15IiIKNgGu+zb8dYxo5201swH5Xx9Mh4J7CJ0RofwUoY1vC78kA/D8fFQeLtrpgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
	b=fVp/cKO2ePEw5IvG83ibMPO3+aL0s0Wd+1GWyk61A4nO3/4xXX1N7j9I6CykDwZBMi4c
	 zSn9c6Y2hF5d3RTM/B0yFlKh+66tS0bkElGKd6uLkBDsZTi/SFQA3slL54UKYepNoKZWc
	 ToX+nNVZHPYCCJx7du2BwTQG38Ti185SAZVN10IgnEnS8r4LLZVqX3b7GIY3tnt3MyVB/
	 r/G9IwVo0oNbueGwPvySP2vgEDSLoeGBDSkVBsPzq2bILjrGSGf4vP7HSmgfMgmPEJPqv
	 K+Nh6xsfiHghnT9kPQPFAmnhxDvzzJf22R/JH0TLR6NqvIakHBXwuECFYqrprVptMJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXLDVbaT;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748B2606B4D3
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748B2606B4D3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXLDVbaT
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a574bffso7561166b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756837; x=1797361637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=nXLDVbaT9/MzrUoypHJUnf4cqKNvc4dqh6iaaiB2a7d611/YnNZWe+ls58PUxAv6cM
         LG/DpgdUL9clX/TJ3WqghEcfbomy/N/GLsnOHEuPSQwCEDhtJjHMIWDBQKaiRBwDe+SG
         3Okt8SSqG9j6m639MjwUPsjhTu9UAqsszQoAZGTp3kS2akz37iJQLdGxs4wYoIMppw0g
         WHZY1x1l4N9szXOhp5d+HDDqCSjUpZIc2OZTmUi/SK0dQjYpQOpeouMi+xCrdYrcmEJV
         L6L4eGM+IGboCesRq68nraTd1MeSXuh9O1Mu/Kv7I+6xGa/kHETSCfaJ3xDb7F/p6Csv
         ggZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756837; x=1797361637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcC8Z5SUfweIC5seOtj75PorG92DMxhwnK12IH8Pr5Q=;
        b=NwLGdkUaeedEAw7bRiwndtRMydS/H9RauMagkRhdJfpoydhCdE8u91CZdUG+FKD0UT
         nxcWfWa+oqkziDMBPdE0C4tZxkdNaTHByyjQO9kpoU/dIz/VwIhKl/GUI+rNC8U/AZbB
         4EQ8DEwWLWIgMiX6yyKlAmDdaoApb6ftHu4TZJVRwPNqKSvi1phxXP9ljCFMBCTooWmH
         0Eq6K4Kx9KZ6e2yBtSolLkvyRhosB7YexU3PtZdzDSyfiURWI2eyqWS8M+ZmLDeFksLh
         XgWhADpfcenPSV4CWQF/Cn3eL1o8QtMBpx8mV9foW8OW9OomNqBj4zPwkEa9hFx3DWs3
         c/AA==
X-Gm-Message-State: APuU4Z9tg54ostABRdFW1lpx4psGmmsnhGrLJoc0hnSMOWaaM9Y/BaUN
	p9NyM8lC4b1ASW1j2YJ6iVN/fArRyhCpms1OSubrKQWz4oj9YnR8slME
X-Gm-Gg: AZFdTZd68zCtNZyLH/ls4AqcRfyPbbbZiDYBmg6a4C9AOJWVyppN/i5uN5EbeWcMJ0Q
	gUoiLpjGNfOPT/oijT7kH0qfnLMauN8JSNxPVFIuqJx7mJB9WYRrVhq+z9SYs3x1n3gp+yZWh8/
	I/PpRDsJ4a5Obiqx9IQd8vMLyimsM2XsMpjIsvx87v1FeazOpWArHOl0O5UMjE4E1SSzlVisAWu
	XnwCIvrSGa5rcIixw2mR8Jm+ZTKr9IXzJXjxrt+p0IlHMs1E+lnkIrJzo9Mc5ZGdnQZo/0v+Ld2
	Z40mxeOLPBYjwo66A06i9/MFhcKiWqWVkTA7BizaXaUsx77EbMcF86zszSreGXyAuL3P1w7hxDy
	WOpoEpd904zlR4QQRGIw3ODgL6cXJqWbQs5E0+zUZsB2nSiwhW5LPLNMSj8Q2Xcm19/GorVE1As
	B9k7nzyvH4tlr+FTwjR8+n341VTVRZJkgG6tMDYyq+NpaOoTQqpCwPItA0hG1sYUFl6lN1yHqCI
	NtaeZKKoWZjTlSGRDB82hWnlm0mkAWbnDuYsCeTu2F2l4svBPPkrbjoaM2A3sLk2lhlxgAtNOk9
	oEOB6eHbbDknEV2YGO6kIkfyERS13CY4+QhstKWfXZzrpWucIA5+fJoROkI7YrPH1i5VKEeP7S8
	DmbJIjl5mrQ==
X-Received: by 2002:a17:907:96a1:b0:c55:8c17:3784 with SMTP id a640c23a62f3a-c55961d3cb5mr37957166b.4.1796756836949;
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:16 -0800 (PST)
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
Subject: [PATCH v3 06/16] media: tegra-video: Expose SoC stepwise frame size limits
Date: Tue,  8 Dec 2026 21:06:35 +0200
Message-ID: <20261208190645.69219-7-clamor95@gmail.com>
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

