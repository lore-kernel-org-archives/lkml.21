Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214671;
	b=BtUb31n2VnuAYlJeHdlCN4iSkajnDTYMZ1hzcArr3o6FpQACG2TrIsOA167sOiVP5mJW
	 4QH1BoPMLSLEgKX4wZG8L0RsuU+2mRxArf8ZlfVf9NLru2OWsKw8//jvzC9JskQAcg5U8
	 Pj09RsVQ7ayfyvaZE8o7Y2qfR65VhgN/3Ed5JvYyO7E7ZKhROVbGzN/kK7Ws8hYEfMDxS
	 LIUTp8PzA9v3/NubuO+gp/56JzuSnIMOFtsnaO4DSDvpeHtM7Sl2UDpD8j0n5z8lqT+sk
	 ppNnQeZ3/fAoHtxizXQaFonXlIkRsnlWDLyRcLBrrN5l92GSMA0ro9MDSCe9c7Hcsjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fiGhb9It2mp2Qg33sxUc+CoQEJPhMIRuGuxFLB86Na4=;
	b=bdmEhnoC8RnRo9uemcs1DBMPQuYl/6r5UEdYOtWRM2kEMkSTif9RlYW/MMswhR9Yxq3L
	 /Qky/6DUup/C0bQaMpUb7Lw60QMwk7q2p8fb5G0tWtW/Svovzn7MbJINxxqO0Y5PxyB1c
	 B1NMkIW91aC1aFBklWFJx7G0UVVqM0mvymA+NodSZ4C2s0awTpo5wKBG6v94MpnpMg36h
	 C1zLF+dGsVDgO1RPB9J3WdcEfCDv1EYOsfsXfk/6B99BXPQD+VzXj+iZZN2GJnDmeYCnt
	 9wJ0UmeiNS/0rmgRjEzF0ifIsfOM32/zCkoJWhahy1ZbIFcE2H6K1zzaMb/Z6+5rQCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wi/4pTsL";
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF097606B425
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF097606B425
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wi/4pTsL
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-48ed0b68895so1650368fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214670; x=1797819470; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fiGhb9It2mp2Qg33sxUc+CoQEJPhMIRuGuxFLB86Na4=;
        b=wi/4pTsLg/cO0Lty0XN84wn6UD9FNwNOn25SPdOpni/OYNG1tI/+P/IjgenVL9J8/X
         /cKImXsyh0hp0fzjvKJSqZXEL0bDuwaKo913R6hCdDjDs9JOBNyXcUNvof5QwcDCSRwC
         nyAV5naH/kwH4HmW6+uTkYGwO0Qvurh5/jb7ephQ1dIkQDDgxiWgepy1nzIMURjfWVVo
         ilDwX0THN3vUn9KLLN57qB4fsruiPTMq5FaQPCsY8GIVRvm/ZWleWlf9jA4uuuhochSy
         gtUv4FJgH1ahH3GZmm7ECB4IXq2DXXUuczjyegP1KqIFbtzxzLZj1vGu53yAjfx6i4Et
         1pIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214670; x=1797819470;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fiGhb9It2mp2Qg33sxUc+CoQEJPhMIRuGuxFLB86Na4=;
        b=KyWxCDSKvWPCDOwF+MXAIBG0fHnK3l4HSIpm9phI30+L4uD/kuDpiGtNSJ4QqK83i4
         XDMNi5kAUkiuadX+F7GXEVRHK/7UhiAJzsptd3+InLplIESthNye7xmlOLqM/6WA8nmo
         4cmIvPvQfGtMaPYFB2+a+V87NO+azE+Kqkm3eoY6EHQ1VRsa2YoACQ4aSpESk8zR/RQf
         EvFnRuW65Y0fYZajNnu1Dvqd1xg6MSK8mkGXZKLxmtfT4QtiH9SCNsJq+w+WNpO4rLge
         L5oeMOp0aUmYWOlaxq3B2hWQNEAF1UI3l/Uwq2KH5J/4jRk6rsH0KX1lBaAHMe3S1b3l
         NOlQ==
X-Forwarded-Encrypted: i=1; AL+hErG+oaxiKQx7gKc5tri8RY80kWalMgoo7LKRLaEp/qqWxkwUl/igTg+Y6m66XlzLd+eT1tknoGs2WT1bSzU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvQWFXAz29Yhaq23dYrHIXoot7xg1B0Pg5QZW1PZkU8tZmJ6pS
	NF/eaoWoBiEsr8mwg1HqUbNA9BAPvFzj+yZR34Tll1O415O7pwZ+KXOl
X-Gm-Gg: AZFdTZdkkZh/khK3WUPrAwZoZ3zS/NuVfe0dXEv5Rzk11l5xuKi1JyDe4iLzxZdE+j/
	/FpyYPH5mZkqUlDwJETmOUt732CsxJT5+vcCyjJGv16CYdC+oNdxaC0v7ReqfG2lRsTaO4aMKII
	R/SnS39h6aTRmIkiwWw71DxIKgvBQKvO365BuTD08dF7XZOYJq80wdu+pHN0DvKMuwRNh81n8tx
	U7YCJvH5CVvN9DX7i+/EcQwOBs2Azc+sifktsPrJrO4FJnISgSFGG3LhQCtzufA6aqiNh6JbVs9
	LEmCrvt44U6tzuyhzZnO2WO8aZREf39/PAWXmw6ZY39lE+Jh0GzpZRBzm4zYIWXAMtK/51DrDIG
	BJuIzNultlYbWtuI64P/HIqlLpHz+4kbXDIr+2/wE9W2vCK9dpBtUD/OLmWv3HnmJe5gjzIMN5w
	DhojelxisLB0wGvtob3XS3LTdtLOAPV9pDZXxw27vaKfr1SZmzWUWpv+j+EtMTna1UNCnQeTVxW
	4KqgVZxKqi8n9kb32SGqAbU2AmxJ2YjJRjcQje9b+RRcHViTzsZB7PuhmbFFWiVDtIynPwLHt4B
	7fIotRW4MVWNRfk9rd5AE9kloFEZxkNoQecmwHuRDb8Q8ps3/+GTmBDV/+Dfij20PV3Dis9EBRm
	neS278rWv1z8r7vydMDDxjG8rQ7OqS5QhhXwPzm1kJN9DVoxKZ5BuJeKgl1I9lh7ArKSoi/iR3I
	fPlazRkoo9Uu/71sKnGuOLm0oTki6hC2bGZ48vTG252keGL00r2psXCwLnVFHI2OVs52AUR/G20
	GbltkkIkcs1oz0Cw5yFHs0GeQ==
X-Received: by 2002:a05:6870:eca6:b0:48f:e22e:7f8d with SMTP id 586e51a60fabf-4fe2c4a6e6bmr5808759fac.46.1797214669709;
        Sun, 13 Dec 2026 18:17:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:17 -0700
Subject: [PATCH v3 18/19] clk: Keep notifier chains on the clock they
 monitor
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-18-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

Each PRE, POST or ABORT walks the global list of notifier chains under
the prepare lock, including chains registered for unrelated clocks.
Aborting a change repeats that scan for every clock reached by PRE.

Keep a list on each clock core instead. Use an hlist so the head costs
one pointer per clock. Continue to insert new handles at the head and
keep each handle's own SRCU chain, callback argument and priority
ordering.

Move the notifier and lifetime counts into alignment holes to keep
struct clk_core in the 256-byte allocation class on 64-bit systems
without debugfs.

Cc: Russell King <linux@armlinux.org.uk>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c   | 41 ++++++++++++++++++++---------------------
 include/linux/clk.h |  6 +++---
 2 files changed, 23 insertions(+), 24 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 1e656c87f060..58d8da73ad97 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -42,7 +42,6 @@ static DEFINE_HASHTABLE(clk_hashtable, CLK_HASH_BITS);
 
 static HLIST_HEAD(clk_root_list);
 static HLIST_HEAD(clk_orphan_list);
-static LIST_HEAD(clk_notifier_list);
 
 /* List of registered clks that use runtime PM */
 static HLIST_HEAD(clk_rpm_list);
@@ -87,6 +86,7 @@ struct clk_notifier_change {
  * @parents:           Array of possible parents (for muxes/selectable parents).
  * @num_parents:       Number of possible parents.
  * @new_parent_index:  Index of the new parent during parent change operations.
+ * @notifier_count:    Number of notifiers registered for this clk.
  * @rate:              Current cached clock rate (Hz).
  * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
  *                     initialized to clk_core->rate. It's also updated to
@@ -109,15 +109,15 @@ struct clk_notifier_change {
  * @accuracy:          Accuracy of the clock rate (parts per billion).
  * @phase:             Current phase (degrees).
  * @duty:              Current duty cycle configuration (as ratio: num/den).
+ * @ref:               Reference count for structure lifetime management.
  * @children:          All of the children of this clk.
  * @child_node:        Node for linking as a child in the parent's list.
  * @hashtable_node:    Node for hash table that allows fast clk lookup by name.
  * @clks:              All of the clk consumers registered.
+ * @notifiers:         Notifier chains for this clock's consumer handles.
  * @notifier_change:   Saved rates for the innermost PRE notification.
- * @notifier_count:    Number of notifiers registered for this clk.
  * @dentry:            DebugFS entry for this clk.
  * @debug_node:        DebugFS node for this clk.
- * @ref:               Reference count for structure lifetime management.
  *
  * Managed by the clk framework. Clk providers and consumers do not interact
  * with this structure directly. Instead, clk operations flow through the
@@ -137,6 +137,7 @@ struct clk_core {
 	struct clk_parent_map	*parents;
 	u8			num_parents;
 	u8			new_parent_index;
+	unsigned int		notifier_count;
 	unsigned long		rate;
 	unsigned long		req_rate;
 	unsigned long		new_rate;
@@ -153,17 +154,17 @@ struct clk_core {
 	unsigned long		accuracy;
 	int			phase;
 	struct clk_duty		duty;
+	struct kref		ref;
 	struct hlist_head	children;
 	struct hlist_node	child_node;
 	struct hlist_node	hashtable_node;
 	struct hlist_head	clks;
+	struct hlist_head	notifiers;
 	struct clk_notifier_change *notifier_change;
-	unsigned int		notifier_count;
 #ifdef CONFIG_DEBUG_FS
 	struct dentry		*dentry;
 	struct hlist_node	debug_node;
 #endif
-	struct kref		ref;
 };
 
 #define CREATE_TRACE_POINTS
@@ -1976,19 +1977,16 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	cnd.new_rate = new_rate;
 	cnd.context = clk_active_change;
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
-		if (cn->clk->core == core) {
-			cnd.clk = cn->clk;
-			if (msg != PRE_RATE_CHANGE) {
-				srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
-				continue;
-			}
-
-			ret = srcu_notifier_call_chain(&cn->notifier_head, msg,
-					&cnd);
-			if (ret & NOTIFY_STOP_MASK)
-				return ret;
+	hlist_for_each_entry(cn, &core->notifiers, node) {
+		cnd.clk = cn->clk;
+		if (msg != PRE_RATE_CHANGE) {
+			srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
+			continue;
 		}
+
+		ret = srcu_notifier_call_chain(&cn->notifier_head, msg, &cnd);
+		if (ret & NOTIFY_STOP_MASK)
+			return ret;
 	}
 
 	return ret;
@@ -4587,6 +4585,7 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 		goto fail_parents;
 
 	INIT_HLIST_HEAD(&core->clks);
+	INIT_HLIST_HEAD(&core->notifiers);
 
 	/*
 	 * Don't call clk_hw_create_clk() here because it would systematically
@@ -5049,7 +5048,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	}
 
 	/* search the list of notifiers for this clk */
-	list_for_each_entry(cn, &clk_notifier_list, node)
+	hlist_for_each_entry(cn, &clk->core->notifiers, node)
 		if (cn->clk == clk)
 			goto found;
 
@@ -5067,7 +5066,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+	hlist_add_head(&cn->node, &clk->core->notifiers);
 
 found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
@@ -5103,7 +5102,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 
 	clk_prepare_lock();
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
+	hlist_for_each_entry(cn, &clk->core->notifiers, node) {
 		if (cn->clk == clk) {
 			ret = srcu_notifier_chain_unregister(&cn->notifier_head, nb);
 
@@ -5112,7 +5111,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 			/* XXX the notifier code should handle this better */
 			if (!cn->notifier_head.head) {
 				srcu_cleanup_notifier_head(&cn->notifier_head);
-				list_del(&cn->node);
+				hlist_del(&cn->node);
 				kfree(cn);
 			}
 			break;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index b1c103e5af73..c0d48f8209d3 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -45,8 +45,8 @@ struct of_phandle_args;
 /**
  * struct clk_notifier - associate a clk with a notifier
  * @clk: struct clk * to associate the notifier with
- * @notifier_head: a blocking_notifier_head for this clk
- * @node: linked list pointers
+ * @notifier_head: SRCU notifier chain for this handle
+ * @node: link in the clock core's list of notifier chains
  *
  * A list of struct clk_notifier is maintained by the notifier code.
  * An entry is created whenever code registers the first notifier on a
@@ -56,7 +56,7 @@ struct of_phandle_args;
 struct clk_notifier {
 	struct clk			*clk;
 	struct srcu_notifier_head	notifier_head;
-	struct list_head		node;
+	struct hlist_node		node;
 };
 
 /**

-- 
2.53.0

