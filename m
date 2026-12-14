Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211268;
	b=MUL8w1RS28HHkPhJswf+nCbjomanSbN6M1TFEy3EWQYDWpEjLv6ipWknWlI8U7neacZu
	 ReOQWFnemO5VAkrn3Wjo3j8z0OwtZ+G3lP1fjdTo9+JMqa71GPfsiOUleKsYZrK3pvocG
	 y4CVwFxtG7kz3CsMLwFLojb8wvjNWs2mPb7lM8UkrUWfYPyi5rqrsQYhHinJynU7ZV7lo
	 J1rvKh/uygPrVUZhIc6GwYLZdfqRu9utxk9oJzu2o0e0Dh116S2pmPyNmEPoqY8J7ZMcp
	 8LK2alj+1piLRIkyd/Bi2aMDAKexh3PubwUR0qWJIcPgVJ9Hy2pH81aUt0lWKCJzOiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qmL0NUoel2GB5AYlqq2wf9D3k3UOClzze0P0Dgxp4Ho=;
	b=DRxvTno6oh5YZ7kghe1ntY8VVcx2hA/rdGxIsh0sZJUj75G8ZxnNQUN0mA1WwLCwoRFL
	 PxTNYGE46zEmaQgpQgJEMtN4VytpfefVUYS2tOrlJj3Th7bdBYW1QiGZFVe/TB/FcNcab
	 Ci8nhpz/o4+Opl0qk0e9s5GoyhR48bvc+a25ePf84i9DFU6RBv5hb0roFnl2ipGYJ8H5s
	 YXebjmhI5j3HuoT4bckxCgmWvsUxRLWeQhxJhdjAKh53zAXECrREBcu/gh2MTHjtM4ZaX
	 XDEq7NXd3yjH1vICUM8XIVR1afjjO92zAZRFjVL4LLjonGefWhSZWTZUlHeVsWORTbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BoU1f/In";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81384606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoU1f/In
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797211268;
	b=LCH833dPwfF8HUerd/NYQDcnkYOemqGMJtX9cOT1zNjexPh28IvRzp0sd70PRHxIZXgJ
	 H67motPXgpoDkYtr1TmkMVKviWEP/L1Z2vXk9rj72x4zott2X1D+s1rzJ3a5ZJWnLp057
	 vB9MtqAMhOlpuPZx0vZVGi3c+Qoc9H065SKPn1pMxgHKpADYT6Q77iHhwOdN5QiXZ3b0/
	 ISZyPT2eTDaeIpvs0s8ytgd+wZAqwfhBVyRfgoP7qsq8UOb89VoFoHmJeLeqKkLBXDVgt
	 hLvlGr81jAB3aXHU1XUokVzZ1BTjnmg2MpzdDkBIU1RnIoBv50jt94w6qTnkmorOy3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qmL0NUoel2GB5AYlqq2wf9D3k3UOClzze0P0Dgxp4Ho=;
	b=anyanPy2bd0aEHe6ke+YWlgEBuLj58X8n7sLMf9xi0Uotc1LhhNMtdt5CJxXtVXCLOpN
	 7upr+QkDSemL55g3eil707ie1KKdny2aNc77UptD/87afUtn+jHu5dxV0Ab5Pf59W6qdT
	 iUaQFPhnHnxq/ENWHoso9jqj4B4V+tvOn5rLhwWUir2yAwwA/uMFKwYxXd6qUNpuyJK1s
	 47IOdsiJf9XkZmYtgsXfpGZ2kwDdpgIfefwf6fUV9ycYtxMyyIhFDT+ORhy6+UNbSPEM3
	 MqI9Saz6d2afhIJz2S03JpngT/Zgi24V3ideSD459s+Ce7IZ3BJFfkv5sclUTOyrRbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B5A81F01569;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211268;
	bh=qmL0NUoel2GB5AYlqq2wf9D3k3UOClzze0P0Dgxp4Ho=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BoU1f/InzhPJEx5INjKHTSaOYRDM+p7DzWm4NQAGJpnnuuzEwLk4hx1Z3drg5bBjU
	 HooPv9jxqfmjUyYQM7Cu7kQiQj8w1dr9OviSVke1fRCNyNhyh0uipfh0qCyEYPfzQ7
	 l1HPab33sdaB3lHHLueA63nmpS7n8sZ/HqpdgOYOQIfjwug7A2V9vcuuBKMcDvFhWV
	 R3dkGKoXOmVJC/RC/1HKO1oPNX+nD6tCDBGHiEgLNMCuImjseij+hl+JEi8D3+E0hg
	 AOzpCMNNwMAQ43SOaWYzRqG8IIBz6L386GsTHEl445mimDbNKGx8ZpAwr7YKI1XsST
	 PVpnFiKUn/AQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 151E45382C;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 09:21:03 +0800
Subject: [PATCH v8 2/6] clk: don't enable parents when reparenting an
 orphan clock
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
Message-Id: <20261214-rcg-v7-v8-2-a404ce074255@163.com>
References: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
In-Reply-To: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797211264; l=5055;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=4tYfmanJJlaM6j8UDuXjtNKFsH87/Vse0k6RlU1Sx3Q=;
 b=NF5+R3+26ZlUKV65Ak/pqAriUjCDEVfhHn3EGuaJ7YyTEmmVPfvy5nT0udgqEJg1Naq01/LzK
 pCzqK1ExRGzBj3Fcdn9HQHCvDRq7md85UTjY7QZR2Rk3KeBTM79xFDR
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

clk_core_reparent_orphans_nolock() uses __clk_set_parent_before() and
__clk_set_parent_after() to migrate the prepare and enable counts of an
orphan clock to its newly found parent.  No clock op runs there, the
hardware mux is not touched, yet the helpers enable and disable the old
and the new parent when CLK_OPS_PARENT_ENABLE is set.

That is unnecessary and can fail: the parent may be a PHY PLL that has
not been initialised yet, so clk_core_prepare_enable() returns an error
and the matching disable then warns about an unbalanced refcount.

Only enable the parents when the mux is really changed and leave the
orphan path to the prepare and enable count migration.  The same applies
when clk_core_set_parent_nolock() orphans a clock by passing a NULL
parent during clk_unregister(): no clock op runs, and the old parent may
be the clock that is being torn down.

Tested on the Xiaomi Pad 6S Pro (sm8550): the DSI PHY PLL is no longer
prepared during the orphan reparent.

Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 65b554882..f348e52bd 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2186,7 +2186,8 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 }
 
 static struct clk_core *__clk_set_parent_before(struct clk_core *core,
-					   struct clk_core *parent)
+					   struct clk_core *parent,
+					   bool enable_parents)
 {
 	unsigned long flags;
 	struct clk_core *old_parent = core->parent;
@@ -2211,8 +2212,12 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 	 * See also: Comment for clk_set_parent() below.
 	 */
 
-	/* enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set */
-	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+	/*
+	 * Enable old_parent & parent if CLK_OPS_PARENT_ENABLE is set, unless
+	 * only the software topology is updated: no clock op runs in that
+	 * case, and the parents may not be initialised yet.
+	 */
+	if ((core->flags & CLK_OPS_PARENT_ENABLE) && enable_parents) {
 		clk_core_prepare_enable(old_parent);
 		clk_core_prepare_enable(parent);
 	}
@@ -2233,7 +2238,8 @@ static struct clk_core *__clk_set_parent_before(struct clk_core *core,
 
 static void __clk_set_parent_after(struct clk_core *core,
 				   struct clk_core *parent,
-				   struct clk_core *old_parent)
+				   struct clk_core *old_parent,
+				   bool enable_parents)
 {
 	/*
 	 * Finish the migration of prepare state and undo the changes done
@@ -2245,7 +2251,7 @@ static void __clk_set_parent_after(struct clk_core *core,
 	}
 
 	/* re-balance ref counting if CLK_OPS_PARENT_ENABLE is set */
-	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+	if ((core->flags & CLK_OPS_PARENT_ENABLE) && enable_parents) {
 		clk_core_disable_unprepare(parent);
 		clk_core_disable_unprepare(old_parent);
 	}
@@ -2258,7 +2264,7 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	int ret = 0;
 	struct clk_core *old_parent;
 
-	old_parent = __clk_set_parent_before(core, parent);
+	old_parent = __clk_set_parent_before(core, parent, parent != NULL);
 
 	trace_clk_set_parent(core, parent);
 
@@ -2273,12 +2279,12 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 		clk_reparent(core, old_parent);
 		clk_enable_unlock(flags);
 
-		__clk_set_parent_after(core, old_parent, parent);
+		__clk_set_parent_after(core, old_parent, parent, parent != NULL);
 
 		return ret;
 	}
 
-	__clk_set_parent_after(core, parent, old_parent);
+	__clk_set_parent_after(core, parent, old_parent, parent != NULL);
 
 	return 0;
 }
@@ -2505,7 +2511,8 @@ static void clk_change_rate(struct clk_core *core)
 	}
 
 	if (core->new_parent && core->new_parent != core->parent) {
-		old_parent = __clk_set_parent_before(core, core->new_parent);
+		old_parent = __clk_set_parent_before(core, core->new_parent,
+						     true);
 		trace_clk_set_parent(core, core->new_parent);
 
 		if (core->ops->set_rate_and_parent) {
@@ -2518,7 +2525,8 @@ static void clk_change_rate(struct clk_core *core)
 		}
 
 		trace_clk_set_parent_complete(core, core->new_parent);
-		__clk_set_parent_after(core, core->new_parent, old_parent);
+		__clk_set_parent_after(core, core->new_parent, old_parent,
+				       true);
 	}
 
 	if (core->flags & CLK_OPS_PARENT_ENABLE)
@@ -3980,8 +3988,8 @@ static void clk_core_reparent_orphans_nolock(void)
 		 */
 		if (parent) {
 			/* update the clk tree topology */
-			__clk_set_parent_before(orphan, parent);
-			__clk_set_parent_after(orphan, parent, NULL);
+			__clk_set_parent_before(orphan, parent, false);
+			__clk_set_parent_after(orphan, parent, NULL, false);
 			__clk_recalc_accuracies(orphan);
 			__clk_recalc_rates(orphan, true, 0);
 

-- 
2.56.1


