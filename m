Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666016;
	b=l3N4QOEvnQthR2dy4SNW1QL3AkTomazeulfUfS8X7ishUkMdqv76umulDq/WMGZ/6B/c
	 7nOvMc07CSznpqOQ16Z2bWS4e+0hTm4jBqffHbJfUcdjCtC9kqWaR9Cvvhhs0AzmdAG+C
	 EiARQ6jpW7NZ6hp1OY20VFI3Fxvn3oUOFqmLg8IniVIiFYwThETqpP4EuTVt50BkiRN/Q
	 FQ6Xe9g6NakNg/21cuHyp+GQc+JsuXH8a+/Nu6IknLKSAnzbHXCvLbjvg7iMygI5KpoDA
	 hyT0OFDliNsFEXRzLvF7GmlUIJuJdrPmQWERw8EbZ1R2R71Hr/c5OApnJau728z2Utw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666016;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=2JA1/f5QH9kDXBaa4rMtzeRPRzsFazXKcfKaB6eCKeA=;
	b=EageIm7KRotHxI9CklpR4FKp8uIOWG9R1SYOmNBKBTyYQLM5Ra8AE1l5xvzs79mSIsUS
	 2yI79EXqqdZSDlSplBh91RO/eMyB9L6r7GG1/KL3udfUe1xHZjLxrBFTIUl+xfgw3cVKP
	 ccM61YMCoahTuQY1Ukz7fIKuGVfhNPm0P4l4AjiReKrqKM7540PUCHFbIQfO8XUbVOl+6
	 tXA/te/aIY0vkbQvnMePhN56j45DgIqvQAhqllbAOpQYgD7mOof6xW4+0AJ5lL5Oid3uc
	 wEWZC7rK78HvNjv1CAyj4lnUttTdqCFOMaj2aOVabjHvnapGeWqA1PSxFWpGQfCEUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayprUfkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 364C5606A6A4
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayprUfkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B071F000DD;
	Wed, 30 Dec 2026 21:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666016;
	bh=2JA1/f5QH9kDXBaa4rMtzeRPRzsFazXKcfKaB6eCKeA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ayprUfkYIz5lMoCqbL/eIYMpHJPznX2mJvf+aYyFkcBLVqaVfOu/9NzVLr9hSqkl+
	 yiCfTNj8kSFhFyeYwX17KKXmjJ8Zi4vMP5PiJeaT6XkYxcacGGFU25O8sTH9zHPKnr
	 HQWnmyVX7ps2Qxlku7RROuXhgqVbvN9wYmHYv/dIEb32HcMd3ggrYejSxRJCDI3uvJ
	 3hu85g59rnL+mUAUw0GHQ0v5hjv6WKSWEqTpad4Cmwk1jOJETMPhliFyhj8xBDmbDK
	 SqLKbTT6/BDjYUX6zTJwYn3OUTQ0qWZ7RSmR/Y46bacHLMM0Hdbdp2e8XjiE7VonPd
	 mKWVqvUvaib4g==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:17 -0600
Subject: [PATCH v6 06/20] accel: ethosu: Validate secondary streams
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
Message-Id: <20261230-ethosu-fixes-v6-6-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

The command-stream validator records the additional U65 scale and
weight stream addresses and the U85 weight decoder addresses, but only
checked stream 0 against its region buffer.

Check every configured secondary stream against the matching weight or
scale region before accepting a kernel operation.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v2:
 - Adjust for register state tracking
---
 drivers/accel/ethosu/ethosu_gem.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index 9fd19138b3a6..04d73d6378c2 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -435,13 +435,17 @@ static u64 feat_matrix_length(struct ethosu_device *edev,
 
 static int buffer_size(struct ethosu_validated_cmdstream_info *info,
 		       struct cmd_state *st, struct buffer *buf, s8 region,
-		       u16 region_cmd, u16 base_cmd, u16 length_cmd)
+		       u16 region_cmd, u16 base_cmd, u16 length_cmd, bool optional)
 {
 	u64 end;
+	bool base_set = cmd_state_reg_is_set(st, base_cmd);
+	bool length_set = cmd_state_reg_is_set(st, length_cmd);
+
+	if (optional && !base_set && !length_set)
+		return 0;
 
 	if (region < 0 || !cmd_state_reg_is_set(st, region_cmd) ||
-	    !cmd_state_reg_is_set(st, base_cmd) ||
-	    !cmd_state_reg_is_set(st, length_cmd))
+	    !base_set || !length_set)
 		return -EINVAL;
 
 	if (check_add_overflow(buf->base, (u64)buf->length, &end))
@@ -513,7 +517,20 @@ static int calc_sizes(struct drm_device *ddev,
 			st->weight[0].base + st->weight[0].length - 1);
 		if (buffer_size(info, st, &st->weight[0], st->weight[0].region,
 				NPU_SET_WEIGHT_REGION, NPU_SET_WEIGHT_BASE,
-				NPU_SET_WEIGHT_LENGTH))
+				NPU_SET_WEIGHT_LENGTH, false))
+			return -EINVAL;
+
+		if (buffer_size(info, st, &st->weight[1], st->weight[0].region,
+				NPU_SET_WEIGHT_REGION, NPU_SET_WEIGHT1_BASE,
+				NPU_SET_WEIGHT1_LENGTH, true) ||
+		    buffer_size(info, st, &st->weight[3], st->weight[0].region,
+				NPU_SET_WEIGHT_REGION, NPU_SET_WEIGHT3_BASE,
+				NPU_SET_WEIGHT3_LENGTH, true))
+			return -EINVAL;
+		if (!ethosu_is_u65(edev) &&
+		    buffer_size(info, st, &st->weight[2], st->weight[0].region,
+				NPU_SET_WEIGHT_REGION, NPU_SET_WEIGHT2_BASE,
+				NPU_SET_WEIGHT2_LENGTH, true))
 			return -EINVAL;
 	}
 
@@ -523,7 +540,13 @@ static int calc_sizes(struct drm_device *ddev,
 			st->scale[0].base + st->scale[0].length - 1);
 		if (buffer_size(info, st, &st->scale[0], st->scale[0].region,
 				NPU_SET_SCALE_REGION, NPU_SET_SCALE_BASE,
-				NPU_SET_SCALE_LENGTH))
+				NPU_SET_SCALE_LENGTH, false))
+			return -EINVAL;
+
+		if (ethosu_is_u65(edev) &&
+		    buffer_size(info, st, &st->scale[1], st->scale[0].region,
+				NPU_SET_SCALE_REGION, NPU_SET_SCALE1_BASE,
+				NPU_SET_SCALE1_LENGTH, true))
 			return -EINVAL;
 	}
 

-- 
2.53.0

