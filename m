Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284149;
	b=AU7GcOhmlyyPRWWFy4Kb187gceE2dra2dSXmS3M3WK/x6/3pi+geN6K4cwP0dlW6DFdi
	 M/XdCAzrC1Ru3RTxEve+G5ZG7agNbFmFVM52Y+1PsbLcgT6P6cPD1rZTpcaVij4SU80j5
	 XfjMVQB8Ff2zmqXv9ur6JkBmwxeVZM1vf2uU7+m57kHIpV5B2A/0gN3qjwRLj4hC2ZuU4
	 1IE4+g0XdetwsqlZG/x48O/FvXDlBrjDlffd99JZbO2HAPcEPXtdIevNtGJ02g3q894S3
	 0gv6QW4bxM7q5d3U+qmcco7OJQqPhOuC883fL+TkbTmwMuQkG5jv4UFRv38qrw0bYoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9BHMZzkqD7eF/TFHlLrKhVD34N4mYpJX6XZZzGnxUo0=;
	b=UFIX9kK9gAO0tgkTkXT2O4vlWiVtZgk319aVSjyIEPVwt72MiRBTWKgVqWUBCHu+VojO
	 oXDL5E9N4t/tFybsoysvxOrzBfyvmxqdaky6lRE7fGZvnArNicR18iaM1aUk2z5lhGE8V
	 PWtPDzb2LGFsD4fF4PjFHzN5Ey+cexoUk8JfZgf1RVqd/fM1No0ObfW37eM0TZJ8cX3Bd
	 ElW45Wz1abz9N3X0NMS0q953UH9XJAK8weNJ1gXDgFZp0Ctiw0Kn/zSkLb+S934PS0XHr
	 nUEUPaEsaxRF//P47mEsR0q4gCs5JUgH89dYcUwJcNjdKBNmXFa0I94LQgHWA0K5uGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUh76GGp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDBE606A6AF;
	Mon, 14 Dec 2026 21:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUh76GGp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797284149;
	b=yBYYTiW74ItyH/GunuwyO1WWIoQSJWHsyZ45lwhYt9U2g/tg61BO2T2rz2DFSj1UuMDK
	 MDr5u/CP0Tp9q7XepWkfAa7lZeIfngFBJorXFn5lgc3wRMZUXLR0uzOGVGeqym6THNPWe
	 Yokyk/xbu0nS3ynxuKWZAHms7el/aI0P3wB4u2nXQANczTQd8nl2NjBMXpfbZ+ONh6ZFz
	 TzVWX5w/kh5MJkDCSK6MmTo9FOHJKWvLZq9eSGwOWSvrFvUb2L0eK2VWIxHNQBaktAuxs
	 b0o3ujZY+aC7T4srBU4y9jQw499rg8vUgEK6kG94358qjRso4/0sniHwE72RRgeBokQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9BHMZzkqD7eF/TFHlLrKhVD34N4mYpJX6XZZzGnxUo0=;
	b=OZ2w9DUi3ggnYXduNpsVpje680u1mF6okNvgJ737oPobq+kzZpkc9jii6qpXbvcjYTIy
	 VS6QnKFCcSQU1huz2kZtwQlvTaWuSH1HZaRltlwDLFmHrQu0kYCHBkndH0Veort+pDt3U
	 G22A3ZGvMaHEL14z0UbOohQN+1Vcv6r1x8my0bbVyva0rCQKc7t02AkFhpvSfNhAk1ivu
	 FHOcfpt6Ze+Z7p8F0JMJXseqSys3wF7CoF8c8cYpMdYfqMcmG/WU4l+JtpZXfHvxBLTFk
	 JlE5n6+gY/qfpfllh6iee4uD1PwoPhJghR3rdzfcS9SiCmXG7VjwZ/FWAQB5iX1Dv9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7589B1F01569;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284149;
	bh=9BHMZzkqD7eF/TFHlLrKhVD34N4mYpJX6XZZzGnxUo0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lUh76GGpZMcHiDzP3hEiBY9u+6HKlVgvR102v47xhcS2z1pkEnBsMjTgvMAa9QCNk
	 6nErBxILAwYa3O1LBOkUTebZeE/fXF8I0AIy9MHCdsKgYNI7XLiMGjwPjh8vgC25Xg
	 3ui5R7xrA1FT+l3pgRYJ9oMNA/0/sKfSkkR3a+60u3J2P0fbBSsi9SGtEs3uo8XNL5
	 TW4tv+MCiuIWsdkUD1bpzK5S+qG/ssE/upahxqc1g1zBNjLz7unrX3aoxFkFxmJMbT
	 3ubpHX6qMHPs7/yzz9mBKLhg5pTHH/pI47/tiO9SJli4utZO1cuPwT36a9hKUH3z4/
	 Y1H3f0XTDKpDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 046DD53D4F;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 22:35:46 +0100
Subject: [PATCH net-next v2 3/5] net: ipa: drop unused group 2 HPS_DMARS
 limit for IPA v4.1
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
Message-Id: <20261214-qcom-ipa-sc8180x-qsb-v2-3-7d2f24402a73@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797284145; l=1248;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=bCtdYFEaEDX0S+4grO5rZsHerVoWuIVtoOTxex4wuBs=;
 b=kjuHJvz11yaVgIEvgMFJV+x/Snhx1nw0XGjFsLyHQBrvcRjUYfDNRTSNlU1OpOVHsM6fjCTxn
 qh+Rc4p9pVMD8Gr6SYRzq6sSM41Yph3ASbtAUetcfpgD7Y/SubbslSr
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

On IPA v4.1, source resource group 2 (IPA_RSRC_GROUP_SRC_UNUSED_2) is
unused and allocates 0 packet contexts, descriptor lists, descriptor
buffers, and ACK entries, so no endpoint can operate in that group.

Omit the stray { 0, 63 } IPA_RSRC_GROUP_SRC_UNUSED_2 entry carried over
from downstream in IPA_RESOURCE_TYPE_SRC_HPS_DMARS. This programs
X_MAX_LIM to 0 rather than 63 in SRC_RSRC_GRP_23_RSRC_TYPE for
HPS_DMARS (0x3f000000 instead of 0x3f003f00), matching the other source
resource types for group 2.

Suggested-by: Alex Elder <elder@kernel.org>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/net/ipa/data/ipa_data-v4.1.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ipa/data/ipa_data-v4.1.c b/drivers/net/ipa/data/ipa_data-v4.1.c
index bc10d29a39c8..1ecafa42cc55 100644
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

-- 
2.56.1


