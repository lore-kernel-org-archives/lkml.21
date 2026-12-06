Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585506;
	b=1Wt+EvlJIpT8jAB54wNlPWYl1WC1KVARAKBGgp8JYvNRuD14kpegCuPJ9Etsgy6/7yLJ
	 ANuJGD2QTNwEJJOVla1KjCEPm7HWXLfLb0XzPevK/PYNmMb2+7NiHFJuY0jAgwtiobZlm
	 TZJPInXPJrb4GIoX1klAA26Pc1wFxRBYI7Qz4Dg4+iXo/xqyqU/pi9qKMSpp0wOt76Y2x
	 dwkF+q10FlTt9pjCI2GPCun8dJO5aal9vcRDorFLV9ht+ej3UT31KPaT1gQDOxAHwbHGy
	 fJYPKQ8O/aqCLEp8PdUX/ceAcv92eMxhuMrGdqXSlzNTxjmVhHMCxLg3eB3+kEDNEvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585506;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4oBOfRAuLJeqTuVESAFYtjtA6sTxnUoLc7MBjiHqT50=;
	b=UDwaC9VtcY52Yq6VYBSLXOHtDGWHk75+VRsuLz24KBIoW9crryV6djk1n+TgNr0lpCcb
	 kUA8hvGMYu/Ol1uqxV4LDHkcTiJopZMxx4vXwHPJCqsRkBSiJ3s/WQfnHCdQtKum0i5WM
	 Y59N6/a1YmzBWac+OrpfyMJS+dMJK3PSuW1dtBa4unrLxRKu2EM+0PhO9/hjR1FRUF2+E
	 v7z3lHQhvIa4tBoztnxOPEbKPTYqCEiDaSqLsXQGnsmI2UnkjPK7pRWCeUglylnwqD7Fs
	 G5GR384zbuU4jjz/5sBZB5djWDwjmPQF6MPKqhVu+hrx3ZvPNYx70nFBledsCx1+Q5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZ5EJ5Li;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3327C606A33B;
	Sun,  6 Dec 2026 19:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZ5EJ5Li
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585505;
	b=DfVfsTMuxjpW+HyHLsN8c08aOl0g7APGtB7L9BfE7USXqZx99N7fIRyWZGABJyrIZrj/
	 5J7Bb0phuioJdelYWV9+PgJlXdj96BLJ4k7XTMd1mT2PCsVY1EH0FVPQayPu67sx7PXJG
	 p56XCt+h1/CUYCjiqOvGLP8RLuj2Gg/jsRhAd/Dkk18faUuEklXl091J9MEd9zs4+S1uM
	 Bg+1zLTbY2Wj7aLz4+dRxmFD4xgrgjo4W+hVeJamy38d1A7YpKsXmgTXK3v91ORWdWcNZ
	 eXm1RaTVUlMEPHug1eNIkEbMfJUa42wV08HuF4wEQdd3vNYn6+SKrst9NodKmIRV/eA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585505;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4oBOfRAuLJeqTuVESAFYtjtA6sTxnUoLc7MBjiHqT50=;
	b=tdKibeyrs0A4ht/8eCygH2+CRxoBbAJXV1iRs0CLzBQT/XOpzPKl8Vo9Tj9tIcO6ws2Z
	 UsrcMEX60jmZFGU2fvawrNumFQw0f7mON59Nw/UM5kDWQbVaYRpRT7Y5ySSI6srvwKUrS
	 SF8DzhGtLpxlzC3DPNLkPWPWx2aa7nhi54ck+5LJCHDFf8JVC3cMb4AxVx7J/xYawO/Na
	 8BXPQtGKHaUSLjasexu2raJA+usx6mVObL6WXuAiOilirYhXe4O5C4Pxake3zFpMxMJf2
	 pFeQrb+1/p9VYwSqygLJ4oAEWfLJuDj4H8pkDHp1mT2omMXLlxHJedBuHu41w0jgsfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 016331F0093B;
	Sun,  6 Dec 2026 19:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585505;
	bh=4oBOfRAuLJeqTuVESAFYtjtA6sTxnUoLc7MBjiHqT50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PZ5EJ5LiDZFaffVzGDoV+F8cQHctCEqMkomK6e8GLKuLgver2TZIgyiB2RxTlS2Bf
	 qN8O35cSEv1us5ylzJ+pb19g3MavVNphH5aRRL6ZRr7MR0sBvNLp2Gg9XwtDVYMTz4
	 kdJVX1AglTzMHJ48OBKtctjYvibh4kZ2qwh1X8kBOYePBeMq+JsxjyHLcWs9MgLzhS
	 6vhyLtALbItWzTgo7ca9eyU87T8oDA3zBma9enMsdtjYnKi1RwdDrFdQNeukS+yJMz
	 5N3cSJmCwQznGtqkVVnJuf7GkC17737nPIhdc3uq7/f5R7MKszcfyDK4h1xFRJoWU3
	 17RO6YRFkfX4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89E3C508D3;
	Sun,  6 Dec 2026 19:31:44 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:43 +0100
Subject: [PATCH net-next 2/3] net: ipa: clean up IPA v4.1 configuration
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
Message-Id: <20261206-qcom-ipa-sc8180x-qsb-v1-2-07c845ffa369@gmail.com>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-0-07c845ffa369@gmail.com>
In-Reply-To: <20261206-qcom-ipa-sc8180x-qsb-v1-0-07c845ffa369@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Alex Elder <elder@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585503; l=6156;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=fvws6iy96uAFFnXAisaHp2dRH0BoUfoUYewjhIBen1A=;
 b=BkI4eRl7gU/kySHYE1cjKHTaFV42yEvGdnb8F+T/I0Rv8ej1kGG8AtQqO5ZUyzwy5CR1Wh32B
 pNBRanLSdYPAHOqXKQelaBGr+/DsbqKaQteMymwaqCxcIvjn39mvngP
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Format ipa_mem_local_data[] in ipa_data-v4.1.c using the multi-line
struct initializer layout used by all other IPA version data files, drop
the AP_HEADER comment for an unpopulated memory region, and omit the
unused IPA_RSRC_GROUP_SRC_UNUSED_2 entry from
IPA_RESOURCE_TYPE_SRC_HPS_DMARS.

Suggested-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/net/ipa/data/ipa_data-v4.1.c | 165 +++++++++++++++++++++++++++++------
 1 file changed, 138 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ipa/data/ipa_data-v4.1.c b/drivers/net/ipa/data/ipa_data-v4.1.c
index bc10d29a39c8..f55d855b3c39 100644
--- a/drivers/net/ipa/data/ipa_data-v4.1.c
+++ b/drivers/net/ipa/data/ipa_data-v4.1.c
@@ -214,9 +214,6 @@ static const struct ipa_resource ipa_resource_src[] = {
 		.limits[IPA_RSRC_GROUP_SRC_UL_DL] = {
 			.min = 0,	.max = 63,
 		},
-		.limits[IPA_RSRC_GROUP_SRC_UNUSED_2] = {
-			.min = 0,	.max = 63,
-		},
 		.limits[IPA_RSRC_GROUP_SRC_UC_RX_Q] = {
 			.min = 0,	.max = 63,
 		},
@@ -278,30 +275,144 @@ static const struct ipa_resource_data ipa_resource_data = {
 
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


