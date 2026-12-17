Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545767;
	b=3HdEMsGvej3IgbQ+YLzBo//zmMsjjDfq1sRpvbYVYYs5/qMcg1LiBjL1k6Zn762tkABA
	 H79M68bktCimqbTAonYNxaSKjA6OGh5x8+PTV9OECaEShCiVlFsPHGlrI3ihAcy7KCS8Y
	 Iyfg7Jx0liOlbCI7tRJjshjzJrFsy6mVcDzG0CmAn7p/nbbEmeiqsID5ApsKV0aYNfIiG
	 lQ9ExHpW/KOMVO82bJwcb6xDxo80sKPTj7kq+i221UfqtPHRe+w9dv7JFZ4DnDFtLhjoY
	 GAG37qaV9Fvw48iNnfK0HtXEDewVvu6SIhjP2SqtAYgC+BRKUMFwFKtLWkE3EfG1xsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
	b=OujkuxPGtbSUKPMQ+hNOBsupjOyFr0n+PZvmhhMvmpEasejOaCOZmEvYU39wcuwR8A1W
	 W1H3brndO8sUdXe0s2UGZ5Bs0NcC0ANTZrHnJ6JT8YzC9aCgbqcV3QmkHFs5VdfCk5I3Z
	 0doympc1oH5TDUSJDItGkedlsGwmKSyMiETKU64IY8xvoVxZ5jxrZZ45WjqlDfEO9604C
	 uLlmj3KbdQR52lkB8vOapXK0y0KO9B1oIuWDFtPt/PModJIHropkRcwW4GhV7NWsGe9ID
	 CNENm4JmoNNGTSujN5IAllOfv0TBWHgQ4SuuVTwn3iJQ7AzC+oK95lN5d3YDRVYZVDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8Slysq6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CAD606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CAD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8Slysq6
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f4f5bf835dso10077085ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:16:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545766; cv=none;
        d=google.com; s=arc-20260327;
        b=HlCz3Yn4T5mxEzQx27hl/T/eSNeWOt/NoTyTGjrwxQsHeEMkwMLUixz9OlrmsYZx0C
         6n0zjnXFdw35aI+gGnJlo4OvoarHgZxjxHW/9MIqeWsGm+cVHFX92dWXjqQWR/JHgwdY
         BfrLeor/L2gRKe6e9KVHILOuYBHo8JseoTMSOb7C5qZ3TH6LcPnUUByP7bzem67vGrz0
         QqM4m1BCr7tNzUy7K90ocJ7Y0C2e8JXhvJG/eLWs5XCEPMmp4c6xd3krAncEOJOFTPhq
         Rvtp+sfuV8Zi1XK8FduJH42YcMoCADcWRgkWdYEUphrqDnh+RXr/dE1rNfKYZNTMTkRM
         u/0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:references:in-reply-to:from
         :dkim-signature;
        bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
        fh=UxFzAr9E/1/j4XbIotxvk++kGsNuLP6pt0Fki4qqcIg=;
        b=nn3gxkfhgsuZ1j5H1oawoaEjnQbkoDPL2NjV5569Swo77xn2bVAWqUNjSYOjHdWyQa
         1M6nHv7ZbQEX4DEbrMkStz7Wb7VuPgb9sSCkiI3iBfDaIstbft/O9KyBIlNZC9tJcpSs
         66qgeLUR3uUH+YtKBGS1ZNvCu3hFTl5P5b+fA4u6riQAsQZJYveqlb9PC/kxSMCDGF1g
         /nahEVfB/1ZzxylMAVjFqHgRVgGVSElk2dH0zgdJxotgAsNcLiGGJLTI4UvgiIP9d9RO
         bA2rXGX8lJSdl0cCKHgXjSCxctaKkOqKBfHs32eAqbiw6Zb1Vsc/HvH4HsABrrARMV4B
         vHPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545766; x=1798150566; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
        b=C8Slysq6/ywyTbtOkbSrrJON+1guoranyi74Y2TkWHauNrEsBuwpXqxEYROq2zGm2M
         z5reyl8PtdEP7io7p2XOadifqvg5E8DOp7JvXdT0XUw9azDketpx4WpVMGzuuyCE45U8
         9OjnJpih1t0IcsuEMgyknixG8L0uBTl4g/B3YSf7t4Gk9x8Q/6j6gISbixybe8I9XeW2
         gZOT2OzTKnXBjBGb54qR5+Tv5j7C5nKbxNzUtloXiT0vuAPRQq73O83dtiB7bx2hWQEz
         RafgMRDJqy1K7gze04Wh0XVCJVr2HXU1iFr0+lwJIYTwulBq9khnvE3rAIVatTQKs98m
         Z93A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545766; x=1798150566;
        h=content-type:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZf0DxVMGd4n7pS81RJpAeEPWO2wYu3nxoUunrqPkRM=;
        b=DkVFYGABLeedMSukd8byBGABQLCXX+vd3O0G+a4CYpah6BcQ0KDxqpOdsuR80LNDwo
         1v2K2rKr3nrjTLsL7t1ABY5nh7TFqf9HUzOq2VHlpdISC8nJfYiZWBS8LrzYYhMdH0jg
         0CGPDyBHCkWperDCwucSFgx+pyUyN0856uGBoJbFjYeC63Wr/vvb7YTUilXJKgAr0yfi
         13qjjSP9Z1JDMxQXT+qQgJH6Xj5Vfwxtfe2yFHBkxWWTcMnOhzXPq+9UQjmXnJuUfSpD
         klhEVudlAwEziPxhaV77I2dx7QmRdeQQB+ZkPRJNBnO5WBm29bNDey6dqbhUHipVf0MZ
         d2lQ==
X-Forwarded-Encrypted: i=1; AL+hErEKyWerlCpEH3o/3Gby2UXW9HrJfNJ3/VULN8O62JPanoT2Turt4YT0hFQP2YTGYdNx2p5IcM40iz8ymBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCTG0Je78FspaKqzM63PmdnSQLi4EHsOUNxmQ3YQKG5dLMYF6s
	AuPBAtB+Cye3xSSyonO4F4rS+uY7J5LG9PVKLOlb6ye38NFuFQnVypDr5Jq89b5NL03npY8hOx3
	ro32tJQWQuKaVRIkO5y3Rh01niAYEe7k=
X-Gm-Gg: AZFdTZfQEiTu4u5QW0GL2YxY5Turq6UiU7/ES0RJao9UjD/CraDUBK5A0rbFJEd56KK
	oB/qVm/UbXZcXb9rUxEn/YlY+l1ZWOXLnwYmrX79r4UzIzYqZf3zhTdQmglXvb0V4pVrQGEbo35
	rLSBl4K0FpsuROO8qJVbV2jjdub5gD6Pvhgx3ySXgtSHfcrQH1lRcct6ghfb/4s8Z+LrGYlDlkl
	0fAeL5ljGX1JyqKdFVPWS46GBsm9gIGo08yXEkpugyFG7nRuXlg/QJG5DFJgdAm/pvc0cMaJoOu
	Lyr5DdlazoOcx5oPHGI7i83FvhO3piK7NQE0v6+UiwTsp2zb01Y39WqG+hLEZa5PsgXg2Cnc59u
	bS8duMtKz7RUduVOe3evLV5uQEmP+US73MAe2W8dvPwgYeCiFZxJAXKj5glwmAyJVYQ==
X-Received: by 2002:a17:902:db03:b0:2ef:fb1d:f6ba with SMTP id
 d9443c01a7336-2f56b540a45mr1752905ad.14.1797545766418; Thu, 17 Dec 2026
 14:16:06 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:16:05 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
References: <CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:16:05 -0800
X-Gm-Features: Aa3M54rkiNXOM2eNqtllM8kff3NW91NoDyEwa_1yZajnlul1CwugizTxJWfycEA
Message-ID: <CAJ5MVFJ2MhUEP7dhrjHkz8swHOZwQ8NNNhYXQqR9iNq1Q4rxWg@mail.gmail.com>
Subject: [PATCH 2/2] media: i2c: ov8856: implement get_selection pad op
To: Sakari Ailus <sakari.ailus@linux.intel.com>, Arec Kao <arec.kao@intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Implement the V4L2 subdev get_selection pad operation for the OV8856
sensor, reporting V4L2_SEL_TGT_NATIVE_SIZE, V4L2_SEL_TGT_CROP_BOUNDS,
V4L2_SEL_TGT_CROP_DEFAULT and per-mode V4L2_SEL_TGT_CROP for both active
and try states.

The native size is the full 3296x2480 pixel array and the default crop
bounds are the 3280x2464 active area starting at (8, 8).  Each mode's
crop rectangle is derived from that mode's sensor window registers
(0x3800..0x3814) in native array coordinates.  Initialize the try crop
in ov8856_open() and update it on V4L2_SUBDEV_FORMAT_TRY in
ov8856_set_format().

Without get_selection, libcamera logs ENOTTY for targets 2/1/0
(CROP_BOUNDS, CROP_DEFAULT, CROP) and falls back to guessed pixel array
dimensions.

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/media/i2c/ov8856.c | 88 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 87 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 1c879e4..69c2063 100644
--- a/drivers/media/i2c/ov8856.c
+++ b/drivers/media/i2c/ov8856.c
@@ -101,6 +101,14 @@
 #define OV8856_REG_MIRROR_OP_1			BIT(1)
 #define OV8856_REG_MIRROR_OP_2			BIT(2)

+/* Pixel array geometry (full 3296x2480 array, 3280x2464 active area) */
+#define OV8856_NATIVE_WIDTH			3296
+#define OV8856_NATIVE_HEIGHT			2480
+#define OV8856_PIXEL_ARRAY_LEFT			8
+#define OV8856_PIXEL_ARRAY_TOP			8
+#define OV8856_PIXEL_ARRAY_WIDTH		3280
+#define OV8856_PIXEL_ARRAY_HEIGHT		2464
+
 #define to_ov8856(_sd)			container_of(_sd, struct ov8856, sd)

 static const char * const ov8856_supply_names[] = {
@@ -147,6 +155,9 @@ struct ov8856_mode {
 	/* Link frequency needed for this resolution */
 	u32 link_freq_index;

+	/* Analog crop rectangle in native array coordinates */
+	struct v4l2_rect crop;
+
 	/* Sensor register settings for this resolution */
 	const struct ov8856_reg_list reg_list;

@@ -1482,6 +1493,12 @@ static const struct ov8856_lane_cfg lane_cfg_2 = {
 		.hts = 1928,
 		.vts_def = 2488,
 		.vts_min = 2488,
+		.crop = {
+			.left = 8,
+			.top = 8,
+			.width = 3280,
+			.height = 2464,
+		},
 		.reg_list = {
 			.num_of_regs =
 			ARRAY_SIZE(lane_2_mode_3280x2464),
@@ -1497,6 +1514,12 @@ static const struct ov8856_lane_cfg lane_cfg_2 = {
 		.hts = 3168,
 		.vts_def = 1514,
 		.vts_min = 1514,
+		.crop = {
+			.left = 8,
+			.top = 8,
+			.width = 3280,
+			.height = 2464,
+		},
 		.reg_list = {
 			.num_of_regs =
 			ARRAY_SIZE(lane_2_mode_1640x1232),
@@ -1533,6 +1556,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 1928,
 			.vts_def = 2488,
 			.vts_min = 2488,
+			.crop = {
+				.left = 8,
+				.top = 8,
+				.width = 3280,
+				.height = 2464,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_3280x2464),
@@ -1548,6 +1577,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 3820,
 			.vts_def = 1256,
 			.vts_min = 1256,
+			.crop = {
+				.left = 8,
+				.top = 8,
+				.width = 3280,
+				.height = 2464,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_1640x1232),
@@ -1563,6 +1598,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 1932,
 			.vts_def = 2482,
 			.vts_min = 2482,
+			.crop = {
+				.left = 16,
+				.top = 16,
+				.width = 3264,
+				.height = 2448,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_3264x2448),
@@ -1578,6 +1619,12 @@ static const struct ov8856_lane_cfg lane_cfg_4 = {
 			.hts = 1932,
 			.vts_def = 2482,
 			.vts_min = 2482,
+			.crop = {
+				.left = 16,
+				.top = 16,
+				.width = 3264,
+				.height = 2448,
+			},
 			.reg_list = {
 				.num_of_regs =
 				 ARRAY_SIZE(lane_4_mode_1632x1224),
@@ -2143,6 +2190,7 @@ static int ov8856_set_format(struct v4l2_subdev *sd,
 	ov8856_update_pad_format(ov8856, mode, &fmt->format);
 	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY) {
 		*v4l2_subdev_state_get_format(sd_state, fmt->pad) = fmt->format;
+		*v4l2_subdev_state_get_crop(sd_state, fmt->pad) = mode->crop;
 	} else {
 		ov8856->cur_mode = mode;
 		__v4l2_ctrl_s_ctrl(ov8856->link_freq, mode->link_freq_index);
@@ -2190,6 +2238,40 @@ static int ov8856_get_format(struct v4l2_subdev *sd,
 	return 0;
 }

+static int ov8856_get_selection(struct v4l2_subdev *sd,
+				struct v4l2_subdev_state *sd_state,
+				struct v4l2_subdev_selection *sel)
+{
+	struct ov8856 *ov8856 = to_ov8856(sd);
+
+	switch (sel->target) {
+	case V4L2_SEL_TGT_CROP:
+		mutex_lock(&ov8856->mutex);
+		if (sel->which == V4L2_SUBDEV_FORMAT_TRY)
+			sel->r = *v4l2_subdev_state_get_crop(sd_state,
+							     sel->pad);
+		else
+			sel->r = ov8856->cur_mode->crop;
+		mutex_unlock(&ov8856->mutex);
+		return 0;
+	case V4L2_SEL_TGT_NATIVE_SIZE:
+		sel->r.left = 0;
+		sel->r.top = 0;
+		sel->r.width = OV8856_NATIVE_WIDTH;
+		sel->r.height = OV8856_NATIVE_HEIGHT;
+		return 0;
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+		sel->r.left = OV8856_PIXEL_ARRAY_LEFT;
+		sel->r.top = OV8856_PIXEL_ARRAY_TOP;
+		sel->r.width = OV8856_PIXEL_ARRAY_WIDTH;
+		sel->r.height = OV8856_PIXEL_ARRAY_HEIGHT;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
 static int ov8856_enum_mbus_code(struct v4l2_subdev *sd,
 				 struct v4l2_subdev_state *sd_state,
 				 struct v4l2_subdev_mbus_code_enum *code)
@@ -2229,10 +2311,13 @@ static int ov8856_enum_frame_size(struct
v4l2_subdev *sd,
 static int ov8856_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
 {
 	struct ov8856 *ov8856 = to_ov8856(sd);
+	const struct ov8856_mode *default_mode =
+		&ov8856->priv_lane->supported_modes[0];

 	mutex_lock(&ov8856->mutex);
-	ov8856_update_pad_format(ov8856, &ov8856->priv_lane->supported_modes[0],
+	ov8856_update_pad_format(ov8856, default_mode,
 				 v4l2_subdev_state_get_format(fh->state, 0));
+	*v4l2_subdev_state_get_crop(fh->state, 0) = default_mode->crop;
 	mutex_unlock(&ov8856->mutex);

 	return 0;
@@ -2245,6 +2330,7 @@ static const struct v4l2_subdev_video_ops
ov8856_video_ops = {
 static const struct v4l2_subdev_pad_ops ov8856_pad_ops = {
 	.set_fmt = ov8856_set_format,
 	.get_fmt = ov8856_get_format,
+	.get_selection = ov8856_get_selection,
 	.enum_mbus_code = ov8856_enum_mbus_code,
 	.enum_frame_size = ov8856_enum_frame_size,
 };
-- 
2.56.1
