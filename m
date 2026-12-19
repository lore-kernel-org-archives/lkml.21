Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720130;
	b=RyJXi/WoHe6OrZ2A+BSqJLl/MS4956LtJxpSJWy+AAB4KOVHLE8++XMZd89plSvQekx2
	 1vZ714QiGCeuGoBhAV4xJiAlQweUMu6CYYPzml+q94N9hhXTnCN243i7FZEF9GTORkDVo
	 6+rtLqAth7f/oobQ1H5b41XHazucNXho7zRaLVw4OK+KoK63Hu7wayfjtkWW69RLKeJSs
	 CBrfDMpeqHatd4wIJJGevTBhW3DpVjUCQRAOMXALKHpSPBqufJ3BeDnUhub0E3iPsnoGX
	 iYgthHp17bGBkh6Us9NwsdhDMtSyFhhgNzW3seV5pkm9u59by+Cf340mj7aTUo/GgUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f3fxo2sdM4Rs6gV4NV+Kz5+qC2vme/A5+ZPjl1n3nUs=;
	b=AUfneJArD9I62IvUkEhrr+NLVRfpaPOSgn9NCYY8tjCIK+DIMQKaiLIJwNpleQWZ1v3r
	 EZ5dBKZgRnkoB2La0NH2rdBSLkqEuXEm9se2Z/yD5ujlRKvE0tqnvFEeyTOcSQbnQi9X2
	 +jLfo/EJ4lKYQOimRxSixRzuUqqdo7CeDCBLAOLdg33LjUb50gWVv3IB63LrPvv9NqIBK
	 deUUOcGWjHocjj/OhiEtlBozGvquuJeZ05e4P/r4vYQ83Qd+I+gXl0OvCQx5hxP1pLGyn
	 BVIC0EPTXEyFf3Muc3otchPtVQrc8MBzP2/w9get4Ul05DyWj8xiFMTeWE4F7Zyfe2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kB1ninEy;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A4C60A261D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A4C60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kB1ninEy
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-50a68a295c2so2141095fac.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:42:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720129; x=1798324929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3fxo2sdM4Rs6gV4NV+Kz5+qC2vme/A5+ZPjl1n3nUs=;
        b=kB1ninEymWdJxbt9IfA5xCScEjDvVSQIznqZWdUAyXew0h108UHQTiIqiaNPgW0lWz
         aB+VwrLdaKZohiJuFQudJ/aj0rzPhu0c0zwkCf0RGGWMAGucKUlWaf1Tchdu2zJd7SEU
         LYE4PSkhiVnZtKbXruGFk+K4Ak9K7yZP805yjLwdmYLjPgpMWWaBAaXGP7+S2ESjgkH6
         9MeGgHXTd8w5U0nzQ7uYuetuyeWyoZnyQKMhBZdPIn5AVhqINuKtz8wfCXq7v0TqYLOU
         0Y+cVVrwoaPuAA5mZ58Fi0ka/HuUtrKAHeeCp2MyHXdScgD3av49KaWnVyYk5+1Yrlgz
         optQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720129; x=1798324929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3fxo2sdM4Rs6gV4NV+Kz5+qC2vme/A5+ZPjl1n3nUs=;
        b=0qQFnVNCf0CzBRS6MX5CC/2yQ4ZPgZPAZptXCdHThkGZ7yg0/auK28Y9EMiDpyvLUP
         vlv/qgzrRnbTYe0C7aYM2Fh/+Oh61UBIp512R2I18Bt81EVtKmj1b1abMziKUtYvWn3R
         zLuaVi+DCuJQHYqefrOVY/7iJlcKZgIvYYrJyKy1EiYBALNyYxj9yXu8Ybim3e4JwjMi
         i0yttikKSOFvAwBHjGxVLJlXGO/Mis1ltpsaWlchE1TLlkrV9+LcZu4Rp2hcVtmsr+IA
         ruuKCrkxpjS5XTL22xstL87grGGoPlIkPSvBQS95oXhWHXL4z1xBtcbO1nUOwXrQquiu
         FMvA==
X-Forwarded-Encrypted: i=1; AL+hErHiDEJmB/eq0FEHDggfGuPYtygrEjT+2OdwChrwsn8X8fuAt7wGnohmYRvvw8VlSwxSf9nGDcNV8G7GxTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCOaHGXw0CDNlkmV+8P5pSeh/AR551uUaoNk5UPq59PEAPLOa2
	k3f8vwFnndGofcyoY/e2PwWMwO7/5lj2n+R89Bzd0/YCRxgLlbeIdjZC
X-Gm-Gg: AZFdTZceShjZrXQHTgOhlrwO7TYoqyAmZs2fqk67Hb14t8FmbdSaVNs7EDcLCBhmzMY
	TIv1xMhsFlYAjPK3X4/x9mqWY4hsItCkS4uZtrrgUt4nhuZlwW9vDmxfr/lOPe8F2WdvrkdDAJo
	QRXZUu410W0oS6B455m9uxfljdrfBOWvFQtdmYpyFRq2vnpRm3HZPB86fq3G7TqnAN2QBc1A9jc
	ltrlx5UZWfvSl81ZkUGBa6Lty1xIoCBxLYPXBdyaFK0L/u/odBu7x89U1Ug1ZDsjVzCEdDMFjR9
	cq2zuWtmiVDzTWbi/iYpdVy87zDU77JoDFvt/O6WOIK4hI75hW4DbsAcsRD4RAY1QwL0vdWsBDO
	Fmck6dxLqWWs3ZN6CEocNDYmc9QyZGD40jbI7YoEnC5NwLqr7O1hw9aNWLFZO588iLawv0VOcDh
	fGKZz37YCDBC8kWWPFnECXVeful1T0OS8Yii+mge36ghG+Rc0F9oA+I0nw4y8TzSh+jFlJvFGAC
	GFq+A6opogp7D8oduVYhmFQufDkeadUxmx4v1z8v9/dg37LLdqVehp5ZylU1+4z9mFgSfxNfTmO
	V18kyoofAyErgFctGD5XMTL84lHwmYgaxX42XiBSGPhg4DujdN8gi2HvxE07xyc2pWrR1LdkksZ
	wIGb0duU/oX2UnAhc4mQfP0DJcxZIlWzDns+WTCrP6qkG6wq/7gpXnN+I+7KgHEbrsIUJix/T/c
	CyTeIKNcjdd8vbxxUgAqIivQ4F67uBI4cFTX/UDigFstfWjJp4kHmDLYhZfzX9vIlYIXLD94cOH
	eeT
X-Received: by 2002:a05:6870:c2a2:b0:50a:bb0e:4f19 with SMTP id 586e51a60fabf-51219ece890mr2258258fac.4.1797720129350;
        Sat, 19 Dec 2026 14:42:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:50 -0700
Subject: [PATCH v5 19/25] clk: send abort notifications when a parent
 change is vetoed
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-19-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Russell King <linux@armlinux.org.uk>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

When a notifier vetoes clk_set_parent(), notifiers that prepared for the
new rate never learn that the parent stayed the same. For example, the
Cadence I2C notifier programs its dividers before a rate increase and
uses ABORT_RATE_CHANGE to restore them. The caller also gets a positive
notifier result instead of a negative errno.

When the provider's set_parent() fails after PRE, recalculating rates
before ABORT uses any temporary dividers installed by the notifiers.
The callbacks then receive incorrect rate pairs and the core caches a
rate that can remain wrong after the callbacks restore their dividers.
The recalculation also overwrites each clock's last requested rate
with its current rate. If a child is running at a temporary maximum,
lifting the limit then leaves it at that maximum instead of restoring
the rate its consumer requested.

Record each notified clock and its current and proposed rates before
calling PRE. A notifier can select a temporary divider, so recalculating
the proposed rate on abort could turn an increase into an apparent
decrease. Keep these records separate from the rates staged by
clk_set_rate().

Keep stopping PRE at the first veto. Remove each record when the
provider change completes. On a veto, unwind the pending records in
PRE order, including the vetoing clock, then return -EBUSY without
changing cached or requested rates. If the provider fails, use the
same saved rates for ABORT, then recalculate the restored subtree
without sending another notification or replacing the requested
rates. Only a successful switch should update those requests.

As on the rate-change path, each ABORT chain starts at its head, so
a callback after the veto on the same clock can receive ABORT without
having seen PRE.

Reserve the first change record under the prepare lock alongside
the notifier chain. Ordinary parent changes, including orphaning
children, then need no allocation. A nested change gets a separate
GFP_NOWAIT record if the first one is busy. If allocation fails,
unwind only the notifications already made for that change and
return -ENOMEM.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Fixes: cb1b1dd96241 ("clk: Set req_rate on reparenting")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 167 +++++++++++++++++++++++++++++++++++-----------------
 include/linux/clk.h |   8 ++-
 2 files changed, 118 insertions(+), 57 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 69872f2f9bf3..6b976a6a86b6 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -64,6 +64,15 @@ struct clk_parent_map {
 	int			index;
 };
 
+struct clk_notifier_change {
+	struct list_head node;
+	struct clk_notifier_change *outer;
+	const struct clk_notifier_context *context;
+	struct clk_core *core;
+	unsigned long old_rate;
+	unsigned long new_rate;
+};
+
 /**
  * struct clk_core - The internal state of a clk in the clk tree.
  * @name:              Unique name of the clk for identification.
@@ -104,6 +113,7 @@ struct clk_parent_map {
  * @child_node:        Node for linking as a child in the parent's list.
  * @hashtable_node:    Node for hash table that allows fast clk lookup by name.
  * @clks:              All of the clk consumers registered.
+ * @notifier_change:   Saved rates for the innermost PRE notification.
  * @notifier_count:    Number of notifiers registered for this clk.
  * @dentry:            DebugFS entry for this clk.
  * @debug_node:        DebugFS node for this clk.
@@ -147,6 +157,7 @@ struct clk_core {
 	struct hlist_node	child_node;
 	struct hlist_node	hashtable_node;
 	struct hlist_head	clks;
+	struct clk_notifier_change *notifier_change;
 	unsigned int		notifier_count;
 #ifdef CONFIG_DEBUG_FS
 	struct dentry		*dentry;
@@ -1880,16 +1891,18 @@ EXPORT_SYMBOL_GPL(clk_round_rate);
 
 /* The prepare lock serializes changes, but permits nesting by its owner. */
 struct clk_notifier_context {
-	const struct clk_notifier_context *parent;
+	struct clk_notifier_context *parent;
+	struct list_head pending;
 	u64 cookie;
 };
 
-static const struct clk_notifier_context *clk_active_change;
+static struct clk_notifier_context *clk_active_change;
 static u64 clk_change_cookie;
 
 static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 {
 	lockdep_assert_held(&prepare_lock);
+	INIT_LIST_HEAD(&ctx->pending);
 	ctx->parent = clk_active_change;
 	ctx->cookie = ++clk_change_cookie;
 	if (!ctx->cookie)
@@ -1897,11 +1910,6 @@ static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
 	clk_active_change = ctx;
 }
 
-static void clk_notifier_end_change(const struct clk_notifier_context *ctx)
-{
-	clk_active_change = ctx->parent;
-}
-
 bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
 			      const struct clk_notifier_data *data)
 {
@@ -1985,6 +1993,67 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	return ret;
 }
 
+/* Save the proposal before PRE callbacks can change dividers or parents. */
+static int clk_notify_pre(struct clk_core *core, unsigned long new_rate)
+{
+	struct clk_notifier_change *change = core->notifier_change;
+
+	if (change->context == clk_active_change)
+		return -EBUSY;
+
+	if (change->context) {
+		/* A nested change must leave the enclosing proposal intact. */
+		change = kmalloc_obj(*change, GFP_NOWAIT);
+		if (!change)
+			return -ENOMEM;
+		change->outer = core->notifier_change;
+		core->notifier_change = change;
+	}
+
+	change->core = core;
+	change->context = clk_active_change;
+	change->old_rate = core->rate;
+	change->new_rate = new_rate;
+	list_add_tail(&change->node, &clk_active_change->pending);
+
+	if (__clk_notify(core, PRE_RATE_CHANGE, change->old_rate,
+			 change->new_rate) & NOTIFY_STOP_MASK)
+		return -EBUSY;
+
+	return 0;
+}
+
+static void clk_notify_complete(struct clk_core *core, unsigned long msg,
+				unsigned long old_rate, unsigned long new_rate)
+{
+	struct clk_notifier_change *change = core->notifier_change;
+
+	/* A standalone reparent POST cannot complete an enclosing change. */
+	if (change->context == clk_active_change) {
+		list_del(&change->node);
+		if (change->outer) {
+			core->notifier_change = change->outer;
+			kfree(change);
+		} else {
+			change->context = NULL;
+		}
+	}
+
+	__clk_notify(core, msg, old_rate, new_rate);
+}
+
+static void clk_notifier_end_change(struct clk_notifier_context *ctx)
+{
+	struct clk_notifier_change *change, *tmp;
+
+	/* Vetoed parent changes have no provider completion. */
+	list_for_each_entry_safe(change, tmp, &ctx->pending, node)
+		clk_notify_complete(change->core, ABORT_RATE_CHANGE,
+				    change->old_rate, change->new_rate);
+
+	clk_active_change = ctx->parent;
+}
+
 /**
  * __clk_recalc_accuracies - recalculate all accuracies in the clk subtree
  * @core: first clk in the subtree
@@ -2089,12 +2158,9 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 	if (update_req)
 		core->req_rate = core->rate;
 
-	/*
-	 * ignore NOTIFY_STOP and NOTIFY_BAD return values for POST_RATE_CHANGE
-	 * & ABORT_RATE_CHANGE notifiers
-	 */
+	/* ignore NOTIFY_STOP and NOTIFY_BAD for POST_RATE_CHANGE */
 	if (core->notifier_count && msg)
-		__clk_notify(core, msg, old_rate, core->rate);
+		clk_notify_complete(core, msg, old_rate, core->rate);
 
 	hlist_for_each_entry(child, &core->children, child_node)
 		__clk_recalc_rates(child, update_req, msg);
@@ -2330,49 +2396,29 @@ static int __clk_set_parent(struct clk_core *core, struct clk_core *parent,
 	return 0;
 }
 
-/**
- * __clk_speculate_rates - speculate all rates in the clk subtree
- * @core: first clk in the subtree
- * @parent_rate: the "future" rate of clk's parent
- *
- * Walks the subtree of clks starting with @core, speculating rates as it
- * goes and firing off PRE_RATE_CHANGE notifications as necessary.
- *
- * Unlike __clk_recalc_rates, __clk_speculate_rates exists only for sending
- * pre-rate change notifications and returns early if no clks in the
- * subtree have subscribed to the notifications.  Note that if a clk does not
- * implement the .recalc_rate callback then it is assumed that the clock will
- * take on the rate of its parent.
- */
-static int __clk_speculate_rates(struct clk_core *core,
-				 unsigned long parent_rate)
+static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_rate)
 {
 	struct clk_core *child;
 	unsigned long new_rate;
-	int ret = NOTIFY_DONE;
+	int ret;
 
 	lockdep_assert_held(&prepare_lock);
 
 	new_rate = clk_recalc(core, parent_rate);
 
-	/* abort rate change if a driver returns NOTIFY_BAD or NOTIFY_STOP */
-	if (core->notifier_count)
-		ret = __clk_notify(core, PRE_RATE_CHANGE, core->rate, new_rate);
-
-	if (ret & NOTIFY_STOP_MASK) {
-		pr_debug("%s: clk notifier callback for clock %s aborted with error %d\n",
-				__func__, core->name, ret);
-		goto out;
+	if (core->notifier_count) {
+		ret = clk_notify_pre(core, new_rate);
+		if (ret)
+			return ret;
 	}
 
 	hlist_for_each_entry(child, &core->children, child_node) {
-		ret = __clk_speculate_rates(child, new_rate);
-		if (ret & NOTIFY_STOP_MASK)
-			break;
+		ret = clk_notify_parent_change(child, new_rate);
+		if (ret)
+			return ret;
 	}
 
-out:
-	return ret;
+	return 0;
 }
 
 static void clk_calc_subtree(struct clk_core *core, unsigned long new_rate,
@@ -3073,27 +3119,30 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 	if (ret)
 		return ret;
 
-	/* propagate PRE_RATE_CHANGE notifications */
 	clk_notifier_begin_change(&ctx);
-	ret = __clk_speculate_rates(core, p_rate);
-
-	/* abort if a driver objects */
-	if (ret & NOTIFY_STOP_MASK)
-		goto runtime_put;
+	ret = clk_notify_parent_change(core, p_rate);
+	if (ret)
+		goto end_change;
 
 	/* do the re-parent */
 	ret = __clk_set_parent(core, parent, p_index);
 
-	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {
-		__clk_recalc_rates(core, true, ABORT_RATE_CHANGE);
-	} else {
-		__clk_recalc_rates(core, true, POST_RATE_CHANGE);
-		__clk_recalc_accuracies(core);
+		/*
+		 * Let ABORT restore temporary dividers before refreshing the
+		 * rate cache. The parent didn't change, so keep the requests.
+		 */
+		clk_notifier_end_change(&ctx);
+		__clk_recalc_rates(core, false, 0);
+		goto runtime_put;
 	}
 
-runtime_put:
+	__clk_recalc_rates(core, true, POST_RATE_CHANGE);
+	__clk_recalc_accuracies(core);
+
+end_change:
 	clk_notifier_end_change(&ctx);
+runtime_put:
 	clk_pm_runtime_put(core);
 
 	return ret;
@@ -4483,6 +4532,7 @@ static void __clk_release(struct kref *ref)
 	}
 
 	clk_core_free_parent_map(core);
+	kfree(core->notifier_change);
 	kfree_const(core->name);
 	kfree(core);
 }
@@ -4992,6 +5042,15 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	if (!cn)
 		goto out;
 
+	/* Ordinary changes, including orphaning, must not allocate. */
+	if (!clk->core->notifier_change) {
+		clk->core->notifier_change = kzalloc_obj(*clk->core->notifier_change);
+		if (!clk->core->notifier_change) {
+			kfree(cn);
+			goto out;
+		}
+	}
+
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
diff --git a/include/linux/clk.h b/include/linux/clk.h
index 46cd175c8bfa..30c3d2d60f74 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -30,8 +30,9 @@ struct of_phandle_args;
  *
  * ABORT_RATE_CHANGE: called if the rate change failed for some reason
  *     after PRE_RATE_CHANGE.  In this case, all registered notifiers on
- *     the clk will be called with ABORT_RATE_CHANGE. Callbacks must
- *     always return NOTIFY_DONE or NOTIFY_OK.
+ *     the clk will be called with ABORT_RATE_CHANGE, even if an earlier
+ *     notifier stopped PRE_RATE_CHANGE before their turn. Callbacks must
+ *     undo only preparations they made and return NOTIFY_DONE or NOTIFY_OK.
  *
  * POST_RATE_CHANGE - called after the clk rate change has successfully
  *     completed.  Callbacks must always return NOTIFY_DONE or NOTIFY_OK.
@@ -67,7 +68,8 @@ struct clk_notifier {
  *
  * For PRE_RATE_CHANGE, @old_rate is the current rate and @new_rate is
  * the proposed rate. For POST_RATE_CHANGE, @old_rate is the previous
- * rate and @new_rate is the resulting rate.
+ * rate and @new_rate is the resulting rate. For ABORT_RATE_CHANGE, both
+ * rates are the same as in PRE_RATE_CHANGE.
  */
 struct clk_notifier_data {
 	struct clk		*clk;

-- 
2.53.0

