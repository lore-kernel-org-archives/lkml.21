Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383553;
	b=yXPUA4EK5J3dYH5fPlTrqL4vs52YwrETJZulQd0p5y2100h8LfDe7IStJU84uPDRhGNc
	 ICFqDyIlgsQ2dXc6qqwjxNPYZfLMR8krj3GzckTPxa0vrJlX2Z0PzNFnK+cAyX93pDNoq
	 2bAIssnSRfvY8ov3B7ptnQbdj3tODxOEudYjZ1mOU1LKi3SMkrFIHvMkq05ppCEPrfoF7
	 qcKRa5+yaaIFO0PklkL6PWR6ALR6HK2n1eI9ku3hEvXGgn4JCrANzi9ENgjxLWCWqF0fZ
	 JSvJ0ffpAb6NHa8nF1RM7tyRU7sDzw0XsAO76CF5Eav4LunB7+N+ap4PNmamGhJrOKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
	b=sjBFlhbJ1qR9/iHN9YJZQmilbjru8Pg1dhKr/vE0WsRC3C4Mihpb5vHMBVByY4JBhfAv
	 Sf/HDc0/pNhNZtNSjJN6JC3ovm98M3IjVOlemVwvxqewV8K6uVK1atWE8NOxuGzU+1ODW
	 T2siwVHo2HP7EatxoIvGfvDaOhsNHaYcxSLroyL6j6p4ve9TFaWb9WDcvRnwdxCIvHG9p
	 Y9Op7aDtOZ5ANxZN8HEJiHVCHGrK0AZ90Ll+4iduXztefOzueN4q+yLxxlF1qG1nU2NZF
	 kEPbrZq3rQm3Yhr3xlRELAn0PqlN5cS7N+BDH2AqUoQJQAc3lNmLg9McNxnlca6NbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHJO9+e7;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369BE606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHJO9+e7
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso642190fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383552; x=1797988352; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
        b=zHJO9+e7IWz3A7jtuSUs0kctKjk91kNJzjuC0QhSelKmUo2UMSsId20AcoQYnBZETR
         yhzSd60D4CWq2Z76F+zNkupYkYrI/wODhGjX6KcwJUa99ixJK45L77eDVqhGH+rAaJ0I
         r5GgmTNGi+FZQFE2cWQ0WlhXYVBIvWoq/4CB/StPJhP9tH4Dr3ollMFSKOg4OznUakQK
         vemJHS6prwd8M5GmzqJfMHmCmFL3dB6PzQ1CnB9qJqm+Wg4hj7EkyyzMyiZrfWA2ZriU
         TUIaqL1D8VnlNY+UCzcYFI9mIW/VzG49eEbEBlR7W43Z4vR6bS15+qBpcM3obfvXYC5z
         GPwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383552; x=1797988352;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVQM4x+kBt78s6tInipVRY5O/JpagQr9ae/M6g2V+vs=;
        b=yLIqSIdgYCn+Pq3jLr49SlZt6soo2IRq69Xt3kAg9sbwDhvR5r+FCSJ/YNdOBuO6qd
         7/7sWFJAGRpiTd4XVTn3/IyOTwq9JeOZ47EoePB5tyEkoRNLH5zNMjTziMtCrNmsRsid
         IMF5qiq2hZDzHCNe4G3Fyv3jNG4vA2ZJus2f26Dw5kqCW3Ajo/BNWuKlQ7qDuXFzxzOb
         kDrNR4FKgMgJLkya4NkXh4DRVP7cNUP4y310Hn1ntmPBvYJRbe7s0iLpdOtPCsL6AWE8
         m/HLSB5CiUKlYEtpzdmGCJQWhQ1Q0EdXSBPJA2UPklMnHuS26h48Af6CyJLeOf9cpTau
         MhWA==
X-Forwarded-Encrypted: i=1; AL+hErHookB0Pzm9bnrXGoFsJi9ToMWRSLeRKEOdAdqr2CxRseOw1hk3JPsrRDtJxWxZKsk+IY3TU5RzfUDGfiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uERTXtxoRMtGxx0sEprnScrciEzsg07R3bs6Ufke4RPWXFcQ70m
	D5cN0AMI10276385t2uvuBlEoP1Giz2gBqTT4uT9KZ/dgQFKOp7BX1l6E+Ar8OqDIGk=
X-Gm-Gg: AZFdTZdfmUQhL2u6mponabNERU35e4b64tIvOnB9HGQk7mZ7vvymAc4s3XyJ4Nxpt6u
	EieDCvJMgg3odoDYskd5YFUqmOOOs0FeCWJHjDPophzACFr93ZpHmxB+Gd6ul/LXza6Vxa1P3TM
	hplpDZ5UJ6gEYx0wHM71QMx3tlpqQ8jqvYlXPj1P4RwJxe2w0ZyZBAfASc0iKqNjSRd+Tw8X4JA
	S7HIxkRhF5bNvNLuvHplop0nayIN7f7rkqctf65ScbTu95YoKsw8wXnck6Q0ktHTuahBxG6vzyI
	VyFKRtR1lYyNlQvaIHqYipNc5bGmTVB2V5xF8rcUdfwQjGffklzFeXd22pLIpgitBqsN2QyqvHI
	61qTqNRyi6qv5nO/54NsMaAXyYhZ6dHu22aacTMw3SmZnunlNmpKTJwRV1P5WTVydOUMZ1Ibn/U
	upLovcHTy/n+DpEkU+55DSiorRP1JCQgYmglcA409/3YVXpH/WpcZzuyq7Yb90BEKMi6V+DNRXf
	QwsNWORAs+MhJr7Jsj3cX9ZGkCuJh8XBHyUwEUkznGD6wJFf2Xl0rXK/M4oFdbaXqcUXnF0R97n
	bLR9PQ0Y2rq/4O76NqYgApb4SX6QQ/kZJ6RfqRI3O2UEpoKivK86JOioR0en+tfXJif/pq0oDyA
	xjBCDFckChnhJz1rO6gMD2KVNvQevgzm/mfiUUWDkm366a3O48Pyw4Vb7aBx5o1O2QOhRxNYYxk
	/xgGB42Te7kVEWzAZly1b6Nc1sZJ3FWvXefiP+66keGniR+X7PyyqMnKdjG0j6LNJbodOby5wk6
	6o=
X-Received: by 2002:a05:6871:c687:b0:494:8220:8349 with SMTP id 586e51a60fabf-508c2e34f70mr1317994fac.26.1797383552111;
        Tue, 15 Dec 2026 17:12:32 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:14 -0700
Subject: [PATCH v4 03/20] clk: let notifiers match completion to their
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-3-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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

