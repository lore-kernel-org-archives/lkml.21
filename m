Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797284150;
	b=IWrxcpAzBUyeuaVzM3h9yJ9rBiSbJQnrcEfC85VgzymaQEw9cYKKk2bOvO5vN7uz1RNX
	 xWi+Qtg7bePxmi4Oj54n+u6lnJw+xByqpngx3DCMleGPsP+4X4rzvUQjPvk6eWxJBxD6d
	 WsXpKR1jwyImxwkiJA1YAY9Ir2K+fQTr90f7uD9FoHAlZiDBkdOAfTqTt1jKmSbG8QOZ5
	 IZuvd2DKw4LoVvp0qILLr2ORXKczImtU1YYr1OFby4fEyJYZibWG/gqXVsmp/8UeVs9RJ
	 2a969chbBdwHpOhxrUrkIYs+TGnfmiNR+i0vb+xhOw04R9er8OExZ+4yfeMM24QsyQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/ZK2qqWID/XWwsqQMHdW6JVd+Q8yVAKk1pAf9yuhMes=;
	b=z+XbtRtmfMvTz69WfOnh9jxl+zkiSdlQ1nlgfDZVw34fmotBuC+q27v8vvOI05xHO4fx
	 m4YclJXuqYfUP7EH5eFhIaisYGaBV75/NmHJbbfEj7SVfUSNwt9ldE2O+AmmQQre0yRi6
	 AmRiuszR1IAW4m+vWIaHtoUa+6pJhZ3VGJKkP0WQloL2x1s223lO2mxeSFrK9HWLpF9P1
	 zYJGSZaN4xFdhSx3uOoCswCUVMz7GkJCqmvTPHaBdI+OhJuF7xXHUXAnNMhHzKq4txX7k
	 BKQRQTR89IMMJl8FWUjkmuAkgB46qX/APEKweHjyxqTA/3ZvFkpdsjIZlK4PJJPTwMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWx4Rs4X;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C77606A33F;
	Mon, 14 Dec 2026 21:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWx4Rs4X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797284149;
	b=GIZE8jRuQthbTPxKKPHlkKtSkfsKpw1Szi1T81r9eJJT7Xx/1qvo7OjFBqs2J+PqOXba
	 W0UC5shZx4vQcX7ZDQHp5mcMEEZhhODssFyGXB+1IjnzSV/FlXvalWK8R2kgk4RVMIQZO
	 Cvc/CrsH+7gAA8pbYwHfmefA92Qg7sv1GCOspbwwPYD0ODcf+7ZaebJBfMRAe09+kKTuS
	 nWusrnQP66OGlyc607l4OOs69qy/c15sl/nj/R3YTRiWEHoMlJHw/pHKKQktw5+B/1m5O
	 rHvpgmPRYr6+jh2fjk0uYSxF3gMujb6u7LnL0F4Moe8UjjA6Rqr75ZmO6myy+nXXt5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/ZK2qqWID/XWwsqQMHdW6JVd+Q8yVAKk1pAf9yuhMes=;
	b=ay7rrJVLzjkR+yvo3I93Dpl5xUUzUo3JcGM4sLvIWA9UPWaSrL7G3dW8lwMN+GAePwoW
	 LhkIbd4GktI1LShjLTKR1g5+Iou9cXGqQ0wyguJEyWEGEIQACxMrOlZi1d+3AWfQe7Sec
	 79kqilVQ70siV0AvjNC3/eJ/1vaUtwhRLR+K4pjdd6NKRgfVtXT1ycikzAKQ6eO/Ls2xa
	 AJPlkmkuc/UVS0JQmOBGySDsR7meHcLxXi0kwIQI4clOiVPoKXGXFeEl/t94GbaJ5ETbQ
	 2olGfXO+xbH8B6rLnjFJW3MtviT1NX1cnNEWNGMBGOLdpzvOefGSPkE2vYA1nPlBcJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A86611F0156C;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284149;
	bh=/ZK2qqWID/XWwsqQMHdW6JVd+Q8yVAKk1pAf9yuhMes=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oWx4Rs4Xkdo6mP3Z/IbhA4dYDiBr5Ueow0Sff9ovfosGg8fyvlgGqfLBKUIhSk6dB
	 TTl86anjooOl7ONosjtya8VBE5TD7YPL0M8+56+Sh4hnF8hVkx5YsIGhZNeUeoUPdG
	 hMdaVHDasv+CrSG7c/ePpAXGImAH08S1fApmLfYc4E7VV8SbR8jcCBtGCqga5BlZ4d
	 ApVhmWLR2dye22gtrjNfNxgY0q1WE0FfVbe5BX6wFEBG44dMSh7waJZmExIof8v0hY
	 rScKhBy2k46nPMAcrFsV0g9cfh2hig6DKlbULfAhEHXkipQ7rTC09EC+uM2mqDlZis
	 kdSrdTP2g3rKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 38E3253D53;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 22:35:47 +0100
Subject: [PATCH net-next v2 4/5] net: ipa: clean up IPA v4.1 configuration
 data style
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
Message-Id: <20261214-qcom-ipa-sc8180x-qsb-v2-4-7d2f24402a73@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797284145; l=5782;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=X7DNv2Op+e5jRt7hFqIfudUyCuUCj2Y6azjbBzwNoJw=;
 b=K8OZ+ZnJxGZAtmpoqqHbtShL6yWB0iIZuNSdgFEoJ2hPTU//MPb89RiKOrKBN0tr9WiV+ZfPf
 y4WJWq+Up86DLU97kVH6aS73UXbvBUIZMUdEyDxz+WvDnDp8mYwEDvj
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Format ipa_mem_local_data[] in ipa_data-v4.1.c using the multi-line
struct initializer layout used by all other IPA version data files, and
drop the AP_HEADER comment for an unpopulated memory region.

No functional change.

Suggested-by: Alex Elder <elder@kernel.org>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/net/ipa/data/ipa_data-v4.1.c | 162 +++++++++++++++++++++++++++++------
 1 file changed, 138 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ipa/data/ipa_data-v4.1.c b/drivers/net/ipa/data/ipa_data-v4.1.c
index 1ecafa42cc55..f55d855b3c39 100644
--- a/drivers/net/ipa/data/ipa_data-v4.1.c
+++ b/drivers/net/ipa/data/ipa_data-v4.1.c
@@ -275,30 +275,144 @@ static const struct ipa_resource_data ipa_resource_data = {
 
 /* IPA-resident memory region data for an SoC having IPA v4.1 */
 static const struct ipa_mem ipa_mem_local_data[] = {
-	{ .id = IPA_MEM_UC_SHARED,         .offset = 0x0000, .size = 0x0080, .canary_count = 0, },
-	{ .id = IPA_MEM_UC_INFO,           .offset = 0x0080, .size = 0x0200, .canary_count = 0, },
-	{ .id = IPA_MEM_V4_FILTER_HASHED,  .offset = 0x0288, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_V4_FILTER,         .offset = 0x0308, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_V6_FILTER_HASHED,  .offset = 0x0388, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_V6_FILTER,         .offset = 0x0408, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_V4_ROUTE_HASHED,   .offset = 0x0488, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_V4_ROUTE,          .offset = 0x0508, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_V6_ROUTE_HASHED,   .offset = 0x0588, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_V6_ROUTE,          .offset = 0x0608, .size = 0x0078, .canary_count = 2, },
-	{ .id = IPA_MEM_MODEM_HEADER,      .offset = 0x0688, .size = 0x0140, .canary_count = 2, },
-	/* No AP_HEADER: original size 0, omitted as zero-size regions are invalid. */
-	{ .id = IPA_MEM_MODEM_PROC_CTX,    .offset = 0x07d0, .size = 0x0200, .canary_count = 2, },
-	{ .id = IPA_MEM_AP_PROC_CTX,       .offset = 0x09d0, .size = 0x0200, .canary_count = 0, },
-	{ .id = IPA_MEM_PDN_CONFIG,        .offset = 0x0bd8, .size = 0x0050, .canary_count = 2, },
-	{ .id = IPA_MEM_STATS_QUOTA_MODEM, .offset = 0x0c30, .size = 0x0060, .canary_count = 2, },
-	{ .id = IPA_MEM_STATS_TETHERING,   .offset = 0x0c90, .size = 0x0140, .canary_count = 0, },
-	{ .id = IPA_MEM_STATS_V4_FILTER,   .offset = 0x0dd0, .size = 0x0180, .canary_count = 0, },
-	{ .id = IPA_MEM_STATS_V6_FILTER,   .offset = 0x0f50, .size = 0x0180, .canary_count = 0, },
-	{ .id = IPA_MEM_STATS_V4_ROUTE,    .offset = 0x10d0, .size = 0x0180, .canary_count = 0, },
-	{ .id = IPA_MEM_STATS_V6_ROUTE,    .offset = 0x1250, .size = 0x0180, .canary_count = 0, },
-	{ .id = IPA_MEM_STATS_DROP,        .offset = 0x13d0, .size = 0x0020, .canary_count = 0, },
-	{ .id = IPA_MEM_MODEM,             .offset = 0x13f0, .size = 0x100c, .canary_count = 0, },
-	{ .id = IPA_MEM_UC_EVENT_RING,     .offset = 0x2400, .size = 0x0400, .canary_count = 1, },
+	{
+		.id		= IPA_MEM_UC_SHARED,
+		.offset		= 0x0000,
+		.size		= 0x0080,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_UC_INFO,
+		.offset		= 0x0080,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_V4_FILTER_HASHED,
+		.offset		= 0x0288,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V4_FILTER,
+		.offset		= 0x0308,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_FILTER_HASHED,
+		.offset		= 0x0388,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_FILTER,
+		.offset		= 0x0408,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V4_ROUTE_HASHED,
+		.offset		= 0x0488,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V4_ROUTE,
+		.offset		= 0x0508,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_ROUTE_HASHED,
+		.offset		= 0x0588,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_ROUTE,
+		.offset		= 0x0608,
+		.size		= 0x0078,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_MODEM_HEADER,
+		.offset		= 0x0688,
+		.size		= 0x0140,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_MODEM_PROC_CTX,
+		.offset		= 0x07d0,
+		.size		= 0x0200,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_AP_PROC_CTX,
+		.offset		= 0x09d0,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_PDN_CONFIG,
+		.offset		= 0x0bd8,
+		.size		= 0x0050,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_STATS_QUOTA_MODEM,
+		.offset		= 0x0c30,
+		.size		= 0x0060,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_STATS_TETHERING,
+		.offset		= 0x0c90,
+		.size		= 0x0140,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_STATS_V4_FILTER,
+		.offset		= 0x0dd0,
+		.size		= 0x0180,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_STATS_V6_FILTER,
+		.offset		= 0x0f50,
+		.size		= 0x0180,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_STATS_V4_ROUTE,
+		.offset		= 0x10d0,
+		.size		= 0x0180,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_STATS_V6_ROUTE,
+		.offset		= 0x1250,
+		.size		= 0x0180,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_STATS_DROP,
+		.offset		= 0x13d0,
+		.size		= 0x0020,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_MODEM,
+		.offset		= 0x13f0,
+		.size		= 0x100c,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_UC_EVENT_RING,
+		.offset		= 0x2400,
+		.size		= 0x0400,
+		.canary_count	= 1,
+	},
 };
 
 /* Memory configuration data for an SoC having IPA v4.1 */

-- 
2.56.1


