Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211268;
	b=qwB4a2eo+pP2bUA98qleKvR9P+3gltzhgNArHOz7rCj2SHQylvWc5TPE61v2VPJvSkEC
	 0fpyko+N00p6rWmC3UUjLrwaHuskL9MA7NETf8VV2tQcMLWMoSe+FiZrw9t015sdyatFR
	 L8Svo554+v7KlsGeBqG3B6eq2GsC/wgNbkkIPq47NjL0o5sSSj8rm2maB9jCPx7krrcfl
	 FF9RhPs/5qC8gwR5soAdoMMHP3dkrMXMp351tw72maMimVgdyEe3w/uZgNvV2VhP6LLCh
	 43VdmbsT5aJ7oSORy5m1jUhrvJGI3uTkwbWR0/LXrRrLWWrupo3O/4sN3waCG4p9aIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=Qc9enHcCi8HVMNkGgqRxbhs538qSlPhptNSbWSiaNr3mCrq5toqLAATKnQd9P8czpj9x
	 NwfyeGgxHX/EbNNWeMlQIE+dkt3HhTEouyET2joxd+JiWNLFxOSeBwtbRX/zUOqLVd0+C
	 hElMwZXWLe+mN1dsXjNrwrfJ9LzH7MjX7x/5+gDAapPRkHFw+2UrSqFSLGGZULUnqEN1L
	 ilR3BU2lMHu8BRwT0M+hj+LIcFa9fdd8mhLjuNTA+d87OEgaCeUI0JW1JphZ+98SbuoMT
	 j74alf1CMwdiFMGZit7FY4d8qwBYv4Z5pfy7jmdwAXbWcD4kM4XeDRv4eZn+t6IMT6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYPvG7oR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B69606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYPvG7oR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797211267;
	b=yS4YWp+F2QTKmMU03ZNHBEHCXqihVFRaUxhhwDJx6uyZRAHPptRM6FpvmA45gzwRfLTs
	 U8jAXiNgJH6Mn3CneLtd1Biv/UG8Dkb81sQl3A5eb+W/1EqLCgcObvG5JSlGm0ZRTCjIe
	 4z+phNiaIMfbYpSLBehCxtqUOwiOd5GQJfQtGhGmPjlqtMo/+H3J2cQHfLW1r5NRvrWgW
	 tWI8R5DalcLaJOG5x4JU6EjUUQIHWVf74ibmGq7pg/Slu68jZUDsMyWSkA38hYGdKYgyy
	 3JTa+jXSA3u3I6yE/1jq3mp6hR1Ej+tc6jg4416g7RRKs+ArzTdY/h399W2fD0B54xg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211267;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	b=X3WzLdFWt3i3qkIjt8h6u+QX6nx8RjQQHaiJQ945e5YYil9YSkoQrHwFD/B74NaARc7e
	 c3NWMkvLnXr+zKpulo+9evSQcxIFCKgs0RETxie23o/WFWMBEhYXHel/1q+vePk0DwxNb
	 +00gVK/osCLhKQr5mmsHoJVQ0dX0jSlw+VaY6Sq8r7vM6lUifYSNwOVJhlwCuRvM5c2vI
	 f40QJMKU4RKQZ+uwVn2Z/VjQNWNcuBIhA/AJIPYPcy0TG9lca1jplmA3mFmVbFjGUU553
	 ofEU2+EFvGuxjQfG6ziZ311v9VhK54SiaAdsB4MCfgH7L7ptAXhtaG+520lSgjjyYmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A13F1F01565;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211267;
	bh=mVBBDS2NRLIo2dQJNNZoLuFhiW4oPSu7AHhEGyRqLzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OYPvG7oR0TZqMebzgHa1vFIZNoxLaLFurY9GJbRQbLSIbu8XJ9l0v7eysOmDN9KFT
	 5szumwMx5xTx9pvaLbMrF/kcSilItPPCtpUMzye3GMKpz+0UAvj29FIgeBRS9Atxh5
	 NK19iugmff4yfrgxL1wK5aUEn0OGBOU/TveTzKGzCQAD4G/IhgJ7PzjQREj7+BWezz
	 LrlUUpoL8DqxDXlpDrVKkPdI3GAEUNU1X4UiQgna1CyoMQfpwLK8F4CUzyOjf+x936
	 hiUSVKDUvCBUIoxMm9vMXdFiIXR6qzQ6RXMDrJdrAa/dJyEHxT+1KcnMkH7MBSHAlS
	 jjvrG5qVD+Uiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D73A85381E;
	Mon, 14 Dec 2026 01:21:06 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 09:21:02 +0800
Subject: [PATCH v8 1/6] clk: skip used clocks before enabling their parents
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
Message-Id: <20261214-rcg-v7-v8-1-a404ce074255@163.com>
References: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
In-Reply-To: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797211264; l=3281;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=5v5GR+T9DGOj8xgzpGoiw6l1ip86m0zGFkWJMoiiyKY=;
 b=WUFN5hkKeRHjJj2SanjCN+nqggnoopkEKr+p4fjCsJd9fNThG2oFEFvh8jh4NySjKTmXIpLc0
 2KDTGTjEWMxCY6vQVboW7iv4ZoIW0ZCsvIaPO1HUdbWzh5l0P8Fzbqc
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


