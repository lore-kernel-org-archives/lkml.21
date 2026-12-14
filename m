Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284150;
	b=yMnB3OBAzCZeb1kqsNg+EO0U5GhjRql6rlyUrw3uwaQI7z4XFIQUTio99JIhC0iOx715
	 S2o2uVeazDwNcIWg02Fbon4pJKsrKlnIwOx4yvuwcJAkISg0ucynp86ypWvoz+zPYqGYV
	 Mk/rM3bWLhBgZRR2f0Gv9s16andOvLjpx7L0MS9oah9Q2uBfVgBt4R4fyp3ENXmyTOv6A
	 xJRgYEnOBXbazWMJGZiaq/ZpFthFstxxkw5E1v3P/pG2wkTUCcCorLigXA1/Uvx49tEKQ
	 Y41kdJU0AEOFPlG1mTzqLl6v/gC9hrK2/Rh2CIBpcKsjFYu8KdlaKo0bxHWC8kO9JVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AUj06TvDXH+QUuCZ8XM3gM1d0pbt8peHz3vh00OXp1o=;
	b=246jfCn5U6u9aCSERzpvFkvTwq+etsTjMU7ulyZ1OBH7sNR1wjL7NVG5AKkMeNGHjfdv
	 WDtabiYqjrKbqLWpSzZZ/hnfhIFxEMaYqqxevpwBzRaaLovrJvF9DXIMVxgmK3eNjAW54
	 71KHgClieX8kaoistK664qHz2vnEsN6bO0DwhpimVeTMymeRaJjDA5A+LtasrzHMnt1Nl
	 4izQZq8agi1pl3EofejKH5joBK6OQ9H0wwBGZkW6PUabPCBOOccYsP50YkiUH6uUJD6Hk
	 gJ0pDyC7Mv+rZAanQtmD0jFUL5Gqz1EZHj1MHLM15CKf3Tt+G8csYTSnV1G6krCvXHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E50BGBJX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445CA606A6B9;
	Mon, 14 Dec 2026 21:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E50BGBJX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797284150;
	b=uik0ePyF6KQwSdufnagYLv5oGSSZ5pGwluFkQcb95+QVNgtpk/t++nwpNS2DsDPeaAen
	 BYNZM1B/fkvKCXlj3MuBDsDW8S1lHnXQfh7iahseDTTYF0rZkXdpK91Yupx73FiRTLSsC
	 4Iqvmn9NBUDWCFQWYSnZJnYD9oYyHPhnCkaKhbSQSXLBVVeOJgRLBOGs+bqzhi9gXOdta
	 Co6B/PD8HSMI8ok5BiVLVqig3xnNXNlBKvNusDkAHPzoBnMtmSCS4qIi78xjHSIaZhXKq
	 ZzRRhuYxbscH6INnb48knoqu2OgKrvZxZGjTdkTsM6O9gcM019VttTUd/+mUKMga9/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AUj06TvDXH+QUuCZ8XM3gM1d0pbt8peHz3vh00OXp1o=;
	b=QHZHkmxLpa3noUi0FKAUfr9rXcYGaAe+PMy2MxGyS6Jh6tX1yBX10SgiWYrWiDTZpzsH
	 Mut/t1t7HTJAODFSv7lnWM9fJt6sVYGzw+N9UpJUkG2omUFk9axIFBsKJVzThpx0IVK3r
	 hqbCGxUlK/XQKJxpCqE7FLd71oVH7vrcIauIA2bj3WnuUGQU0ywYY45OBHQNZqOshoCry
	 levaVaBc+jHjuD5SNrIeglXuX6IcIqN0puunnd099n+RIBAEANzSk203qirIsQe6SIvhR
	 9J5Wd000Z3+46kP8ISSy5dZfec/PSz0nvdj2zXprkk0DfTUBHUcKsNiFf5Zc9w7bZHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF45B1F01566;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284150;
	bh=AUj06TvDXH+QUuCZ8XM3gM1d0pbt8peHz3vh00OXp1o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E50BGBJXJYlL7W8VQUZfYP9ovFkoN6I/H7TvOWZ2O38myB44McdcmBEok+Offk06N
	 YpVXlKIl+Q3Hn4tMxa6LQHXjTbxvd6pIuz+g2hrkJcdV7Ji20+EH6u/MOA4EdVBfu9
	 9TOS9VyHIgctPXbi36XOndHGgy6hT36afR6Rsp62ZqISMQX8ea9IBkU29vgbl+5fik
	 zcLZraFyxCYKRbeeEoTMuVr2ycaDHPKoQrtMhL32X1VvCSTi7FMdHo3vkR7QPKfhM+
	 awmWfNt4AkiIySoin/YcQ8P/C0tMgd9Ui5l8oRwhGgX6R1zml4pytiwYft56bk4TVI
	 Nn5bqYp6tWzqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D61B53D56;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 22:35:48 +0100
Subject: [PATCH net-next v2 5/5] net: ipa: clean up IPA v4.1 register
 definition formatting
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
Message-Id: <20261214-qcom-ipa-sc8180x-qsb-v2-5-7d2f24402a73@gmail.com>
References: <20261214-qcom-ipa-sc8180x-qsb-v2-0-7d2f24402a73@gmail.com>
In-Reply-To: <20261214-qcom-ipa-sc8180x-qsb-v2-0-7d2f24402a73@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, netdev@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797284146; l=6304;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=q6vPRiO4UwcA6GrN+/+2MnHuozh+cwcZspsnTKq3wew=;
 b=mkMXl9e4l480OtOlvH1km6IzKWEYkwp3DQAkeYqmsH5fLW2Q0IV0TRu84AWqQFOuq3/8kPrDj
 DqEFImtjMUnB0uC1p/ftHZqU/5mqkhN3KHpdvzlgKpaKO7KVZriz6dy
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Align ipa_reg-v4.1.c with the formatting conventions used in the other
IPA register definition files:
- Update the file copyright header.
- Align TIMER_BASE_VALUE and ENDP_RSRC_GRP field definitions and add
  their tick-count and reserved-bits comments.
- Place ENDP_INIT_CTRL (0x00000800) and ENDP_FILTER_ROUTER_HSH_CFG
  (0x0000085c) in register-offset order and remove the stray blank line
  in reg_array[].

No functional change.

Suggested-by: Alex Elder <elder@kernel.org>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/net/ipa/reg/ipa_reg-v4.1.c | 77 ++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ipa/reg/ipa_reg-v4.1.c b/drivers/net/ipa/reg/ipa_reg-v4.1.c
index 5a80c4a5dc68..f112646d9ba2 100644
--- a/drivers/net/ipa/reg/ipa_reg-v4.1.c
+++ b/drivers/net/ipa/reg/ipa_reg-v4.1.c
@@ -1,6 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0
 
-/* Copyright (C) 2022 Linaro Ltd. */
+/* Copyright (C) 2022-2024 Linaro Ltd.
+ * Copyright (C) 2026 Robert Ijtsma
+ */
 
 #include <linux/array_size.h>
 #include <linux/bits.h>
@@ -234,6 +236,14 @@ static const u32 reg_dst_rsrc_grp_23_rsrc_type_fmask[] = {
 REG_STRIDE_FIELDS(DST_RSRC_GRP_23_RSRC_TYPE, dst_rsrc_grp_23_rsrc_type,
 		  0x00000504, 0x0020);
 
+static const u32 reg_endp_init_ctrl_fmask[] = {
+						/* Bit 0 reserved */
+	[ENDP_DELAY]					= BIT(1),
+						/* Bits 2-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CTRL, endp_init_ctrl, 0x00000800, 0x0070);
+
 static const u32 reg_endp_init_cfg_fmask[] = {
 	[FRAG_OFFLOAD_EN]				= BIT(0),
 	[CS_OFFLOAD_EN]					= GENMASK(2, 1),
@@ -319,8 +329,9 @@ static const u32 reg_endp_init_hol_block_en_fmask[] = {
 REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_EN, endp_init_hol_block_en,
 		  0x0000082c, 0x0070);
 
+/* Entire register is a tick count */
 static const u32 reg_endp_init_hol_block_timer_fmask[] = {
-	[TIMER_BASE_VALUE] = GENMASK(31, 0),
+	[TIMER_BASE_VALUE]				= GENMASK(31, 0),
 };
 
 REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_TIMER, endp_init_hol_block_timer,
@@ -339,7 +350,8 @@ static const u32 reg_endp_init_deaggr_fmask[] = {
 REG_STRIDE_FIELDS(ENDP_INIT_DEAGGR, endp_init_deaggr, 0x00000834, 0x0070);
 
 static const u32 reg_endp_init_rsrc_grp_fmask[] = {
-	[ENDP_RSRC_GRP] = GENMASK(1, 0),
+	[ENDP_RSRC_GRP]					= GENMASK(1, 0),
+						/* Bits 2-31 reserved */
 };
 
 REG_STRIDE_FIELDS(ENDP_INIT_RSRC_GRP, endp_init_rsrc_grp, 0x00000838, 0x0070);
@@ -363,6 +375,30 @@ static const u32 reg_endp_status_fmask[] = {
 
 REG_STRIDE_FIELDS(ENDP_STATUS, endp_status, 0x00000840, 0x0070);
 
+static const u32 reg_endp_filter_router_hsh_cfg_fmask[] = {
+	[FILTER_HASH_MSK_SRC_ID]			= BIT(0),
+	[FILTER_HASH_MSK_SRC_IP]			= BIT(1),
+	[FILTER_HASH_MSK_DST_IP]			= BIT(2),
+	[FILTER_HASH_MSK_SRC_PORT]			= BIT(3),
+	[FILTER_HASH_MSK_DST_PORT]			= BIT(4),
+	[FILTER_HASH_MSK_PROTOCOL]			= BIT(5),
+	[FILTER_HASH_MSK_METADATA]			= BIT(6),
+	[FILTER_HASH_MSK_ALL]				= GENMASK(6, 0),
+						/* Bits 7-15 reserved */
+	[ROUTER_HASH_MSK_SRC_ID]			= BIT(16),
+	[ROUTER_HASH_MSK_SRC_IP]			= BIT(17),
+	[ROUTER_HASH_MSK_DST_IP]			= BIT(18),
+	[ROUTER_HASH_MSK_SRC_PORT]			= BIT(19),
+	[ROUTER_HASH_MSK_DST_PORT]			= BIT(20),
+	[ROUTER_HASH_MSK_PROTOCOL]			= BIT(21),
+	[ROUTER_HASH_MSK_METADATA]			= BIT(22),
+	[ROUTER_HASH_MSK_ALL]				= GENMASK(22, 16),
+						/* Bits 23-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_FILTER_ROUTER_HSH_CFG, endp_filter_router_hsh_cfg,
+		  0x0000085c, 0x0070);
+
 /* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
 REG(IPA_IRQ_STTS, ipa_irq_stts, 0x00003008 + 0x1000 * GSI_EE_AP);
 
@@ -391,46 +427,13 @@ REG_STRIDE(IRQ_SUSPEND_EN, irq_suspend_en,
 REG_STRIDE(IRQ_SUSPEND_CLR, irq_suspend_clr,
 	   0x00003038 + 0x1000 * GSI_EE_AP, 0x0004);
 
-static const u32 reg_endp_init_ctrl_fmask[] = {
-	[ENDP_DELAY]					= BIT(1),
-};
-
-REG_STRIDE_FIELDS(ENDP_INIT_CTRL, endp_init_ctrl, 0x800, 0x70);
-
-static const u32 reg_endp_filter_router_hsh_cfg_fmask[] = {
-	[FILTER_HASH_MSK_SRC_ID]			= BIT(0),
-	[FILTER_HASH_MSK_SRC_IP]			= BIT(1),
-	[FILTER_HASH_MSK_DST_IP]			= BIT(2),
-	[FILTER_HASH_MSK_SRC_PORT]			= BIT(3),
-	[FILTER_HASH_MSK_DST_PORT]			= BIT(4),
-	[FILTER_HASH_MSK_PROTOCOL]			= BIT(5),
-	[FILTER_HASH_MSK_METADATA]			= BIT(6),
-	[FILTER_HASH_MSK_ALL]				= GENMASK(6, 0),
-						/* Bits 7-15 reserved */
-	[ROUTER_HASH_MSK_SRC_ID]			= BIT(16),
-	[ROUTER_HASH_MSK_SRC_IP]			= BIT(17),
-	[ROUTER_HASH_MSK_DST_IP]			= BIT(18),
-	[ROUTER_HASH_MSK_SRC_PORT]			= BIT(19),
-	[ROUTER_HASH_MSK_DST_PORT]			= BIT(20),
-	[ROUTER_HASH_MSK_PROTOCOL]			= BIT(21),
-	[ROUTER_HASH_MSK_METADATA]			= BIT(22),
-	[ROUTER_HASH_MSK_ALL]				= GENMASK(22, 16),
-						/* Bits 23-31 reserved */
-};
-
-REG_STRIDE_FIELDS(ENDP_FILTER_ROUTER_HSH_CFG, endp_filter_router_hsh_cfg,
-		  0x0000085c, 0x0070);
-
 static const struct reg *reg_array[] = {
-	[ENDP_INIT_CTRL] = &reg_endp_init_ctrl,
-	[ENDP_FILTER_ROUTER_HSH_CFG] = &reg_endp_filter_router_hsh_cfg,
 	[COMP_CFG]			= &reg_comp_cfg,
 	[CLKON_CFG]			= &reg_clkon_cfg,
 	[ROUTE]				= &reg_route,
 	[SHARED_MEM_SIZE]		= &reg_shared_mem_size,
 	[QSB_MAX_WRITES]		= &reg_qsb_max_writes,
 	[QSB_MAX_READS]			= &reg_qsb_max_reads,
-
 	[FILT_ROUT_HASH_FLUSH]		= &reg_filt_rout_hash_flush,
 	[STATE_AGGR_ACTIVE]		= &reg_state_aggr_active,
 	[IPA_BCR]			= &reg_ipa_bcr,
@@ -444,6 +447,7 @@ static const struct reg *reg_array[] = {
 	[SRC_RSRC_GRP_23_RSRC_TYPE]	= &reg_src_rsrc_grp_23_rsrc_type,
 	[DST_RSRC_GRP_01_RSRC_TYPE]	= &reg_dst_rsrc_grp_01_rsrc_type,
 	[DST_RSRC_GRP_23_RSRC_TYPE]	= &reg_dst_rsrc_grp_23_rsrc_type,
+	[ENDP_INIT_CTRL]		= &reg_endp_init_ctrl,
 	[ENDP_INIT_CFG]			= &reg_endp_init_cfg,
 	[ENDP_INIT_NAT]			= &reg_endp_init_nat,
 	[ENDP_INIT_HDR]			= &reg_endp_init_hdr,
@@ -457,6 +461,7 @@ static const struct reg *reg_array[] = {
 	[ENDP_INIT_RSRC_GRP]		= &reg_endp_init_rsrc_grp,
 	[ENDP_INIT_SEQ]			= &reg_endp_init_seq,
 	[ENDP_STATUS]			= &reg_endp_status,
+	[ENDP_FILTER_ROUTER_HSH_CFG]	= &reg_endp_filter_router_hsh_cfg,
 	[IPA_IRQ_STTS]			= &reg_ipa_irq_stts,
 	[IPA_IRQ_EN]			= &reg_ipa_irq_en,
 	[IPA_IRQ_CLR]			= &reg_ipa_irq_clr,

-- 
2.56.1


