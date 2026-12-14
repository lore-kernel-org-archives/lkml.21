Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214670;
	b=t5zgfsOaS2gRmvzzItx6252ERqc5qQjIhmzaqjTiro0tlxMBGtGm9N5LOHbZ+oCx5Dh9
	 pI4l4V0tc7apKaa9n2q6mn+B4AUCpLPUcWp+Aev5S1TcSKONwFgee0lnfuvzKO40hZos7
	 LbNrIfS4nkzz/hcVR3gnBNF6n1umX0TO6ufdY205PWOgrM/pvUU2yGguX88eQwK8NLQPU
	 HzM9eHzo4n8991W45szVXzOaK3GjxsOZ6iF/ZCT/VMBYhL9pWQQQl30Oh1/Xhy2eQxnlg
	 MmNGGgsqA2wvZ2aIPmj82m8NhF0ElUZ1L9OoniWsN00Gt8/VJ4HJ7EuPv+PZxK3eMoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A0tKvMeeq3mrtk6yW0XJ7wc0P6MuavzgXOiqgyXJxes=;
	b=yU49QeY3X0bGXuD3LwRWd0s2vSp/4+LnzzNlUVgtGnoJDWG7S+JNx086g/sGzGDrt8Y7
	 f/0HX6Ihg04jhv3xvltkf8QhWNhsHnDjyI4e8tA8bthoz2pbOqFit605zqPV0kE4CbzkM
	 ltubAJwtqC6b5tc0tid82SUCGdzeUHafCwxX4Ls49K0bCmauNdYSDyBNjDsQVDPQuX2YO
	 +UHfIbvz0Ki5SoiyHQS1NgrVgVusBhPySDolTLrLtUPEYX7rq3M17geqKZdf5yQ6Rdhma
	 4AF8GLMB73G2O+wZ9gxHNwHL2pd1wKmYvzyQar5DOj5Jr80LU0bLVwm+Tvrwt29vWHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBupyz+4;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D243606B40C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D243606B40C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBupyz+4
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1730644b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214668; x=1797819468; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A0tKvMeeq3mrtk6yW0XJ7wc0P6MuavzgXOiqgyXJxes=;
        b=qBupyz+4YOo35OvsvxXuKlx740fkwGsvZxkuQ7zKDVnDyHC50g4Sfv2jXrYvWnihya
         U0AfOLhmx9ecjN19hsxb7GPimgemcWBhyTbjisVDAiL4tRLcZvYRkkUVg3SJpOCfi7RP
         GVGUSU/kTQTk/X6xjPVXwrIlpix3gKe1fviqyBczteggi9kJf17z7JGK4Xqr9IGdw/SJ
         1fpzwNyBArwppYuSKOHIZj6qCIHfawREZP/BhJM3Bp0rWZMzAr8cPzl5UOwM9UdTucpN
         Zn2zfaUdegJ/2ERvq7uQ0QnBXfPvVDscGEL2Y7faw7G86XsI9z+NegVJsQeZD26CU7nb
         rPHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214668; x=1797819468;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A0tKvMeeq3mrtk6yW0XJ7wc0P6MuavzgXOiqgyXJxes=;
        b=2VQan/znOtXepa2pR6AmhUE0wg8naogYXTS3NuKdUjhSilMqRHdR6CY73dr9uHixAq
         Ub/63ETtq7Lip2k4M6g8UfX86GYJZEFEEenGMCYsEX0grQ2OkGejUl17JZiHp5IVUEqa
         6bpKcl3czY6YvKyNknK3sMXO+nUzuISEtGvJif5evQJmi0ojEdF4rKeLnRzDubz7ohlg
         rhvydr8m0WsyN01z/CFyUMlhEjufzgjuEtBiLBlEkBp89e/Jp3MTkTxhWy3XjRCn0Jyd
         fcKcksgzS29OUZLvSL3EaTHOqd4vNxs7QqnE2pImshnUUq2Bc97j+1KPJnbj3k79a1bX
         P/rQ==
X-Forwarded-Encrypted: i=1; AL+hErE+MX/UgkYqA/d8qr1yneRtY0QLf+0xSYZbvEEKyS1/jjknI8uhYlPV9mfsliA5CPfTiqRasdp4Gfp0YXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nzfFlendpjRE4fnEOUmgZLRSczIMLlVKhPwcNJ79H8161j4X3
	htAFSQQBCi2dB9JmzyQxe5tnkfofvT/7s1mN+CAi9SiW3gPEjf1yVlU3
X-Gm-Gg: AZFdTZelD2YFE+HdvoENjJ3mJ5c060gMVaCX9BdcErtKTTBrAkDyT/FAtn5PcBQO3Zg
	RF3pjoQd4VV3aneVl826VCj3AEN7AOtNVlzn2pu6paxWcfMi2SIXPsPMkgO6B6LwVK+sRL2+1Th
	aP7TM0q6IBC00QzGxw9UeUtIgYB/O66WRtAbW9/ee+su9ZrXSUq9f29t/7Ern/qETNvJaPR9Vvj
	L+wgX4y+Z0oFZi8TmmzdEpmJ7vcYZ7sdqt84F/cujCW3er1rp0Jl+90+kK6vaAys9dnEM6V5A7s
	zrl0QcNCZSvWvMfmFFnDI/qu2MQX7eFDbSZz0HZtFL2pW3ICwZyAazSwX22d5xqjb1fms059ZIt
	e4EBmozE1B1aw6oJswwQxJljp0eSaw2Taz5XCA7RthhESjMm0yd1AL/2eiop04TagCF2AOtqaxj
	H1bbVVNbo3La6C2u/mBOVAeXrcbUcFVlOMBgbQcQOUn2r7Ims7hIp4JERFlyO8OieNCjRirfK/6
	MDwC4wMsJ6fKrPOU1X0YwYXl0EtHA9Lm5wsPM9JGNXfKVMO8JVNirWd9HylGPUMwBVy4zAcFopE
	8enVcy3p7Tesl+rULEumj/r0K2g9iwQkGoze/HA/pYDVn7XthLdKRnRJIjM3v6csaY4owQeWm14
	ol8cDtHmGVatMvLA4px7DFa0mxgmugPMqMpw1MswVAiYI1F0WkiJ3suJIL6zo13YojrmueLbCj5
	DsNvalLU+wuPI0SmDPY81VWFrktzZR9WYiJZsxMVI2/T/2Pc9l9RJYWP01DxOCWgiQvY1nH6Phl
	Ag=
X-Received: by 2002:a05:6808:10d6:b0:568:1cc2:96ec with SMTP id 5614622812f47-57fe9b761bdmr7326935b6e.46.1797214668394;
        Sun, 13 Dec 2026 18:17:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:16 -0700
Subject: [PATCH v3 17/19] clk: Finish pending notifications when a rate
 change skips POST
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-17-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

If a provider leaves the clock rate unchanged, clk_change_rate()
skips POST. A runtime resume failure can skip an entire subtree.
Notifiers that ran PRE can then be left holding a lock or using a
temporary divider. Reusing their guard on the next change cannot
undo that preparation.

Save the proposed rates as for a parent change. Retire a record when
its clock gets POST and send ABORT to the remaining clocks before
leaving the change. This also pairs a veto with the original PRE walk
instead of walking a potentially changed tree a second time. Keep
visiting the rest of the subtree after a rate veto as before.

A provider can reparent and refresh a descendant's cached rate before
the outer rate-change walk reaches it. Comparing against that already
refreshed rate would suppress the outer POST and then drain a successful
PRE as ABORT. For a clock prepared in this change, compare the final
rate against the old rate saved by its PRE. A standalone nested POST
cannot complete the enclosing preparation.

Reject a new reservation until the notifier releases the old one.
This keeps an incomplete preparation from being silently overwritten.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Russell King <linux@armlinux.org.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 65 ++++++++++++++++++++++++++++-------------------------
 include/linux/clk.h |  4 +++-
 2 files changed, 37 insertions(+), 32 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index fd6f05c38af4..1e656c87f060 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1929,7 +1929,8 @@ EXPORT_SYMBOL_GPL(clk_notifier_is_prepared);
 bool clk_notifier_prepare(struct clk_notifier_guard *guard,
 			  const struct clk_notifier_data *data)
 {
-	if (!data->context || clk_notifier_is_prepared(guard, data))
+	lockdep_assert_held(&prepare_lock);
+	if (!data->context || guard->cookie)
 		return false;
 
 	guard->cookie = data->context->cookie;
@@ -2046,7 +2047,7 @@ static void clk_notifier_end_change(struct clk_notifier_context *ctx)
 {
 	struct clk_notifier_change *change, *tmp;
 
-	/* Vetoed parent changes have no provider completion. */
+	/* A veto, failed runtime resume or unchanged rate can skip POST. */
 	list_for_each_entry_safe(change, tmp, &ctx->pending, node)
 		clk_notify_complete(change->core, ABORT_RATE_CHANGE,
 				    change->old_rate, change->new_rate);
@@ -2529,43 +2530,42 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 	return top;
 }
 
-/*
- * Notify about rate changes in a subtree. Always walk down the whole tree
- * so that in case of an error we can walk down the whole tree again and
- * abort the change.
- */
-static struct clk_core *clk_propagate_rate_change(struct clk_core *core,
-						  unsigned long event)
+/* Keep notifying the rest of the subtree even if one clock vetoes. */
+static int clk_pre_rate_change(struct clk_core *core)
 {
-	struct clk_core *child, *tmp_clk, *fail_clk = NULL;
-	int ret = NOTIFY_DONE;
+	struct clk_core *child;
+	int err = 0, ret;
 
 	if (core->rate == core->new_rate)
-		return NULL;
+		return 0;
 
 	if (core->notifier_count) {
-		ret = __clk_notify(core, event, core->rate, core->new_rate);
-		if (ret & NOTIFY_STOP_MASK)
-			fail_clk = core;
+		err = clk_notify_pre(core, core->new_rate);
+		if (err == -ENOMEM)
+			return err;
+		if (err)
+			pr_debug("%s: failed to set %s rate\n", __func__, core->name);
 	}
 
 	hlist_for_each_entry(child, &core->children, child_node) {
 		/* Skip children who will be reparented to another clock */
 		if (child->new_parent && child->new_parent != core)
 			continue;
-		tmp_clk = clk_propagate_rate_change(child, event);
-		if (tmp_clk)
-			fail_clk = tmp_clk;
+		ret = clk_pre_rate_change(child);
+		if (ret == -ENOMEM)
+			return ret;
+		if (ret)
+			err = ret;
 	}
 
 	/* handle the new child who might not be in core->children yet */
 	if (core->new_child) {
-		tmp_clk = clk_propagate_rate_change(core->new_child, event);
-		if (tmp_clk)
-			fail_clk = tmp_clk;
+		ret = clk_pre_rate_change(core->new_child);
+		if (ret)
+			err = ret;
 	}
 
-	return fail_clk;
+	return err;
 }
 
 /*
@@ -2583,6 +2583,14 @@ static void clk_change_rate(struct clk_core *core)
 	struct clk_core *parent = NULL;
 
 	old_rate = core->rate;
+	/*
+	 * A provider may reparent and refresh this core in its set_rate().
+	 * Compare against the rate saved for this change's PRE, not a rate
+	 * already refreshed by an independent nested notification.
+	 */
+	if (core->notifier_count &&
+	    core->notifier_change->context == clk_active_change)
+		old_rate = core->notifier_change->old_rate;
 
 	if (core->new_parent) {
 		parent = core->new_parent;
@@ -2638,7 +2646,7 @@ static void clk_change_rate(struct clk_core *core)
 		clk_core_disable_unprepare(parent);
 
 	if (core->notifier_count && old_rate != core->rate)
-		__clk_notify(core, POST_RATE_CHANGE, old_rate, core->rate);
+		clk_notify_complete(core, POST_RATE_CHANGE, old_rate, core->rate);
 
 	if (core->flags & CLK_RECALC_NEW_RATES)
 		(void)clk_calc_new_rates(core, core->new_rate);
@@ -2695,7 +2703,7 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 				    unsigned long req_rate)
 {
 	struct clk_notifier_context ctx;
-	struct clk_core *top, *fail_clk;
+	struct clk_core *top;
 	unsigned long rate;
 	int ret;
 
@@ -2723,14 +2731,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 
 	/* notify that we are about to change rates */
 	clk_notifier_begin_change(&ctx);
-	fail_clk = clk_propagate_rate_change(top, PRE_RATE_CHANGE);
-	if (fail_clk) {
-		pr_debug("%s: failed to set %s rate\n", __func__,
-				fail_clk->name);
-		clk_propagate_rate_change(top, ABORT_RATE_CHANGE);
-		ret = -EBUSY;
+	ret = clk_pre_rate_change(top);
+	if (ret)
 		goto err;
-	}
 
 	/* change the rates */
 	clk_change_rate(top);
diff --git a/include/linux/clk.h b/include/linux/clk.h
index e3f422246992..b1c103e5af73 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -115,7 +115,9 @@ bool clk_notifier_is_prepared(const struct clk_notifier_guard *guard,
  * @guard: the notifier's guard
  * @data: PRE_RATE_CHANGE callback data
  *
- * Call after validation and before changing state.
+ * Call after validation and before changing state. Only a matching
+ * clk_notifier_complete() releases the reservation; a later PRE cannot
+ * take over an outstanding preparation.
  *
  * Return: true on success, false if a change is already being handled.
  */

-- 
2.53.0

