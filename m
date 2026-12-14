Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214667;
	b=NHldEwmtWyARAG41vHhy1YAjyXV2v4n6XBvkqdgyTFiU9luJMeRie13ZvZHmE3eR+f0Z
	 v1c9/UW1ncE/Haw606oRNGYml3/DXExxOlNF1o59FBa6aw4/d9KArFm7S17uFAPJ+74jT
	 flBa7onAfXxfDE5xkgioTSyKsOBgxlVxgDYo+HB0jFYl+3GNaxm35N1SY0eAddvwaw/z7
	 +KCh2lWL1xyIBtjAqreEKatkh3NWlz28VmFmJR0q92JPSjemJ//70a/zgxSk0TGHJFDNn
	 HquEx8DcaoR8gdzmUR4j2lzNEI1N5WJyo06gJdTPDomy/dkyTsZlQb1tPsoS3YCAvFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
	b=U+qFxsU4EIKtCKv7XI2ol78hZLJBB8RWaCS1cFyfNJhdll3LL12QOg2oTH+5M8PnbpQd
	 vb0HPFVOLbCVqLngchVBZQlA2GNORg3uruqxzP0pTPRUVz1MOqTyUNeB85KyQcUcx8YMN
	 xeuQUbNAfUHQfA7B/35G6/KXpQ213w0xLOxkUng5SyqUk4+51v2/uusGnimZNGk9nl8cs
	 FWdNTNP5UQ3pooOeS7FscXwCZZvLQCw6QROgFkPuy/Wn0zvL5+7ZfWQBxwAZC9EnugF5V
	 +5+YesGZqn1R3E3DpQsFda/ZvRvVZS6FkpxcYkAcOmTybwR3Wk9iZMrYeMRSv4FYfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w/jvgzXF";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E3760A6F70
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E3760A6F70
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/jvgzXF
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8629c7cc36eso1701363a34.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214666; x=1797819466; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=w/jvgzXFF1CitEWpK56TCoTIqOHEZIp76BWlwyXxSA26xNWFDbJtwu87xISEdons+5
         vos4pBktO5bOK4mdrahOdbyQpePflLR0XwTRTKdtexIpG9gjcWiMbAYukLT5hC7e6l0O
         2zZ+qSfMXpX/gnGQ3yz9zApu5KGxdXXQFjvKLC1hO2DRgYNBx6sYCaRGjiTKpY2dTgvz
         ixnWfDzmVtk8nbet2dlBvh1D0VbnLWaj70j/S/xDOvqx1z/TydQbOc+Sbijeqi7vlhLB
         UsyZpH3d57o6U4qF55TDIWkd+yGWH+JOqbUq/m8sfzaU5XbffsHVvZTE43sxN/Bl6RF2
         94Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214666; x=1797819466;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoWRnJ92gg6aETYuibEtszEzfceanY3lzXz4+6mwyC0=;
        b=jJHM5aVqgDATLsCz7vY7tNWxMqTzdsHIkLPWtC6stU0pXTi5Kwqqw8zkzRYa17OJGe
         L4s9/YFOaq5KI3f15SifS7SvN40Hkk1PPcZFAC3G7I4KRYb5GFU+LnDUCAXWIJSDLiFQ
         /vyIcHMUNiegDiKm0Dy7kI0TCb58N3XdvH7Da51qg8kgtuAMtGNBn/nREwN4wvga4GPc
         G1SB2pwg/+ZEcBGxxmHJ91+f/VRPd9Rnp4uKR7cq1ZYVTeeD/jpi8If6WbQB6KHyp+y5
         RB+7VY4NvCbyEwd21moouVAw/RcvwwNAzQTjTlgVm/9KckCSTlpcJ9H6GKiaJEeT7VMf
         D74g==
X-Forwarded-Encrypted: i=1; AL+hErGBamduW6MY/wfIZvD9Zn4REA4fo1utAe4whN4y/WS1gTDRr1yO6LBtkIXFOBB/B9lXjnVnaTEbMHoGCGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/erHTYqrNJh7NLzM0kHd+TtfeMKZyOCTy6bIQkJVki3SOGhnhb
	fhdFyedLs4fdUq6MOHB+5XwRN7Cwi2Mnk/08ujaf9FzYcj0aXQcVTKBL
X-Gm-Gg: AZFdTZfHMQQiLYaoOYoXbh3wLS9ovo91pcWqiRy65LN/W4iEesbXpdY9Di1vPF18vnI
	WwM1ow0e/9cto+bNZw7bQNpntb4jM8rC8GLclkjbWekQvy8EPnQcrUdZhRK2clC77kvtC3rqSQY
	kgKrco08ur1xTqtuKJXKl9AMRfAoqRMaV+W4DOsgR2TD7rjZCA23AUYoHPOAakUxqxfw4PWImTN
	l4SpE6dkFwtKvILEeADyzdgHpatPIBYic5CeJzsDr9HA5EsyakZl8eOidLuhoZ4ySnF/LjW+AeL
	sPHM/YX1DT10FdYmnPdxh8BTNht941fSZrVpEgpsAa4Q2xcy+2e9ZaDgugLMIh4xe+n9lhTscsB
	Fe0mra6BhPLDO2i/ITbfUbP7mWqWjtRcBTTOrzMlCvTeeXix2k43TOc56Ro+70w4kfG9A9hY0yT
	4/LCWMN1hdkOiPOEN/IFp46Vdh1+P1DGSDPaE9plTwx3emc/2Ogr3lzeWM2YlEBUVRYY1KdhKZe
	56sOVqldM59zZ+78LrIxHsOtXmxi6JrvJvHP8raeOB5CofGMHarnIJs9Um67OWD6fhYE7FA/Dqi
	8JJ68BJUPZDzZVH2fhMyMfEDnjelP22tUkiWFAKBqjb8f7O6V234NB6qaonMcwN2IO9+D/M0/Ma
	4OsmX1NZbpTn5dRUOEkGTt7y0HhchCZSz9/kQs54HaGm7PY/c9clkb9izgo++4CBMSeZlHDFm+G
	DtS+nFpcYy8moHdqLLl+bqFLVoR+DTyW1J89M+q8fPGVmbdit0CPkhG99J6P5ZRlw6jHrW/fFny
	QQ=
X-Received: by 2002:a05:6820:1c97:b0:71a:f0a6:e2d3 with SMTP id 006d021491bc7-71c5fc4278dmr5672920eaf.33.1797214665849;
        Sun, 13 Dec 2026 18:17:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:14 -0700
Subject: [PATCH v3 15/19] clk: Deliver completion notifications even after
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-15-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

