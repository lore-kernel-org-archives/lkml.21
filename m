Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383579;
	b=PDM2XugFtUNEGJ4I+txhX7D2ikkaZxqE7luD60Wz0mRCZ54z/W3AKgV0WA0hNdfeiGER
	 DLkxRBHmQeyQ9JUcylNCpjlssKjcVvY1K+ZAERTOlCc9apHCP6jBv4LFyXMSVBrGwd6WR
	 6a5W2EgO7IT98jcFPWs7SixmeJRr5Fu1g2I0ufvn9GPy4PptMR2yRNLFjys76pdMlKslq
	 Ba/GPqo/fqKQSeoDyJFf9nQqBNKwbetHPd2ogy1FqRUfpDOPsdiEUKQjxuwGESB0AY3Pg
	 5v4MvM2Lp4MNhuiXToMVZf3lsvcHzr+8/HLF8SLshmk/vGrQLpPEpfPpdgQAVyjwIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
	b=geom524CC0kO864CE4XO8yg8oSQ+yKOOIC9ZHPCtpxU3aO/8bKElyTAMzsOdWvRubKkr
	 lOpVUznwQTnDOEkhZxtD/Bu6+E/QXBq20zGN/Nv/PhFt3x2dnwl2x0/GLZEv97JMp/GRO
	 8Mf6M+dfpZWmZbkWbA+tg1EgylKp7rYV4mQufQOHQxdEyAY8lysy48LjV/zLMsYvRUOES
	 cvSwR8Bshf57tPecNcVqfYD1/LlyF49nliooZ3gxlyDz3nPzyDS59Nk9wK3wvcp53Q4Lm
	 cnXSJZisf8uP34QS6nyWECTHnUIge93h55WWRbnNtAtISILNjf81GeD3vCg3fv5qXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf1+xTgG;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3C4606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3C4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf1+xTgG
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48e9476e26aso589338fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383577; x=1797988377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=zf1+xTgGAisPOwMuxjMUwJErnaVeFzql4BpgCJh11uN12bQHCbKYXri2OwhGA4qInK
         98DMT3hiOoq7ZCc7QayaT5w1ZO0KD/ALd9iiPL89Gy85gFKGl/uXKFN0iVNel8esksvA
         u7h+fJVRktCtmcRlu+AHxBriEOvplJ32ABZw8G5In2UI/SLw2MXUaAGU+hqbXwWmNBf+
         CHFI2zq/wvbhHIwdg1Ofsfhx5c4VUpP0CIcVDrnKEhj4eUzQJ865n+lXa6OLrhjzWJxq
         Or78SxnmJZuWqHGLU1GNbEJs5oDS+kwbk0DJKviyyJnrEYS/iLgS8m593t1icypR4VcN
         e3uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383577; x=1797988377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=uzjGLvbZLMW+/y4jrY6nAWxKwErU0sJFUMwZNJ5XXyZxEF+No5ATWVRzkNmq+wV7KZ
         5AOqsqr48MZ6weS+DBps0T15Qcg9OgT9d2q1begavi2fTPnZ/r7lthOdESuyU2YMFpFo
         Opu085Pfh8O6qGFKnAvEhKAxlH/UgwVfY0MjFfMMg1uezYWYdZJzAMeZdkcYXVRi4OPT
         jziSFn9CefSLSyGolHV0FOTzdkalD792e3lAwh+t/42IgthNWzyJrFG7M8QhD1Zo5m+U
         /Y10BJRn9paKq5ug0W9OMvsw98Ey07Oab3hTyZtS9dXOMKJrTtBYDEwoCe8EK8XRj3v0
         UAnQ==
X-Forwarded-Encrypted: i=1; AL+hErFJMYHKPqTBg9gnESMBiv9rIchPMUDxdjTQ1GxeZ9D5PaTgevtMJEERWJFVaGtMwFqKjhOrPcYDTY5EGhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwmUs18iMVPMAnfaEekUb8V5Auw11pV1SPIpK6NaX4j1fvMWyU
	MrTutwhlNzExwF+bWfd6J0LJzPSF+yNJk2Xr1W5dbLjmKdFOcrh0kq0v
X-Gm-Gg: AZFdTZdFuuHE/caLapE2d6tVfnsNxPzHPFp0oh3IUwC1mJM7AHXjBoklz5zlc9LSIWH
	QTitpp7yh4Bc+BzB+hpWKtdbQhhHIFlbR5/S1KhwbqUv9as0KV1a2tc3qzswUzAzx+fnO1t4qrS
	Gov016MkOal9fslB/hUKTEuCD77Rz79pYVsk9wFbhqFmGwxKVMN31jVregMTDD350kONx5kCyU6
	0dMeW0WfDQdKsI+bvfRlBxStOltjfXLdBBwXPaWu7VDseBdr8rBhEIuGt73tmUBO1kPjck8b+Vv
	mO9KdgcXT/7XZw/Iql+rAQED+/lol3nwcH+hhVIrYt0hq/ptJx2um0J+AbocrvHpXecmPGd06m1
	mAkHxIxlc3flG+/tGgW6u3WiujWBRepTl/wa63A9L+qUA61d8x0UmQSQxEqEeV2gaBz32pi50Yl
	woRUW0MaMWJ+ibzStBD3xIYiMoTdpBUbfRT/1k8zOOAIjLtnkiV6ddmccPf2NO7nw+7ukVrOz/W
	GCKHMoAcYeU9mAZdEsg5A2WOoYt/T6dIfargHyeBpYkkbB4+n+Tsyyui5GfGdPMO34KbpIhqlNS
	22Hlso97aoFdnv8cxITZ6H4Kt3I8/UgEiewRWQGHwAzZExa9QP2kTQax3b+NqVVwziRMTnNdKd3
	ncvW+op4g+XvDP5x3fyQ5mxI+sTw8kvAZ9OgLxyYo++qTmc5CyD5CfjV7X317SBGDPtq3lrmsAH
	quKYltRLNUoSGROVc0GhCVV/pz0MZloTDvoNo4q1enA6TtTfJhNqqErblROiMGgwkGMT0KkPqgx
	eI=
X-Received: by 2002:a05:6871:154:b0:493:bd68:526b with SMTP id 586e51a60fabf-508c7009a3amr1669482fac.51.1797383577306;
        Tue, 15 Dec 2026 17:12:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:27 -0700
Subject: [PATCH v4 16/20] clk: Deliver completion notifications even after
 a callback error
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
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-16-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>
X-Mailer: b4 0.17-dev

When one POST callback fails, later subscribers on that clock can
miss the notification and keep a lock held or a temporary divider
installed. For example, adf4377_freq_change() can return a stopping
result when reinitialization fails.

A callback can veto PRE, but the result of the change is already
decided by the time POST or ABORT runs. Deliver those events to all
callbacks on every handle, even if one returns a stopping result.

Completion remains synchronous under the clock prepare lock so that
all subscribers finish their cleanup before the change returns. This
can increase the lock hold time when a failing callback is followed
by slow hardware callbacks. For example, each ADF4377 reset poll has
a nominal 20 ms timeout, so several failing devices on one clock can
accumulate those waits. Skipping later completions would leave their
state out of sync with the clock; each callback must bound its own
waits.

Fixes: b2476490ef11 ("clk: introduce the common clock framework")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/clk.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 305119655933..69872f2f9bf3 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1951,9 +1951,10 @@ EXPORT_SYMBOL_GPL(clk_notifier_complete);
  * Triggers a notifier call chain on the clk rate-change notification
  * for 'clk'.  Passes a pointer to the struct clk and the previous
  * and current rates to the notifier callback.  Intended to be called by
- * internal clock code only.  Returns NOTIFY_DONE from the last driver
- * called if all went well, or NOTIFY_STOP or NOTIFY_BAD immediately if
- * a driver returns that.
+ * internal clock code only. Only PRE can be vetoed. On completion every
+ * callback must have the opportunity to release its preparation.
+ *
+ * Return: The last PRE result, or NOTIFY_DONE for completion events.
  */
 static int __clk_notify(struct clk_core *core, unsigned long msg,
 		unsigned long old_rate, unsigned long new_rate)
@@ -1969,6 +1970,11 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	list_for_each_entry(cn, &clk_notifier_list, node) {
 		if (cn->clk->core == core) {
 			cnd.clk = cn->clk;
+			if (msg != PRE_RATE_CHANGE) {
+				srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
+				continue;
+			}
+
 			ret = srcu_notifier_call_chain(&cn->notifier_head, msg,
 					&cnd);
 			if (ret & NOTIFY_STOP_MASK)

-- 
2.53.0

