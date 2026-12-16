Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383585;
	b=CWMtW3M8QwEjYG4aWL4GFLUOp2htaHgyPluIGqKwKSgdmTNUGXcjeotMypTPC4DGROWr
	 l+RQw6dnNggsNgAqCH/hFw+e3H/M3jloxUWnB0R81c3KM9ibigskPJDpKm2TmmtiJHtZW
	 emBsE0YvwB/pGTm0ayeIcoFeIm8cXwZ8pvY5zcG+4lyTSprJc9Tg8IRAAGAQ+iGsY9OdI
	 c4nv9NhiLBLJ0T2o6tQwQ5zJ0GbGFC9swLZ1Mi6wCQitHVMvm93DXTvECTeD6eHeg1CsD
	 vXSniPTtFmBuLCOATKgVCGYwYiwjC6eoiGSsiL4EdLS23V5xTLsuXC23/pPIv+AuNCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iLBhOSxHWlPCRNlCMgpEH6YtTRxoop6UPe8VNFd2PHU=;
	b=BsOUezyGwpSMi5sGGPSYX33/2gtOpGV/iljHDe+eVjraAAOxs6/FqqZiMun0noDm5s2Z
	 5YHyCJWF1yZpOHTFkN4oiXfgyttNgbCZMFNRSR3dv6Zd1T/LKVAfL2h4zfAS9jA2a+TQI
	 67ohv+MaDC+M/J9bY/LRcEcWBZ9ZPSHTz/rvTEbHrtYu1kRBjSS3RCIM7msiP534ZVdr8
	 Pipkts8sF9bSre1z4HzMf0X1K99EDvrveQ5+WO6gYlKmXz7xmNvLYZ+waVcB0hXyR+9eS
	 RddRNjAcTNZdKES/Q64g5z+KjT2E0QN+26a+7Dzua41mkyW24MH/+0vAvSH6032svuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC+PyDNn;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886A6606A696
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886A6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LC+PyDNn
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4adf4431ca0so399934fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383583; x=1797988383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLBhOSxHWlPCRNlCMgpEH6YtTRxoop6UPe8VNFd2PHU=;
        b=LC+PyDNnFxRmhWJ7d50s6ttKeko7kHxfWpHp/ZmhzJ2jEONsBLlRJ6aZYRfaTWE+Cv
         /srgFw98OB3WFvp+51iwGRpYdwlW5JA4/R7d8ZfEq3zb6jkviMfwp9ZoY+Z2OVl8jCaz
         4RlOjIRwA30FCoPV8c/REX1vGBDdk7horm/ylq0RFWUDP5FNI9XX69dYKWeh3yn2ZKXz
         FV0h9MytA4pa9DojguBlibGwEfpsPGy2Tro7RImGwdB+f2pM/kxkQs3Trwyhq1WRMrOb
         LxvDLxB7h9lW/N+hnA4xZxV9dy7gOJ61NAFefObk9ktqU9Ao9j+/MwWtHSeJYVzUyDMt
         y7Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383583; x=1797988383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLBhOSxHWlPCRNlCMgpEH6YtTRxoop6UPe8VNFd2PHU=;
        b=aY0K1yTjx0kXNoW3Ks1/hdcZL7VaCchnfAMu3y7kod0vFxATT5WHGepuQ2topqmijR
         FFh/cftJ/uGtZrRlWd2BH9vUzmF6bsOw4Nlzejl731cQhtLmwmCTXnKOFdltiBB128sz
         3Re0PF5UhWExiUdOYPI9roZ2nYHvwmUO9MioASKerqdH6Owy6d1wE9/flYj7+bdHhnlX
         h7eNfNZGG8ljxuPARIROxX2rMCXY9jq8uBBg4zxxEA3Pz0G67Ih4rKxbK8KkCOjzZ+AC
         FimHwkYSUP9MqtZuehpJBTc7TXYp1OT9kSvzN6YGqUxcugzyb7wsyOOUpYnxq9bN0HCO
         138Q==
X-Forwarded-Encrypted: i=1; AL+hErHpP2RtnS21/OxtZQhpyrsefVEiHjdmtj8kTbBnvTPEzC4ijMud6LWa3/aZS4NopcX5RAbJ+ANNIft7pdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT5ODkgBUwCrXjMkjbrC4Jt+u96tEpnp24Kki5C8SB0/qjwkzc
	2g6wyW765gPIhr9s3IoiDNyiSK0QMMvKjG181HJMOzBuatBrLAn/QbxU
X-Gm-Gg: AZFdTZeuibai2II5D01eh0pqdM6wAE7D7dzzZHyR3xXKXx6F0z2YSOQUwNc1GSBYvpp
	MBb0iORFTdqBTIFz2CS09YBrgc3QMAJBTyxd6LQMicYjjm4fic7aLc0ZfetKXLAG0PtXityHcjQ
	TdHynmb5/TlD/wRL7AQs5VX/dKv2ALEAqWIDUoqeRX5BsUcbR971CnIZTzjWEVIpOdQe+OcibCR
	/OMgRQpDwzQbPfTbrDssBMYQNffKoM6fT7xPmaZeezLi0toO8di4tPQ+bgx8YV5TDsP0z121s+o
	mQoYNJQ9ujdxBUgtxXdz9IyEZFpFJI8F4lowQHKjCdGQSuJE+qeJHvmrv40AwsgZ/wXKYHsw4kE
	vztfgMKfLbxQw6CLDUf3jPiK8X3re+e+QbsVsMEE8QuLzb4IHDTv9tINtW6Rl/SV0HHU1qIB1Ik
	dVddUtPb5va5XY1yhIz7EUWjpNveLOBaN8NKexu7dtgcr1zDSE7Xz9srrs+td0CHyRrLvrAbL/b
	eyDS6fWOXhW+cEe8O9rjJsegO9o8Dwqj/nxveryainDXaIfiU2vQwsJwFPLu/JuGf+cIuSEar+j
	UWuNN6yw9DYHbG6m8sr4dJipkJoFxDl7/ZLEa/6XHjNiU7N32ylpK26k6v9rF0kNLSYw+MJlRww
	5Tut/wsRxs3Udg2Qgr2COpeTY96CZuTvd3Zsl0ArdvJrLSoEBplbMD66IXQf9/7muxCzoA0L1QG
	GwrKhB6WV+3zMmhHlBdAnl+9F9M5fBmnHaxMVQJOp4FxXOo0BfpnbHst06/K0O+1zmbHEQblk7T
	ak=
X-Received: by 2002:a05:6871:c1c8:b0:4e5:6555:bd3c with SMTP id 586e51a60fabf-50926d437ecmr788288fac.25.1797383583352;
        Tue, 15 Dec 2026 17:13:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:13:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:31 -0700
Subject: [PATCH v4 20/20] clk: tests: Check notifier rollback on parent and
 rate changes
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-20-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

Check that clk_set_parent() returns -EBUSY and leaves the mux on its
old parent. A veto at the mux must leave an unvisited child alone; a
veto at the child must restore its temporary divider with the rates
proposed before PRE. Neither veto should deliver POST to the child.
On the same clock, check for matching rollback after a late veto, and
no rollback after a self-veto or a skipped PRE.

Move the veto between the same two notifiers for parent and rate
changes. Have the parent accept a rate request but keep its old rate.
Check that the mux gets ABORT and can prepare again on a successful
retry. Simulate errors from a completion callback and check delivery
to the next callback on the same handle and on a different handle.

Exercise nested proposals with different and identical rates through
the provider API, as well as a provider-only POST. Check a successful
rate change whose parent callback reparents and refreshes the mux
before the outer walk reaches it: the mux must receive its outer POST,
not an ABORT. Allow a nested allocation failure to return -ENOMEM
before the inner PRE, with only the outer ABORT, while retaining the
inner veto assertions when allocation succeeds.

Keep separate consumer handles for registration and a successful
parent switch. Check that each chain receives its own handle during
a nested change. Use KUnit-managed lifetimes to put consumers before
their providers are released, including on assertion failures.

Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c      |   1 +
 drivers/clk/clk_test.c | 539 +++++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 477 insertions(+), 63 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 3d4bf3448753..284d7b75b3ba 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -3060,6 +3060,7 @@ void clk_hw_reparent(struct clk_hw *hw, struct clk_hw *new_parent)
 
 	clk_core_reparent(hw->core, !new_parent ? NULL : new_parent->core);
 }
+EXPORT_SYMBOL_IF_KUNIT(clk_hw_reparent);
 
 /**
  * clk_has_parent - check if a clock is a possible parent for another
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..287136466680 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -30,6 +30,7 @@ struct clk_dummy_context {
 	struct clk_hw hw;
 	unsigned long rate;
 	struct clk_spread_spectrum sscs;
+	bool ignore_set_rate;
 };
 
 static unsigned long clk_dummy_recalc_rate(struct clk_hw *hw,
@@ -81,7 +82,8 @@ static int clk_dummy_set_rate(struct clk_hw *hw,
 	struct clk_dummy_context *ctx =
 		container_of(hw, struct clk_dummy_context, hw);
 
-	ctx->rate = rate;
+	if (!ctx->ignore_set_rate)
+		ctx->rate = rate;
 	return 0;
 }
 
@@ -2352,45 +2354,77 @@ static struct kunit_suite clk_leaf_mux_set_rate_parent_test_suite = {
 };
 
 struct clk_mux_notifier_rate_change {
-	bool done;
+	unsigned int count;
 	unsigned long old_rate;
 	unsigned long new_rate;
-	wait_queue_head_t wq;
+};
+
+struct clk_mux_notifier {
+	struct notifier_block nb;
+	struct kunit *test;
+	struct clk_notifier_guard guard;
+	struct clk_mux_notifier_rate_change pre;
+	struct clk_mux_notifier_rate_change post;
+	struct clk_mux_notifier_rate_change abort;
+	unsigned int commits;
+	unsigned int rollbacks;
+	bool veto;
+	bool stop_completion;
 };
 
 struct clk_mux_notifier_ctx {
 	struct clk_multiple_parent_ctx mux_ctx;
 	struct clk *clk;
-	struct notifier_block clk_nb;
-	struct clk_mux_notifier_rate_change pre_rate_change;
-	struct clk_mux_notifier_rate_change post_rate_change;
+	struct clk *new_parent;
+	struct clk_mux_notifier notifier;
+	struct notifier_block parent_nb;
 };
 
-#define NOTIFIER_TIMEOUT_MS 100
+static void clk_mux_notifier_record(struct clk_mux_notifier_rate_change *change,
+				    const struct clk_notifier_data *data)
+{
+	change->count++;
+	change->old_rate = data->old_rate;
+	change->new_rate = data->new_rate;
+}
 
 static int clk_mux_notifier_callback(struct notifier_block *nb,
 				     unsigned long action, void *data)
 {
-	struct clk_notifier_data *clk_data = data;
-	struct clk_mux_notifier_ctx *ctx = container_of(nb,
-							struct clk_mux_notifier_ctx,
-							clk_nb);
-
-	if (action & PRE_RATE_CHANGE) {
-		ctx->pre_rate_change.old_rate = clk_data->old_rate;
-		ctx->pre_rate_change.new_rate = clk_data->new_rate;
-		ctx->pre_rate_change.done = true;
-		wake_up_interruptible(&ctx->pre_rate_change.wq);
+	struct clk_mux_notifier *n = container_of(nb, struct clk_mux_notifier, nb);
+	struct clk_mux_notifier_ctx *ctx = n->test->priv;
+	struct clk_notifier_data *cnd = data;
+
+	KUNIT_EXPECT_PTR_EQ(n->test, cnd->clk, ctx->clk);
+	switch (action) {
+	case PRE_RATE_CHANGE:
+		clk_mux_notifier_record(&n->pre, data);
+		if (n->veto || !clk_notifier_prepare(&n->guard, data))
+			return NOTIFY_BAD;
+		break;
+	case POST_RATE_CHANGE:
+		clk_mux_notifier_record(&n->post, data);
+		if (clk_notifier_complete(&n->guard, data))
+			n->commits++;
+		break;
+	case ABORT_RATE_CHANGE:
+		clk_mux_notifier_record(&n->abort, data);
+		if (clk_notifier_complete(&n->guard, data))
+			n->rollbacks++;
+		break;
 	}
 
-	if (action & POST_RATE_CHANGE) {
-		ctx->post_rate_change.old_rate = clk_data->old_rate;
-		ctx->post_rate_change.new_rate = clk_data->new_rate;
-		ctx->post_rate_change.done = true;
-		wake_up_interruptible(&ctx->post_rate_change.wq);
-	}
+	if (n->stop_completion && action != PRE_RATE_CHANGE)
+		return NOTIFY_BAD;
 
-	return 0;
+	return NOTIFY_OK;
+}
+
+static void clk_mux_notifier_unregister(void *data)
+{
+	struct clk_mux_notifier_ctx *ctx = data;
+
+	clk_notifier_unregister(ctx->clk, &ctx->notifier.nb);
 }
 
 static int clk_mux_notifier_test_init(struct kunit *test)
@@ -2403,15 +2437,14 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 	if (!ctx)
 		return -ENOMEM;
 	test->priv = ctx;
-	ctx->clk_nb.notifier_call = clk_mux_notifier_callback;
-	init_waitqueue_head(&ctx->pre_rate_change.wq);
-	init_waitqueue_head(&ctx->post_rate_change.wq);
+	ctx->notifier.nb.notifier_call = clk_mux_notifier_callback;
+	ctx->notifier.test = test;
 
 	ctx->mux_ctx.parents_ctx[0].hw.init = CLK_HW_INIT_NO_PARENT("parent-0",
 								    &clk_dummy_rate_ops,
 								    0);
 	ctx->mux_ctx.parents_ctx[0].rate = DUMMY_CLOCK_RATE_1;
-	ret = clk_hw_register(NULL, &ctx->mux_ctx.parents_ctx[0].hw);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->mux_ctx.parents_ctx[0].hw);
 	if (ret)
 		return ret;
 
@@ -2419,7 +2452,7 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 								    &clk_dummy_rate_ops,
 								    0);
 	ctx->mux_ctx.parents_ctx[1].rate = DUMMY_CLOCK_RATE_2;
-	ret = clk_hw_register(NULL, &ctx->mux_ctx.parents_ctx[1].hw);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->mux_ctx.parents_ctx[1].hw);
 	if (ret)
 		return ret;
 
@@ -2427,69 +2460,450 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 	ctx->mux_ctx.hw.init = CLK_HW_INIT_PARENTS("test-mux", top_parents,
 						   &clk_multiple_parents_mux_ops,
 						   0);
-	ret = clk_hw_register(NULL, &ctx->mux_ctx.hw);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->mux_ctx.hw);
 	if (ret)
 		return ret;
 
-	ctx->clk = clk_hw_get_clk(&ctx->mux_ctx.hw, NULL);
-	ret = clk_notifier_register(ctx->clk, &ctx->clk_nb);
+	ctx->clk = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.hw, NULL);
+	if (IS_ERR(ctx->clk))
+		return PTR_ERR(ctx->clk);
+
+	ctx->new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	if (IS_ERR(ctx->new_parent))
+		return PTR_ERR(ctx->new_parent);
+
+	ret = clk_notifier_register(ctx->clk, &ctx->notifier.nb);
 	if (ret)
 		return ret;
 
-	return 0;
+	return kunit_add_action_or_reset(test, clk_mux_notifier_unregister, ctx);
+}
+
+static void clk_mux_notifier_expect_change(struct kunit *test,
+					   const struct clk_mux_notifier_rate_change *change,
+					   unsigned int count)
+{
+	KUNIT_EXPECT_EQ(test, change->count, count);
+	KUNIT_EXPECT_EQ(test, change->old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, change->new_rate, DUMMY_CLOCK_RATE_2);
 }
 
-static void clk_mux_notifier_test_exit(struct kunit *test)
+/* A second consumer can switch the mux and notify the first one. */
+static void clk_mux_notifier_set_parent_test(struct kunit *test)
 {
 	struct clk_mux_notifier_ctx *ctx = test->priv;
-	struct clk *clk = ctx->clk;
+	struct clk *clk;
 
-	clk_notifier_unregister(clk, &ctx->clk_nb);
-	clk_put(clk);
+	clk = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	KUNIT_ASSERT_PTR_NE(test, clk, ctx->clk);
+	KUNIT_ASSERT_EQ(test, clk_set_parent(clk, ctx->new_parent), 0);
 
-	clk_hw_unregister(&ctx->mux_ctx.hw);
-	clk_hw_unregister(&ctx->mux_ctx.parents_ctx[0].hw);
-	clk_hw_unregister(&ctx->mux_ctx.parents_ctx[1].hw);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 1);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.post, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+}
+
+static void clk_mux_notifier_expect_vetoed(struct kunit *test, int ret, unsigned int count)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, count);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.abort, count);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.post.count, 0);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
 }
 
 /*
- * Test that if the we have a notifier registered on a mux, the core
- * will notify us when we switch to another parent, and with the proper
- * old and new rates.
+ * Move the veto between two notifiers on the same clock. ABORT always
+ * starts at the head, but only a notifier which prepared may roll back.
  */
-static void clk_mux_notifier_set_parent_test(struct kunit *test)
+static void clk_mux_notifier_peer_veto_test(struct kunit *test)
 {
 	struct clk_mux_notifier_ctx *ctx = test->priv;
-	struct clk_hw *hw = &ctx->mux_ctx.hw;
-	struct clk *clk = clk_hw_get_clk(hw, NULL);
-	struct clk *new_parent = clk_hw_get_clk(&ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	struct clk_mux_notifier peer = {
+		.nb.notifier_call = clk_mux_notifier_callback,
+		.test = test,
+	};
+	struct clk *parent;
 	int ret;
 
-	ret = clk_set_parent(clk, new_parent);
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+
+	/* Equal priorities put the new notifier after the fixture's. */
+	ret = clk_notifier_register(ctx->clk, &peer.nb);
 	KUNIT_ASSERT_EQ(test, ret, 0);
 
-	ret = wait_event_interruptible_timeout(ctx->pre_rate_change.wq,
-					       ctx->pre_rate_change.done,
-					       msecs_to_jiffies(NOTIFIER_TIMEOUT_MS));
-	KUNIT_ASSERT_GT(test, ret, 0);
+	ctx->notifier.veto = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_mux_notifier_expect_vetoed(test, ret, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 0);
+	KUNIT_EXPECT_EQ(test, peer.pre.count, 0);
+	clk_mux_notifier_expect_change(test, &peer.abort, 1);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+
+	ctx->notifier.veto = false;
+	peer.veto = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_mux_notifier_expect_vetoed(test, ret, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
+	clk_mux_notifier_expect_change(test, &peer.pre, 1);
+	clk_mux_notifier_expect_change(test, &peer.abort, 2);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+
+	/* The same peer can veto an in-place change of the parent's rate. */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_expect_vetoed(test, ret, 3);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 2);
+	clk_mux_notifier_expect_change(test, &peer.pre, 2);
+	clk_mux_notifier_expect_change(test, &peer.abort, 3);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+
+	/* Even a broken completion callback must not block its peer. */
+	ctx->notifier.veto = true;
+	ctx->notifier.stop_completion = true;
+	peer.veto = false;
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_expect_vetoed(test, ret, 4);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 2);
+	clk_mux_notifier_expect_change(test, &peer.pre, 2);
+	clk_mux_notifier_expect_change(test, &peer.abort, 4);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 0);
+	KUNIT_EXPECT_EQ(test, peer.post.count, 0);
+
+	/* PRE succeeded, but the parent kept its old rate. */
+	ctx->notifier.veto = false;
+	ctx->mux_ctx.parents_ctx[0].ignore_set_rate = true;
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 5);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.abort, 5);
+	clk_mux_notifier_expect_change(test, &peer.pre, 3);
+	clk_mux_notifier_expect_change(test, &peer.abort, 5);
+	KUNIT_EXPECT_EQ(test, peer.rollbacks, 1);
+	KUNIT_EXPECT_EQ(test, peer.post.count, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.post.count, 0);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 3);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+
+	/* The previous preparation must be released before a retry. */
+	ctx->mux_ctx.parents_ctx[0].ignore_set_rate = false;
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_notifier_unregister(ctx->clk, &peer.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	clk_mux_notifier_expect_change(test, &peer.pre, 4);
+	clk_mux_notifier_expect_change(test, &peer.post, 1);
+	KUNIT_EXPECT_EQ(test, peer.commits, 1);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 6);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.post, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 5);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_2);
+}
+
+struct clk_mux_notifier_child_ctx {
+	struct clk_hw hw;
+	struct notifier_block nb;
+	unsigned int div;
+	struct clk_mux_notifier_rate_change pre_rate_change;
+	struct clk_mux_notifier_rate_change post_rate_change;
+	struct clk_mux_notifier_rate_change abort_rate_change;
+};
+
+static unsigned long clk_mux_notifier_child_recalc_rate(struct clk_hw *hw,
+							unsigned long parent_rate)
+{
+	struct clk_mux_notifier_child_ctx *child =
+		container_of(hw, struct clk_mux_notifier_child_ctx, hw);
+
+	return parent_rate / child->div;
+}
 
-	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
-	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+static const struct clk_ops clk_mux_notifier_child_ops = {
+	.recalc_rate = clk_mux_notifier_child_recalc_rate,
+};
 
-	ret = wait_event_interruptible_timeout(ctx->post_rate_change.wq,
-					       ctx->post_rate_change.done,
-					       msecs_to_jiffies(NOTIFIER_TIMEOUT_MS));
-	KUNIT_ASSERT_GT(test, ret, 0);
+static int clk_mux_notifier_child_callback(struct notifier_block *nb,
+					   unsigned long action, void *data)
+{
+	struct clk_mux_notifier_child_ctx *child =
+		container_of(nb, struct clk_mux_notifier_child_ctx, nb);
+	struct clk_notifier_data *clk_data = data;
+	struct clk_mux_notifier_rate_change *change;
+
+	if (action == PRE_RATE_CHANGE) {
+		/* Use a safe divider while the input is changing. */
+		child->div = 4;
+		change = &child->pre_rate_change;
+	} else if (action == POST_RATE_CHANGE) {
+		change = &child->post_rate_change;
+	} else if (action == ABORT_RATE_CHANGE) {
+		child->div = 1;
+		change = &child->abort_rate_change;
+	} else {
+		return NOTIFY_DONE;
+	}
 
-	KUNIT_EXPECT_EQ(test, ctx->post_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
-	KUNIT_EXPECT_EQ(test, ctx->post_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_record(change, clk_data);
 
-	clk_put(new_parent);
-	clk_put(clk);
+	return action == PRE_RATE_CHANGE ? NOTIFY_BAD : NOTIFY_OK;
+}
+
+/*
+ * A veto at the mux leaves its child untouched. A veto at the child
+ * must undo its temporary divider using the rates seen before PRE.
+ */
+static void clk_mux_notifier_set_parent_veto_child_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier_child_ctx *child;
+	struct clk *child_clk;
+	int ret;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+
+	child->div = 1;
+	child->hw.init = CLK_HW_INIT_HW("test-mux-child", &ctx->mux_ctx.hw,
+					&clk_mux_notifier_child_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &child->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	child_clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child_clk);
+
+	child->nb.notifier_call = clk_mux_notifier_child_callback;
+	ret = clk_notifier_register(child_clk, &child->nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ctx->notifier.veto = true;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_mux_notifier_expect_vetoed(test, ret, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 0);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->abort_rate_change.count, 0);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+
+	ctx->notifier.veto = false;
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(child_clk, &child->nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.rollbacks, 1);
+
+	clk_mux_notifier_expect_change(test, &child->pre_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->post_rate_change.count, 0);
+	clk_mux_notifier_expect_change(test, &child->abort_rate_change, 1);
+	KUNIT_EXPECT_EQ(test, child->div, 1);
+}
+
+static int clk_mux_refresh_child(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct clk_mux_notifier_ctx *ctx = container_of(nb, struct clk_mux_notifier_ctx, parent_nb);
+	struct clk_mux_notifier *n = &ctx->notifier;
+
+	/* Refresh the mux rate before the outer walk reaches it. */
+	if (action == POST_RATE_CHANGE) {
+		clk_hw_reparent(&ctx->mux_ctx.hw, &ctx->mux_ctx.parents_ctx[0].hw);
+
+		/* The nested POST must leave the preparation for the outer POST. */
+		clk_mux_notifier_expect_change(n->test, &n->post, 1);
+		KUNIT_EXPECT_EQ(n->test, n->commits, 0);
+	}
+
+	return NOTIFY_OK;
+}
+
+static void clk_mux_notifier_nested_post_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk *parent;
+	int ret;
+
+	parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[0].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	ctx->parent_nb.notifier_call = clk_mux_refresh_child;
+	ret = clk_notifier_register(parent, &ctx->parent_nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	clk_notifier_unregister(parent, &ctx->parent_nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Only the outer POST should complete the mux's preparation. */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_2);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.pre, 1);
+	clk_mux_notifier_expect_change(test, &ctx->notifier.post, 2);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.commits, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 0);
+}
+
+struct clk_nested_parent_ctx {
+	struct clk_multiple_parent_ctx mux;
+	struct clk_hw *parent;
+	struct notifier_block nb;
+	struct kunit *test;
+	bool nested;
+	int nested_ret;
+	unsigned int aborts;
+};
+
+static int clk_nested_parent_callback(struct notifier_block *nb,
+				      unsigned long action, void *data)
+{
+	struct clk_nested_parent_ctx *ctx = container_of(nb, struct clk_nested_parent_ctx, nb);
+	struct clk_notifier_data *cnd = data;
+	unsigned long new_rate = ctx->nested ? DUMMY_CLOCK_RATE_1 : DUMMY_CLOCK_RATE_2;
+
+	KUNIT_EXPECT_EQ(ctx->test, cnd->old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(ctx->test, cnd->new_rate, new_rate);
+	if (action == ABORT_RATE_CHANGE) {
+		ctx->aborts++;
+		return NOTIFY_OK;
+	}
+
+	KUNIT_EXPECT_EQ(ctx->test, action, PRE_RATE_CHANGE);
+	if (!ctx->nested) {
+		ctx->nested = true;
+		ctx->nested_ret = clk_hw_set_parent(&ctx->mux.hw, ctx->parent);
+		ctx->nested = false;
+	}
+
+	return NOTIFY_BAD;
+}
+
+/* Veto two overlapping changes to the same clock with different proposals. */
+static void clk_mux_notifier_nested_parent_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	static const char * const parents[] = { "test-mux", "parent-0" };
+	struct clk_nested_parent_ctx *child;
+	struct clk *clk;
+	int ret;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+	child->test = test;
+	child->parent = &ctx->mux_ctx.parents_ctx[0].hw;
+	child->nb.notifier_call = clk_nested_parent_callback;
+	child->mux.hw.init = CLK_HW_INIT_PARENTS("nested-mux", parents,
+						 &clk_multiple_parents_mux_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &child->mux.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	clk = clk_hw_get_clk_kunit(test, &child->mux.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+
+	ret = clk_notifier_register(clk, &child->nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(clk, &child->nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret, 1);
+	KUNIT_EXPECT_EQ(test, child->mux.current_parent, 0);
+	/* A failed nested allocation stops before the inner PRE. */
+	if (child->nested_ret == -ENOMEM) {
+		KUNIT_EXPECT_EQ(test, child->aborts, 1);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, child->nested_ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, child->aborts, 2);
+}
+
+struct clk_guard_test_ctx {
+	struct notifier_block nb;
+	struct clk_notifier_guard guard;
+	struct clk *clk;
+	struct kunit *test;
+	int nested_ret;
+	unsigned int vetoes;
+	unsigned int ignored_aborts;
+	unsigned int ignored_posts;
+	unsigned int rollbacks;
+};
+
+static int clk_guard_nested_callback(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct clk_guard_test_ctx *state = container_of(nb, struct clk_guard_test_ctx, nb);
+	struct clk_mux_notifier_ctx *ctx = state->test->priv;
+	struct clk_notifier_data *cnd = data;
+
+	KUNIT_EXPECT_PTR_EQ(state->test, cnd->clk, state->clk);
+	switch (action) {
+	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&state->guard, data)) {
+			state->vetoes++;
+			return NOTIFY_BAD;
+		}
+
+		/* A provider POST and an identical inner proposal are both independent. */
+		clk_hw_reparent(&ctx->mux_ctx.hw, &ctx->mux_ctx.parents_ctx[0].hw);
+		state->nested_ret = clk_hw_set_parent(&ctx->mux_ctx.hw,
+						      &ctx->mux_ctx.parents_ctx[1].hw);
+		KUNIT_EXPECT_TRUE(state->test, clk_notifier_is_prepared(&state->guard, data));
+		break;
+	case POST_RATE_CHANGE:
+		if (!clk_notifier_complete(&state->guard, data))
+			state->ignored_posts++;
+		break;
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&state->guard, data))
+			state->rollbacks++;
+		else
+			state->ignored_aborts++;
+		break;
+	}
+
+	/* Completion must continue on the other handle despite this error. */
+	return action == PRE_RATE_CHANGE ? NOTIFY_OK : NOTIFY_BAD;
+}
+
+static void clk_mux_notifier_guard_nested_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_guard_test_ctx state = {
+		.nb.notifier_call = clk_guard_nested_callback,
+		.test = test,
+	};
+	int ret;
+
+	ctx->notifier.veto = true;
+	/* The most recently registered handle sees PRE before the veto. */
+	state.clk = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, state.clk);
+	KUNIT_ASSERT_PTR_NE(test, state.clk, ctx->clk);
+	ret = clk_notifier_register(state.clk, &state.nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	ret = clk_set_parent(ctx->clk, ctx->new_parent);
+	clk_notifier_unregister(state.clk, &state.nb);
+
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, state.ignored_posts, 1);
+	KUNIT_EXPECT_EQ(test, state.rollbacks, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.post.count, 1);
+	if (state.nested_ret == -ENOMEM) {
+		KUNIT_EXPECT_EQ(test, state.vetoes, 0);
+		KUNIT_EXPECT_EQ(test, state.ignored_aborts, 0);
+		KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 1);
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, state.nested_ret, -EBUSY);
+	KUNIT_EXPECT_EQ(test, state.vetoes, 1);
+	KUNIT_EXPECT_EQ(test, state.ignored_aborts, 1);
+	KUNIT_EXPECT_EQ(test, ctx->notifier.abort.count, 2);
 }
 
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_peer_veto_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_child_test),
+	KUNIT_CASE(clk_mux_notifier_nested_post_test),
+	KUNIT_CASE(clk_mux_notifier_nested_parent_test),
+	KUNIT_CASE(clk_mux_notifier_guard_nested_test),
 	{}
 };
 
@@ -2502,7 +2916,6 @@ static struct kunit_case clk_mux_notifier_test_cases[] = {
 static struct kunit_suite clk_mux_notifier_test_suite = {
 	.name = "clk-mux-notifier",
 	.init = clk_mux_notifier_test_init,
-	.exit = clk_mux_notifier_test_exit,
 	.test_cases = clk_mux_notifier_test_cases,
 };
 

-- 
2.53.0

