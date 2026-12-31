Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678449;
	b=At5tyN0AsIJ3WRjKqWibdH+rgIMw1PhGCbxy16+NTPyJsLX1ziLr7OB0RBSlAlip9o0G
	 I0gW1vR3EpBoY9DKGgDdHTy+9wZIksiP4ta0HgCgyvCoJUYfHbNmkf0Dn7PWjcHp0HM4Y
	 vosdjPl1LmZHWXlRtJ1U59LcdWYwtRhtIJSrPRHOppemjNipM0niTfHhDy4HNXWSYxAdQ
	 UTQv8VH3u1avepRRoHeb4Cs74uOCT0//+U3xaZ0yQeR4VVlV2+JTugdCNKbMzZLjXeUUw
	 l/psG4HApbWE0j1g14l/0y8WWB4lmUmTsb2QgyhNxPJKNgWTUV1mjoXeemwHn97VgOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PfqP9y+Vxj6ZEhFIquAnEwaUARKgWaq805shLsUIAoY=;
	b=IiTmjOHbw5FH5bxXZUIqQjlA3ZaPRz18TMb81LgnnCHQOb5HmZo+ru6aBzsF6quLKvwN
	 4YudnIIZ2+LkBV0XNarp3tEh664Ned3+PsqM9XMLt7zI6K9rWNdF6Xo3LWJm52dc5U9U5
	 VusaxBsd6qvVVWfuI9kE5gW1MFGwLq0WZU/YSTYs7vaYvxARSfXGNYHlnyefDDPNqWu/6
	 gv4EpH7XtR8OUDYSIkXkOxy8hPUvikDLnn1O4SwlupIfNp4Si2RNE9A8edFdng6c+FR6p
	 cLeU+bgB3kfdZFE1N7DZz5DdIh+2Uj5ps1Ab8uFBVJK9KD4Du+cWtfQQJg6j4LXA2SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jB7ll0si;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76635606A697
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76635606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jB7ll0si
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-5876ee16bb9so3986898b6e.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678447; x=1799283247; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfqP9y+Vxj6ZEhFIquAnEwaUARKgWaq805shLsUIAoY=;
        b=jB7ll0sikwnxqNWFWzDx2SNhsygF1KBj7QSb6J1qdrYebWKz+nthTK6PAN5hSpR44r
         /rzRK8nHqY2H30edLqkK57d7t9oX4pE9GkONWt1sQv+v0DTSXPm/yKogP4rz7XhUuQdQ
         fEwj4RUFADA/oLN+VnEAKUcRI6AEdukMN1HL3MNbgOlXk0mmSWtwenbJYrJQNf7jG+fY
         RFJM1GpbFRVS5coab9ntwvV1OqB3FfhXcQnTdpDOwou6VTu73/fab0uMehMThQlHwkuu
         br62+iko4JL96Hc4iL5nwR08YgdOvSYAO7409l96ZzbHh/DQw99P01vsNCPiTu/PQvNw
         rNoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678447; x=1799283247;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfqP9y+Vxj6ZEhFIquAnEwaUARKgWaq805shLsUIAoY=;
        b=vwStQLGNdjFAKG4UBbDtziFK1L0wA+a4AQLFkj6sm83wXKuwn1TNVc9A+FtvcfUdCe
         5Jv4ohGfhfIHoqilAerL/2TX08wAjNP6RDP6Yr0uMXu8HX5Brx9E8cN091qUnpYhFn6Q
         7FFdSpnlPoq3kdJp0lbJO6G6HOMoS6WO9RI95NFfNVIH5sXBUvlwdf/sTf5bLAnPbKxk
         leI2n7eYEtwKc5IdvwjK8a/GWS0Jx8tkyBDM4AvMMjJptz+85HPIAkwwOUJFvyz3R4Fc
         YP03D8RUCObyH6tfILPqbRMeG+QMs1GSr0iKlCtVf8q5//yjW89dbQpcTrpzjaikXciG
         D0hA==
X-Forwarded-Encrypted: i=1; AL+hErFe6qFS+R3w8MizVuJP2ulXY0qSYVd1g/2TtllGLr+hGE4xqL4M6kbBLOl3CHvOruhjRUOoTBSI8IpFsx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHbM0xif62PzZX0tyET2pSq6evc5MNKfLf4HFnYzC4KYDQdOzq
	IIWBQG7AWq3y6XtYMotEM9nmBdPB8fJsJyMCcR0c0YfEWI7JqIUhcP88dLDruA==
X-Gm-Gg: AZFdTZcu0jLhzhlhDwY1UDi9ofWJaZq3f2HdhCP4aIiPrG+Pa9NyMOSLUv4EoQ2qXtB
	7xARJ6J0oP2aJpU1hbjN3oiGUqqvC5m/cB8PBnwQqrqiEueB9RwQ1mTXKFKL2A8nhWsXdJIQ/yB
	/HRVIogqUEIMYvCL08yMg4v7/RzP3Zfojkf7p2q5aIU7YT/Nz64pNyfVR0rrdQ0QEr8QEsXhTSs
	3AX2JAr6iVrnpGIRll1ZpRGlzyBVNHweMCtuOADzTZGQiF2YlTKx1uHZmIuZUakHwjQRPg4IrGU
	lxhuRhrRXkEoL3BEFu5J3rJYFCxLb8haBZN/LfSpKDVXuT4/UJ9RYJF8q67K5Jj4MuF18TEK1JT
	ozzemxsxmKyALPyTWoKWEfdBq24jPtKI5SJnnYkCq7m9HzUvBk5U5ao12Sh9gE3U+Mh6FJF3s3h
	nD3vj6Cfr3g55HJUh7IJ4SXy5gIayasgD+t5dEtXyQhddoQIaoIf4g6RavAhtnbNI2lGqFSVOIW
	ALDCQ4LMlAYMEjwbUCX06MyKGgZ8t4UDga/y3eEv+0OB9zQOta4rDv4uHtiY5kUhwt6ksT/IZTK
	YvfGTT4I0f5OAk7nMp5i0CL3qeVKyCppjavaSkmho8zZLvn468SJtxgajtSmKd7FFNCurOlY5tf
	/2/c8c9pQVjX52gCexhFaUNsHoSFlMTMdPL5X7mgqEuMlf4zBbRSu2ouTZlTbqJ4oW8lXNueK+r
	iS6aVfRYrPFeDhb8z785PcSrYCAH/9dzFIZT2Wk17vVfPKFPwiLYPaI38Lp8XTxoGC3pDctPY/o
	fDX
X-Received: by 2002:a05:6808:238a:b0:52b:7641:33a6 with SMTP id 5614622812f47-589a3ea2fd8mr25074721b6e.14.1798678447430;
        Wed, 30 Dec 2026 16:54:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:30 -0700
Subject: [PATCH v7 03/25] clk: let notifiers match completion to their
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-3-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
 drivers/clk/clk.c   | 78 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/clk.h | 68 +++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 142 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4f6396725057..ad4b61691f8a 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1878,6 +1878,72 @@ long clk_round_rate(struct clk *clk, unsigned long rate)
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
+	__must_hold(&prepare_lock)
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
+	__must_hold(&prepare_lock)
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
+	__must_hold(&prepare_lock)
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
@@ -1901,6 +1967,7 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 
 	cnd.old_rate = old_rate;
 	cnd.new_rate = new_rate;
+	cnd.context = clk_active_change;
 
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
@@ -2575,6 +2642,7 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 static int clk_core_set_rate_nolock(struct clk_core *core,
 				    unsigned long req_rate)
 {
+	struct clk_notifier_context ctx;
 	struct clk_core *top, *fail_clk;
 	unsigned long rate;
 	int ret;
@@ -2602,6 +2670,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		return ret;
 
 	/* notify that we are about to change rates */
+	clk_notifier_begin_change(&ctx);
 	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
 	if (fail_clk) {
 		pr_debug("%s: failed to set %s rate\n", __func__,
@@ -2616,6 +2685,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 
 	core->req_rate = req_rate;
 err:
+	clk_notifier_end_change(&ctx);
 	clk_pm_runtime_put(core);
 
 	return ret;
@@ -2920,9 +2990,14 @@ static struct clk_core *__clk_init_parent(struct clk_core *core)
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
@@ -2956,6 +3031,7 @@ EXPORT_SYMBOL_GPL(clk_has_parent);
 static int clk_core_set_parent_nolock(struct clk_core *core,
 				      struct clk_core *parent)
 {
+	struct clk_notifier_context ctx;
 	int ret = 0;
 	int p_index = 0;
 	unsigned long p_rate = 0;
@@ -2995,6 +3071,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 		return ret;
 
 	/* propagate PRE_RATE_CHANGE notifications */
+	clk_notifier_begin_change(&ctx);
 	ret = __clk_speculate_rates(core, p_rate);
 
 	/* abort if a driver objects */
@@ -3013,6 +3090,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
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

