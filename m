Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720133;
	b=FGuu0Kwo78acUVEjTRn8WLlzq6xfzRRJVcSAt2VV4XNVE+7YKcbG75MxO+dWEfB+IvwL
	 b1pw8/eev603wsu+7sAWu+yss5qIgr0fHs8bAc9bBxHYweVmQ/jhbSYkAQ8Q95D3kDP52
	 vqCQ9uzFiSOsnhxggUoQ2JnCcRgvBmAXNxAxtEqYmCX73ocJj08gi9p5h09Q8/APn4LxR
	 TFUhuhrSkqGUIojs/FQTNoIQn0Sm1woXyaoAFPjYCFkUV3+QDF8BRVv9Zmc2IeJQ3GgFS
	 TcATDYfdZqAENnEet+EFw/HEPY7lgz8TdzGpCkkArho6x4GgFNmKntLAC/AlCoUw/eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IiVY0E6LuCmZwudUNAfZkf5iwuQMVPCYZbggZXykU7I=;
	b=L89CIS9dZO4QRI4DhZp0x1xKqw/iAFoh7H3fE8/GPWGHQUxD5vTtqE5CZxEw0dhaNlPe
	 9UawNeBO+oAStp67Cn75ytTrsCSOSoJl7dwkWZpNTcJ2XNWCex7YiAmgnNF784PZ4nBA5
	 P65WnCiTF1COlNpGZBdd5i6X16FuMr8KZbP9nvd+4Qz5wyM51LCZHs4LYJZdLW0kXWzKJ
	 Ak/Mb+IEoeJnFM95Mn/k2GXjWZ3o050hBTibP3+Cb13kCkzuegXkQWLcefJ2zTyUbqjYn
	 7VouixayakzJSdx2COcHUcHbkcHXnUGvGUOvD5H8vPc6j0I2cq860TkXbCgyyfHSU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPZeyZT4;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DD860A263B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DD860A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPZeyZT4
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-499f20c7054so1757201fac.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720132; x=1798324932; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IiVY0E6LuCmZwudUNAfZkf5iwuQMVPCYZbggZXykU7I=;
        b=GPZeyZT4w2K7ct7L6azsoxbEDbpBAGVn02ldG0Kc6pAvXRVoFyPNZPYYyhlBnkkKkB
         L5nZv17oEoimcYP92gxmiKkIXk/mufqVMyPhs6ggrBJdKJQVKd5PHW7G8wNu+f0w2eMm
         MGy1SWEfmKIdsErKpDtP9KJfavWEfmdT1lhGvvypbXEoHimoQF+n+MqcJmZbAc2SUleA
         C6pV+nLlMeTk4Vks7QywGa0Eq9ysBnX7pWbvlldJFb7lna9z2p7cZx+7drMgk30DZq1x
         PWNCatTXzytc+9yGl+0kELTvOXGq83qE+U+t0FvbT+wqavwprrsWlMzWPOVHoLmjeMJb
         Kp4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720132; x=1798324932;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IiVY0E6LuCmZwudUNAfZkf5iwuQMVPCYZbggZXykU7I=;
        b=YYyJhtE+mlESggOLhmZF14tiJyI4BRRhxVuYl2JfRArOv9vSdNmTb7qPqi/ZTJtLxo
         +ZmpmFu/aYC929Cl19YSYdAFlVYbLxLDtld9yKZHf1/zPDD+vYZJz2Em9doB9EtBq5VZ
         SqGFN8TwJr/Pk+IdotdpulzWX+B4kcWzcjEH6dvo7Ilw1BpfCLOcQlfJlxjkGWTvK0xr
         ywMf5VcUL+sF0YtRs7jCeygk2cn0h/57fpuGOg9KGaJWL3fn3yHonR4U0AcXWHrcxSEv
         QguVrG3H4xJZX+k+YI0nweNkEDb9RcAsZDVEXMphHhOd3NvIyrdzQlIuN+P9eJWc4czk
         n7nw==
X-Forwarded-Encrypted: i=1; AL+hErGDXCGfKzJtZolK0HnBbUMNZkRzf6ARUrv6mhKKV0e6p+Ovo18z4gqMqesrVOyqHL5xhPqv0rqygGcVVp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVerEv4pdMvQtAcYHBlQETniHCNA8mvqfWrA34LcCR1F6ieMX4
	X7PEUouslqo2umPb28CBDLu2AzrvPdhaPXDYAjKECc5lkfORgtjvrp5o
X-Gm-Gg: AZFdTZd/uw3L8TQl9BHFCfjP5NKhvq6Qv0PlIb7m9ULHA1lqthap7wNbpCCHVkZ3ky7
	MtE+sp61Znmi5JSbNOwOsKkm6H5VAY/nEiV45gViXqLr+WuMwBVbZNOvwTLWVAqfq7651PEkxQD
	YUXDB4o15ot5UsqjMX8MuB+3bwleBIBqgT1ZsEv2EJr2QJGRBijLAUw73hjrkDoRXKSSnnfqPrI
	dFZkmC3hLRf97d25QATaYQgaHVnJ/5dD+vVkUSYgCV6R7UbtVCHS7Ouexz9BPI5do3+Aqe4HH0m
	AsIXnYof4kcn0PDlPg6PaBTu5EDrH4wDGXFsuxN+6T6Ad+3bN2q36JdClsbfyyPAAUof4wNK7K9
	qG2jZK3iyqA8v4bD/LLRnBeEYr2pmtU6acxv0D/LjcqPw0bE2bXQxulfkdZwRezM1h27LrxyE4y
	b0DkDvqRdMKUQ+IcrBcDtaB4N1ejKZk7LprWJviJ5rfI45W+tEZ708rECzxtoWdPvR0RgTvXQON
	gaub5hdlKl737QG09+yxlf3MgXSANWYAcZ5nZZn8KIQRs/jWzbUIjNwtkTJtAeh9oCRKYx5eT77
	b5vsmoXiNOntAtSv8DGX/Nu9QAQS0ec8g3ADqeceQAwA6AC0Tizb8KYVPVk5ME8B7olc1umB4T0
	qfJ1rDLbns9eDi/qIVWTmKypTGUGV7iwG+YpTiVG2Hig9emFTo8/eaqcWyi+alnSNHlyv+cO8C+
	zHaGJu1Q2UBR7oDJlbNR74UvQARTXg+PENLCE+CKV8k6dsfAa+qv6IYiokiII3RW8uXbHvY1Etw
	6i4
X-Received: by 2002:a05:6870:16e2:b0:479:be68:ce94 with SMTP id 586e51a60fabf-5126d2c0ce8mr1944965fac.26.1797720132030;
        Sat, 19 Dec 2026 14:42:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:42:11 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:52 -0700
Subject: [PATCH v5 21/25] clk: Propagate runtime PM errors when predicting
 clock rates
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
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-21-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
X-Mailer: b4 0.17-dev

If a divider cannot resume while clk_set_rate() calculates new rates,
the clock core can change its input without notifying its consumers.
For example, halving the input of a divide-by-two clock makes the new
input equal to its old output. Using the input as the proposed output
makes the PRE walk skip the divider and its descendants. A parent
switch can likewise send PRE with the wrong rate.

A clock without a recalc_rate callback inherits its parent's rate.
A failed runtime resume does not mean that a clock with a callback
does the same. Report the resume error separately from the rate and
stop the request before changing hardware. On a parent switch, unwind
any notifications already sent to ancestors.

Keep the existing best-effort behavior for cache updates and for
CLK_RECALC_NEW_RATES, where the clock has already been programmed
and the remaining subtree still needs to be updated.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c | 62 +++++++++++++++++++++++++++++++++++++------------------
 1 file changed, 42 insertions(+), 20 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index c7c557152083..97e77c2ad388 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2135,16 +2135,23 @@ long clk_get_accuracy(struct clk *clk)
 }
 EXPORT_SYMBOL_GPL(clk_get_accuracy);
 
-static unsigned long clk_recalc(struct clk_core *core,
-				unsigned long parent_rate)
+static int clk_recalc(struct clk_core *core, unsigned long parent_rate,
+		      unsigned long *rate)
 {
-	unsigned long rate = parent_rate;
+	/* Keep the parent rate as a fallback for best-effort refreshes. */
+	unsigned long new_rate = parent_rate;
+	int ret = 0;
 
-	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
-		rate = core->ops->recalc_rate(core->hw, parent_rate);
-		clk_pm_runtime_put(core);
+	if (core->ops->recalc_rate) {
+		ret = clk_pm_runtime_get(core);
+		if (!ret) {
+			new_rate = core->ops->recalc_rate(core->hw, parent_rate);
+			clk_pm_runtime_put(core);
+		}
 	}
-	return rate;
+
+	*rate = new_rate;
+	return ret;
 }
 
 /**
@@ -2174,7 +2181,7 @@ static void __clk_recalc_rates(struct clk_core *core, bool update_req,
 	if (core->parent)
 		parent_rate = core->parent->rate;
 
-	core->rate = clk_recalc(core, parent_rate);
+	clk_recalc(core, parent_rate, &core->rate);
 	if (update_req)
 		core->req_rate = core->rate;
 
@@ -2424,7 +2431,9 @@ static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_
 
 	lockdep_assert_held(&prepare_lock);
 
-	new_rate = clk_recalc(core, parent_rate);
+	ret = clk_recalc(core, parent_rate, &new_rate);
+	if (ret)
+		return ret;
 
 	if (core->notifier_count) {
 		ret = clk_notify_pre(core, new_rate);
@@ -2442,9 +2451,11 @@ static int clk_notify_parent_change(struct clk_core *core, unsigned long parent_
 }
 
 static void clk_calc_subtree(struct clk_core *core, unsigned long new_rate,
-			     struct clk_core *new_parent, u8 p_index)
+			     struct clk_core *new_parent, u8 p_index, int *error)
 {
 	struct clk_core *child;
+	unsigned long rate;
+	int ret;
 
 	core->new_rate = new_rate;
 	core->new_parent = new_parent;
@@ -2455,17 +2466,24 @@ static void clk_calc_subtree(struct clk_core *core, unsigned long new_rate,
 		new_parent->new_child = core;
 
 	hlist_for_each_entry(child, &core->children, child_node) {
-		child->new_rate = clk_recalc(child, new_rate);
-		clk_calc_subtree(child, child->new_rate, NULL, 0);
+		ret = clk_recalc(child, new_rate, &rate);
+		if (ret && error) {
+			*error = ret;
+			return;
+		}
+		clk_calc_subtree(child, rate, NULL, 0, error);
+		if (error && *error)
+			return;
 	}
 }
 
 /*
  * calculate the new rates returning the topmost clock that has to be
- * changed.
+ * changed. Only the refresh after a rate change can pass NULL for error:
+ * the hardware has already changed and the walk must finish.
  */
 static struct clk_core *clk_calc_new_rates(struct clk_core *core,
-					   unsigned long rate)
+					   unsigned long rate, int *error)
 {
 	struct clk_core *top = core;
 	struct clk_core *old_parent, *parent;
@@ -2513,7 +2531,7 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 		return NULL;
 	} else {
 		/* pass-through clock with adjustable parent */
-		top = clk_calc_new_rates(parent, rate);
+		top = clk_calc_new_rates(parent, rate, error);
 		new_rate = parent->new_rate;
 		goto out;
 	}
@@ -2538,10 +2556,11 @@ static struct clk_core *clk_calc_new_rates(struct clk_core *core,
 
 	if ((core->flags & CLK_SET_RATE_PARENT) && parent &&
 	    best_parent_rate != parent->rate)
-		top = clk_calc_new_rates(parent, best_parent_rate);
+		top = clk_calc_new_rates(parent, best_parent_rate, error);
 
 out:
-	clk_calc_subtree(core, new_rate, parent, p_index);
+	if (!error || !*error)
+		clk_calc_subtree(core, new_rate, parent, p_index, error);
 
 	return top;
 }
@@ -2746,7 +2765,7 @@ static void clk_change_rate(struct clk_core *core)
 
 	trace_clk_set_rate_complete(core, core->new_rate);
 
-	core->rate = clk_recalc(core, best_parent_rate);
+	clk_recalc(core, best_parent_rate, &core->rate);
 
 	if (core->flags & CLK_SET_RATE_UNGATE) {
 		clk_core_disable_lock(core);
@@ -2760,7 +2779,7 @@ static void clk_change_rate(struct clk_core *core)
 		clk_post_rate_change(core, old_rate, best_parent_rate);
 
 	if (core->flags & CLK_RECALC_NEW_RATES)
-		(void)clk_calc_new_rates(core, core->new_rate);
+		(void)clk_calc_new_rates(core, core->new_rate, NULL);
 
 	/*
 	 * Use safe iteration, as change_rate can actually swap parents
@@ -2838,7 +2857,10 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 		return -EBUSY;
 
 	/* calculate new rates and get the topmost changed clock */
-	top = clk_calc_new_rates(core, req_rate);
+	ret = 0;
+	top = clk_calc_new_rates(core, req_rate, &ret);
+	if (ret)
+		return ret;
 	if (!top)
 		return -EINVAL;
 

-- 
2.53.0

