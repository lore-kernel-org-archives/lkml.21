Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506100;
	b=gj3VgwaKv4++mRpOX4vK3Lw920VBX28RGIEBPvlk4feYvi8xpt+o8qGH4x3HxUOc2xo1
	 u5sPNsc3O8oK7bvS1N0+0Muattdia0L7Eb5MnOueqPnhwRdDtAu9/2PYDzW9s/VQue55w
	 DIWnMnQZUAb0SFI37eaCvmfkavsdX77Ynb99gOrQ7JegskwDgON5et80dRXor+or0T7RW
	 Fr1+IZwMo7zU00hV+G3oO4RPVqOEDIJgD9Hssp0EFlOcKO6i1N8dIktAEvvK9oXdDqJd1
	 ptdboq/UafR0jaNiEGXRiUm9b0RrIN4SKD+gUB8TfRA/pLbzG0bYtNUub07nkhxudLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LdaUL1nDkawXLWpHxGAPNdsYa4cj3TEQubmZzdpAhFk=;
	b=5Heh51bVPou7AMaVNb6XTfcXH5UqcEHWI3obIXnkm+d2Eil9sof27A7th63htomLL6TW
	 QbktoUeWSa9c4c5oSvMMN6dxdMrdB8kycYM888DroRc98zM2SGwjQ0aRicZb2HGAPx+T4
	 QjQqkpGwxaeSsmtLqSm2yy2Mv8T9Jx8inOxXG9Ai2EEiUuaQQsSRecr04SIx1/zVoxWqr
	 rLbXr/FeKWFFhkyooPxmXRgl7HPoNHRElY2jyVOaqd/IY5J9wFD2hHlaK8q55qYkSYH+E
	 10xBbn7EsqMhSad9J0WN3Uh0ULzsndfzf0MwOIEY+b4WOPkRZdmeGATKW+8q9gZcmxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0d9KDRw;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9CF606A685
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9CF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0d9KDRw
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71e022635e7so2914242eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798506099; x=1799110899; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LdaUL1nDkawXLWpHxGAPNdsYa4cj3TEQubmZzdpAhFk=;
        b=z0d9KDRwLJdcSqtwqMj7Ke4JVDv5/4m/N185qMzbv6SVwTrSEiP8UqqFcW6eo9/jhx
         bZyx+oh1OXa7A30NWycznTkwiU9WNAZhZCLQ1gY0dSDgTjuVIDjYvs3WDM2HdifG/tAH
         vHHDWVGn5JU8lUdOrkpsA91KrnUJ0PEGSPn6kkCWnVaT+ISiB4Ewd49gMif0U0BeeDfi
         SIzrMclmilUawn4C3ZStxFvOmLM3xjPqWcVKcgIKhjNXJcZWvEVA9dZc2iR+CGWoMg55
         tsiYinXFjj0zPWYJ4x4MWgm63rQD4aJ7SojH8I2u139vnZEMCE5wmGjq9TXcaz3mBon4
         t/Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506099; x=1799110899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LdaUL1nDkawXLWpHxGAPNdsYa4cj3TEQubmZzdpAhFk=;
        b=TTXALD0EsAuP6q+lUzq7Mh1BRUc5iqE1UMOYnUhkVr83Ftmpo+TRH+yrVsQ7eUtbFD
         cECcVWuksGisRlbOWZyPtcfO2VkU1rWpl7XFtGsQbcXdl2heOv3bmLUC4DnqA4Mnm8wh
         dpePSt9VJ6xI6O3PiNL/1/1vH089RmC1LCZoMqrPso5rzgPhtss6Iyozsd0nnyCjq2/V
         SDTy7aiGqyqGgy9Xg5mtLqfZzU6ESsAIhgplqxKadrqVWHHnGbhJc3Nl8IJVU3KTZ1hZ
         CD7hBB2Yflj+4ZTH2TN469fMVYU3Qs0eQksuGDh2HVWj5zBywPrKFvfZ9gKXI1WHPOoA
         q8yg==
X-Forwarded-Encrypted: i=1; AL+hErHisssd6TTKsJ6ht80KFs/LILaJ9qt0I3hfOxSew4TcpBE1jfpDAXM4pR7RxqqDF4XwuO3GTwaN56PTpMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtHUEme+8C4IO6rlCp7ZdTcAeRvZc510G0Vje2jkgYXRAHeDCf
	ONqaBauk8dUzWy1TsiUT+NLM+WGkY1NTDTeEN/psteAbFFOm/EZMJN+9
X-Gm-Gg: AZFdTZc80ouxktaP7Ra5WxVYzf5yui2kBYkqfZBOzURH+MCPWPjIzYdfVxJnWdmhNgK
	Rvs2iMIfwOh+Zc049vZWH/5wdo7xznbc87DXKrpluC3c/IKF7vns1DZUAf7c8KX+Re6EG+sNM5/
	ucBz0ggXn0FvE1SxYiyIsJo+W3AgprN/MByX7RurKV2dxjbgHqmw+sakKnEAufZZo3BY1LhU1xb
	VfwNl0oASZwN8HH2qzTBbVlqvg5NlfJ9TghqLFPNUyFK2V/ogKkFu9gnyf3EdKG+GtF8GnCpgFe
	MHQnkg/ByEe/cyn3I2X91szSRjnSRlKWQP1dMI26A/eZFHcRIUrpzhBcCfWgkD6INtMMd47YmQW
	Y5CvVQ37TS5tT1OhgEZfaSDLQuam86dNb83SjaEXAi5Hh2M0cZrs3aRqtyuqm6QrQr9MUmAMlkt
	8IUxra0tSyY0m4L4DYpX4cLFaUkP3Mi3anwL45aYfC2ET0fYFSPYXTdjnU0Vf/ETXhKYB9za38p
	9B/Fv6xgiFERpvfwc8UB8oTFTvnebtVYa4qHeLeikwMsjp4YABlfEuuApgcZwvNi+kCaHopS1r+
	HfI0Zv22f9I7TFaGzFuxW5cM1HZJiv7gJbSuGHapFYdDidAj7abiTxeePENSjiO0f9EcB2P3+68
	rVm6z0AK8xMupuUjSEGq80pJnqOfiS+ocSsWifBEZM516Vxvgixyetjq0d3RTEM0u9J4Uk6KIJB
	y9g3pn76pjVep1iFbEMYVnY+c4E48csBfONP2zSJU8unuMQ+qMihUXxWAtLFj11Z3LD0cAoTDC+
	rI/
X-Received: by 2002:a05:6820:1785:b0:71a:f1f3:55a6 with SMTP id 006d021491bc7-73ac44d1488mr16610770eaf.18.1798506098901;
        Mon, 28 Dec 2026 17:01:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:01:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:10 -0700
Subject: [PATCH v6 03/25] clk: let notifiers match completion to their
 preparation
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
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-3-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

A PRE notifier may veto before its peers have run, but ABORT starts
again at the head of the chain. A driver which has to save hardware
state or hold a lock across the change cannot infer from ABORT alone
whether it prepared. A per-driver boolean is also ambiguous: a
nested change may be aborted while the outer preparation is live.

Identify each synchronous clock change under the prepare lock. Let
interested callbacks reserve a zero-initialized guard after validation
and release it only on completion of that same change. Reject a second
reservation while its owner is on the active call stack, including
nested requests for identical rates. Give an unsolicited reparent POST
its own context. Document the previous and resulting rates passed to
POST. Notifier ordering and return values are unchanged.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Russell King <linux@armlinux.org.uk>
---
 drivers/clk/clk.c   | 75 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/clk.h | 68 +++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 139 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..305119655933 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1878,6 +1878,69 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
 }
 EXPORT_SYMBOL_GPL(clk_round_rate);
 
+/* The prepare lock serializes changes, but permits nesting by its owner. */
+struct clk_notifier_context {
+	const struct clk_notifier_context *parent;
+	u64 cookie;
+};
+
+static const struct clk_notifier_context *clk_active_change;
+static u64 clk_change_cookie;
+
+static void clk_notifier_begin_change(struct clk_notifier_context *ctx)
+{
+	lockdep_assert_held(&prepare_lock);
+	ctx->parent = clk_active_change;
+	ctx->cookie = ++clk_change_cookie;
+	if (!ctx->cookie)
+		ctx->cookie = ++clk_change_cookie;
+	clk_active_change = ctx;
+}
+
+static void clk_notifier_end_change(const struct clk_notifier_context *ctx)
+{
+	clk_active_change = ctx->parent;
+}
+
+bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+			      const struct clk_notifier_data *data)
+{
+	const struct clk_notifier_context *ctx;
+
+	lockdep_assert_held(&prepare_lock);
+	if (guard->cookie) {
+		for (ctx = data->context; ctx; ctx = ctx->parent)
+			if (ctx->cookie == guard->cookie)
+				return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_is_prepared);
+
+bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+			  const struct clk_notifier_data *data)
+{
+	if (!data->context || clk_notifier_is_prepared(guard, data))
+		return false;
+
+	guard->cookie = data->context->cookie;
+	return true;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_prepare);
+
+bool clk_notifier_complete(struct clk_notifier_guard *guard,
+			   const struct clk_notifier_data *data)
+{
+	lockdep_assert_held(&prepare_lock);
+	if (!data->context || guard->cookie != data->context->cookie)
+		return false;
+
+	guard->cookie = 0;
+	return true;
+}
+EXPORT_SYMBOL_GPL(clk_notifier_complete);
+
 /**
  * __clk_notify - call clk notifier chain
  * @core: clk that is changing rate
@@ -1901,6 +1964,7 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 
 	cnd.old_rate = old_rate;
 	cnd.new_rate = new_rate;
+	cnd.context = clk_active_change;
 
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
@@ -2575,6 +2639,7 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 static int clk_core_set_rate_nolock(struct clk_core *core,
 				    unsigned long req_rate)
 {
+	struct clk_notifier_context ctx;
 	struct clk_core *top, *fail_clk;
 	unsigned long rate;
 	int ret;
@@ -2602,6 +2667,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		return ret;
 
 	/* notify that we are about to change rates */
+	clk_notifier_begin_change(&ctx);
 	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
 	if (fail_clk) {
 		pr_debug("%s: failed to set %s rate\n", __func__,
@@ -2616,6 +2682,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 
 	core->req_rate = req_rate;
 err:
+	clk_notifier_end_change(&ctx);
 	clk_pm_runtime_put(core);
 
 	return ret;
@@ -2920,9 +2987,14 @@ static struct clk_core *__clk_init_parent(struct clk_core *core)
 static void clk_core_reparent(struct clk_core *core,
 				  struct clk_core *new_parent)
 {
+	struct clk_notifier_context ctx;
+
 	clk_reparent(core, new_parent);
 	__clk_recalc_accuracies(core);
+	/* This standalone POST does not complete an enclosing PRE. */
+	clk_notifier_begin_change(&ctx);
 	__clk_recalc_rates(core, true, POST_RATE_CHANGE);
+	clk_notifier_end_change(&ctx);
 }
 
 void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
@@ -2956,6 +3028,7 @@ EXPORT_SYMBOL_GPL(clk_has_parent);
 static int clk_core_set_parent_nolock(struct clk_core *core,
 				      struct clk_core *parent)
 {
+	struct clk_notifier_context ctx;
 	int ret = 0;
 	int p_index = 0;
 	unsigned long p_rate = 0;
@@ -2995,6 +3068,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		return ret;
 
 	/* propagate PRE_RATE_CHANGE notifications */
+	clk_notifier_begin_change(&ctx);
 	ret = __clk_speculate_rates(core, p_rate);
 
 	/* abort if a driver objects */
@@ -3013,6 +3087,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 	}
 
 runtime_put:
+	clk_notifier_end_change(&ctx);
 	clk_pm_runtime_put(core);
 
 	return ret;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index c4c55c91cb83..46cd175c8bfa 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -15,6 +15,7 @@
 
 struct device;
 struct clk;
+struct clk_notifier_context;
 struct device_node;
 struct of_phandle_args;
 
@@ -62,16 +63,22 @@ struct clk_notifier {
  * @clk: struct clk * being changed
  * @old_rate: previous rate of this clk
  * @new_rate: new rate of this clk
+ * @context: private to the clock framework
  *
- * For a pre-notifier, old_rate is the clk's rate before this rate
- * change, and new_rate is what the rate will be in the future.  For a
- * post-notifier, old_rate and new_rate are both set to the clk's
- * current rate (this was done to optimize the implementation).
+ * For PRE_RATE_CHANGE, @old_rate is the current rate and @new_rate is
+ * the proposed rate. For POST_RATE_CHANGE, @old_rate is the previous
+ * rate and @new_rate is the resulting rate.
  */
 struct clk_notifier_data {
 	struct clk		*clk;
 	unsigned long		old_rate;
 	unsigned long		new_rate;
+	const struct clk_notifier_context *context;
+};
+
+/* Zero-initialize one guard per notifier that holds state across a change. */
+struct clk_notifier_guard {
+	u64 cookie;
 };
 
 /**
@@ -91,6 +98,41 @@ struct clk_bulk_data {
 
 #ifdef CONFIG_COMMON_CLK
 
+/**
+ * clk_notifier_is_prepared - check for an outstanding preparation
+ * @guard: the notifier's guard
+ * @data: current callback data
+ *
+ * Return: true if this notifier owns state for the current change or one
+ * of its enclosing changes. Only use the guard helpers from the callback.
+ */
+bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+			      const struct clk_notifier_data *data);
+
+/**
+ * clk_notifier_prepare - reserve a notifier's state for this change
+ * @guard: the notifier's guard
+ * @data: PRE_RATE_CHANGE callback data
+ *
+ * Call after validation and before changing state.
+ *
+ * Return: true on success, false if a change is already being handled.
+ */
+bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+			  const struct clk_notifier_data *data);
+
+/**
+ * clk_notifier_complete - release a matching PRE_RATE_CHANGE reservation
+ * @guard: the notifier's guard
+ * @data: current callback data
+ *
+ * Call on POST or ABORT, or before vetoing a failed preparation.
+ *
+ * Return: true only for the change for which this notifier prepared.
+ */
+bool clk_notifier_complete(struct clk_notifier_guard *guard,
+			   const struct clk_notifier_data *data);
+
 /**
  * clk_notifier_register - register a clock rate-change notifier callback
  * @clk: clock whose rate we are interested in
@@ -247,6 +289,24 @@ void clk_restore_context(void);
 
 #else /* !CONFIG_COMMON_CLK */
 
+static inline bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
+					    const struct clk_notifier_data *data)
+{
+	return false;
+}
+
+static inline bool clk_notifier_prepare(struct clk_notifier_guard *guard,
+					const struct clk_notifier_data *data)
+{
+	return false;
+}
+
+static inline bool clk_notifier_complete(struct clk_notifier_guard *guard,
+					 const struct clk_notifier_data *data)
+{
+	return false;
+}
+
 static inline int clk_notifier_register(struct clk *clk,
 					struct notifier_block *nb)
 {

-- 
2.53.0

