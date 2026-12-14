Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230054;
	b=JmoY8FiTGNMQ5FOl+KHnKUZeFtozWDH0+cRb2UkxWMoTj37k2/H3P97v9og3+0unOhF3
	 P3LVFJtOQwvqJD94jvJDBZ5VmsQu5v8/0BASRZBq20JnHqKNOLEjw6bU0iXh2b8ao0mK8
	 hQBSsonctVwIiyosgQ85/qabdPkCJQMVFP8Otmb7afLHA69sRFnX7li8KqFJo+z2lzV2x
	 7Ly0thtn6r5f13nxR6+kzrtwoCyarhieTSys/WP6REtPExKvUqQhvbgc1+ySMSkMcOYPm
	 Rq88P2afRoUjAep0vQHjrj+EkOhO5LRlHrl65f+5Lu2RYh0TPN+heqHetnAU36z87nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230054;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=Whqu+fv9KAykTVblF2Dp4pX5ydLiE6s8+kQti7kMptRH0C7YAUKBY4uvXlUWF/l2Gyoe
	 RoW0vP4aJ/99HBOHRkK/pYfiW8jyPg6xbFhTwbQqXHorxQgNy2xR06bkN8ix8FYY0/Cr3
	 qSFZUW1BNkId9QR5RXp5Qwdyzg1DbJwitXmXrAj1kMluNMJPTALPLwDGE+0kxAmpQsdKT
	 w39IIjU3NL1gPq19N5VaC+x3Ryv65NkQ9BTo3Em7ucgk7u3n7UVr7ppwyqtKqri+tW/kI
	 SjXMJFMY0fPb+1zl3r6fu2nqKKqm1ukrFFWKm+Ef/g5bJ1NSe1xagQaTXLxzbPtbFmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1HyjAdw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C16606A697
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1HyjAdw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230054;
	b=FtN8MTi7sXWwjsIfe+AIzPLkeGPceNg7bZti20OZ+I8gP7fosPJOLaaajcvQ6mh7HTJR
	 6i1tkWeO2d4b4nQZbHkUiuc9W4bXy4uxeA5De8/qEM8iH93RYGSWr2jtSK+MzuNsj6GUf
	 6my/f1y9KRZIZL4gegVKKmNLtwSDIB1M5/gSyMdo6pNOpMrZaWr6eF24zQWEv8n/Clzq/
	 1zsYqJEYL6EHAulX80MFsMpt0a4L4HjM87ZVM+sZ75yFwED5gtjwd+WkAbh/vAefs3+DM
	 44eIHE+UUO0fBfLUZ4w1HHnn+cTdRhiwtEIvLvBIoYWMyv3ohuxSqxz6ItYnS00sToA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230054;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=bKgTsGaG//08ImnF9Dn6OPXBpKvHktH0mjQ1Tpi3FNAdPJYMSiXHJwxEcitEz2cMxrde
	 OzUcXOVSmx0NbRs1LrMXjkWU/VA4qhm7tu5SODUFCgghBDxNR+17zL89QFq7HVb8C29be
	 6+cMmhVHAlg2UKh0jiREnuJiFQdLLzzFj1vLNFrm4KKE0zoKZmaGOV5RGdTh6i3Dp7ieN
	 P5pRTnkPOiDo3SjKCJPmCmdwlRr7WsdkrS0SyHCQ1x8C/7PA7zHCv9gKPnGZqlXzDzfwc
	 RsSkBJXoRIDtUdEHexfP5MshMK5PzNWq8EC8PI44GDN8ZZgy/Rq/vf7RiwPdLlR8Qlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 807871F01563;
	Mon, 14 Dec 2026 06:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230054;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m1HyjAdwySranho2hZZH8wbBpq1x3X2wIcCEOQa8CAyyyMimNEpMcoHFdu5Kr0Pz5
	 5xazqGYb73h1OxBNiVsSLkKgrPoNVM8BvMAcpRj5PbT55SbModhm9X287L/F4Y8Kvp
	 jByzVzLE+JfWdXtxz4eYt423yIlTPHZVuQXvdKlfIYEd6GzdxNiW5cdDy/baq0TB9J
	 a5c1XC9ha6QE/44k637mMY0L+pZVx/X02bpGOCrVm64Y+43VIahvssla+zAS5DobW+
	 UHigu4icSkQ6+xlQc7DaxSs1jpdHvy4cWclfHKKqA4tMTBfR/eXKTqfbFcdZIl4dZY
	 xzDxta7Pq08Fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0DCB7539A8;
	Mon, 14 Dec 2026 06:34:13 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 14:34:08 +0800
Subject: [PATCH v11 1/7] clk: skip used clocks before enabling their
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
Message-Id: <20261214-rcg-v7-v11-1-dde6d57773d9@163.com>
References: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
In-Reply-To: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230050; l=3281;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=5v5GR+T9DGOj8xgzpGoiw6l1ip86m0zGFkWJMoiiyKY=;
 b=d0xezr9A6O0p7+0E7Dje8X3GaJLltl0GdT+OiSakKveOGPhhBww3hwRbdK9T54FzIVDpV9HJ/
 aDmBFlz0n6nAHvScHZc1l6+dOmfr4cO++GRMwP0n00aJbepaI5YaFdU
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


