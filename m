Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797209397;
	b=pjlfnFfyHGhiT/9f8pFoCqgz2XWaDDXJZWTugyxpgMtPgrFufBRrXjlnmCdmmR2VTuna
	 5vfyOT7lVbypfYqJ+fdaYi6pdRje+Vu6xI/+vFp9ohRJRIdgq12FeBe8iS7Y4hxRwNISo
	 VQzga9ee/h69k2+/7nJo/IzlUMsCG7F+kvQceUGPpofsk4GrEaFVJypQgtitkzF9T1Uw5
	 sQkY0kL9F9FyxHtysXW2RECPNbwes4gKcvPe8MvITA3G2a9buPN5BBApuNf3LvLYe7vfC
	 gKs3vvkOf9otKGJAOZ0Y2bqg5eRldQ95Jjt6Dxv23AWWJIYeCyTDOZHrxcAqUxj2M8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209397;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zEhRnBhMxBhrRdS6YiKznd3F7Apc9taIKpw7Jdvhl1A=;
	b=tcCfW0a3sCiGjJmBZmV8owky7vIuDcjXmpkn0Hsg2HteGkpaySrM422elLm5k6Lx8YpU
	 vawvREjhjqdChy5sfDFYml5/RdSvMxNvaLEhR0ggOi7XrQtiBEVfYT2oHjLDjiP2GZsnQ
	 p6lmdCkTB0vxn0qVqjBgYmcEqDlQwdm2oLrNaG2KJJe71XthBm97hJx2LtubenKnfFJ0q
	 3XQpERj9HoUzqWyuAsAJjh3JUG3p/MSR42/2H7PaDe4hQcDkdzX0/TxrcvflhlokaMWGJ
	 HR86CSOhghcbgvrNvRbFMm2qAaRrXsXWVk5tWEUswB/bgIxbHqySDL7MJOf18e0Bq8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnNuxttk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5D6606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnNuxttk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797209397;
	b=UBhH9BLF3Oes9atkHUw0GEH+QwH9x4+zFCeDixxvjIeURAVipL4DqcdJEXhqawqoHMVi
	 2wqjWwb0srI0YQOwEmSPrntXl+/N1gLe3/jlxqJ8chYdeOcXRSsCIl2CaMEslSbllSD4M
	 KBxqmekMqmXlggGNNM2mASihCKpXv2xjIr0RdmSDQ6Yr2dl+ZfxrRjuyDXLS2YUoWqzrh
	 308kGBiV80IBRWVJ7IBZFpLTZgQBPo2QkvliqiANb7SXD5pS4GHfGMvNZmoAmDY5VG33U
	 5v0jFJVPhvlpqVXca02vwhGztHxMqzX39DoWUZd4V7EcpPxdHmJfoKRcN+38tP0OtHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797209397;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zEhRnBhMxBhrRdS6YiKznd3F7Apc9taIKpw7Jdvhl1A=;
	b=STFP3ITEo2FkTPLjVg14eEaAR/KkeqjUm5UGUyBpJPDPBS3/HXttNLmmcP4RP4wXI0gq
	 +/0kDygpc7TqePC1RFqUv0e+v0p+pYVN+N9NkLrxxOi/YZO222L2+fP3cNqkJJzFA/FJ7
	 Gdhd/Q0GaTbKf827aj64/flZWKzzKljmfe8JsdcyCGQ/nWNsNgweQaeDzxKzxXIc2EYVr
	 oi1egZlW8zbjlZ5mM0NGZ5+95tJvF5iQjV5jBuX6CGV9g6NmKp5qMdbn/gr8eQXc+CSEJ
	 4HrCIbWXfy81Eh+75Ou7g1s+YkoOF8CtibUQAHQcFXPLtWyBDd1QJccPhnUDyYspu7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA57B1F01563;
	Mon, 14 Dec 2026 00:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209397;
	bh=zEhRnBhMxBhrRdS6YiKznd3F7Apc9taIKpw7Jdvhl1A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JnNuxttksL6wpbVAwoDxsSI+FKKPck8Rt19kerqALMjR7eI57/h9xA2IoIBlbCZ/o
	 w71zeqznnnUjhVDZGd5kVRmCrS9rOtHQMBZo+U24G1I0tibgzEYYSybgyc3r+DEYu4
	 PMcSj2FvdzcIbiP6HauDtTmtUODAOySHjB37horFmvsqlhoe5J9REGjogDLuLVbzqo
	 BdLUBexz0ds78zDszQoTpclHkC0cv/0JvM/7s7s24NPyMsJ4kj3K6JrSZgcK2u1dgb
	 bBu9/D4jWzFGk2CFuf9Gn20FRIMlEB91AT5RtM30mGcyFFkvU84V6rtFZYuNTDAxRr
	 E9EbXUBzHx1Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B5D6537E7;
	Mon, 14 Dec 2026 00:49:55 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 08:49:52 +0800
Subject: [PATCH v7 1/6] clk: skip used clocks before enabling their parents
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
Message-Id: <20261214-rcg-v7-v7-1-b9e0a38adbf9@163.com>
References: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
In-Reply-To: <20261214-rcg-v7-v7-0-b9e0a38adbf9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797209393; l=12682;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=ky9LncKpZvw1eUMmLJUNHWXScs/X227qiauoQVSW8ik=;
 b=F5pKPkuPMZLajOvC8TlHTbM+hvgrJoj2xLj8x7yYUeRojXSffUXkPMiwogZ8oslVOPOFa3Jy4
 LKyoHm9EbY5DjQE+w9KROxuSAqu9SevEEqLqa0sGbZ0wvzH0r9W2RYw
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 8bit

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
 drivers/clk/clk.c                                  | 48 ++++++++++++++++------
 ...03a-clk-core-skip-parent-enable-when-off.msg.en | 19 +++++++++
 ...-core-skip-parent-enable-for-used-clocks.msg.en | 15 +++++++
 rcg7/0003c-drm-msm-dsi-reparent-after-phy.msg.en   | 25 +++++++++++
 ...-arm64-dts-qcom-drop-dsi-assigned-clocks.msg.en | 20 +++++++++
 ...ndings-msm-dsi-allow-runtime-reparenting.msg.en | 14 +++++++
 ...0003f-clk-qcom-dispcc-enable-rcg-parents.msg.en | 18 ++++++++
 send-apr-v7.sh                                     | 12 ++++++
 send-rcg-v6.sh                                     | 18 ++++++++
 9 files changed, 176 insertions(+), 13 deletions(-)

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
 
diff --git a/rcg7/0003a-clk-core-skip-parent-enable-when-off.msg.en b/rcg7/0003a-clk-core-skip-parent-enable-when-off.msg.en
new file mode 100644
index 000000000..ce6066fdf
--- /dev/null
+++ b/rcg7/0003a-clk-core-skip-parent-enable-when-off.msg.en
@@ -0,0 +1,19 @@
+clk: don't enable parents when reparenting an orphan clock
+
+clk_core_reparent_orphans_nolock() uses __clk_set_parent_before() and
+__clk_set_parent_after() to migrate the prepare and enable counts of an
+orphan clock to its newly found parent.  No clock op runs there, the
+hardware mux is not touched, yet the helpers enable and disable the old
+and the new parent when CLK_OPS_PARENT_ENABLE is set.
+
+That is unnecessary and can fail: the parent may be a PHY PLL that has
+not been initialised yet, so clk_core_prepare_enable() returns an error
+and the matching disable then warns about an unbalanced refcount.
+
+Only enable the parents when the mux is really changed and leave the
+orphan path to the prepare and enable count migration.
+
+Tested on the Xiaomi Pad 6S Pro (sm8550): the DSI PHY PLL is no longer
+prepared during the orphan reparent.
+
+Fixes: 99652a469df1 ("clk: migrate the count of orphaned clocks at init")
diff --git a/rcg7/0003b-clk-core-skip-parent-enable-for-used-clocks.msg.en b/rcg7/0003b-clk-core-skip-parent-enable-for-used-clocks.msg.en
new file mode 100644
index 000000000..670d656c0
--- /dev/null
+++ b/rcg7/0003b-clk-core-skip-parent-enable-for-used-clocks.msg.en
@@ -0,0 +1,15 @@
+clk: skip used clocks before enabling their parents
+
+clk_disable_unused_subtree() enables the parent of every clock with
+CLK_OPS_PARENT_ENABLE before it looks at the clock itself, and disables
+it again afterwards.  That is wasted work for clocks that are in use, for
+clocks marked CLK_IGNORE_UNUSED, and for clocks that cannot report their
+state or cannot be gated at all, and it can fail for parents that are not
+available yet: a DSI PHY PLL that has not been powered up cannot be
+prepared, which leaves an unbalanced disable/unprepare behind.
+
+Move the software checks before the parent handling so that only clocks
+that are really looked at bring their parents up, and leave a clock alone
+when its parent cannot be prepared.
+
+Fixes: a4b3518d146f ("clk: core: support clocks which requires parents enable (part 1)")
diff --git a/rcg7/0003c-drm-msm-dsi-reparent-after-phy.msg.en b/rcg7/0003c-drm-msm-dsi-reparent-after-phy.msg.en
new file mode 100644
index 000000000..3459383f4
--- /dev/null
+++ b/rcg7/0003c-drm-msm-dsi-reparent-after-phy.msg.en
@@ -0,0 +1,25 @@
+drm/msm/dsi: reparent the DISPCC link clocks at runtime
+
+The DISPCC byte and pixel RCGs can only be reparented to the DSI PHY
+PLLs while the PLLs are running, and the PLLs are held in reset until
+they are prepared.  The device tree assigns the parents at probe time,
+when the PHY is still off, so the mux update cannot complete and the RCG
+keeps its previous parent.  Rate changes then fail with:
+
+  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
+  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.
+
+Move the reparenting to dsi_link_clk_set_rate_6g().  The RCGs are marked
+with CLK_OPS_PARENT_ENABLE, so the clock framework enables the PLL around
+the mux update and around the later rate changes, after programming the
+PLL itself.  The clocks are fetched optionally, so platforms that still
+use assigned-clock-parents are not affected; the v2.9 and v2.10 hosts
+check that all four clocks are present.
+
+A bonded DSI slave is clocked by the PLLs of the clock master.  Its
+device tree points the PLL clocks at the master PHY, so no cross-host
+pointer is needed.
+
+Tested on the Xiaomi Pad 6S Pro (sm8550), which uses bonded DSI: the
+display comes up, the RCG update messages are gone and no PLL lock
+failure is logged.
diff --git a/rcg7/0003d-arm64-dts-qcom-drop-dsi-assigned-clocks.msg.en b/rcg7/0003d-arm64-dts-qcom-drop-dsi-assigned-clocks.msg.en
new file mode 100644
index 000000000..2ef523ef4
--- /dev/null
+++ b/rcg7/0003d-arm64-dts-qcom-drop-dsi-assigned-clocks.msg.en
@@ -0,0 +1,20 @@
+arm64: dts: qcom: reparent the DSI link clocks at runtime
+
+The DISPCC byte and pixel RCGs are reparented at runtime now, after the
+DSI PHY PLLs have been enabled, because the mux update cannot complete
+while the PLLs are off.  Drop the assigned-clock-parents from the DSI
+nodes of sm8550, sm8650 and sar2130p and pass the PHY PLL clocks and the
+RCG clocks to the DSI host instead.
+
+The bonded dual-DSI board that pointed the slave's link clocks at the
+master PHY (sm8650-ayaneo-pocket-s2) provides the master PHY PLL clocks
+for its slave host now, which the DSI driver picks up through the
+per-host clocks.
+
+The new device trees need a kernel with the runtime reparenting: an older
+kernel ignores the additional clocks and, without the
+assigned-clock-parents, leaves the RCGs on their reset parent.  The DTB
+and the kernel are built and shipped together.
+
+Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clocks
+work as before.
diff --git a/rcg7/0003e-dt-bindings-msm-dsi-allow-runtime-reparenting.msg.en b/rcg7/0003e-dt-bindings-msm-dsi-allow-runtime-reparenting.msg.en
new file mode 100644
index 000000000..c8e62b4b6
--- /dev/null
+++ b/rcg7/0003e-dt-bindings-msm-dsi-allow-runtime-reparenting.msg.en
@@ -0,0 +1,14 @@
+dt-bindings: display/msm: dsi-controller: allow runtime reparenting
+
+The DSI hosts on sm8550, sm8650 and sar2130p can take the DISPCC byte and
+pixel source clocks plus the PHY PLL clocks, and reparent the source
+clocks once the PHY has been enabled.  Add those clocks as optional
+clocks for these compatibles.
+
+Both forms stay valid: the legacy six-clock form with
+assigned-clock-parents, and the new ten-clock form which does not need
+them.  The clocks property accepts exactly one of the two counts, so a
+partial list is rejected.
+
+The assigned-clocks description still applies to the legacy form, so it
+is left unchanged.
diff --git a/rcg7/0003f-clk-qcom-dispcc-enable-rcg-parents.msg.en b/rcg7/0003f-clk-qcom-dispcc-enable-rcg-parents.msg.en
new file mode 100644
index 000000000..79597f2f7
--- /dev/null
+++ b/rcg7/0003f-clk-qcom-dispcc-enable-rcg-parents.msg.en
@@ -0,0 +1,18 @@
+clk: qcom: dispcc-sm8550: enable byte/pixel RCG parents
+
+The byte and pixel RCGs use clk_byte2_ops and clk_pixel_ops, whose
+set_rate always waits for the hardware update bit.  That update cannot
+complete while the DSI PHY clock, the RCG parent, is off:
+
+  disp_cc_mdss_pclk0_clk_src: rcg didn't update its configuration.
+  disp_cc_mdss_byte0_clk_src: rcg didn't update its configuration.
+
+Mark the four RCGs with CLK_OPS_PARENT_ENABLE so the parent is enabled
+around rate changes, following the sm8750 fix (commit 0acf9e65a47d),
+and with CLK_IGNORE_UNUSED so that clk_disable_unused() leaves them and
+their PLLs alone when the display driver has not taken over yet.
+
+Tested on the Xiaomi Pad 6S Pro (sm8550): the messages are gone, no PLL
+lock failure occurs, and the display keeps working.
+
+Fixes: 90114ca11476 ("clk: qcom: add SM8550 DISPCC driver")
diff --git a/send-apr-v7.sh b/send-apr-v7.sh
new file mode 100755
index 000000000..6878bd241
--- /dev/null
+++ b/send-apr-v7.sh
@@ -0,0 +1,12 @@
+#!/bin/sh
+# 通过 kernel.org web endpoint 发送 apr v7（cover + apr + q6apm）
+set -e
+cd "$HOME/kb4" || exit 1
+git checkout b4/apr-v6
+
+echo "== sending apr v7 =="
+b4 send --use-web-endpoint \
+  --to andersson@kernel.org broonie@kernel.org srini@kernel.org \
+  --cc lgirdwood@gmail.com perex@perex.cz tiwai@suse.com \
+  --cc linux-arm-msm@vger.kernel.org --cc linux-sound@vger.kernel.org \
+  --cc linux-kernel@vger.kernel.org
diff --git a/send-rcg-v6.sh b/send-rcg-v6.sh
new file mode 100755
index 000000000..a8689106a
--- /dev/null
+++ b/send-rcg-v6.sh
@@ -0,0 +1,18 @@
+#!/bin/sh
+# 通过 kernel.org web endpoint 发送 rcg v6（cover + dsi driver + dts）
+set -e
+cd "$HOME/kb4" || exit 1
+git checkout b4/rcg-v6
+
+echo "== sending rcg v6 =="
+b4 send --use-web-endpoint \
+  --to robin.clark@oss.qualcomm.com lumag@kernel.org \
+  --to andersson@kernel.org --to konradybcio@kernel.org \
+  --cc dmitry.baryshkov@oss.qualcomm.com \
+  --cc abhinav.kumar@linux.dev --cc jesszhan0024@gmail.com \
+  --cc sean@poorly.run --cc marijn.suijten@somainline.org \
+  --cc airlied@gmail.com --cc simona@ffwll.ch \
+  --cc robh@kernel.org --cc krzk+dt@kernel.org --cc conor+dt@kernel.org \
+  --cc linux-arm-msm@vger.kernel.org --cc dri-devel@lists.freedesktop.org \
+  --cc freedreno@lists.freedesktop.org --cc devicetree@vger.kernel.org \
+  --cc linux-kernel@vger.kernel.org

-- 
2.56.1


