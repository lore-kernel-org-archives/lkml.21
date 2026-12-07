Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617507;
	b=OfLziP+Nuz8B7bvbv0oBsWRBJJCDVE/w6MpjaXUeHsyq+5SQsxpHCvLVTENIw7Vq4wxA
	 qcSYrhUVh8VFrXYKwaSU6KTB4ofnU80dZYDsdajBXay2MzgxWbV4Zx+hDyAsXp3GBkrCF
	 A8uPQ2R88d2FFv1acvqa250XDmfwZWJLO0l+lyuWS7tP3GhXULZQm3vYynwBakOWXO2VW
	 v5Q3Qnppc5C6RmsY+sPw5soaLMaqQC7J1XWHJA20TFR4+gWxaylwcc+N8mWAod9lp2CDp
	 QBxCVYk0eRFm4wlPiy90GwJQqgKMrEYJixw5CkSd3/HlLAZ5C/NFHbkEpyV9s+VrckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=VBZ8H9kRCAz9CMw5uZU2I/FxI4bwgqRks3Nn3WMdx2w=;
	b=wmmRPKMMQhJTeaHxpGpif/y4qrTvF53EVqY+PawCCM1KAZQBI2CfWEPk2vujDO4jch94
	 HRVLdGtKDG9NetVpU1alWssnUdMDkhHY2gFkfk5mKvlN14hMFcTPYWghNDVfm49+jzy6l
	 AF6w3v7QICC7Kj8S7BxgQG7px/MnaqnsJHVUhYnCTEyyJ0CRZWVWjVoDyRipy0K4I3mj8
	 Tbq46OqCaCyxoqHugMsxSKuqnrP6OM9+D4KhNgee1gjXkJG57JRRMUA34qpX2x7YHaVrf
	 PFLupqlrhX2Wg0qvg59bQnL5gkvqwcyYor4rO6jtizZssNl7I2Yl5/h1vH5DW8VmfKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Xxwjypuq;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7CF606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7CF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Xxwjypuq
Received: by mail-yx2-f10.google.com with SMTP id 00721157ae682-8b507dc8215so3963227b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617506; x=1797222306; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VBZ8H9kRCAz9CMw5uZU2I/FxI4bwgqRks3Nn3WMdx2w=;
        b=Xxwjypuq5l9kOTcAp3PbraKPkaMtzOH8NLzCw8WDDK5yraZzc/EEduyZ4YVGdsZPXD
         jRojMhiwGMweGsr+o458mn6/DLFb3UC6V+0JT960guAQUlZud3oj5xfZ25FL5kw6nRsB
         /mTWp5Np+ZrkDPTZQCFSOoICb3ZdufuRJeYP4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617506; x=1797222306;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBZ8H9kRCAz9CMw5uZU2I/FxI4bwgqRks3Nn3WMdx2w=;
        b=qWpoOQ+DPpsdF+uaSIYmnABJFbd1wOlqBXOSuoDGlfIwU5IKkuOKeC0Z81qB2gxhAB
         QiIfikVbbu4KsBnW70Asi7/taF2JQQ94gEf+AQn3m6hvKeSl/iByrE4GWM7JmzkUoP7m
         W1TOJ5BC9ku85wJLO6JlvHO75hTGL26uZ4JN+giJI3aGegOUyEEd3GFUQXl2h4QxV2/T
         tNkujiVoAkk220ODoQmoZR14Uswh9wDK44+38LKfV4gxg76pRKHrNO7I5bvn779Rs0BE
         sPZMEsolj6y6yBO2Xwl77T3AczflIxut1dTWC9BlSWFYIIFLMUUYUNapM2wFWMx+jzAv
         2OYg==
X-Gm-Message-State: AB4q+uFuP5GgAGMoLT5KsSjJOh2eYH1RO+/831lsgEERBbxpgKD5vqDf
	Jlz1ygk8gAyPtjLXnuMUuZ4kVBa7HJsoTH2B3sqHmaeyu+5QGjklGMAGdBp2/Wbm4Z4=
X-Gm-Gg: AZFdTZdgHmSVSwnroKieZBlXmIY+20flpnJzxusuGypzYtJpzfLX/vpgWhjLeVnuEoW
	MAxKgAeuyw/JCqqXZLs36MEkWijAz6OzdoezgoS03PzQ4QKcK9mH5Q42+FdyYGrwct59FSDpcjK
	nXWTIawOHxygVsvRPCka9Fy3i8KGxzwWNxHgYzbx5sK6bkmHCZFxzqW+Cx37oLrC/FfreqvrC3Q
	048+wqEPcykAFy+QJ25NdmFQJ5HbIkAL3HmvqQRNws07X1/9habawyaBpuLxuIAICs8W9oxcnBI
	jy36aCph4gB6BVqe8MJ2CNaiAnbwh69ordCP2pRibjgNVIOwn7bIc5U2x8Sq3qIRbKHx4QEscKa
	vGqLLY68q3quRPIUtV57KStqlzcNnzDm38xgaf3wmy7d1NMudWiOA5EiCqb0b9orUzvKGpvd67P
	ITIaVE9cqUyLXuDFX8MXx93fccUTZNYUXYRpr8qCAAtmSCrrpK9giyQSfTulNYkamlhHgKEXWFX
	d8D0Sy5d2VGIzDMZvKsgZbXW+c8AoADulVHqSCn9BAW0+3ex59ODoFnw4hmHua5O0kBKcajXkLb
	y7ThBPYF3AO3KHkSQkeKTe3uJentBElOsl3Hl9UWUSCSuFqdhy7zW+EbV5zz0R09BayRtEaJ6s1
	pbqWy3cLToWdEKebnHA3q+vaX9lYYp7ixcehYkvKEjC/aPGfuZ27051CwF+0FVEFlqg9tsEWXgK
	Pcr2lywUCugkhwMN1Fbd0jby/RKSMwiG86TygfyXBWK0enSb46+TRC4OUKStirheGgOIO50P2l6
	9fTNQ6/3msWl66vRoSZujq3qI2hdGekJIvSH5qX831k
X-Received: by 2002:a05:690c:31c:b0:8b4:dcac:39b4 with SMTP id 00721157ae682-8b660dca378mr47639017b3.38.1796617505957;
        Sun, 06 Dec 2026 20:25:05 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3d3sm41858297b3.22.2026.12.06.20.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:04 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:01 -0800
Message-ID: <057b33aed03e41ebb561bd35edf482705d43147e.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 02/18] printk: Avoid spuriously delaying messages not
 solicited by any console
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

printk_delay() may introduce delays even when no console wants to emit
the message, which is unnecessary and may hold back messages we actually
care about. boot_delay_msec() already checks whether the message would
be suppressed, but the printk_delay_msec delay has no such check. Hoist
the check out of boot_delay_msec() into printk_delay(), so that it gates
both delays.

The check only works for callers which pass the loglevel to
vprintk_emit(), such as dev_printk() and writes to /dev/kmsg. printk()
and the pr_*() helpers carry their level in the format string, so
vprintk_emit() gets LOGLEVEL_DEFAULT for them. That is never treated as
suppressed, so they are delayed as before, which was already the case
for boot_delay. Fixing that means moving printk_delay() into the console
flush paths [0], where the level stored with the record is known, and
that is left for a separate series.

Link: https://lore.kernel.org/all/aTrjHxZN_RpSw9lK@pathway/ [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 284c1824db22..05f8ffe11975 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1312,14 +1312,12 @@ static int __init boot_delay_setup(char *str)
 }
 early_param("boot_delay", boot_delay_setup);
 
-static void boot_delay_msec(int level)
+static void boot_delay_msec(void)
 {
 	unsigned long long k;
 	unsigned long timeout;
-	bool suppress = !is_printk_force_console() &&
-			suppress_message_printing(level);
 
-	if ((boot_delay == 0 || system_state >= SYSTEM_RUNNING) || suppress)
+	if (boot_delay == 0 || system_state >= SYSTEM_RUNNING)
 		return;
 
 	k = (unsigned long long)loops_per_msec * boot_delay;
@@ -1339,7 +1337,7 @@ static void boot_delay_msec(int level)
 	}
 }
 #else
-static inline void boot_delay_msec(int level)
+static inline void boot_delay_msec(void)
 {
 }
 #endif
@@ -2121,7 +2119,14 @@ int printk_delay_msec __read_mostly;
 
 static inline void printk_delay(int level)
 {
-	boot_delay_msec(level);
+	/*
+	 * A forced message, such as the sysrq header, is always printed, so
+	 * it must be delayed.
+	 */
+	if (!is_printk_force_console() && suppress_message_printing(level))
+		return;
+
+	boot_delay_msec();
 
 	if (unlikely(printk_delay_msec)) {
 		int m = printk_delay_msec;
-- 
2.56.1

