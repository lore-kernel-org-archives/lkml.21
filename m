Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209397;
	b=OkDRoNa1G0Qaz2pl+n8vuoy3s+PmCDFxc+5789l0Fya8uPnH1uEqYHzgKtaD4dfpnZdx
	 PTCRMVqkBG64JX39QqNHe6HthsG5BNxzYR5F75lk52NgWIHlpb+zl8T/KJJjQUI3TJFQs
	 H4A4fRFfKKy8LIhsA4zocuoMDuRze6m9m2MYUf5fpLSCo8sLpBRbRtVtowsTUpH38h70G
	 l2o7ZufyVsS/MszGkyiY/s28/cgVulPCLjIb9cpcskqvZTsmTK7AEJ5UmAXwvKhQgZuQI
	 pdHWnmilRzRTCq+wf7e93TYN58jEKSdH2uPDYJSxlATJgLwABvFd3BktB1YSRBgrHyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209397;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lv5oP4/cNJWl4n3jK2ZcxwSWUdFvpLFOg6V9Xj7NQSs=;
	b=jN+xen/uQhvCGN8pByliY/82DhQzu/uSj4hJMj+5cAI4B08Oo8+rAfrY3CpkaTcAbtXi
	 JXy5AfLowK7XQSneNl8jwAVApGPLqhNHyKbgajBVV28oJ1G7eAZPkPjWfgLHBrWJTR2hm
	 7i4x74bC4174BRJELCYl3RM5Z2v14YJ3ky2sG8B5APqZVmc5Aez3bujBEixi1OiIdIBnw
	 lXHcj+d3yXCkyQp0HBTYcs3dbUkdscRvHfuLt329OhYbDhoYvx3kNhItMT7KhO4H0jZtU
	 uz8r/N/EvrMPhk5UQQBKD3g1/obaqfpdtl5fVgEbC4rrYeTdxc7lKDqOU8mK/5LIxfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyxDjAZi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD00606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyxDjAZi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209396;
	b=j75d7W2O7du708g9MbnbyC4oaA+/Rw3rddKJV1pzEmlh3szRwX0k1/IxClxwvAv4dbDi
	 AaFbv5UggyNhQeCENq6Fb7Koa6vpCjFIGghmpeTdlNBvOmx5G1VlivV6+T1Jbqj7gXzbH
	 CVWVfDmc66lg9Yi7fFTKBUkqWofjTPamY0lD9EDzOwI/QcsWuCgvham0XGvc9KWfiuO0s
	 ETM3fVhwj9yG4uBjLgGv/o+ZA/f27m7YuQDZhahrZeZ5qXAFtYDjJInLtRUh5RTsgmC23
	 f8+PVTveFwtMhQuG3wz0d+FQzoSaH2uVwI1HBw90axOxmGkY8thCboPIeGtxTEJBtZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lv5oP4/cNJWl4n3jK2ZcxwSWUdFvpLFOg6V9Xj7NQSs=;
	b=K/Rf4lLqQ1OXgTI7tlwBGvLKCC3ssVWcQiYwq7GcUGcNyyNJ9QnQvwIWAlg0OpO3PV+R
	 +3IukRGxRwpcM9KeMtrLOK9GJ7gv5loSxMTH0S+r3aBHvFjBZOWInBJAqvd8u6U44wprH
	 rknPw4lgcdGAZdFUwE0P08pZbn+ZvkbsOgaRD5lVn+VBX38nDOGl6TsPlzST+c7PhYyq6
	 Nkw9hpNdzj8znwdWrnoD30iqSEknxuE6J4f3Vb9tEc2NVu0o5yeFAk+OG7d+oe/8W0jH4
	 XzO2pUUsuF4nlSLY+2NPY9bLaSp3xWcNOXY0yaiL7RIfhyA6FXpG2JI0ie0IEDxJg3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 192F01F01564;
	Mon, 14 Dec 2026 00:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209396;
	bh=Lv5oP4/cNJWl4n3jK2ZcxwSWUdFvpLFOg6V9Xj7NQSs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LyxDjAZirr41JnAd0tbJzeiY4sHxoorvO2yESQOm+V/SNRRcRjLZJ0H3mfQ284Zw4
	 OMDzf5KGnNuMVglsy/Zge3sxERZD3PdfXFCwQm4LIgtC0DZKBiTY4v3OJ0nghfKlr7
	 NepzTijd/oOZ8KrRa9r7bkVJ6Mql/Yq9ctBvjbGDG64VAj7rzxthRSQSWATw7ymg8c
	 ZNey+mx7BtNvr4+vi7EHA6T7eCDKjyxaiSyZIC2EnIchzY5sMH+PBvADHEenhi30Lk
	 319w0BdBlhUpk7Aeivf2aP5Kf+1/zEZ1vrLm0koVNzFUk0xxMKtZhA+UzISnGHXE0q
	 AzMapIPJ48uYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E019537F7;
	Mon, 14 Dec 2026 00:49:55 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 08:49:53 +0800
Subject: [PATCH v7 2/6] clk: don't enable parents when reparenting an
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
Message-Id: <20261214-rcg-v7-v7-2-b9e0a38adbf9@163.com>
References: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
In-Reply-To: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209393; l=4825;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=hiFu/+obqcjXV26C7mEiIEAOo9o5frXf3dJyPAyPlK8=;
 b=21fcRpZZCQdbpi+Fw7X8xyoWhVSpWdN05nhC+mwi3Ee4NxzPsImUJPGuEnnz6nZmdjc6fhBha
 4hC5Y6w8LLsCsaFMlFGcrIduR+qmRB/VrmRp/KLTb2KC/7X9mFJBbnG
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
orphan path to the prepare and enable count migration.

Tested on the Xiaomi Pad 6S Pro (sm8550): the DSI PHY PLL is no longer
prepared during the orphan reparent.

Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 65b554882..d7a808c4e 100644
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
+	old_parent = __clk_set_parent_before(core, parent, true);
 
 	trace_clk_set_parent(core, parent);
 
@@ -2273,12 +2279,12 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 		clk_reparent(core, old_parent);
 		clk_enable_unlock(flags);
 
-		__clk_set_parent_after(core, old_parent, parent);
+		__clk_set_parent_after(core, old_parent, parent, true);
 
 		return ret;
 	}
 
-	__clk_set_parent_after(core, parent, old_parent);
+	__clk_set_parent_after(core, parent, old_parent, true);
 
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


