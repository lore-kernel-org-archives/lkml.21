Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284149;
	b=C4OWum7OvfUm2Nq1qP2LEn8ScWQdvkS5K+s+GoH8Yui1fDBeNDynU+4arH3iJnmakIji
	 xZB/yZND+W+HRRZ/bAbtjTeVIv9BeoPxXavhC9VJKy3xmEh4H9RinpJXCgoQ5kLSFr+3n
	 lLW3aCY4GX1QiJ/0JkNKUo0kFAZn7LOaOABrlTFbBFKvvx5ioOYXeM98Bm02mrRxwZ5Or
	 NW81v9unzAkCjV34LUaYQS91wNGBmZSyoNeF5zWNc1Nl3MFH92pt7RWZVqM/aQZHH6ko7
	 1OGwrr5tMPgb1fqzw5zlOW0syH3vxlZzCoR43QdtDwfHwdmEdoGqFXr1FfwB4uJRIhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sQzev+n+yFo3OOJByqo98itziNlZKvOOp4+V57aTNB4=;
	b=W/bS7Ydd+2EWkDpt3JgfJ/OyZFU/aIm574jYY2Um6hHkdh/plVyCwiTWx4GNy4Kc6HXR
	 wcsIGfImstDs7r7Z0DYCKcBkJvSC2TFXonvfU39nagXMCWL8eU5P4u+fhH5NhQ2fVXiAG
	 h9FEVv3RdD6RalQ8qAI1zEMPtrZc5RSKWpBoBCwGEz5dA/uCiYg12kszsA9C9okL6g8ma
	 Zh5bcUK8lVLFUKo9xspOjjn6KaLDbWnps73BNFRddCMqyXNxd1Kcshw+UJYPcNaQ1xFGX
	 YgoZTSrNKmH/lDPWQVyyODHJJpFxE/GmFi/2qL1Q86tbZgx8Ppho0jjL8o6AurYGxKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hn8w07Tg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37A8606A6B6;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hn8w07Tg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797284148;
	b=WGFTbP8eo11fQM3P/ukODNYm5WxJ5u1gUMXSmHDa4/87JcfpZJpVhhn3KiCRXvcoHBjs
	 Nn+BQLgGycUDtXTDoIwSKVxkuUlRx2LU+Nb93oS/ewNSwXPYCgjmWG0XaoOXY2D7ESM4i
	 KqHsrQhjMVJCeEh0jMcg7y4db7DEFGxRaH0dxFdQQFeiOd0Vyqo0x8xNU0Ek+6ws+auOP
	 vgeLchCPwwiNKmLKweKmRUXgaITaNjn1co84nPEZd/dXNMEYAA0C30VveoIqCz+l9s3ai
	 uyjNlp9oHu785Jt2jk4GXXuE/0Cv62gIjWed08ZjG98kkgiDm/rYQY8QO6dsg+aOPFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797284148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sQzev+n+yFo3OOJByqo98itziNlZKvOOp4+V57aTNB4=;
	b=qCw15yqTyx8QDC4NmN2CBcBAataFLQjKuk+Q9BjMe23ofGQVWkdUt1bOwmLfWBanlRx2
	 54icq9FZOcB3zWH+ZLF/Tqa+Xt/jGkmyqfO7jua9rNtdhRIrN3WUKDpLpms+UWg28aEpi
	 BdSd1cC+GghMF5+Hh+0yNu/YJNsP26r++GI30R8t279HU0EEGYVAgb35CzPuTI44pAUwH
	 exmRZlRua/Te2WKbJv22mEkQ+Pi1SJAGWNXlg+5FcMd13K32gdkFUjP3FIcqVbCooX1Qu
	 QPcXTNLyVKtRePigbqyGdjVHETzraleHcLWunUtoLmIFQJBGli5rD0gSc6EQ72aVFsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43E7E1F01568;
	Mon, 14 Dec 2026 21:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284148;
	bh=sQzev+n+yFo3OOJByqo98itziNlZKvOOp4+V57aTNB4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hn8w07TgBu2ucVrUW6VmUSuuoWkBbodm0g88Ozp9nvxdqL8vduncZl9IuHsWpindG
	 NdOAEbAAdMRGTK7Yzx+ZPf4Do/0JAh41bA9aXAe1lYiCHL9SXNu4KC783BrBx3aNNl
	 KkAlANiA8q1nVv5TRRW2R/HtPuN/i9caIBQvrwYHDKQ2wpyBa5FSKECXH0DWO4npcd
	 x2xaKkghqvMVWH/Aa3RlAc5VIp1YUkrNtIdlEww9kX9QzGIaVz4IfUkf/CLkoXqNr1
	 WYGsmU93psy1jllPwEMUbPFEADIbkrNWCn+I+WvewbwUzMlqrZzF46Oq85Uj32l8hY
	 MlEVWEMNxSKvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6AB153D4B;
	Mon, 14 Dec 2026 21:35:47 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 22:35:45 +0100
Subject: [PATCH net-next v2 2/5] net: ipa: set DDR max_reads_beats to 120
 for IPA v4.1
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
Message-Id: <20261214-qcom-ipa-sc8180x-qsb-v2-2-7d2f24402a73@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797284145; l=1305;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=EpCIJbpO/mpdyUQ1E6aRwyTnsn+siroBG/r1z7i+I6U=;
 b=iRQBE4FJL4ajuhDH5izUGg1nvcrXbVsH4EDemiizfP4I/1MkX49MxFqesAvwaJHCkpD+IVkHX
 /+m+EkwIpG/CpAQD0HxjWkCuRoZ6+KuZxqEWDin+p4r8fGkDYPlZIBx
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

IPA v4.0 and newer program GEN_QMB_0_MAX_READS_BEATS in QSB_MAX_READS
from ipa_qsb_data[IPA_QSB_MASTER_DDR].max_reads_beats. Leaving
max_reads_beats unset in ipa_data-v4.1.c leaves the DDR read beat limit
disabled (0) instead of programming the 120-beat limit used on
SC8180X / SM8150 (IPA v4.1).

Set .max_reads_beats = 120 on IPA_QSB_MASTER_DDR in ipa_data-v4.1.c.

Suggested-by: Alex Elder <elder@kernel.org>
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 drivers/net/ipa/data/ipa_data-v4.1.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ipa/data/ipa_data-v4.1.c b/drivers/net/ipa/data/ipa_data-v4.1.c
index 9e12419684d7..bc10d29a39c8 100644
--- a/drivers/net/ipa/data/ipa_data-v4.1.c
+++ b/drivers/net/ipa/data/ipa_data-v4.1.c
@@ -48,12 +48,14 @@ enum ipa_rsrc_group_id {
 /* QSB configuration data for an SoC having IPA v4.1 */
 static const struct ipa_qsb_data ipa_qsb_data[] = {
 	[IPA_QSB_MASTER_DDR] = {
-		.max_writes	= 8,
-		.max_reads	= 12,
+		.max_writes		= 8,
+		.max_reads		= 12,
+		.max_reads_beats	= 120,
 	},
 	[IPA_QSB_MASTER_PCIE] = {
-		.max_writes	= 4,
-		.max_reads	= 12,
+		.max_writes		= 4,
+		.max_reads		= 12,
+		/* no outstanding read byte (beat) limit */
 	},
 };
 

-- 
2.56.1


