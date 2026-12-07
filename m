Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617521;
	b=5YGsFfKQ9psOIDOOzjLIooxMNSvgSu7t/aA9z970aDcMscijCaxPTuK705vOw/VikekH
	 X1jtYUa8kEQm5rfdZqUTAVhvDiQAS74OJJdGSeLi4Aq3OnejZSFi/nircTGlsyhjmqT9P
	 g4c/KFPbiSHIKgCcn+pXNkQls8SuhvLoXS11aoz5RkfBx/19QPzEMf2WPOCapqFhwPpgP
	 7iuZrOIvvP8IUtf0ePQDCs0hbTC23xBbjnP5EzJ3BIz1BBadZtYoY5ovQh1i6p0FINsr/
	 CXIvvbH30ZxO+0wW4Ae4YGmkZYJlzuBUJmWaqeULfFi///HVkB6zDU0RGID/TvvhIiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=kTYR6VyJd4vImVok0XpaT77PP29iNyagkCXVODz01gE=;
	b=DYsNkJ2BLfGlW4ysRP4/OVxU68jFNBSAX65otWJTbLhmLf5idgGbpFHcJRWP5S3MywMl
	 3zC/UAeGtPni2QJz1Bz6jTerP8pVDYwZ3x1GjcgsPNGThi8DsRDFHlJtfNu8Oev/ay8S1
	 skcD7aq8LTvBeaS49+/weIWCp4Jzzd7Wr3RW0WmrdiPGYoa4zoP6KWVAnz+Hgj9G/UD5I
	 kX3On0+dfrcptiYpiKm+Zfc2oMr0YD5zPCJjQDeE2pGV3s+VZJINeJ7m+U78GMhsSR4DF
	 GSzfhHsPzzXk5dusw9k5hWp92VEsW9S6fda7qgZBTHFLBMH8yD+5e8fBN0iESi8iSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MDbX+GoC;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15653606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15653606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MDbX+GoC
Received: by mail-yx2-f2.google.com with SMTP id 956f58d0204a3-67ec6215f4bso1236188d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617520; x=1797222320; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kTYR6VyJd4vImVok0XpaT77PP29iNyagkCXVODz01gE=;
        b=MDbX+GoCGmSw4c8U/7ICw9o7gPeP+OgsZCdxl7GWq68gXJCh61Y9hbfvqcMssVWHfF
         HUOs3F1tlHJhO5+xmMsUlCqjRLhvCECZj6QdVqAWh8ji1NP/IU3o7ntpehEw5Q7YQv/3
         DPoPw2XqLHc45hoED4NPv3dq9mk8N8vU/jSX4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617520; x=1797222320;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTYR6VyJd4vImVok0XpaT77PP29iNyagkCXVODz01gE=;
        b=PZ9WUgmR0OnPng74gqjd5WcoCn8IrfpRz4/T8KSrn+7WxXt1OOxGSJroVDw1R1EKla
         DHEKv9HTivGoaA9YhLb+Z1qQMha84if26hY2hpDMZq5anmYWf0kJ5TziIjrr0Xm7tqMd
         jr8/hfb/4y2KfG1zol8F9XJ3OYQWgH+rWhnp1IC97dLsAr6fKMIHfsdm4uSXnWFl+bpj
         h/Ka/a7w+nXSpNEv7Nncf1nV4XpSCMcGPaDD5dwp3FlDXMlOc0ps1bjF3U0SndVKoXRq
         KGZbd3ic88ez+3FeDHovNJ5XTCH690Vt6ihoVdyEsLewctOpZPR6NZNYced1m6FuhPht
         DAsw==
X-Gm-Message-State: AB4q+uEVmyuMSVtH6VApaEQ8JUZ7kXni5dFAKRciAd6UotmsjXDaEWwv
	3021upFPHA2cvedAg98Q0sCr7R+8QMxMdHtNQI7SGd+gWIavJSlfZwM6wSQDsEp/CG0=
X-Gm-Gg: AZFdTZdTCtBsd5X0gGN9If1el8x00tuWDq3s/J0CPjSfJCWvxU/pCK4IwU3w1XIjt8j
	jPg/4mkfieSIltNEMHtph6+ixZMMYqONpqiZYO9i+k8Cqv3U7Vx6z6GGF+nm+fNcLZIwsZRMR6d
	xSNTDaeWyI8efuOwUWHVj2cUC05au2E/WPTnW0rpreuOzZVZZqOpEZPzc5px2ex+We7VrODaUdn
	BkwjWrrM+twrGVGc1LkZmBI9vQhpj+/HQPlD6UBSU5z/C06P9prE4SwNXMw3t6kWyBFmt+zAxKo
	pBvtqtMNtIGEaWHFi8eYi6J5H+x6CMQ3HthacWVwCUbZtR1DN8SQLS8Dv3cQJ9H4z5HxRpiBJPn
	wU7pU5aO3ZPf6mPeFaUF+DdS4QyEtqjz43KiSL7UPk7N2ExdrHRC8hyvvmEXmJH5wWRh4rIpXOM
	BR9r/kxcV9laptEyqwKxjC1AB5vU3NTJmiawDEsla6hXwBGyovHxPKzXtrhtgZYtyikY4pMLqRZ
	jT2xz48cPbQ7A3WiRdw2yqbrgoY4NOdWvIo/lu/MrTUkFaU3ar+5G1cHTQZEjI6DggObu+L98ro
	ixy486VW3OM04oYq50MHfRPfYy6Fz2kRicz/vgTLCxspqCkVx7t76twYHGKPPB6kqWqdp5Mx1oq
	WB+O7kJ6hGhrYMRX17oSGLQq8ImgQ4wJd3ZpbJUcp2vkqIECuFxrna0eK7MztX8Gf+3h4iWuk7k
	m3TQbHsUguuzVRN1zw7oKN90HWChpbThMFV5Wcny5aC52VjBH/u0OVaL4hNY02EaDMn5esPpZb9
	o/sx4xLARQypIfPuHJFDHw=
X-Received: by 2002:a05:690e:4146:b0:67b:e544:7adf with SMTP id 956f58d0204a3-67f724426abmr3103636d50.104.1796617520032;
        Sun, 06 Dec 2026 20:25:20 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67efe960420sm4061264d50.0.2026.12.06.20.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:18 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:15 -0800
Message-ID: <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 07/18] printk: Iterate registered consoles for delay
 suppression decisions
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

The printk_delay() function applies boot_delay and printk_delay_msec
delays when messages are printed. Currently it decides whether to skip
the delay by checking if the message would be suppressed based on the
global console_loglevel only.

With per-console loglevels, different consoles can have different
filtering thresholds, so the global loglevel alone gets this wrong in
both directions. A message which the global loglevel suppresses is not
delayed even when a console with a higher loglevel of its own prints it.
A message which the global loglevel lets through is delayed even when
every console filters it out. We should delay if and only if at least
one console will actually print the message.

Introduce suppress_message_printing_everywhere() which iterates over all
registered consoles and checks whether the message would be suppressed
on all of them. The delay is now skipped only if the message would not
be printed anywhere.

As with the check it replaces, this only takes effect for callers which
pass the loglevel to vprintk_emit(). printk() and pr_*() pass
LOGLEVEL_DEFAULT, which no console's loglevel suppresses, so they are
still delayed whatever the consoles would print.

This has two side effects. The check comes before we look at whether any
delay is configured, so every message now takes the console SRCU read
lock and checks consoles until it finds one which would print it. For
printk() and pr_*() that is the first console. The whole list is only
walked for a message with an explicit level which every console
suppresses, or which only a console late in the list prints. I have a
plan to move printk_delay() into the console flush paths separately [0],
which would make the walk unnecessary and cover printk() as well. Also,
a message is suppressed everywhere while no console is registered, so
messages which are stored before the first console registers are no
longer delayed.

Link: https://lore.kernel.org/all/aTrjHxZN_RpSw9lK@pathway/ [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 98d1a0e36606..b2cbbbe5fa43 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1374,6 +1374,41 @@ static bool suppress_message_printing(int level, int con_eff_level)
 	return (level >= con_eff_level && !ignore_loglevel);
 }
 
+/**
+ * suppress_message_printing_everywhere - Check if message is suppressed on all consoles
+ *
+ * @level:	The loglevel of the message to check
+ *
+ * Iterates over all registered consoles and determines whether the message
+ * would be suppressed on every one of them based on their effective loglevels.
+ *
+ * This is used by printk_delay() to avoid applying delays for messages that
+ * no console will actually print.
+ *
+ * Return: true if the message would be suppressed on all consoles, false if
+ * at least one console would print it
+ */
+static bool suppress_message_printing_everywhere(int level)
+{
+	bool suppress_everywhere = true;
+	struct console *con;
+	int cookie;
+
+	cookie = console_srcu_read_lock();
+
+	for_each_console_srcu(con) {
+		int con_level = console_srcu_read_loglevel(con);
+
+		if (!suppress_message_printing(level, console_effective_loglevel(con_level))) {
+			suppress_everywhere = false;
+			break;
+		}
+	}
+	console_srcu_read_unlock(cookie);
+
+	return suppress_everywhere;
+}
+
 #ifdef CONFIG_BOOT_PRINTK_DELAY
 
 static int boot_delay; /* msecs delay after each printk during bootup */
@@ -2208,7 +2243,8 @@ static inline void printk_delay(int level)
 	 * A forced message, such as the sysrq header, is always printed, so
 	 * it must be delayed.
 	 */
-	if (!is_printk_force_console() && suppress_message_printing(level, console_loglevel))
+	if (!is_printk_force_console() &&
+	    suppress_message_printing_everywhere(level))
 		return;
 
 	boot_delay_msec();
-- 
2.56.1

