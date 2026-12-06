Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585505;
	b=Sfi2tGRPxx8YOAhEiUQIQAu+IYdWDcr62QrH9KXzfS6tAjFaEwhj7sZZQhp3W6vt+u+B
	 z/HzIODRtHKQFykDBnjHaHg0AAmnUuwHCNoVPPoc4ik5d4d9cTzItvTi2kARMxLlAHTEM
	 Uzg2Dq5yn1W4pqRIb+7f+oMYY7yJJu2YULeQMPiS8xbjmwzVn5JtV7QDmlyLlKj/VaX+W
	 9v0ZDWx5ZAEPp5EqvgMoqYStZRAjmUrKATGJAUk2FmvZxzyEnvZwZdUMlKfEZAmNeCL4c
	 0cuX1o6qQutTtxFO8s0XukqvKmQQxXpnVG03isRu4EfmjfhgdclEvGj+noaXpH1JfGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585505;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MJgcxnR53ztjA5KQA5GS07Vd6W2dPBXKPw2v6+gsyq0=;
	b=vaiOrZlL5sIjQNPk5dJU5X//dX3unOR8QGE2IXjHeexYV83P7458h0xlj+LcQsLFVkMh
	 RKKmR64rBconf+NJC6AogIE+FndzH4QsNjQCoy/2TaWZZYAre2WZK7WDOe6yK0XS+KGHY
	 f7PK3tt8Ie1dC81jTxdKVx0XYMZe2RMLBiLNGq8lrTlbH7nh+RJLp/kyqvBO+iyXV6imq
	 NVlrl+Q0QsFL7ZTT0/jbL1jSMjn0LFABKcr0sqYhdRuKPUO10yT5ClQ7HnUPHu8kGwJCQ
	 8DL39YJIoeiEXFpVarG7qt0fIizC5yC7hFyQBVFeGE3ESxLnitJDPcjuaje04j1y+ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpLZcQ+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E32606A31F;
	Sun,  6 Dec 2026 19:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpLZcQ+R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585505;
	b=Eq2/F9cMYTJEYil5eccOqnMTibOA7AuOyBR6fO8Z6a4v2V1cx030vw8QEgTAO5GiLJp2
	 aAfuYjX8VPTacS0USLOAWKkCTDqrQKzM6Bbo8rRlExQMpzOmcaclNWI01lFk1Jnf+WTLM
	 n88t6QvkyAc1SppkIyOQU4z0ZUcV5gZBc/D10JawKg2ND2VoQ5rbSwGgwOetK7Ji8DSkJ
	 Z6RHbTZQYlksQsBXm1es/+GrBBt+EKbCTo0VAWfiafQG73Ouajf2QU6SVuD1iup3ZhHr+
	 OmyS8j+aJb95KGKaATby9PAV+8F+qHcKM3K4a8376hCdzaarKnHs1xgWcOaOau34tsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585505;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MJgcxnR53ztjA5KQA5GS07Vd6W2dPBXKPw2v6+gsyq0=;
	b=djS22tJ+9ZGc5/RFKeUd+H+WvPrT3+jCzvuxJlP1xPpP5oDhj8EvWLy2H51/ZFgiLFgH
	 PIYpbzwFRWLuZs8ugReQJIR6HhuwYnQNkDDpnNIhWUSp2CGGfkjKDZkwVuA4Far+/HI97
	 RUUDeFLxxPo3dAoet3ENMsLguZY/oKnE7hgBVKeSu7v0eY64au5VJY879PSHndeTLfVvB
	 7wAmdneYIZ/5yCb1cXrc1r+/z6aCibzVRfZhX2J9RoRNV7GbRmcM5C7XE8GFJzEwCVHqq
	 JG4NSIiZDKbj3pc1Z93epNOphxbkbBkeK6FaPzW29Tqdn/ZBjzk31aLjw49SpGgREFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C921E1F00A07;
	Sun,  6 Dec 2026 19:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585505;
	bh=MJgcxnR53ztjA5KQA5GS07Vd6W2dPBXKPw2v6+gsyq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DpLZcQ+R1r+MyCMYkA8qWbcvowLP57ncxJiHroA2VQy5nHxR7UM/nri7mS/w2CPbC
	 elpWvc+3pkhF4PjFXWwSQtiZigRaINdgSOslLTybobsMoqFU/laePiL2ulXqSDv2in
	 Y3+7R0c4qo9jxyi7mqUkKZJXaK+Egnvs+MDRa6tuQ0J0FYV0Hb5p882j+ZlLJADfZ+
	 0YhkJ8g858fEFOGEplPvHD3ElyTlfVLajXBC9KolhpM341ltJ6NPIJP6aHhlvGGDOs
	 7rggt54Ornm4dSdccMg/ltwvrjTfgnL8Q2QY70Eft8K0DaS1fKEMSEVGIO/KIdYQ/i
	 5Z6gT07AmCJ3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D973508D7;
	Sun,  6 Dec 2026 19:31:44 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:42 +0100
Subject: [PATCH net-next 1/3] net: ipa: set DDR max_reads_beats to 120 for
 IPA v4.1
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
Message-Id: <20261206-qcom-ipa-sc8180x-qsb-v1-1-07c845ffa369@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585503; l=1345;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=/bCYnNSW/8uOGbWZAqkbLDYmCXPAoE+jTjAq6pqkB+k=;
 b=E4ZwaedAiWH5WT5+uUuljdBkHAStvV/8G1WO071C5+SidrMqyvTrq4AgjHSd5MHjqy73Fb9JJ
 EtaStAfx7W3CCQ20GtEuzePRuizzvjILKAaoQm57TCJzFLAQAmBeF4j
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
max_reads_beats unset in ipa_data-v4.1.c writes 0 instead of the
120-beat DDR read limit used on SC8180X / SM8150 (IPA v4.1).

Set .max_reads_beats = 120 on IPA_QSB_MASTER_DDR in ipa_data-v4.1.c.

Fixes: 294cb48bac47 ("net: ipa: add SC8180X (IPA v4.1) configuration data")
Suggested-by: Alex Elder <elder@riscstar.com>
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


