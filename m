Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666028;
	b=QuWbObUpETsmK/DwLLDB4d02aubd0pp8RQfoJXmwHrcO/W2AfOcnZU1gwyG9nxvZFG4i
	 RsNHG0TryxPiFMUBC+JGDRq9iEpUBj5Hrv8pJW2ZlDliDbeNrVzPhzHzb3DebBpCwJb5S
	 oiXcyQXqytLDwSJvB++TsUpH4RiMAUOdn509azxt7m4qwvZvWGWaKkAbBZQqF9UOxwtny
	 9Hlgg5s+G/GaClKnK/2U3PYZC4Pn6a1rKwYveJZvlHUuMo051prbj4pEEATjGKKgLZJEK
	 nnLJMnaVcuaOKXIrPW4R7kTXjm/oh+nY2mW1GvJB+mdOqVHlF6wFK++0movSw7fH7ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666028;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=JEUGjDzrnU0SgHbhS7+NDhnJmw+ptLDPw3UFmDnFJ1c=;
	b=ego9N5jzMaAkQW/jxk0JexoJCUkBFlc11JE6sp8A7jth7wBRQAjScBrFNnWEDZw1eoPw
	 /kqrZQsX+feOkbRtHp00rHQSWF0uD8J7z0aIxEzf+gQEOlXkpPzlfkIDw1ybuhepkJ70U
	 MGrvSZyqKqK0DzDUBEwaygvCgFIRv7A0Y32nu0BdVKuPhCqrWjQL+I9qGTl8jtAbZ8yj7
	 qZmwFsg/g/0Vx8Q/i8OeRdnm3WuJWvxQs68wI/kgQkp9w/fiTxDFCwO3Pt7XRFOdNi22d
	 bgRMtEwu6sYD5fN/Vi5Kq5MZJxNsj6OiQ1kCFHfY3GIUk+WDj1Ja01O+aQLLwoqDqCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmieisA3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A2060A263F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmieisA3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06D901F000E8;
	Wed, 30 Dec 2026 21:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666028;
	bh=JEUGjDzrnU0SgHbhS7+NDhnJmw+ptLDPw3UFmDnFJ1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gmieisA38ufD9SwU2yTzz3Zco2OuX8ud1HQima4ZnPafquuK/BUSJouJzwvY4ANaP
	 lXPhCysL9bWhu8JWDv0EArAf4u0jOSIe9r+eLh1+7u1fS+PvH2Wgs/PccC7S8gG5cH
	 wTPOdyuwMTUyAx0PNpZ5M289PkppQN1FUykiJ3VV+602OM5I1NUImfc8fNl0MQdZJD
	 kE3h+MQbaRFaXlbbm/L24ZLczVUBVR5rf4eWL/8Xzqp2Xv7eXmfqgH4vn8Jof6jFIk
	 nWxLQ6ObmBcg1XaBrEhlhfO+VgTy4jmRSvx/eggYtq8jF0reSmSBLq81l+ZLDXIt5b
	 iSg47G/e4+MAw==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:24 -0600
Subject: [PATCH v6 13/20] accel: ethosu: Split U65 and U85 DMA length
 validation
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
Message-Id: <20261230-ethosu-fixes-v6-13-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Ethos-U65 and Ethos-U85 have slightly different DMA programming models.
The U65 has skip values added on to the size whereas U85 has signed
stride values. The U65 shares the skip values for source and destination
whereas the U85 has independent settings for source and destination.

The current validation only correctly handles U65 constraints and only
for source 2D/3D mode. Split the shared DMA length calculation into U65
and U85 specific versions adding U65 destination 2D/3D mode and U85
constraints.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - Handle U85 shared stride mode
 - Fix U65 case with mixed contiguous buffer and strided buffer

v4:
 - Only account for a skip/stride between transfers and not at the end of
   last transfer

v3:
 - Fix U65 destination stride/skip handling

v2:
 - new patch
---
 drivers/accel/ethosu/ethosu_gem.c | 131 +++++++++++++++++++++++++++++++-------
 1 file changed, 107 insertions(+), 24 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index c32468b1760a..ea59326c4e65 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -212,12 +212,18 @@ static bool dma_use_src_stride(struct ethosu_device *edev,
 	return ethosu_is_u65(edev) || dma == &dma_st->src;
 }
 
+static s8 dma_mode(struct ethosu_device *edev,
+		   const struct dma_state *dma_st, const struct dma *dma)
+{
+	return ethosu_is_u65(edev) ? dma->mode : dma_st->src.mode;
+}
+
 static bool dma_params_valid(struct ethosu_device *edev, struct cmd_state *st,
 			     const struct dma_state *dma_st,
 			     const struct dma *dma,
 			     u16 region_cmd, u16 addr_cmd)
 {
-	s8 mode = dma->mode;
+	s8 mode = dma_mode(edev, dma_st, dma);
 
 	if (!cmd_state_reg_is_set(st, region_cmd) ||
 	    !cmd_state_reg_is_set(st, addr_cmd) ||
@@ -245,40 +251,101 @@ static bool dma_params_valid(struct ethosu_device *edev, struct cmd_state *st,
 	return true;
 }
 
-static u64 dma_length(struct ethosu_device *edev,
-		      struct ethosu_validated_cmdstream_info *info,
-		      struct cmd_state *st, struct dma_state *dma_st,
-		      struct dma *dma, u16 region_cmd, u16 addr_cmd)
+static u64 dma_length_finish(struct ethosu_validated_cmdstream_info *info,
+			     const struct dma *dma, u64 len)
 {
-	s8 mode = dma->mode;
-	u64 len = dma->len;
+	if (dma->region >= 0) {
+		u64 end;
 
-	if (!dma_params_valid(edev, st, dma_st, dma, region_cmd, addr_cmd))
-		return U64_MAX;
+		if (check_add_overflow(len, dma->offset, &end))
+			return U64_MAX;
+		info->region_size[dma->region] =
+			max(info->region_size[dma->region], end);
+	}
+
+	return len;
+}
+
+static u64 dma_length_u65(struct ethosu_validated_cmdstream_info *info,
+			  struct dma_state *dma_st,
+			  struct dma *dma)
+{
+	s8 mode = max(dma_st->src.mode, dma_st->dst.mode);
+	u64 len = dma->len;
+	u64 stride;
 
 	if (mode >= 1) {
-		if (dma->stride[0] < 0 && (u64)(-dma->stride[0]) > len)
-			return U64_MAX;
-		len += dma->stride[0];
 		if (check_mul_overflow(len, (u64)dma_st->size0, &len))
 			return U64_MAX;
+		if (dma->mode >= 1 &&
+		    (check_mul_overflow((u64)dma->stride[0],
+				       (u64)dma_st->size0 - 1, &stride) ||
+		     check_add_overflow(len, stride, &len)))
+			return U64_MAX;
 	}
 	if (mode == 2) {
-		if (dma->stride[1] < 0 && (u64)(-dma->stride[1]) > len)
-			return U64_MAX;
-		len += dma->stride[1];
 		if (check_mul_overflow(len, (u64)dma_st->size1, &len))
 			return U64_MAX;
+		if (dma->mode == 2 &&
+		    (check_mul_overflow((u64)dma->stride[1],
+				       (u64)dma_st->size1 - 1, &stride) ||
+		     check_add_overflow(len, stride, &len)))
+			return U64_MAX;
 	}
-	if (dma->region >= 0) {
-		u64 end;
 
-		if (check_add_overflow(len, dma->offset, &end))
+	return dma_length_finish(info, dma, len);
+}
+
+static u64 dma_length_u85(struct ethosu_validated_cmdstream_info *info,
+			  struct dma_state *dma_st,
+			  struct dma *dma)
+{
+	s8 mode = dma_st->src.mode;
+	s64 min = 0;
+	u64 max = dma->len;
+	s64 stride;
+
+	if (mode >= 1) {
+		if (check_mul_overflow(dma->stride[0],
+				       (s64)dma_st->size0 - 1, &stride))
+			return U64_MAX;
+		if (stride < 0) {
+			if (check_add_overflow(min, stride, &min))
+				return U64_MAX;
+		} else if (check_add_overflow(max, (u64)stride, &max)) {
 			return U64_MAX;
-		info->region_size[dma->region] = max(info->region_size[dma->region], end);
+		}
+	}
+	if (mode == 2) {
+		if (check_mul_overflow(dma->stride[1],
+				       (s64)dma_st->size1 - 1, &stride))
+			return U64_MAX;
+		if (stride < 0) {
+			if (check_add_overflow(min, stride, &min))
+				return U64_MAX;
+		} else if (check_add_overflow(max, (u64)stride, &max)) {
+			return U64_MAX;
+		}
 	}
 
-	return len;
+	if (min < 0 && -(u64)min > dma->offset)
+		return U64_MAX;
+
+	return dma_length_finish(info, dma, max);
+}
+
+static u64 dma_length(struct ethosu_device *edev,
+		      struct ethosu_validated_cmdstream_info *info,
+		      struct cmd_state *st, struct dma_state *dma_st,
+		      struct dma *dma, u16 region_cmd, u16 addr_cmd)
+{
+	if (!dma_params_valid(edev, st, dma_st, dma, region_cmd, addr_cmd))
+		return U64_MAX;
+
+	if (ethosu_is_u65(edev))
+		return dma_length_u65(info, dma_st, dma);
+
+	return dma_length_u85(info, dma_st, dma);
 }
 
 static bool feat_matrix_chained(struct ethosu_device *edev, struct feat_matrix *fm)
@@ -1108,16 +1175,32 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 			st.dma.size1 = param;
 			break;
 		case NPU_SET_DMA0_SRC_STRIDE0:
-			st.dma.src.stride[0] = ((s64)addr << 24) >> 24;
+			if (ethosu_is_u65(edev)) {
+				st.dma.src.stride[0] = addr;
+				st.dma.dst.stride[0] = addr;
+			} else {
+				st.dma.src.stride[0] = sign_extend64(addr, 39);
+			}
 			break;
 		case NPU_SET_DMA0_SRC_STRIDE1:
-			st.dma.src.stride[1] = ((s64)addr << 24) >> 24;
+			if (ethosu_is_u65(edev)) {
+				st.dma.src.stride[1] = addr;
+				st.dma.dst.stride[1] = addr;
+			} else {
+				st.dma.src.stride[1] = sign_extend64(addr, 39);
+			}
 			break;
 		case NPU_SET_DMA0_DST_STRIDE0:
-			st.dma.dst.stride[0] = ((s64)addr << 24) >> 24;
+			if (!ethosu_is_u65(edev))
+				st.dma.dst.stride[0] = sign_extend64(addr, 39);
+			else
+				return -EINVAL;
 			break;
 		case NPU_SET_DMA0_DST_STRIDE1:
-			st.dma.dst.stride[1] = ((s64)addr << 24) >> 24;
+			if (!ethosu_is_u65(edev))
+				st.dma.dst.stride[1] = sign_extend64(addr, 39);
+			else
+				return -EINVAL;
 			break;
 		case NPU_SET_DMA0_SRC:
 			st.dma.src.offset = addr;

-- 
2.53.0

