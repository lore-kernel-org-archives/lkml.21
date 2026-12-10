Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899366;
	b=sAwBLp8CRBgxyJ/DfQOYvcVObnwidL55K220lIKr6YH2ws+5rIHOSAPQTvwu8L6mcwZ4
	 F/hugxXRf9jENKsOzmXAPm9PUdzD+J3/w/mnQ/trxkeuXclhLKz7njI2E8abAMHowVQGF
	 h3VStS9wxNLnBGEuaNXHNzdu22LcFd1x0IA8kCT8DZgQdRluB/P6NrM+xT6cahLAOGq2g
	 Tk675HkzLUtgliGHpzaOcVL1m1yMNpuogCO9+MOcp9c2WO9h1JnLaJWPOJsY3Blj9kvzt
	 LEYkWbkiPhHgd8/m/TDwRalC3ql7KMLLfCA0V8fgN9pYU7WHP9OHXHAY7H0TDkRKpXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fgRy2whKBvhmC2NNA3ZsZKFUw3LlQ4HrUrznTQ8qFQ4=;
	b=VSF4dYTGmti8IkZ8AhGPN3Y7p4wC/PO1s/e3G7M39U//YttaBjMKkpuvF+oxtvY9fMl5
	 bIGtAkSgAayIExiZQ31r9lDZtV74pH2LJes6ojS6Zpldt4Cdi0z8uJBGV8vV1TdXUJeWD
	 105eRxjaUqVFiqqf7hJzq+MxQye16Ztj0yjs4RgBJxW2wp0OHfnLo7unUKAsBLC5/TN/e
	 S836D7WBTcW0LYfuhbjSV/WZSHgvXGfBr4O49TaOgcr+JqmyXxzG2JLjFlcRhNNbHvMos
	 RqHRUeYLAGwtfO8IEjZks3IywHKQKlfXBQsP8GFjp8vtMSbmNPplRjDMMRzFHkv6wnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CripyPF9;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35834606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35834606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CripyPF9
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71ad099391dso844286eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899365; x=1797504165; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgRy2whKBvhmC2NNA3ZsZKFUw3LlQ4HrUrznTQ8qFQ4=;
        b=CripyPF93TIYV4FZbzsw4vleVRGOP+wfdomOSGZrQHCdIsNUjUGkogLpMgZk8fl/ZL
         3BWFVwQa1xmUYOmxCZdeY0LijdS/gddYd5+6wXCu1NRIM5XlJTFJHANAvCuzG1coXjtG
         VneX/GOG5bo4j3A6LvQyQ03i8jkD2D1QvjYF5h5mOi9zfGvkCkofAeDVcr0xmtnzAaRw
         8KK01pRDNc4xAbBGG8gZ5D9wWD/XPovWY7igyKJCiKHSFx+FkwEhHjscyc4+8EJhNgzo
         6sSqNlo29cRqQaiLFEmbJzTWMH7mAXPItR+0p6uHXVstnZfdZokLsnnOZnzE5ldafOxr
         fYfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899365; x=1797504165;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fgRy2whKBvhmC2NNA3ZsZKFUw3LlQ4HrUrznTQ8qFQ4=;
        b=XhunnSOjngod1NkUYm9u5jM4YRn6ATVYDQrGENOiY31D3dPbylFZ0FMJQm45UrZfJa
         sHJSZheQTgCzLU6oq7ajzjOXOEcWNhZ41PL6T/mY0ux2PnXvSImH5JpxQo0meJ5PW3IN
         htlr1C2tR+xeTZLj8yOhWnbfKqD8QM1b0/p2ru8g5bYbzlGkCulh5G8QPAB3lmYyEHv8
         c5r3Q2PPNJICRNBI9XMwgTbQLhcJgrzxl1lRi/+7/z5q8gU9hUqPIK+XAuwQqJTAmsn0
         j7Ynp1WKInDJ2lQQKq3zkBAVmQhn0k2NvVfYdmn8hnU/q2/AdW3IiD/OS862c2+3QUhB
         R2PQ==
X-Forwarded-Encrypted: i=1; AL+hErHrXcgTBOYqXFQ2tuGo43UTykuow1sWj6/y2JphRhlDFOx0Xyc7juTm+ViFREdErDQI+St7zqWM6nx89xE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cPMDrrCPGcpQyxbhJd0m/lqFnP+3n0M/OiLfMEoeLZq4z2L/1
	ZbTo6YSmrNZ6OYiaeLV8sWFKneeOCGDn0g1TtLqLjO/xcw5rO1h8JW3uhmJhzoyG
X-Gm-Gg: AZFdTZfgOU/kUfgD0/vRZ6yfUgcYLf3pATNG5eetP5zTcqQLPUqcz/GIa5K2TdV9c7Z
	3/nF97kR8wNlW7o+hqI70/kf0v3/YYkBVUrN6oOX81J4Bk5RH6hxFjl4Ze6kBbYTEtO5k7DXHU6
	25ai7zP4lMVQJkMEODSAR7y5vR0BtIf7oZkiRlaIMwCSgecSgqZVtojMBLhZGnM0k20PD3ihj54
	UTyjF0nXwJg+DvhwGtW1VHreLm7OVp4zqx0eXm+8r7TJN/B53pQVAm3AFs2BTTLtYOVdIRtHrzp
	7o9r3t9/K81vRtJNL/kezDPCgc7IXpTgvJFwUBnB8hAZzNDXBl/pmOHEzdYPlKx9R6tBxTWmny1
	AW4Hta4D4uCSGz0tXs4bD8Fd7zJdwkoiHsMIPcmaOlKpQQItGmnJnMakas8Yng1nPfSQBQKuYNP
	wqLEnYb0BIcPkThnWqWmHLN8sS/FJEoXoz/h1gj35Cjh1z8lT3ANX2/Ywv2nPPJWC+nmiusT6O6
	Pnus0/hzpfQxLCAebyJzjAzhearVS1+BG9kK4VP0U7TT+mEGzxm651xZo7ZXat2qKXobnI3Vt7L
	UI9Hzfxt8KHC8YAnEqtpL5Ew2BGCAQ4agOZ8IaUCr18cJ88L8n5FJK6khSE1XwFzmiT07S4rKnW
	sj8A48rJbyot1PvCI60uuzwmF5G6IhdULnnZwTWYG34WG72l5oTQ7a6qq6DWbm/KK1gf0QC/KE4
	VeyEc78E2oeDyzwAtnb/ZGfAUzIjjUl7FeN1AEyLVP8Zdlk+68uj2pKMPT7jPZ/WzN2VHFqjRO4
	aA5
X-Received: by 2002:a05:6820:c74c:b0:71b:c012:423a with SMTP id 006d021491bc7-71c29cb3922mr3125650eaf.84.1796899365198;
        Thu, 10 Dec 2026 02:42:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2aa1a577sm5171139eaf.0.2026.12.10.02.42.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:42:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:42:32 -0700
Subject: [PATCH v2 2/2] clk: tests: Add tests for vetoed parent changes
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
Message-Id: <20261210-submit-clk-parent-abort-v1-v2-2-5f2e80614941@gmail.com>
References: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
In-Reply-To: <20261210-submit-clk-parent-abort-v1-v2-0-5f2e80614941@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Thomas Gleixner <tglx@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>
Cc: Brian Masney <masneyb@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Check that clk_set_parent() returns -EBUSY when a clock notifier vetoes
the new parent, and that the mux keeps its parent and rate. The mux
notifier must get ABORT_RATE_CHANGE with the rates of the cancelled
change, whether it vetoed the change itself or accepted it before
another notifier vetoed it. When the mux notifier vetoes, a notifier on
a child of the mux must get both PRE_RATE_CHANGE and
ABORT_RATE_CHANGE, with the same rates.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk_test.c | 165 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 165 insertions(+)

diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 0505ed357b20..3df29847f30a 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -2364,6 +2364,8 @@ struct clk_mux_notifier_ctx {
 	struct notifier_block clk_nb;
 	struct clk_mux_notifier_rate_change pre_rate_change;
 	struct clk_mux_notifier_rate_change post_rate_change;
+	struct clk_mux_notifier_rate_change abort_rate_change;
+	bool veto;
 };
 
 #define NOTIFIER_TIMEOUT_MS 100
@@ -2381,6 +2383,8 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		ctx->pre_rate_change.new_rate = clk_data->new_rate;
 		ctx->pre_rate_change.done = true;
 		wake_up_interruptible(&ctx->pre_rate_change.wq);
+		if (ctx->veto)
+			return NOTIFY_BAD;
 	}
 
 	if (action & POST_RATE_CHANGE) {
@@ -2390,6 +2394,13 @@ static int clk_mux_notifier_callback(struct notifier_block *nb,
 		wake_up_interruptible(&ctx->post_rate_change.wq);
 	}
 
+	if (action & ABORT_RATE_CHANGE) {
+		ctx->abort_rate_change.old_rate = clk_data->old_rate;
+		ctx->abort_rate_change.new_rate = clk_data->new_rate;
+		ctx->abort_rate_change.done = true;
+		wake_up_interruptible(&ctx->abort_rate_change.wq);
+	}
+
 	return 0;
 }
 
@@ -2406,6 +2417,7 @@ static int clk_mux_notifier_test_init(struct kunit *test)
 	ctx->clk_nb.notifier_call = clk_mux_notifier_callback;
 	init_waitqueue_head(&ctx->pre_rate_change.wq);
 	init_waitqueue_head(&ctx->post_rate_change.wq);
+	init_waitqueue_head(&ctx->abort_rate_change.wq);
 
 	ctx->mux_ctx.parents_ctx[0].hw.init = CLK_HW_INIT_NO_PARENT("parent-0",
 								    &clk_dummy_rate_ops,
@@ -2488,8 +2500,161 @@ static void clk_mux_notifier_set_parent_test(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Check that a vetoed parent change was cancelled: clk_set_parent()
+ * returned -EBUSY, the notifier was told about the proposed change and
+ * then that it was aborted, with the same rates, and the mux kept its
+ * parent and rate.
+ */
+static void clk_mux_notifier_expect_vetoed(struct kunit *test, int ret)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+
+	KUNIT_EXPECT_EQ(test, ret, -EBUSY);
+
+	KUNIT_EXPECT_TRUE(test, ctx->pre_rate_change.done);
+	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->pre_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+
+	KUNIT_EXPECT_TRUE(test, ctx->abort_rate_change.done);
+	KUNIT_EXPECT_EQ(test, ctx->abort_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->abort_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+
+	KUNIT_EXPECT_FALSE(test, ctx->post_rate_change.done);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(ctx->clk), DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, ctx->mux_ctx.current_parent, 0);
+}
+
+/*
+ * Test that if the notifier registered on a mux vetoes a parent change,
+ * the core aborts the change and tells the notifier.
+ */
+static void clk_mux_notifier_set_parent_veto_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk *new_parent;
+	int ret;
+
+	new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_parent);
+
+	ctx->veto = true;
+	ret = clk_set_parent(ctx->clk, new_parent);
+
+	clk_mux_notifier_expect_vetoed(test, ret);
+}
+
+static int clk_mux_notifier_veto_callback(struct notifier_block *nb,
+					  unsigned long action, void *data)
+{
+	return action == PRE_RATE_CHANGE ? NOTIFY_BAD : NOTIFY_DONE;
+}
+
+/*
+ * Test that a notifier which accepted a parent change is told that the
+ * change was aborted when a notifier called after it vetoes the change.
+ */
+static void clk_mux_notifier_set_parent_veto_later_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct notifier_block veto_nb = {
+		.notifier_call = clk_mux_notifier_veto_callback,
+	};
+	struct clk *new_parent;
+	int ret;
+
+	new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_parent);
+
+	/* Registered after the test notifier, so it is called after it. */
+	ret = clk_notifier_register(ctx->clk, &veto_nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ret = clk_set_parent(ctx->clk, new_parent);
+	clk_notifier_unregister(ctx->clk, &veto_nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret);
+}
+
+struct clk_mux_notifier_child_ctx {
+	struct clk_hw hw;
+	struct notifier_block nb;
+	struct clk_mux_notifier_rate_change pre_rate_change;
+	struct clk_mux_notifier_rate_change abort_rate_change;
+};
+
+static int clk_mux_notifier_child_callback(struct notifier_block *nb,
+					   unsigned long action, void *data)
+{
+	struct clk_mux_notifier_child_ctx *child =
+		container_of(nb, struct clk_mux_notifier_child_ctx, nb);
+	struct clk_notifier_data *clk_data = data;
+	struct clk_mux_notifier_rate_change *change;
+
+	if (action == PRE_RATE_CHANGE)
+		change = &child->pre_rate_change;
+	else if (action == ABORT_RATE_CHANGE)
+		change = &child->abort_rate_change;
+	else
+		return NOTIFY_DONE;
+
+	change->old_rate = clk_data->old_rate;
+	change->new_rate = clk_data->new_rate;
+	change->done = true;
+
+	return NOTIFY_OK;
+}
+
+/*
+ * Test that when the notifier on a mux vetoes a parent change, a notifier
+ * on a child of the mux is told about the change and then that it was
+ * aborted, with the same rates.
+ */
+static void clk_mux_notifier_set_parent_veto_child_test(struct kunit *test)
+{
+	struct clk_mux_notifier_ctx *ctx = test->priv;
+	struct clk_mux_notifier_child_ctx *child;
+	struct clk *child_clk, *new_parent;
+	int ret;
+
+	child = kunit_kzalloc(test, sizeof(*child), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, child);
+
+	child->hw.init = CLK_HW_INIT_HW("test-mux-child", &ctx->mux_ctx.hw,
+					&empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &child->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	child_clk = clk_hw_get_clk_kunit(test, &child->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child_clk);
+
+	new_parent = clk_hw_get_clk_kunit(test, &ctx->mux_ctx.parents_ctx[1].hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, new_parent);
+
+	child->nb.notifier_call = clk_mux_notifier_child_callback;
+	ret = clk_notifier_register(child_clk, &child->nb);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	ctx->veto = true;
+	ret = clk_set_parent(ctx->clk, new_parent);
+	clk_notifier_unregister(child_clk, &child->nb);
+
+	clk_mux_notifier_expect_vetoed(test, ret);
+
+	KUNIT_EXPECT_TRUE(test, child->pre_rate_change.done);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, child->pre_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+
+	KUNIT_EXPECT_TRUE(test, child->abort_rate_change.done);
+	KUNIT_EXPECT_EQ(test, child->abort_rate_change.old_rate, DUMMY_CLOCK_RATE_1);
+	KUNIT_EXPECT_EQ(test, child->abort_rate_change.new_rate, DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_mux_notifier_test_cases[] = {
 	KUNIT_CASE(clk_mux_notifier_set_parent_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_later_test),
+	KUNIT_CASE(clk_mux_notifier_set_parent_veto_child_test),
 	{}
 };
 

-- 
2.53.0

