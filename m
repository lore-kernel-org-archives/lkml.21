Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216452;
	b=JoM1nyUBY8d6Ho4TKue+hgp01uJmjtuQ9vSS4VfQQd2a4BFB9i+JmZ3BVOV5nSIvdc7R
	 uFXZK//VU4qWAwtZsF+tHcwLskVHggCnVU/RtJc3SL03dIysv/q9aFQivJUGzwzsscWRr
	 F5ET9AQTsVY6jqdBV5xx9sFYVL3zfh2c1sYpfay9zqPoGXwsoi8WivGPkP8LOTlhR7Y3f
	 9+sO3iWVgLh+mXDLYL/AxgpxkCr09bwR/OjmT3Fmrvz5EBkpAbK0TbFubueu49pn7Sol3
	 ZFGiwMn+CAbiq25AKOIwQTENKjVSiL2jShct3bEILJ3CTqY4XFpHzHAta6rlXCmZigQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216452;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=mGylHw1J3JHeD1aUCQ2Kc19Jg7YtBQVL/ADWIX1gKCPweB05Hw1mRxVpt6OiTlgH6Pzb
	 Ot2uY68fYwEvWBI5qMrNYETaiO3lIkd1u0kXDSBQ5PyYocNPQtzQZ/38TInAsooPB2EB1
	 VcOuMbeHgUxH5K/m6oBI7sM5Wu90NBFFsXTvN/rZo8PJJPj+b8/9wc59SD1sLqTcIMRNo
	 UmWTcgSlNVSX5JoomoPlCrFYBjGiO3V3V+WeAjafjjbknYw6GaWI2sElJDj0nkWtvSqIN
	 2U2AqJR2l0pYgvYp7BtNWZ1KZeoVtiXrdsOdhHtrtLPhPaPKUboU91trjMNJoSuQHLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlHsuI3S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E02D606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlHsuI3S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216451;
	b=U+xv2tesvvcNHzy6Qf7p7wCTkImotfjjteyrX857AwqTpZIedsK96bTMR5gT25DJPBhv
	 z5r0CvhZksiUATLGrnY68XeRcr2VNebQcL6EeZjDz/rGgT6i/xTNIx9QBPLVxZertxGJh
	 pCJ6zMdi4JZ0hH8Kb4N5y7aAY5ApF5KfCuRiggs2yxg7iHgaS3aUBI429NC2kNVcAyWaP
	 v0Mx9XjUfQtsWpuLY+01WXp2YwGQxlFf4FeWeKYI284+CDCJuzPdSYfJgEeJL7aMgc9H2
	 aglWaVL2Ni9WJuKhZ52iZRDosgp/4KrdHLD1q7httL6w+fWolkt0Ml81UZCWCONjQcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216451;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=BKwVVPTaHhg+3hH0qNRAd4Sr2NO8DCcCBWZ+7onF6BM7y1h840CNv5ajmWfjmfZJKseW
	 2LMpA/+d9IS0HEEw7XxJyHx782/9r+QbHwJCLM1NjPAnzhSaFdGlkA0TuY/c9W+B/zZ87
	 +USurOB8bx9mrIdFpNFDFh+28IdlzvKEUi8pMHC3hmW+6PACygyUhNfIvBSXJFNRlx49P
	 Pt/3FtxTqpBkgyVnbf7PmMLRtlmMB1+IvOCynm8bozRjTibEx48oQs3Ep0IHTbD1lb7i1
	 vzbQXDfWKP/nWYlSUi2KQUZUfd5bACzqMhctQwcKOzJwueB5vYi5EK0GB5C2S15rd0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6746F1F01564;
	Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216451;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IlHsuI3S2fMfU8nACiIm8pOzZjNsyBjLvDjWVXVj0ImxUPAeTEZGD9X36mTy+U/no
	 ucCeTj6shfx12NpxA+2zuj70z0LSstPy4n37eIdrwfnq1f9Yndx1z/nSAEx94kpF+7
	 iY7CWkusUrfMkiPct2cSOVUXXbCjMkEMUUFFvOtDd8czfJC/o5xukesHMfp1V/MHr6
	 cJRF931AVkufwE0MX/HS7zklwWPotBcnGXvAXMcBq8bwftAoKVCizF5rOJil2kETNY
	 hOxY4jiSXBF/BwkAyizHzfIC0MI1iFABV82tEmID6c4eWcuWeuGjtdFKfGlOPNzJH4
	 efYX5EHL0pqOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7F3C53859;
	Mon, 14 Dec 2026 02:47:30 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:26 +0800
Subject: [PATCH v9 1/7] clk: skip used clocks before enabling their parents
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
Message-Id: <20261214-rcg-v7-v9-1-43a04ed7c811@163.com>
References: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
In-Reply-To: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216448; l=3281;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=5v5GR+T9DGOj8xgzpGoiw6l1ip86m0zGFkWJMoiiyKY=;
 b=v8BPitBA+q1HkSapMH6pzna4RkIT6N7ivWXK83+P37w50aIFYtD88U3VP/hHX5dF9VSKW/XN/
 EOiNzGvbmqpA4YfrTNieRsYDS5cUeqtfqZkm0ydjb6hSLyz9XvKyon4
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

clk_disable_unused_subtree() enables the parent of every clock with
CLK_OPS_PARENT_ENABLE before it looks at the clock itself, and disables
it again afterwards.  That is wasted work for clocks that are in use, for
clocks marked CLK_IGNORE_UNUSED, and for clocks that cannot report their
state or cannot be gated at all, and it can fail for parents that are not
available yet: a DSI PHY PLL that has not been powered up cannot be
prepared, which leaves an unbalanced disable/unprepare behind.

Move the software checks before the parent handling so that only clocks
that are really looked at bring their parents up, and leave a clock alone
when its parent cannot be prepared.

Fixes: a4b3518d146f ("clk: core: support clocks which requires parents enable (part 1)")
Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/clk/clk.c | 48 +++++++++++++++++++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4d2cc86bf..65b554882 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1542,29 +1542,51 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 {
 	struct clk_core *child;
 	unsigned long flags;
+	bool parent_on = false;
 
 	lockdep_assert_held(&prepare_lock);
 
 	hlist_for_each_entry(child, &core->children, child_node)
 		clk_disable_unused_subtree(child);
 
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
-		clk_core_prepare_enable(core->parent);
-
 	flags = clk_enable_lock();
 
-	if (core->enable_count)
-		goto unlock_out;
+	/*
+	 * The parents are only needed for the gate operation below, so a
+	 * clock that is still in use, or that is explicitly ignored, must
+	 * not wake them up.
+	 */
+	if (core->enable_count || (core->flags & CLK_IGNORE_UNUSED)) {
+		clk_enable_unlock(flags);
+		return;
+	}
 
-	if (core->flags & CLK_IGNORE_UNUSED)
-		goto unlock_out;
+	clk_enable_unlock(flags);
 
 	/*
-	 * some gate clocks have special needs during the disable-unused
-	 * sequence.  call .disable_unused if available, otherwise fall
-	 * back to .disable
+	 * A clock that cannot report whether it is enabled, or that cannot be
+	 * gated at all, has nothing to do in this pass; do not wake its
+	 * parent up for it.
 	 */
-	if (clk_core_is_enabled(core)) {
+	if (!core->ops->is_enabled ||
+	    (!core->ops->disable_unused && !core->ops->disable))
+		return;
+
+	if (core->flags & CLK_OPS_PARENT_ENABLE) {
+		if (clk_core_prepare_enable(core->parent))
+			return;
+
+		parent_on = true;
+	}
+
+	flags = clk_enable_lock();
+
+	if (!core->enable_count && clk_core_is_enabled(core)) {
+		/*
+		 * some gate clocks have special needs during the
+		 * disable-unused sequence.  call .disable_unused if
+		 * available, otherwise fall back to .disable
+		 */
 		trace_clk_disable(core);
 		if (core->ops->disable_unused)
 			core->ops->disable_unused(core->hw);
@@ -1573,9 +1595,9 @@ static void __init clk_disable_unused_subtree(struct clk_core *core)
 		trace_clk_disable_complete(core);
 	}
 
-unlock_out:
 	clk_enable_unlock(flags);
-	if (core->flags & CLK_OPS_PARENT_ENABLE)
+
+	if (parent_on)
 		clk_core_disable_unprepare(core->parent);
 }
 

-- 
2.56.1


