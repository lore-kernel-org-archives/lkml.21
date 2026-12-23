Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798015917;
	b=lrOvmF3BR4/0BpzQ8BVfERFiJ27Ukv4ldbvPAuVEl1gdTQC3yhzJcNX6OYMf0J9fR3l4
	 YkBjhAxdNf5PYNMQuBPiw8zHhVjsnkiKFCfqaWkrhSWX8Kwwg2fYgl5yhTdJiDiO0JRok
	 /uV+Ei6jaq7tVef9G5ugDHr6ouGkn/vt0Z8ZMmQd0v6hbrWsWRIyao1RQIW9WBbd7pW+G
	 QqYXvY6VY6CdubdEFO53vUB29I8pIgE42zyGmLAZhQ5X9NXG/80WbUSFjnqZep1rLsAmk
	 n2JIhXKJvhRNnsvrgsZRJaHm6Y/Ya5z7ESMyNQYtbkAFTHq5VD1+HivBcogkkYYldTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015917;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYAo0/fyVQzw2jYUkUGMfqCbbVd6B0tkq3Zgfe4+2XM=;
	b=rYLUk7FYUWoBP6KETZAvbWw8AHmnf0yLyuIpUmsLqM9fnpr+uZIarUpCtpdk4qDnENvE
	 efFYnMebsUJDS1vCkZgCqr+BK5FL2N5y/k7x7h0gsu3s7fiqxG4HvXl6z4G58Ase4389/
	 VA7g9TGdLvvdfK/XyLLDqk4HskXXYxkcB6zbPVCJgUE2sweXEjaaNQVlRBhsz+KtEfd0t
	 zq2BmvF61jEp1FPaY194ntQt+JUt5iHtVpU+sZaohoMCOHfyYv8toFgeHUGgcpRD0wK7j
	 mNuEFTkFLdWWR8qBY8DdObE04/TTnfGYLKv8vNiNnV1r9oPEEHFrazvUEkAX+xc4+cA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bPm//jhj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A5A606A31A;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPm//jhj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798015916;
	b=BnUeGUUCT0C26c52Cds4KTxcnphdQpe2JeFCbTajckUb8tDICCL0QBPha+lTZ2w9wp3w
	 LmeccoUc4ScP0C9Qb/TsIwMa79owimkje3/FC2j3ns5TqC4Js/YDZq2ewT5AKIKzpNuwT
	 fJWGdChMiODfH+tb1eJoNSUNqEjQKLqkVkQmaHx4cD6wVjfw0G4tgIkf0wk48722+4Lkq
	 YvCO14AomHGQvmGuY99qyHQuNsJKFdICJCUCGc33PfbFCkBG8bs9XpKDELkDaGNuRWzhQ
	 ZrhZKDDIj+zO9AaAOlBIIkly42TEppM7WDBRZ91uiw9eIKwIPm2Gp4Vh+mzCo9pQbrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798015916;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VYAo0/fyVQzw2jYUkUGMfqCbbVd6B0tkq3Zgfe4+2XM=;
	b=I4XEIu2znJ4/AKSZAkfgjikDE3jPr0UccseejXe4/+MIZq/qred1HWJRl4CUMBknMEAW
	 gUXF2hIYS/n9j1/+65J9yBFWK8St6bBVgksJqoqNIBkIM3tjmN4gWo3v0rHMVyY9UwD0G
	 Dxt12Bt6FiBQsGJJrc6//Sfky24vehtfXTAQsYfyq5qjQkgBoHSeuOZ2khPbwd99vaeVj
	 c8Cuc9YxwEIZyYaxj1UK+jfGaoLWXylq/ViUoiW0pouMVKUwpI6glDM5SnRNlIUTWSo74
	 PIMvfxhkDX4fkK3M7qdf1z3YhGiXlkbN7vqAea9uNKp6nPFHr2tX36T8d2tZ0D3LMzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 392291F000DB;
	Wed, 23 Dec 2026 08:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798015916;
	bh=VYAo0/fyVQzw2jYUkUGMfqCbbVd6B0tkq3Zgfe4+2XM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bPm//jhjytECHudAFM3/tfLtyRkUFfzIOJbVYwF4ne6srZiR6rEYjCTMar3djEwbz
	 z+CmnsJSpZ/96vxm5yBXmqZe0C4hRBZe/bGOpdg4xIlpZQEew+PyXjDEkW+q6jJu/+
	 OrW32i7SBbKC0bkVnGtTHXkvhHmqG4sJK+tjR6jUvpx5ZMJZIhIZfzQIX5ARmI4c4R
	 qssUQNWOJ/cxOhC10uhvsqIzl36vJ8N4ZpoDNvMd3j+lvzjlDUEtO67dwqCy8TIPCB
	 +BfKFEY8W475jnp96rr7IzvATbi5jDx/0zNGtUT1lVk+9q1t82G9cvEEIGFxkTt3sC
	 xObKJt2sgIKIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7D9856EA1;
	Wed, 23 Dec 2026 08:51:55 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 08:51:50 +0000
Subject: [PATCH net 1/3] net: ethernet: mtk_eth_soc: check PPE L2 table
 initialization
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
Message-Id: <20261223-mtk-ppe-fixes-v1-1-a77496249fd8@gmail.com>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
In-Reply-To: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>
Cc: netdev@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798015914; l=1139;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9/AyM9Kl9y5JJvhAf0Nv4INBlloqZFb2Z6UmgADIlH4=;
 b=HMq9o7YhD5qzV7VObE02MNRS48Rt5XtmBcf8ed/wD+iBiN17KEp2lPBLrD0YPHbySnqffreeC
 hOAuocb0hTwCwLwALFa7cWyMyNY5H5nXdmAhdikgBhDkZt6BxQI3DfE
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Stop PPE setup if rhashtable_init() fails. The later allocation
error paths and normal teardown both assume a valid L2 table.
The caller already handles a NULL PPE and unwinds earlier instances.

OpenAI Codex (GPT-6) assisted with the change and testing.

Fixes: 33fc42de3327 ("net: ethernet: mtk_eth_soc: support creating mac address based offload entries")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index c60aac7fcf03..5f9021c3adea 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -889,7 +889,8 @@ struct mtk_ppe *mtk_ppe_init(struct mtk_eth *eth, void __iomem *base, int index)
 	if (!ppe)
 		return NULL;
 
-	rhashtable_init(&ppe->l2_flows, &mtk_flow_l2_ht_params);
+	if (rhashtable_init(&ppe->l2_flows, &mtk_flow_l2_ht_params))
+		return NULL;
 
 	/* need to allocate a separate device, since it PPE DMA access is
 	 * not coherent.

-- 
2.53.0


