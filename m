Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666012;
	b=5sKhqN6o52sp6vbsPnI0rcUr4WzJC3qGVVyEbECfe88n8txErcUiHlEvh+60p/eVLGW8
	 Uw5QeDk5yrVIhUtyosr5Jt4rPnb9Q+EkfPFKFpnraDOpxXZtYdOyA1p2irF3l7OELPVSG
	 5kyIxSLHwgPTk5goBgCgJLKsGgxJ9PiBHbmyM/9+Ut9MEItwgUF5bk5JstnfbztL+sFmE
	 k9+meDJs3+Y2h6WTOMiF2oGPgch/I5M0UouKqhidlLKqghbFxNNuyj4fbFL/bq/WQTgJE
	 9pono/r58XLtndcOtyjhdSXLg2HprsozOyDGxulAyrxJZjBtYpyEY1KWteKGl6Ig3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666012;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=WVn/4OBpiuwPuLJ1cbf+xz3jT7/lXKzCfJvdGaPL6rs=;
	b=4scA07dv1ZfcLP4aF9iFnQVNdIR+1n9EvCzGD6xT1E3o+dxMknlncatY0DRajhaInS44
	 1POSHquoEGJ0VKPl3CPpGVkHxlC9pFK8IgQiF6+R44eNCYCMEyTRLOnjeRbfmlgTTUFA5
	 zc2wky0HQk/o3Pi9hu3c/G1vIboUtrx4YhBzg/9FSbgesZJIPO8ayytYDOtxf6704GESi
	 RF0tuzGKbn1pl/MBTQwK9zdoopoLnsdc5Q9exfj34vwdcRYWQkZJFY0HALlm7rApJGYYi
	 OwPWy9XWNagUAzwwutKtIgWL4S9z2y1yYa7gCmmBAdhSUBIYUTOCRfUZWxuKNOKnJ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLnkfM5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A947A606A6AB
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLnkfM5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3DB1F000DC;
	Wed, 30 Dec 2026 21:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666012;
	bh=WVn/4OBpiuwPuLJ1cbf+xz3jT7/lXKzCfJvdGaPL6rs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SLnkfM5mEdgrMJICj9n0yy7CiUtQxTAjnoI7U8luMZlLpNM+1VVnpzFykAm74bRx5
	 TPbj8wUvJY4xMJZCrXmw6B98lzt84ecYxtfa1bJIKiS7hEXVZo9GqX3ZUVBNRM5JZj
	 zk78rDgIzOAYuamPc6qF9rMYUZBf6x+pjOko3MyhImWm1CVdnUiY5Q5UuFW/J8SZQ/
	 giw6W2NdeKWfB4nGMDogg6SgklGVyKZ+UhfxU/RyIUNUjgswwd+Wg65Z0EyDEUpp1p
	 eUuzHBZxA5MyE57WIHVhyDAWYqywczyTEOw84v+M2lxibcDmUFYmig5G6sloopc4ue
	 naqnGCSJIZgzw==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:15 -0600
Subject: [PATCH v6 04/20] accel: ethosu: Factor buffer bounds checks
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
Message-Id: <20261230-ethosu-fixes-v6-4-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Move the repeated command-stream buffer range validation into a
helper in preparation for validating all weight and scale streams.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v2:
 - Adjust due to previous patch
---
 drivers/accel/ethosu/ethosu_gem.c | 37 +++++++++++++++++++++++++------------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index c6350128d151..cea79ca50383 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -432,6 +432,25 @@ static u64 feat_matrix_length(struct ethosu_device *edev,
 	return addr;
 }
 
+static int buffer_size(struct ethosu_validated_cmdstream_info *info,
+		       struct cmd_state *st, struct buffer *buf, s8 region,
+		       u16 region_cmd, u16 base_cmd, u16 length_cmd)
+{
+	u64 end;
+
+	if (region < 0 || !cmd_state_reg_is_set(st, region_cmd) ||
+	    !cmd_state_reg_is_set(st, base_cmd) ||
+	    !cmd_state_reg_is_set(st, length_cmd))
+		return -EINVAL;
+
+	if (check_add_overflow(buf->base, (u64)buf->length, &end))
+		return -EINVAL;
+
+	info->region_size[region] = max(info->region_size[region], end);
+
+	return 0;
+}
+
 static int calc_sizes(struct drm_device *ddev,
 		      struct ethosu_validated_cmdstream_info *info,
 			      u16 op, u16 param, struct cmd_state *st,
@@ -491,26 +510,20 @@ static int calc_sizes(struct drm_device *ddev,
 		dev_dbg(ddev->dev, "op %d: W:%d:0x%llx-0x%llx\n",
 			op, st->weight[0].region, st->weight[0].base,
 			st->weight[0].base + st->weight[0].length - 1);
-		if (!cmd_state_reg_is_set(st, NPU_SET_WEIGHT_REGION) ||
-		    !cmd_state_reg_is_set(st, NPU_SET_WEIGHT_BASE) ||
-		    !cmd_state_reg_is_set(st, NPU_SET_WEIGHT_LENGTH))
+		if (buffer_size(info, st, &st->weight[0], st->weight[0].region,
+				NPU_SET_WEIGHT_REGION, NPU_SET_WEIGHT_BASE,
+				NPU_SET_WEIGHT_LENGTH))
 			return -EINVAL;
-		info->region_size[st->weight[0].region] =
-			max(info->region_size[st->weight[0].region],
-			    st->weight[0].base + st->weight[0].length);
 	}
 
 	if (scale) {
 		dev_dbg(ddev->dev, "op %d: S:%d:0x%llx-0x%llx\n",
 			op, st->scale[0].region, st->scale[0].base,
 			st->scale[0].base + st->scale[0].length - 1);
-		if (!cmd_state_reg_is_set(st, NPU_SET_SCALE_REGION) ||
-		    !cmd_state_reg_is_set(st, NPU_SET_SCALE_BASE) ||
-		    !cmd_state_reg_is_set(st, NPU_SET_SCALE_LENGTH))
+		if (buffer_size(info, st, &st->scale[0], st->scale[0].region,
+				NPU_SET_SCALE_REGION, NPU_SET_SCALE_BASE,
+				NPU_SET_SCALE_LENGTH))
 			return -EINVAL;
-		info->region_size[st->scale[0].region] =
-			max(info->region_size[st->scale[0].region],
-			    st->scale[0].base + st->scale[0].length);
 	}
 
 	len = feat_matrix_length(edev, info, st, &st->ofm, FEAT_MATRIX_OFM,

-- 
2.53.0

