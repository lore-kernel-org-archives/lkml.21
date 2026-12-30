Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666023;
	b=4BBo/AP5Wc2sNYROVGjyY0NSvv/fSRFcCGEWas6TwHt/h92vh3IHSdwwqrR0CPGu+S67
	 oiWfu80K8c8g6G8kfnB+B8vyy90EtTL/DoeNuJ3Q2op27cBMhzLBkBuBmlFw3IZXoydRc
	 JoWBzYCqhJdbFqQVZZE2t0qPBSKeZdWatww6jgZg768z+raHD2pVYLgssvL+KJIdhMrrj
	 GI6jhRqQ5Zf8yCtJa6U8SmfyW3VH8kQNwXS1Ne+d+WTv1ktFhpFWvxUfHdjngfR6ClaXd
	 izAKDTlbW3ZM0I5XWwbLY+6bfjwyAWBuld9qGKfvcsdgCWFTuWuF75j2zIowZfRfQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666023;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=oT5xu3QiCA3GxEhtyjTgcyy5p8dEIkuA5GQO2vDStBI=;
	b=ncisjIYd1quxjI6JsSDD5g/mwVl2rI/5SbYqOlgj/MUaw66kOPeXViyIigu4e11THlHM
	 c76YQQD8rNJYkuNrjmUz6BQ/Ufw9A3Nm6N8fJG6OBnxzmK0N6btZaVgJK0PnTP+qWsWXP
	 AlfmehVyu9yZnQ3ZBjXKbtnnGBeMlDyEmTs4oV43vfjq9G9CELFeHxjixTIGOhROYKyyj
	 TlqR4+DoPNDRgjRRDfLaimUMYn8QRGSGVA/prlEDCuUI23a1Ek1bztNCRhqnR0bDd3Erd
	 WUJk49AMNMQj91WQkQ7XmhlPOE9qbzdwYHCC7r8B1BK3WxB6PzH4vMTceiF96MXFWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC3AsYzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E49960A261B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC3AsYzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0D51F000DA;
	Wed, 30 Dec 2026 21:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666023;
	bh=oT5xu3QiCA3GxEhtyjTgcyy5p8dEIkuA5GQO2vDStBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QC3AsYzOWB4ONk4qBvjtubbt+zVluWPAGZGEgl47icN/Ozs0fAeuf/m9QptnxHWW/
	 nb6UWWzLapRyvp5yc0gY/I1fP5zn/4iBKXaUkjphOWsyVzh4RvcEMrMifFj4hOOpWC
	 FjNH2fY0u5t/T5WNz32T1lZcg3ensvhjjz3DiYmVRnHLVoKDSIryfrffPLw0bPoAwj
	 F1MTlvPbdUltLqCaNDZCP3y4ndSADPCtvAeU8R2j7RRnfuiIYOumizQoNyqSGOIlCn
	 uUqq3tyCu3PfzZboX35Mz2moJ2T86SxhTy49aRNSjeXy08FLotp5PuumHAmwKFU2eO
	 g5sNVfT+MxDZg==
From: "Rob Herring (Arm)" <robh@kernel.org>
Date: Wed, 30 Dec 2026 15:26:21 -0600
Subject: [PATCH v6 10/20] accel: ethosu: Validate convolution parameter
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
Message-Id: <20261230-ethosu-fixes-v6-10-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
In-Reply-To: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

The U65 NPU_OP_CONV command has no parameter fields, but the
validator interpreted bit zero as the U85 weights_ifm2 field. A crafted
U65 stream could consequently make validation skip the weight buffer
that hardware accesses.

Require a zero parameter on U65 and reject the reserved U85 parameter
bits.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
v5:
 - No changes.

v2:
 - new patch
---
 drivers/accel/ethosu/ethosu_device.h | 1 +
 drivers/accel/ethosu/ethosu_gem.c    | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
index 1ea7638287f0..c1cae47ab0e2 100644
--- a/drivers/accel/ethosu/ethosu_device.h
+++ b/drivers/accel/ethosu/ethosu_device.h
@@ -87,6 +87,7 @@ struct gen_pool;
 #define PMU_EV_TYPE_IDLE	0x20
 
 #define NPU_DMA_REGION_INDEX_MODE	BIT(11)
+#define NPU_OP_CONV_WEIGHTS_IFM2	BIT(0)
 
 #define NPU_CMD_CTRL_CMD1		BIT(14)
 
diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/ethosu_gem.c
index ee1e5eb0e755..a874b89c6f5b 100644
--- a/drivers/accel/ethosu/ethosu_gem.c
+++ b/drivers/accel/ethosu/ethosu_gem.c
@@ -782,7 +782,10 @@ static int ethosu_gem_cmdstream_copy_and_validate(struct drm_device *ddev,
 				st.dma.dst.region, st.dma.dst.offset, dstlen);
 			break;
 		case NPU_OP_CONV:
-			use_ifm2 = param & 0x1;  // weights_ifm2
+			if ((ethosu_is_u65(edev) && param) || (param & ~NPU_OP_CONV_WEIGHTS_IFM2))
+				return -EINVAL;
+
+			use_ifm2 = param & NPU_OP_CONV_WEIGHTS_IFM2;
 			if (!cmd_state_reg_is_set(&st, NPU_SET_OFM_PRECISION))
 				return -EINVAL;
 			use_scale = !(st.ofm.precision & 0x100);

-- 
2.53.0

