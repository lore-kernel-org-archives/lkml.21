Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214652;
	b=oLzAHaqaHKOBWm3R9PyAvol7G/x2FFf/TfC0zx0OCNBat/O80dFiicQ7WWu6kYWEGXFv
	 537rgOpMJkWQUUcJIPnNX3rW5n5Pt3a86lMlN4Jpn89QT254w89xZHKy0OBjfUDq7H231
	 TnSDnkzm//TYbHiptst3NbH2Auk0WM9nZZXPKrAJ0bwBgMrxkd1lI4M5Ob1+hNK6tWcSY
	 VxsFEL+eKGYT/q2EqGDyPTL8b4KMCUHydnyIPp/JvTQvJ8MsB9Dq3ohboIlcI0lGXvKH1
	 SaCuO4ZzYhGSDz9az4PC6isFuXQcr2NQscQBX4cDQkLXDCwKmLoI/R0y+C0udO3HlkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
	b=AjSW9RXc+WL9MEZ2IVvvQ8KEH9C6i0iSQQsakKvIijij5IwDFWvkqfp8FBnO28b/3IvR
	 ZVF7ncUUVJ5yFOh6auoScoGfKv0owc9LAJEKdSTLBNF+VbKj+eekgG38DI7nkCCj3guvb
	 cxabWSgVYlVG8c6LuyRErDyC9tWD2hakGXv7TQ0Vrjtm1MXg2H6ivtz+4mHb4aSsCIwmG
	 m1OEoshxUXD8+56797e7TXePZ2X9fhgvuUH14X393GnSVRLYK/VV5UMWFYcZ8wvKoE/Qz
	 /Ywuv/4nECDx3cOrx83rnGEai8uZixLr1gngiTdH/LrlYMHWatfy0gnmnbwwpW7YtBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxIoKzGI;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB5160A260B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB5160A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxIoKzGI
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d3dc583029so1588925fac.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214651; x=1797819451; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
        b=mxIoKzGIgyOWxmfYaTn0UNh8dtwr1Wgx13OkSOPhCvFM7rFcM72AiHytY2nd+tRShX
         z+3HfkKXYOnk8/MFmwgLTIYfLbYc4RqcJRa8CbjbhysXd2ynn/2xKBSkZQX4YetA05iq
         NovTzBszpFZ4ZXKYSd47XpXzFESQ0+vqDzRi6mdR0drgLi/aGawgneewdJKYaMbUGCqS
         wg08VDdwGpBgJh5M4NCFEzmFe6DGayqQuGfHW5vuQWSidBBk/nN3AZ6aIbFfC+dgHRdg
         p7G3CU1ZKNRKzGhyMvYSwlZwftfk3n2zF4PdGe+0jNLWNjbIzizHRSwcVfTpD6b4LC6n
         08eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214651; x=1797819451;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
        b=AfAANEZrrdxhxAW21H5WVdq+EPtVhupEBdVrZxiXUbbpwtXORXl0MgtNg6AtbSVvr6
         im86hGqalPJWodSfhe3zQjkfl0UaCDGvqK6QratbpIvivV9bXdO/MzMu9JgUj6CwCKf8
         M2/e9sxMGLzKd5zx7opVOkYfTTmqu/XIokyA7VOyp9LMxNZjicPcrB+j7ZWjTnDBdVnv
         dBHhV7mviXdlPxWipzu2FYemnzyrNV3WV9HqNdDtcWFeMSmeDx63y9gWE5YkW42EMVEo
         DoyvlDPt2vIvVhK2pf50/6lHZjxAHNXh43bYdAYwz38JI/DPUZDm5qePTa6ItIacQHps
         OuWw==
X-Forwarded-Encrypted: i=1; AL+hErGrJKSLLjM6cocIjq36oX35Xdbnwn2y17myToQT8FA+OEADFHaLu+mV0J4D5Fqno7C1mg1R1S8Mmdc42XM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0NIJARipGR1P07+hJHG+a3f437ee7O3r+cJV6U+zzGhejGSZH
	B8VfAfSLhdq2EUJrjC37X0n/iLg8bhtC6JXX2p3DuSJ0wn3I9SVye74B
X-Gm-Gg: AZFdTZeOlSV5qNSZUk/RWTBogKXWJ1xDILH0D5MdBhFoLZH8aMHj/onxvKH67RPJ2EK
	czc6QFr/6uoYsGKC60/d8pbupjZ9Q0raezlsXdmySdVZg/f8rGaF0uC/4gEbAU2reXqqrp8k/0G
	r1YT6ZC1k7OJTT4BJVVKeKaSxKrUHQd+e3R9vZEEr1LrgrlraBvT8yNLddaAoss1jSxN+/MTtae
	LzZcWyhed0N75L/j516bHgxYHOLSbAhfDZMbo/ZKt98J/f45D8UO8j+fmKLShYzFI9YQ+umktDY
	CUa6W95s8rxKchVBV9tYCHpBCMKKOygDk/OfFX3xcYe5hZv8ZH6PKDUaR08als91i/MtCJwJUPc
	tp6gPisSus23t3GW0q42imblunvDN4ouwnYDQu7Pv4PWTSwdQ1baD7jOvieZwpsjCqu0vf9J+Zx
	05tckzFXmI47Zx/8m/wLltjM/yzNv6omgW+yddPBysk7H796i4mE5puQi+sa7br4r/hXmVOg96w
	o6whm7E81QLFEHsGVqDZ1fX5kPFA9UhjQYGQeijhk3b0mSzKZeSyFBBsj+wq8afGidYJL55Gs2S
	UZOyi1WSvPCFM+hRM+jozOhorWXAMzdZ2AlNatK38UJCgieElUoh07J/qILmOStQ7pz3WQiajbS
	bMdF5AC85jeOkmBCskGlUj3jCgU5e/ly1ySbA0Oh3CXEipQ2bNvKh+p1ZOwZza1RKba/CyGTDYm
	lzC7Yqgdb5rxBD7QRs1nHwBC09/i8+oHd5nFvMR9CQk/AVx1WJSjz51cNERUPrSRzwRFCbbk9zd
	Ks=
X-Received: by 2002:a05:687c:4083:b0:4a7:9509:a937 with SMTP id 586e51a60fabf-4fef594945cmr4973184fac.56.1797214651130;
        Sun, 13 Dec 2026 18:17:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:30 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:02 -0700
Subject: [PATCH v3 03/19] clk: let notifiers match completion to their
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-3-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

Cc: Russell King <linux@armlinux.org.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

