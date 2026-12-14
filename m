Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797227960;
	b=frs94SVQptNBgqu2IXcLK2XcI8xaCFMbFB3N+BbnQYWVmFNlS71d6QFe7NMLpEN67pmf
	 9a9dkhPfqOxvcnbKiZgbD/3xIaA8Yj1RwEZdFOUOIWGT0jfxD3CRjr4I471kL28G2n9Tu
	 O6Opv7qvYf71ZVYVft0StEruR0dR/ne2+ZSafMn34VsqasVXRdNqo5z/RTi8HmzkcqztH
	 1BnQ9ZEs0Cx3j7uxZWrItnxPINy3wCC3GBJhdUNLzuyeIMNgsBhT5uWY7bW8hoKmwrQPL
	 X5RJxvAPncmk++Jn9A/WO1ZhzZ89t+DUF0k2mGcWBiIiSgr0kTdsEKjiT2EhopITA+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=1eEpcv6kmq2G/tkIk/2EHVRG6ot+/5tdluF9UgxoW+3LefCd1bok0cinA0EimYcfCeag
	 U9Q7p+YP6JqALTi8QrtLt4+7kCWJqeZbwF58G3oI5VBTBfQlgAFZ72y9XaWFuoLwzX/AF
	 DsdZlWRpgQnEAfn9WXlnl5ladTWM0ZdFaD4mnJLzcKUqOz6QhrtuO6r54vSri7hXS5uGF
	 Mv+PhgBZbvJDERCOWLtra/NuXGjE5n/f+ve5vmIChRwEYMnel7W9WRlNVn5g9gjNjlCy9
	 UNBM9XUcm41E/rVtRlYxYH4RQzjz9D3m5i4f6d8ZSkoOUcZGhjACsOv4x27BkNpd2og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgQ7dDZ4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E785606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgQ7dDZ4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797227959;
	b=TypZP5cwpNk7CR3JFMzlZG8EeQJ/lpIfSntT1rvaHogrrze4l7p+HkitJ6xv2mbz29+6
	 WFuWankCkGuAF3HjJ4qE0TbQuMpUX5poAiYB3bizWdC3BaVSgPJycnBn3LHnd0Aj/qHsu
	 RjnP7EaMgas24iAK9Db0FRaDhxEq+qGaefJmrL8XTrco8u2mK2wg0NF1WLYkl0nmmC2Gs
	 DPb8yWJvxhPwdDJHHQgOltj1FoIs8xP6cnwP041xRJxrcZxv2kxKP5Cy71OmKaAfO4pdC
	 ULlh+eWjeg6xzxHNUiKtgcWCaBvSZ+oNGGAfzgpj60iytFp6OAwfmJT0iATaul2PCqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797227959;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=otzdcsAfgPBIMtxd7xPryKBOgpbYpe5VapQhKd806Qc+NcB+y95HfLtC8zTu8FgwCude
	 RuhA2s0UbdnXEdzb4FSO1cmEfbzvc05hChcTlm5o0HWpRe4XVLWhx7CnhtET80BdvZmeO
	 D3NOVbpvNd0KLDaSq0LKpW2t9nB6u+ijuNNn6HbArUiXYy9vqx6IZsziyMJblyuqdrO0z
	 Xy8OaQgJTYQrhuwpQmn93jcc1lP7jMSlDP0qEHRERdpkbu/2JLvxJduhGfUoGMl2Mp1rR
	 7Iu5QvXY3zn0gzZu39j3Kb1GK6AmvRxF/nwn8H+3Awf5ghFUgHeQoNpWvJdZI2fAELA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2AF521F01563;
	Mon, 14 Dec 2026 05:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227959;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cgQ7dDZ4C5J6RdDHgSYljITfRvn3672nGx1Kqn5fzWcQ8XGScHnN3q3N11HG2cd+G
	 3G2i/gMmWdfETq9+NqF0DzKTTCd6FVs5N6DbxyieVh/ISwbtbSqZ6V2peO7e/djg2a
	 s40Xu60BelGgH1jUPlF7u3qy/dL2g1tj27Ajx85VU2ZpJdghDf0bcUrIc1VOSJ0Hu0
	 X3bfRFewsQRU8KB3DlSZcuGQVYUs7pFkx9FQwBgxudcc8bBeJrf37kX7vZzMbZBYjW
	 ddFjAXBDu5NjbPPKQ1NbjLlLO4o0UzvxC19OeBRhIitjFrWn1GqDyeGq2LxRe3KhNf
	 60Gs7Fg+G9hZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A641353990;
	Mon, 14 Dec 2026 05:59:18 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 13:59:07 +0800
Subject: [PATCH v10 1/7] clk: skip used clocks before enabling their
 parents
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
Message-Id: <20261214-rcg-v7-v10-1-72ee59d0d5c1@163.com>
References: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
In-Reply-To: <20261214-rcg-v7-v10-0-72ee59d0d5c1@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797227956; l=3281;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=5v5GR+T9DGOj8xgzpGoiw6l1ip86m0zGFkWJMoiiyKY=;
 b=9O8f/qDw7VGgmlLzYb/7SPLDwHY0IZ1UNy2TsQTwICUufPd36RfCORY+Vn4LnHkMLs8DocULY
 vRXPbzEjrc9BfC/W/jqID4HXyzUXmcFsvUKJZYaxk+tROiSObDFT/MP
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


