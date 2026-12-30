Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666030;
	b=fWcklT97FjfEXRVGAsVKfOor39nAPEnoZUTXXUuXpDG5sKEgARcJUFjv1fha8tcJeFva
	 LRjB76zhd6QmS46UKD/UaXwhWl0Yn6OmbXH8eywMHiYMTZcn+e9IDhLouRpLD1e7qzBY0
	 R/Ag6OXuXL22e7U7ndXFqAtBQygnDntchbQfz5cF4sr9MmFjl4Tb2Ol81gG/EzEPik1MF
	 CjMl3E93lMeVS4P6mdbMWmag1iPq72t4Z8YQvsXdeYx1c+H434rCuzpzHsi10Yy8NbQ6l
	 oMrNWKkL7SNGbxY7cU4/m8XkGUjWWzt7NLaDq8S+dIvyavuukudeEuX07fv6ulal0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666030;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=shsXRk4lWNB+z7malZ0QWutoRczKYl81WPqCP3teHzM=;
	b=RJGlQBRiFHgGatDloiOCS8z3N+5rd0LtRV7UTQzN1RWFNlNkac1wW3iLri2waaaPKSIX
	 IXqxlGlw6xucVoo+e56jifVbh9rt92FpK+N+1hDhGzcxSOyilbARlyV8bknpALqQZwXgX
	 xVkx7sRIIMwayK/MypBUI168UD/G04zlHuwR4x0cpmhnu9Wc9woCUGVYSh+gNyojNRDuZ
	 q/v/S8auJa8C+PIp5K0vuzKSO1e14dR6/SslQw6Ttjpx4vEJQSNVDO1p98bQ9VdfeU58J
	 frjzfi/qXEqjxSbVSO3GVT2obvuFiLGRfuOnVqVii9S/uD3P9YZx1MyLLta2gFX14bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iumg35AT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51ACB60A260C
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iumg35AT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C9D1F000DD;
	Wed, 30 Dec 2026 21:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666030;
	bh=shsXRk4lWNB+z7malZ0QWutoRczKYl81WPqCP3teHzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iumg35ATApJIgw0s8D6mrHlqgzC8bb0oCN/jcMbDTxCikXhbS7fA15zSNhheLH0jp
	 nwNPJ+hVEUVK9Z31oeIpSK9Hup5iZjUR2uzSYeRxN+m3c4nT0kE5wj5FytbmEKOox/
	 qrrNZ2tN9NG9wTW5vRYo7ZPm/9xzjtaZRGSYVOS06ZlAvEkrt4T9fJNda7BCYsUTWo
	 vZSa4LPFz72JITkz1VAPrXDA5FiGRtNPRNpqml90CYZ9c9+ZgbOKT9hjBDCO3oBlDt
	 iVO4x67muj9PvxgDW80RnTEKd3vwItlCJr1+G8tIqachHYWnRuyR9asnAa2oRXv8do
	 35m72SKZJTNxA==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:25 -0600
Subject: [PATCH v6 14/20] accel: ethosu: Validate OFM transpose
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
Message-Id: <20261230-ethosu-fixes-v6-14-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

U85 OFM dimensions are specified before transposition, while
tile bases and strides address the transposed feature map. Permute
the output endpoint before validating its tile and stride accesses.

Allow the defined U85 transpose encodings and reject the two
reserved encodings.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v4:
 - Allow only HWC, HCW, and CHW output layouts for elementwise ops
 - Don't allow 64-bit output precision and chained output storage

v2:
 - no change
---
 drivers/accel/ethosu/ethosu_device.h |  1 +
 drivers/accel/ethosu/ethosu_gem.c    | 69 ++++++++++++++++++++++++++++++++++--
 2 files changed, 68 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
index 716c648c2dfd..368daac25acc 100644
--- a/drivers/accel/ethosu/ethosu_device.h
+++ b/drivers/accel/ethosu/ethosu_device.h
@@ -88,6 +88,7 @@ struct gen_pool;
 
 #define NPU_DMA_REGION_INDEX_MODE	BIT(11)
 #define NPU_OP_CONV_WEIGHTS_IFM2	BIT(0)
+#define NPU_OFM_TRANSPOSE_MASK		GENMASK(13, 11)
 
 #define NPU_CMD_CTRL_CMD1		BIT(14)
 
diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index ea59326c4e65..a1d75a8366ed 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -431,6 +431,52 @@ static int feat_matrix_validate(struct ethosu_device *edev,
 
 	return 0;
 }
+
+static int feat_matrix_permute(struct ethosu_device *edev,
+			       struct feat_matrix *fm, u32 *x, u32 *y,
+			       u32 *c, bool ofm)
+{
+	u32 width = *x;
+	u32 height = *y;
+	u32 depth = *c;
+	u32 transpose;
+
+	if (ethosu_is_u65(edev) || !ofm)
+		return 0;
+
+	transpose = FIELD_GET(NPU_OFM_TRANSPOSE_MASK, fm->precision);
+
+	switch (transpose) {
+	case 0: /* HWC */
+		break;
+	case 1: /* WHC */
+		*x = height;
+		*y = width;
+		break;
+	case 2: /* HCW */
+		*x = depth;
+		*c = width;
+		break;
+	case 3: /* WCH */
+		*x = depth;
+		*y = width;
+		*c = height;
+		break;
+	case 6: /* CHW */
+		*x = height;
+		*y = depth;
+		*c = width;
+		break;
+	case 7: /* CWH */
+		*y = depth;
+		*c = height;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
 static u64 feat_matrix_length(struct ethosu_device *edev,
 			      struct ethosu_validated_cmdstream_info *info,
 			      struct cmd_state *st, struct feat_matrix *fm,
@@ -537,6 +583,9 @@ static int feat_matrix_size(struct ethosu_device *edev,
 	int ret;
 
 	*max_len = 0;
+	ret = feat_matrix_permute(edev, fm, &x, &y, &c, ofm);
+	if (ret)
+		return ret;
 
 	if (storage == 0) {
 		ret = feat_matrix_check_location(edev, info, st, fm, type, 0, 0,
@@ -933,6 +982,11 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 			default:
 				return -EINVAL;
 			}
+			if (!ethosu_is_u65(edev) &&
+			    FIELD_GET(NPU_OFM_TRANSPOSE_MASK, st.ofm.precision) != 0 &&
+			    FIELD_GET(NPU_OFM_TRANSPOSE_MASK, st.ofm.precision) != 2 &&
+			    FIELD_GET(NPU_OFM_TRANSPOSE_MASK, st.ofm.precision) != 6)
+				return -EINVAL;
 			if (!ethosu_is_u65(edev) &&
 			    !cmd_state_reg_is_set(&st, NPU_SET_IFM_BROADCAST))
 				return -EINVAL;
@@ -1035,8 +1089,19 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 		case NPU_SET_OFM_PRECISION:
 			if (((param >> 6) & 0x3) > 1)
 				return -EINVAL;
-			if (!ethosu_is_u65(edev) && (param & GENMASK(13, 11)))
-				return -EINVAL;
+			if (!ethosu_is_u65(edev)) {
+				u32 transpose = FIELD_GET(NPU_OFM_TRANSPOSE_MASK, param);
+
+				switch (transpose) {
+				case 4:
+				case 5:
+					return -EINVAL;
+				}
+				if (transpose && ((param >> 1) & 0x3) == 3)
+					return -EINVAL;
+				if ((param >> 14) == 2 && transpose)
+					return -EINVAL;
+			}
 			st.ofm.precision = param;
 			break;
 		case NPU_SET_OFM_REGION:

-- 
2.53.0

