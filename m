Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620724;
	b=JiuJebRbcKmJ6c45Ko/dXaQNRW5Q9TWL/CTTPx0zyK9T8qWKtlVPMMlpYZgWAnG9CEdZ
	 FZwAFzIlUb4bqw578bWrfU0QyzbPeIuE++RydIk4UvVxOL5bcpA44ryp/mHxm/8KegAV2
	 psFBMFBFiWay1ziU8Qt5PgnUFEOBhmX0m2uB/gWsutsOpBR4D0gffBBcfmitnlzrcvruM
	 BVCznRV1BGAhfDdf8ZHiK3oXGtZb9H522OOjbwwN59jigryOg3XuGR4ii+jjgHofLzzUs
	 T8cDiA1UYWx2fP0z4iFZ5XErly6yEv230tL+H5f5nSyujFUgh7Me5/6V+3/KM2ULqug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LmMh8vRPgzzQxf+KkdXd8nj8+1Zos3WcbltSK/6OR70=;
	b=OIwmqai2sYWAw2Vg3Q6Qj7C00hPF1N5tLIUZcPbjVVEtgpIzMpm/z28iLLx1es9axJAd
	 pO6cfWc3MFZ5oWGHRIkdRhzp05/D9NQtQ+c5AK7fFnmekHxrxxERJqJfet+HgySgEGn5b
	 bpn8AYnsOevkikzd7niNugd1oxwLv5U092dsOlGTkb9VyAq4f0F5WXLJiHjfA23IsQj+z
	 avMseFviZ+dudh7HTpcHxfl5XoJaIZ0/MxH5NzIpU2NQQ5Dy1a4RYriUC0ShS3LgzqT9e
	 cff7N8SgYHRa/gKj7QkkefK+afPIbck9HUE0J1TsUBU7Oyl4txtG61ttjVHYiWmRnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AhZ52z+i;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095EF606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 095EF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AhZ52z+i
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so9614525e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620722; x=1798225522; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LmMh8vRPgzzQxf+KkdXd8nj8+1Zos3WcbltSK/6OR70=;
        b=AhZ52z+icK5he9GXgNg8NEqQq1rGowhqz0t9JdtHe6HVwkOFw/5ev4wKZKQdzgsE53
         HZd48SpTOblYIqTEU/IX6x9B36hYMlwPAGaWi/ALUGoxfBA6wSuuyt9kujBWXOrghWZc
         v1pVdEu0kzTAsk0rBlXAEYPry06Asyc/D9DmbUMiGbjJ0fRR1WpK2wcaMLZNwOCihF7h
         LaKQDGmtz6s+aqg1Z4rHX4vsjeGb9CK6sedqdGAFnjfDKhnvCbsOiFCHY52fEm+fk17G
         Dad/lerO/LgjfNWsSEY1xjyXVHH5IcZDbVOVYlHu7kcHbTWwadaXEeAob+JTDlGgQj4L
         m8Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620722; x=1798225522;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmMh8vRPgzzQxf+KkdXd8nj8+1Zos3WcbltSK/6OR70=;
        b=bP+geapKJKwzU1GLd2BZHXiXXJyW4yLt23FKlTQwiBsecoYH43hWcUInFv0IzjnzFY
         mvJNDqUni1ky08GB1m/Gkhv6eycG/yLLHlMrWA2kPzmMsyvPAr1kn8PRizwqG2cln2hT
         z+uhthriT7tFyLtR0gj24A1/dqvAKJVOeUZKcGS64DpToEMf0z+6a6OE7eFggWBG6ISH
         xmKmk7sBjWrkljWrNUCWTqVlUgP37zEzJ90t5RxG8El1bWyLNlPmFtCammvQrbzG9yZr
         K8i5NMFwKCh1rvcPyFHEI7M+sj2IwLSv8vwF/WKOmpRWuczpwaF2LFU3tbaQmo4Nq2bN
         wF2Q==
X-Forwarded-Encrypted: i=1; AL+hErG7R7iMOPNKyXWtv0IUOR+fI4CYOjCklRjCkzzn1i33sUE8Ogzy0IoHHGmtgcOL60ODCB2nCO0bt/KudmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE83tmcevBij1z0NZ0P8CtL4JCCUnOApH/xftuecRXk7fQ/Dkm4
	znRDo31j7ExnNxQ+U9qm+Aj1EMcYVO9nv5nwrdc/oUQMLgwMVN3StB4yUaGHWQxIGSs=
X-Gm-Gg: AZFdTZdiyfwrtnOA3BOx3bc50u8b72w1TCwHcQoqgooMcdmW+NbjmQEeXD7KTRn0pB3
	Oq7IUpGkTDMIZz7ZNBKzorI3QADL/vdnT5YbYuNrrbIT+Fp98OcSh/gQQFOimEfANPvGcHyl8x5
	kH7NUf4WWauFxmo273i1C26RBO07D/hZEDalSpzbDtlaRIPVSgw6ipQhD3jRmvBfz2AZkCjCfj8
	kSRvutADTyQy4FtY7RMKu3LDHfdhbxPtxi562jdTGBPp7b4qsiLk0oPhb+re2eimvQUZSB+SLyt
	JvX/YGNO8b1XLWzu5Th1gUmzz6h40VHpBviOObhMAECJXl0mRwVW1E9SkOkttzLoPaLfVVjY9ua
	4gKtkYsIXxz15ffgIWI9xRFttDnptkjKDYhLpWF+FSMmDaSJLNuiXQG7j6qJOByNyCESU2q/TxG
	rRL6uEG6RHoraG89CSb+CRNbSYq6QCg/IsjK1Fbg4kxt490owkJY8N/5ie0a/qIUDZP/kDspiIK
	+Id9HYkDspFjJfbuTyFikf5yMKRpFZbMl5Z8cioJ78/UnWLG9jEHNcKgBnEEig7rsJ2mihraGB4
	vt7oEBtkdUUAxw+pN4+hoDN4ZNBV8KG7KFtRMKZ+zubN66i+NSUg/1cBXhsbrR5xwcUvFB1nSEz
	g7TRks/etGh0ABwo=
X-Received: by 2002:a05:600c:468c:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bdaddd9a99mr18360535e9.6.1797620722347;
        Fri, 18 Dec 2026 11:05:22 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a0be2sm15538625e9.1.2026.12.18.11.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:21 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:08 +0100
Subject: [PATCH 2/9] clk: only set req_rate when a consumer asks for a rate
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=11881; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=764NfvlcXUiamziNB7kLgJTH2/0lnjcsNAaSwNDikeI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza9eiE4W2eX3PKBJ6dTxBfcLLZw/71WszuZav6dx/
 ezE1AknOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRmVMYGV4tc/RMNOWUNA/P
 OVLDlnqmys75l/xZEw4vvnV/KpRTGxkZ7r8+8dD20aEzx/osngsd18ryT3gwdUlTaEV2/ZGT5vH
 VHAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

req_rate is the rate that a range change aims for. It must be the last
rate that a consumer requested. Currently, this is not always true:

- At registration, req_rate gets the current rate of the clock. A
  topology change also writes the current rate to req_rate. Thus a
  range change can move a clock back to an old rate that no consumer
  requested.
- clk_set_rate_range() records the clamped rate as a request. When the
  range becomes wider again, the clock does not return to the rate that
  the consumer requested.
- clk_set_rate() returns early if the clock already runs at the
  requested rate. It does not record the request, and an older request
  stays in place.

Record req_rate only when a consumer requests a rate: clk_set_rate(),
clk_set_rate_exclusive() and debugfs. A value of zero means that there
is no request. In this case, a range change aims for the current rate.

A topology change now drops the request of the clocks that it moves.
This replaces the fix-up done at orphan adoption.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      | 55 +++++++++++++++---------------
 drivers/clk/clk_test.c | 90 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 117 insertions(+), 28 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 4feffd45244c..c8ab47762194 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -79,9 +79,9 @@ struct clk_parent_map {
  * @num_parents:       Number of possible parents.
  * @new_parent_index:  Index of the new parent during parent change operations.
  * @rate:              Current cached clock rate (Hz).
- * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
- *                     initialized to clk_core->rate. It's also updated to
- *                     clk_core->rate every time the clock is reparented, and
+ * @req_rate:          The last rate requested by a call to clk_set_rate(), or
+ *                     zero when there is none. The request is dropped every
+ *                     time the clock or one of its parents is reparented, and
  *                     when we're doing the orphan -> !orphan transition.
  * @new_rate:          New rate to be set during a rate change operation.
  * @new_parent:        Pointer to new parent during parent change. This is also
@@ -1991,7 +1991,7 @@ static unsigned long clk_recalc(struct clk_core *core,
 /**
  * __clk_recalc_rates - recalculate all rates in the clk subtree
  * @core: first clk in the subtree
- * @update_req: Whether req_rate should be updated with the new rate
+ * @drop_req: Whether the requested rate should be dropped
  * @msg: notification type (see include/linux/clk.h)
  *
  * Walks the subtree of clks starting with @core and recalculates rates as it
@@ -2001,7 +2001,7 @@ static unsigned long clk_recalc(struct clk_core *core,
  * __clk_recalc_rates also propagates the POST_RATE_CHANGE notification,
  * if necessary.
  */
-static void __clk_recalc_rates(struct clk_core *core, bool update_req,
+static void __clk_recalc_rates(struct clk_core *core, bool drop_req,
 			       unsigned long msg)
 {
 	unsigned long old_rate;
@@ -2016,8 +2016,8 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 		parent_rate = core->parent->rate;
 
 	core->rate = clk_recalc(core, parent_rate);
-	if (update_req)
-		core->req_rate = core->rate;
+	if (drop_req)
+		core->req_rate = 0;
 
 	/*
 	 * ignore NOTIFY_STOP and NOTIFY_BAD return values for POST_RATE_CHANGE
@@ -2027,7 +2027,7 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 		__clk_notify(core, msg, old_rate, core->rate);
 
 	hlist_for_each_entry(child, &core->children, child_node)
-		__clk_recalc_rates(child, update_req, msg);
+		__clk_recalc_rates(child, drop_req, msg);
 }
 
 static unsigned long clk_core_get_rate_recalc(struct clk_core *core)
@@ -2631,13 +2631,25 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	/* change the rates */
 	clk_change_rate(top);
 
-	core->req_rate = req_rate;
 err:
 	clk_pm_runtime_put(core);
 
 	return ret;
 }
 
+/* Set the rate a consumer asks for, and remember it */
+static int clk_core_request_rate_nolock(struct clk_core *core,
+					unsigned long req_rate)
+{
+	int ret;
+
+	ret = clk_core_set_rate_nolock(core, req_rate);
+	if (!ret)
+		core->req_rate = req_rate;
+
+	return ret;
+}
+
 /**
  * clk_set_rate - specify a new rate for clk
  * @clk: the clk whose rate is being changed
@@ -2673,7 +2685,7 @@ int clk_set_rate(struct clk *clk, unsigned long rate)
 	if (clk->exclusive_count)
 		clk_core_rate_unprotect(clk->core);
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 
 	if (clk->exclusive_count)
 		clk_core_rate_protect(clk->core);
@@ -2719,7 +2731,7 @@ int clk_set_rate_exclusive(struct clk *clk, unsigned long rate)
 	 * so before the consumer code path protect the clock provider
 	 */
 
-	ret = clk_core_set_rate_nolock(clk->core, rate);
+	ret = clk_core_request_rate_nolock(clk->core, rate);
 	if (!ret) {
 		clk_core_rate_protect(clk->core);
 		clk->exclusive_count++;
@@ -2767,7 +2779,7 @@ static int clk_set_rate_range_nolock(struct clk *clk,
 	}
 
 	rate = clk->core->req_rate;
-	if (clk->core->flags & CLK_GET_RATE_NOCACHE)
+	if (!rate || (clk->core->flags & CLK_GET_RATE_NOCACHE))
 		rate = clk_core_get_rate_recalc(clk->core);
 
 	/*
@@ -3023,7 +3035,7 @@ static int clk_core_set_parent_nolock(struct clk_core *core,
 
 	/* propagate rate an accuracy recalculation accordingly */
 	if (ret) {
-		__clk_recalc_rates(core, true, ABORT_RATE_CHANGE);
+		__clk_recalc_rates(core, false, ABORT_RATE_CHANGE);
 	} else {
 		__clk_recalc_rates(core, true, POST_RATE_CHANGE);
 		__clk_recalc_accuracies(core);
@@ -3560,7 +3572,7 @@ static int clk_rate_set(void *data, u64 val)
 	int ret;
 
 	clk_prepare_lock();
-	ret = clk_core_set_rate_nolock(core, val);
+	ret = clk_core_request_rate_nolock(core, val);
 	clk_prepare_unlock();
 
 	return ret;
@@ -3978,19 +3990,6 @@ static void clk_core_reparent_orphans_nolock(void)
 			__clk_set_parent_after(orphan, parent, NULL);
 			__clk_recalc_accuracies(orphan);
 			__clk_recalc_rates(orphan, true, 0);
-
-			/*
-			 * __clk_init_parent() will set the initial req_rate to
-			 * 0 if the clock doesn't have clk_ops::recalc_rate and
-			 * is an orphan when it's registered.
-			 *
-			 * 'req_rate' is used by clk_set_rate_range() and
-			 * clk_put() to trigger a clk_set_rate() call whenever
-			 * the boundaries are modified. Let's make sure
-			 * 'req_rate' is set to something non-zero so that
-			 * clk_set_rate_range() doesn't drop the frequency.
-			 */
-			orphan->req_rate = orphan->rate;
 		}
 	}
 }
@@ -4160,7 +4159,7 @@ static int __clk_core_init(struct clk_core *core)
 		rate = parent->rate;
 	else
 		rate = 0;
-	core->rate = core->req_rate = rate;
+	core->rate = rate;
 
 	/*
 	 * Enable CLK_IS_CRITICAL clocks so newly added critical clocks
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 69e0b38aa8f0..2f0a4b288264 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1202,11 +1202,73 @@ clk_test_single_parent_mux_set_range_round_rate_parent_smaller(struct kunit *tes
 	clk_put(clk);
 }
 
+/*
+ * Test that a range set on a clock no consumer asked a rate of keeps the
+ * clock at its current rate when that rate is within the range.
+ */
+static void
+clk_test_single_parent_mux_set_range_no_request(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	struct clk *parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw,
+						  NULL);
+	int ret;
+
+	/* The parent changes the rate of the clock. No consumer requests it. */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* The current rate is in the new range */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must keep its rate */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+}
+
+/*
+ * Test that a rate request is not ignored if the clock already runs at the
+ * requested rate.
+ */
+static void
+clk_test_single_parent_mux_set_range_request_current_rate(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	struct clk *parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw,
+						  NULL);
+	int ret;
+
+	/* First request */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The parent moves the clock away from the requested rate */
+	ret = clk_set_rate(parent, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* Second request, for the rate that the clock already has */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_2);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Both requests are in the new range */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_INIT_RATE, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must have the rate of the second request */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+}
+
 static struct kunit_case clk_single_parent_mux_test_cases[] = {
 	KUNIT_CASE(clk_test_single_parent_mux_get_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_has_parent),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_child_last),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_disjoint_parent_last),
+	KUNIT_CASE(clk_test_single_parent_mux_set_range_no_request),
+	KUNIT_CASE(clk_test_single_parent_mux_set_range_request_current_rate),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_child_smaller),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_only),
 	KUNIT_CASE(clk_test_single_parent_mux_set_range_round_rate_parent_smaller),
@@ -1854,6 +1916,33 @@ static void clk_range_test_set_range_get_rate_lowered(struct kunit *test)
 	clk_put(clk);
 }
 
+/*
+ * Test that bringing a clock inside a new range is not taken as a request, so
+ * that widening the range again gives the clock back the rate asked of it.
+ */
+static void clk_range_test_set_range_keeps_request(struct kunit *test)
+{
+	struct clk_dummy_context *ctx = test->priv;
+	struct clk *clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	int ret;
+
+	/* The consumer requests a rate */
+	ret = clk_set_rate(clk, DUMMY_CLOCK_RATE_1);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The new minimum is above the request. The clock moves up to it. */
+	ret = clk_set_rate_range(clk, DUMMY_CLOCK_RATE_2, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_2);
+
+	/* The request is in the range again */
+	ret = clk_set_rate_range(clk, 0, ULONG_MAX);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The clock must return to the requested rate */
+	KUNIT_EXPECT_EQ(test, clk_get_rate(clk), DUMMY_CLOCK_RATE_1);
+}
+
 static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range),
 	KUNIT_CASE(clk_range_test_set_range_invalid),
@@ -1866,6 +1955,7 @@ static struct kunit_case clk_range_test_cases[] = {
 	KUNIT_CASE(clk_range_test_set_range_set_round_rate_consistent_higher),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_raised),
 	KUNIT_CASE(clk_range_test_set_range_get_rate_lowered),
+	KUNIT_CASE(clk_range_test_set_range_keeps_request),
 	{}
 };
 

-- 
2.53.0

