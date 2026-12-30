Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627607;
	b=s6h70uM2Vv0x0HoGCWXIdTHybqVHiapX7uNxKhdgUSD0dD9I+8jNAMWxgdNptfzvKxt3
	 venEXYhS48xzwaGZjcXFDDAgnAWsdHmX/ttMMbWz6HcWFNBJMlEmtRd7+SAXiGF/QRwM5
	 K97lvojAxaOwI1vZAUUSyfAOkjeCEwS/OFeU4dzghMGyYBXbscYZGXVNmwG5Xu5nbHj+i
	 e6Gsy7vNeCpNpcqOOU/zDfAUXaRuBfSU9YeeezG9VWh8wknL74w1DlwgzcIyY5mcQob+9
	 7obZrIsm2tEKzjFFXb3eUha9xNSx6CMLG2R+FPuwHT0ks0QztzIfwNRDMzc1dzq0Wvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
	b=ANNxzPuBGdexfzkUL1ET+ATgZ8SKhI0LIYSH/kjk4DfXw8xsAzBuFUUQW9F+ZmHU3k4+
	 dzNHqxB/iI12HfG+HiZqYKH3kcELc5UezpYZF4Tc7WcrpooZoSiX71Ll0M3gLU7PutEno
	 KMV36JTHUrh0hc7LwWDCOJXEGkr36IEnHSgrNNN15VbqY/6zNtMty4zq0F7RLUs4J4r+v
	 CAFeXuZ5WzYAOUeAzAux7pUrzqB1kuCuC8R5Z99E4TmPx3eohAxyNHWwSMepoCb6i1ZBE
	 XX8mqWdcCRiDQp5NYrO8I4eHI0ks9z4Bl75Z0nBpw1LvN4I2tbo1Wbq0KAD4AVxnGxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R09MTFfK;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C857606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C857606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R09MTFfK
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16713526eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627606; x=1799232406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
        b=R09MTFfK6zThVTlmmqye9Tjrc/oXqKH1LPekv3LA3kXd3Ud54ovEHaxTuRAFSiJa29
         GdMpuftPwHywNbVOOpxUGe/icTr611bdzKh8hkhhQEwbzvPzRHINMSfelZExxpEf+aPs
         UM4TXw0YnOi4wxHpmVYu9U1/4Ij8OuLJdHh7Lv/gXQb3L1S4kJxA4sMDn4ujxhB2Znj4
         BNugRYIKvKfdQKpv4P8EQ12Ji2BqedNA8m3FCcPbY7nXPdg5M29bDyk/dp09cNC9hQ4b
         gPDhIIKKjN8ZDkrdN285DU7HcTbOw5C9O3I9sNmlkE5NbWRBWBwU0MGdCvE9FOJaaZ+m
         VlIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627606; x=1799232406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DLgT+E7I8HpNvbS+0zNJkp6phkf+ss60KhC2AVxFV10=;
        b=w9yuisvMgg+FW/BXF0EkAdfUK4cx5kC20dlgqQ4mMdFoOiy7ULBFZMdQRtRBxvtzAM
         OD2kAfpjc04shFVPJLzyk4b9ZKP1gEO29bOpBToCF5f8YhugECfqsHJvusDVWi8/o5I0
         kRCrn0RqgKks6ZkGatwugyEzHg27Q0BfQg1nZdInvJ4gqEU1zzdaQ8MN9NBCa9z6zH8W
         oXdcT/o41NedTSNXa+Ry7uYIsB8TACPY0hkZrAju3jQ6nlQR9A+rV8WEMFgl9lt7UCbm
         QZ9OKLhya8+N0sbezox20KIZapJB3+PxzlmvLLbuNw1D/TA0P9pPrNqnWg6HS/uiaZM5
         +RHQ==
X-Forwarded-Encrypted: i=1; AL+hErEV1FfXpLJNFdFV9F2j+RAnU0r/pkRsTw+ihgDrzB+hnFiWyXBokxhRVN9fR8YzEUsVyLGBJjkQomMhr7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo7pqidbXTEvZ/MgyfdwUMrNPqQUVOwFn9xXLabUp1Ad8gBz+7
	odiGUs6CN7MvoVwazzcF4vRjM8wdsKDBJ6DGcfU1kzYKgmiXL/AMEvok
X-Gm-Gg: AZFdTZdmbETqKI2aoKEmXsKFhsLLR46Yi5FLeLcjwl6F92RCEvTIoNDWQ31p1pxE9TJ
	J0Xoa4ZVjfCiM8pfTdR7eiWrhyr5R8TCqzzBmZJHd6YEraplyMMMvrciezkyW8me4PFT57vBpNN
	WtxpZKVbc3RQINqmFWXMcvESlOs7fonlPlkQzjN2aMDehRTDCB2JB1kBO+2+BE5jEJQYaJl1Nly
	3JYPTJLRBvxQ4iGYoEU/dlZ6Fidacy7VJR9s4AxZjHAcnNmNc3fgbGxsZVCPrBRrcdoxnxCss9n
	LOFcfdIEZ+6e1tWa7EwucX8A0xH8s/K34kFKhTfhdGpQpEZcvBp5x9mOgcxwlfiDeyDvatEx7oT
	TrfbfAVsrPhaEBe87ocWE30Mq7udAPqUCcJkW/+TvXliGWSUPAGOuhSHZlK9Z+/DKO2kwerYXE9
	ZKyCv7r8feNqihfS+qbNdqPpZp9X92NRQ7gwPqpNyWReicq5PfhaxUJ+DEfYRPZCBtInvqagC53
	8nJt0XoAxTMID9dQc0uXh0CSg+zSuvKvDDyK8qxTEfPRn1F6YW7XXDwU5C896cCtR0VhajoKJQ6
	76nu62Krj/GA36f4UW6Xr55nHumKevx1Pl0qoLzsxooSSXEhOckhTZPhG3nPpSurpU1S8a9OOIV
	+AGuDiTG+bfNCjrgW
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr30277645eec.19.1798627605719;
        Wed, 30 Dec 2026 02:46:45 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm38176368eec.17.2026.12.30.02.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:45 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: rkvdec: vdpu383: Reorder the 8x8 scaling lists of H.264
Date: Wed, 30 Dec 2026 16:16:31 +0530
Message-ID: <20261230104625.d25734c2a2a5-utsavbalar1231@gmail.com>
In-Reply-To: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
References: <20261230104625.65a1d1fa1c79-utsavbalar1231@gmail.com>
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

The VDPU383 takes an 8x8 scaling list as four blocks of 4x4 values, as
Rockchip's driver writes it. This driver writes the lists line by line,
which is right for the older decoders. Streams with 8x8 scaling lists get
wrong coefficients.

On an RK3576, a clip with an 8x8 list of its own in the PPS gave wrong
pictures that were not marked as faulty. With this change it is decoded
right, and the same source without the list stays right.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 .../rockchip/rkvdec/rkvdec-vdpu383-h264.c     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
index b2aa9a9bbaa9..e5e763cd647d 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c
@@ -89,6 +89,27 @@ struct rkvdec_h264_ctx {
 	struct vdpu383_regs_h26x regs;
 };
 
+/* Unlike the older decoders, this one takes an 8x8 list as four 4x4 blocks. */
+static void assemble_hw_scaling_list_8x8(struct rkvdec_h264_run *run,
+					 struct rkvdec_h264_scaling_list *hw)
+{
+	const struct v4l2_ctrl_h264_scaling_matrix *scaling = run->scaling_matrix;
+	unsigned int i, j;
+
+	if (!(run->pps->flags & V4L2_H264_PPS_FLAG_SCALING_MATRIX_PRESENT))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(scaling->scaling_list_8x8); i++) {
+		for (j = 0; j < ARRAY_SIZE(scaling->scaling_list_8x8[i]); j++) {
+			unsigned int x = (j & 0x10) >> 2 | (j & 0x3);
+			unsigned int y = (j & 0x20) >> 3 | (j & 0xc) >> 2;
+
+			hw->scaling_list_8x8[i][j] =
+				scaling->scaling_list_8x8[i][y * 8 + x];
+		}
+	}
+}
+
 static void assemble_hw_pps(struct rkvdec_ctx *ctx,
 			    struct rkvdec_h264_run *run)
 {
@@ -425,6 +446,7 @@ static int rkvdec_h264_run(struct rkvdec_ctx *ctx)
 				    h264_ctx->reflists.b1);
 
 	assemble_hw_scaling_list(&run, &tbl->scaling_list);
+	assemble_hw_scaling_list_8x8(&run, &tbl->scaling_list);
 	assemble_hw_pps(ctx, &run);
 	lookup_ref_buf_idx(ctx, &run);
 	assemble_hw_rps(&reflist_builder, &run, &h264_ctx->reflists, &tbl->rps);
-- 
2.98.0

