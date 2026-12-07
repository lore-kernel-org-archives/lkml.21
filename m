Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617528;
	b=xXw2cjhbVdLFMarUBdU5QF7smSfgUMWbt9LbXj5CcDw/j4xZnNeqwjQB3OyNAGBcMCpD
	 u60kn5m61+lPGDlKz111LOgzFhzkACbdO8cYAcQbgbwRSLxIrSAXtL20x6ArAw1KzEM/t
	 ab+ge5MuuIAXBSTQzGRo67HmMiZdcPYTrPOMeh/pymQhV035P11VP4spZYmvs2Ebhgu6/
	 rxt5h1WV7ljmfx77QSyA4EiqeIVnmdrnoMN28QovrBA/2+zXON47CMszv0HrSaL7gGNUB
	 dA404HmmCWOESgozeUWG3vGIgS1+HJnIT7NaOg0ZS2kNdL48+1S4jOleCUZi+izmVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=8aF/ohg+Xn3g4fqLT2ZN/pk+eZ/UZqXnGxpMED1jEic=;
	b=EQpeZZMyJgp0f7GjabbrnE7z+R3lLXPk1o2yGc5bsrv2YjOS78+6ns/gek+74I1r3pjn
	 3PABwU3o8T4bSrUeKBS9bfXIhYXprF6E0koa3WQT2uuQZeo9Z+wgs0xVfvXleWZ4iHrvb
	 ndHwmlvRVqCDHxvSz2spFoMxbyyoYJn+OctA/4dzAit5TuGzsSrdX8Yt/tPqeacU3MzH6
	 K+O4SNbVAa5q10GSz8N1J6+c9Ktb7meye2Lxyv80svy/wslkE+34W6KzgxCwukaruzcEr
	 S6AZioa8sg5t2KL8QUXYUgIDV29MLb5u66yxPnnlzCJ7aNOCZANtHmnv0Y3shAEBKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RnDW1b9E;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F67606A689
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F67606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RnDW1b9E
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e406so1308624d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617526; x=1797222326; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8aF/ohg+Xn3g4fqLT2ZN/pk+eZ/UZqXnGxpMED1jEic=;
        b=RnDW1b9E981F0XbAp8nWV25EbPIHF0ZIab15zJb7S13ljyWfCXcTMilXIavAiBFZ8T
         +2iEHWUrED04sVmqch9+8di13RTu3UnChviDar7FjUofFJN3LS7IdlOirMobm2coyGC2
         GfKUCpMV5yFDV0mU551Ofw0M3vGSmHrq2KqB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617526; x=1797222326;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aF/ohg+Xn3g4fqLT2ZN/pk+eZ/UZqXnGxpMED1jEic=;
        b=Q84bksvk9Q8ypoT1WJNRnDEfQmYulRCYnu43hhZKG+ieMcsguIrMPOmUpu+atOpfKi
         W0iQwdqAcRpRYj8ba2ImAD9f+6HIsOHDU/nuG+eIvzMJaJepKMLFeAOBZmea4sPo2vLW
         VMXYMOiIYsYMdsmvkIxOxPb2h9RBEkIr1ObImbDGm9pddRtQtiigfTSPveaLsjuxHxMK
         SwTfI/CXjJj2Q8HJZk9MlB+s1pgAE/W1Gi61s/dZbptIwG2G+0QlmVForgNHmDT+/jbV
         iKN+VxKARm2SsZD1ALbq68VbN2RvxjsAup3zxE0ChWR9EHdmElB2qV25S1SOZIsSovHc
         bEcA==
X-Gm-Message-State: AB4q+uEjlxWR/vOt6aWywXYBKbd6FRsj4x+PhEAVsfdKU1AgAdJ8TwYb
	Po4c85Fe1sB3HSd4AxDzKcBCXliksf7ELtynFK5sWzVTRnidxlOEkPsdIimkEUP2520=
X-Gm-Gg: AZFdTZfJnChb1u3zu6tlKQH92N6e0EQK86REuVXdS5399DgthkLz+x0TeK+acEeRHUL
	P011mEV1dKMZFdpAH3DiYax3yTXcCooxHO5mA+aItft1CWlJQroVEpI7WnwL0efUkHnKg6vDems
	vVigoYaRBNQRMA3+6h3ZPbewVEMxMq5SOl6rC9TwpMgEOgUN5O571zHG/TlaEtiYDwRn38mvWoy
	TdAjL52zcDYB9eMydEKAf29Jzpqy7kph929qIj/GH99Xhk1DhRwpt5jXjataIDe6ZVQRtUdv5aq
	Zc78j9p5bPgXVd+nauA5nXbj1cmLzy+DWoH0B9fy7agb/abs3c3bMBb/f5nU3dFIyQpoMkNS/nV
	+l0ZW1nFtgmZFOz/92PHJ2mnSaboBT57DdW8NOCdzdKq0E2oBhkzYYQSSISI9gT+s828Ohx/lct
	uhoqnxUNbPu9MqZgC6aUGtvCqCVW0amBJiyvgO01CRdEQHe6NMqmy44mOcPcBBi3H6hcspRQI1r
	JtfbCzMnGW8nZiuma48h7cYwdEvcYWDAf2ovOdzOm1DS3hIMfmHuUrj9TwCNylb+4Ko9FGHBgnv
	s9hvg5J9ycgIUbW+gM2JYrp4KSKFL5BkhJI2Z0/Eup/d9iskV8US1R+R36AeksK3IjAhEgo8zgf
	7G8yI1bDDEsMRwtxMSaChsexrVPIMuSWtPD7XHfPfGfFPIbzmDaYSNqlZtmQe/Z3vCT3UTSiQLc
	0hcTspV/9K+x1OrmaxPtbmBY/ig3dzwuXe3lvYpJjCMiHaJlGTX4yCiZITTxoPp24gg8NHwuW5C
	156LGKEU9S6khkxRFyZXPc=
X-Received: by 2002:a05:690e:12c3:b0:67d:ba77:6ef8 with SMTP id 956f58d0204a3-67f6ec9d71cmr5066250d50.43.1796617526459;
        Sun, 06 Dec 2026 20:25:26 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm4089367d50.19.2026.12.06.20.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:25 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:23 -0800
Message-ID: <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 10/18] printk: Don't filter sysrq output below the global
 loglevel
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

Sysrq is often used in dire circumstances, when access to
/sys/class/console may not be easy, so all diagnostic output needs to
reach the operator regardless of per-console filtering. Without this, a
console with a quiet loglevel of its own would drop the sysrq output,
such as the task dump from sysrq-t.

Let's tag each record that is stored while the handler runs with
LOG_IGNORE_PER_CON. A console which prints a tagged record uses at least
the global loglevel for it, so a quiet per-console loglevel can't hide
the record. A console with a higher loglevel of its own still uses that
level.

The tag is set when the record is stored, not when it is printed. This
matters for nbcon consoles, which print from a kthread that can run
after the handler has returned. Saving and restoring
ignore_per_console_loglevel around the handler does not work for them,
since such a console sees the restored value and filters the record
again.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/tty/sysrq.c         |  6 ++++++
 include/linux/printk.h      | 10 ++++++++++
 kernel/printk/internal.h    |  3 +++
 kernel/printk/printk.c      | 13 +++++++++++++
 kernel/printk/printk_safe.c | 18 ++++++++++++++++++
 5 files changed, 50 insertions(+)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index c2e4b31b699a..2632617bc3af 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -51,6 +51,7 @@
 #include <linux/syscalls.h>
 #include <linux/of.h>
 #include <linux/rcupdate.h>
+#include <linux/printk.h>
 
 #include <asm/ptrace.h>
 #include <asm/irq_regs.h>
@@ -596,7 +597,11 @@ void __handle_sysrq(u8 key, bool check_mask)
 	 * provide the user with positive feedback.  We do not simply emit this
 	 * at KERN_EMERG as that would change message routing in the consumers
 	 * of /proc/kmsg.
+	 *
+	 * The records stored while the handler runs are also tagged, so that a
+	 * per-console loglevel can't filter them below console_loglevel.
 	 */
+	printk_ignore_con_level_enter();
 	printk_force_console_enter();
 
 	op_p = __sysrq_get_key_op(key);
@@ -634,6 +639,7 @@ void __handle_sysrq(u8 key, bool check_mask)
 	rcu_read_unlock();
 	rcu_sysrq_end();
 
+	printk_ignore_con_level_exit();
 	suppress_printk = orig_suppress_printk;
 }
 
diff --git a/include/linux/printk.h b/include/linux/printk.h
index f594c1266bfd..d345d3a34acf 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -169,6 +169,8 @@ extern void __printk_deferred_exit(void);
 
 extern void printk_force_console_enter(void);
 extern void printk_force_console_exit(void);
+void printk_ignore_con_level_enter(void);
+void printk_ignore_con_level_exit(void);
 
 /*
  * The printk_deferred_enter/exit macros are available only as a hack for
@@ -247,6 +249,14 @@ static inline void printk_force_console_exit(void)
 {
 }
 
+static inline void printk_ignore_con_level_enter(void)
+{
+}
+
+static inline void printk_ignore_con_level_exit(void)
+{
+}
+
 static inline int printk_ratelimit(void)
 {
 	return 0;
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 9e26a9b9b121..aa840e2521c0 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -68,6 +68,8 @@ enum printk_info_flags {
 	/* always show on console, ignore console_loglevel */
 	LOG_FORCE_CON	= 1,
 	LOG_NEWLINE	= 2,	/* text ended with a newline */
+	/* per-console loglevels don't filter below console_loglevel */
+	LOG_IGNORE_PER_CON	= 4,
 	LOG_CONT	= 8,	/* text is a fragment of a continuation line */
 };
 
@@ -106,6 +108,7 @@ bool printk_percpu_data_ready(void);
 void defer_console_output(void);
 bool is_printk_legacy_deferred(void);
 bool is_printk_force_console(void);
+bool is_printk_ignore_con_level(void);
 
 u16 printk_parse_prefix(const char *text, int *level,
 			enum printk_info_flags *flags);
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 0fd263eeb860..8437b8b1dbae 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -2467,6 +2467,9 @@ int vprintk_store(int facility, int level,
 	if (is_printk_force_console())
 		flags |= LOG_FORCE_CON;
 
+	if (is_printk_ignore_con_level())
+		flags |= LOG_IGNORE_PER_CON;
+
 	if (flags & LOG_CONT) {
 		prb_rec_init_wr(&r, reserve_size);
 		if (prb_reserve_in_last(&e, prb, &r, caller_id, PRINTKRB_RECORD_MAX)) {
@@ -2477,6 +2480,9 @@ int vprintk_store(int facility, int level,
 			if (flags & LOG_FORCE_CON)
 				r.info->flags |= LOG_FORCE_CON;
 
+			if (flags & LOG_IGNORE_PER_CON)
+				r.info->flags |= LOG_IGNORE_PER_CON;
+
 			if (flags & LOG_NEWLINE) {
 				r.info->flags |= LOG_NEWLINE;
 				prb_final_commit(&e);
@@ -3217,6 +3223,13 @@ bool printk_get_next_message(struct printk_message *pmsg, u64 seq,
 	force_con = r.info->flags & LOG_FORCE_CON;
 	pmsg_load_execution_ctx(pmsg, r.info);
 
+	/*
+	 * Records stored while a sysrq handler runs are not filtered out by a
+	 * per-console loglevel below console_loglevel.
+	 */
+	if (r.info->flags & LOG_IGNORE_PER_CON)
+		con_eff_level = max(con_eff_level, console_loglevel);
+
 	/*
 	 * Skip records that are not forced to be printed on consoles and that
 	 * have a level at or above the caller's effective loglevel.
diff --git a/kernel/printk/printk_safe.c b/kernel/printk/printk_safe.c
index 32a28f563b13..74726bbd890f 100644
--- a/kernel/printk/printk_safe.c
+++ b/kernel/printk/printk_safe.c
@@ -30,6 +30,24 @@ bool is_printk_force_console(void)
 	return atomic_read(&force_con);
 }
 
+/* Context where a per-console loglevel can't filter below the global one */
+static atomic_t ignore_con_level;
+
+void printk_ignore_con_level_enter(void)
+{
+	atomic_inc(&ignore_con_level);
+}
+
+void printk_ignore_con_level_exit(void)
+{
+	atomic_dec(&ignore_con_level);
+}
+
+bool is_printk_ignore_con_level(void)
+{
+	return atomic_read(&ignore_con_level);
+}
+
 static DEFINE_PER_CPU(int, printk_context);
 
 /* Can be preempted by NMI. */
-- 
2.56.1

