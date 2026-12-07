Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617518;
	b=2tiK/4Bl+92P1qqoFOGWv6c50Ae69pmJido7P2J5bJXtHYWeqia0GwpK0FTEwr+tO5MU
	 b/9D6nWTEX3b0BU51k2l2fWMpbp2VgmXhkittULImMb8UgN9APCP5N6UZxdvqjj+MDnAw
	 Zwy3Z7nwQE8w9D3C2GOx7WLlQw2druOEpEb9wYU4pYlmvYfd1vVJ1fYYko7y8iMukKs2l
	 j31To9vfnOeb/eDiuhccfAzkbOt1MsSdTCUEO7HBDMNyUAz6NBqguX9dIJzXd9Qpuo8EV
	 bFBK6s2R9S9lD+J4PNsjtzBp7tveckNOfkoxJ4+lxLrnY7l7VFqtK8UYZOPIRnvcZUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=JPyv+hf71+1i8JNwvDeIwb5ospJdjmk9zRz4/PuRAzw=;
	b=4/NxGvWFpE3QbdtVmbumbSgqMH6Mk7f3sIBjwxmuFhDFwJHoi+ITFzTMF6f1DDhpjzUM
	 bJS5zw54atV2u+QCeF0YoMDeNWw3OmKueECoDlCoen8RFc5e/oHyKELkOFQE14WZ5W/Py
	 whgzr72KmrBzkEsOF2RcCf9oxB+LF4+yRCsNATEYQLTl+Jc027Jmwgxe+uaA7GQ9xQsz5
	 /K+uYZZuc04ysklojir36TlhjwPRotlAspvwyOPJnYd5QkhD17iH5zS8bE1SNonktzWdN
	 pSoTh6sKl0k21BlzF0QWX+3necq1HqDWgKN0Z6K6v2bTqR2lEm34vsduSghmpVR6kow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cQBVGi3l;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253BF606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253BF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cQBVGi3l
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db35e7953so2493350d50.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617517; x=1797222317; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JPyv+hf71+1i8JNwvDeIwb5ospJdjmk9zRz4/PuRAzw=;
        b=cQBVGi3lxHG4dno7K9exNUNlqkDxPungQ3JhpJOVZMyzkopuviMnvbNZWSYkiOMXMB
         sxzJvdZFcQufQpKSI+9QDel7LY/1+1tfcUSfla2WHln2bKyHaq9i1XxcoR6MgSXd6F5t
         62TUTVXpR2tlwrK3qObwjk0AfTxBSgoWvpn24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617517; x=1797222317;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JPyv+hf71+1i8JNwvDeIwb5ospJdjmk9zRz4/PuRAzw=;
        b=YsVmXRciIYMJ3AJqYmK9N5fZIlnCR+iH/oVuGFhhpj7y97ZGfqGK3DUDn/rMDwKEFh
         K5qm+mg7aEqiWdPj2isur//LNluQ4Ut6oO6Ugqu5rTZCT7pT+AXlxTLutDoJ1W+PcCXB
         jhQsFNJ1DO3zCOYucCv0+YUNG3BO9aiMmzn6fi0wcQfTGMRfXJFn1RFItXjdgjk2UeNs
         gBkchLvVEmktnaodvOGBIH+9wWN5SF9+MP/QQbxsz4hi2LmNnCNhqPyVnAukMd4BWAmb
         7cEoEbkWZ8uFisGx/K0H0HCzEKUwmFCkL2iHNRDDW3IYwZ348evndu4WlJfyobkf2vfW
         VIIQ==
X-Gm-Message-State: AB4q+uE2MfQgOXBPAJ8GOCDhL5ua02AcdI4tA3a1q42nNTtT0uxdbIjw
	GIbouM1jfcNOG1eUKzTfoVZlp9DtB6whx3jdso2BAmx/RiyepBn5oet//mgO8lfne40=
X-Gm-Gg: AZFdTZf4bSKZWrTmMGUmVY1M/z3i6SMn5Y6jloBsSC0ckmHubgrFkvYnoiHg0D3qOdW
	t23j+xCOQh1yh3EeNA6CIbXY3yTSvSEApd+aYWOG13AX+melFZntimrmgX9SAJozeZkf0Mr/MW2
	OZq4hxrGYitB9Q2geViVvBDW/5V+nfELMFlRWDd7++mRfJVHxHRidZZKBea2fggRk0ZtdmoxJL/
	eaSMjBQFh30tYTV8kWZyOKJqg4oQiUNZsGitTrsjYTHoVLi79In0KCoQ4GSSytf/6LqEI9qTx4V
	PbzzgZ5LcWLClUkxQlaPx/ZOOp4FGa31bzyMtfmDSf1bT41wqbRdjCTDOi9/fGkCTjowCAwW5Kv
	pGLoYBHOo2mmCvvdzt7pIpYEEGxiEXyl4IrOApJX1D8v9PXpZeA8TFMkUDmvcZ6GgFblvZvlq62
	XxWvmg0C5ENinxZQnNIGdt19UE9aVVDJt6baoXA9PfVs+Zop0zCIwnQYSUT3LKAiUYfmqk48nn9
	3m/xn0xz9vptzVsJUKxqPn9t9wpfiktOIlBqBzeGovhhKdyN7/ufA+w5g/kR4YryhBGhZ5R2r/5
	JSKOGNaIhmJMQX89qAwZTyrKT12EnA1TcBmvtwPuXNRKnoAO0xJRt/ziSdLY2QgpLNmcwWzB1nc
	BT1A3JS32cCWZ6HZCdC2MQXsz7SwjITMoeNytxue/yvSw5N7ZjTlhZ+OaV9JztqruAhR1CewXLs
	QKB8QPi88jxQrkP1Hp0b5VifgLsk/UYgGin845VKOiRqVF5nF0KTewqSgNAQ1V1tST/zQ187McX
	RPcQmVIKT4Lsvg6yel1OuY=
X-Received: by 2002:a05:690e:4401:b0:67d:bb89:acba with SMTP id 956f58d0204a3-67f724501e0mr2178337d50.74.1796617517251;
        Sun, 06 Dec 2026 20:25:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm3995528d50.4.2026.12.06.20.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:16 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:13 -0800
Message-ID: <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 06/18] printk: Introduce per-console loglevel support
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

Implement the logic to determine which loglevel should be used for
message filtering on each console.

The effective loglevel for a console is determined by a hierarchy of
controls:

1. ignore_loglevel (highest priority), which prints all messages
   regardless of level, overriding both global and per-console settings.

2. The per-console loglevel. If set to a valid value (> 0), the console
   uses this level instead of the global console_loglevel.

3. Global console_loglevel (fallback). This is used when per-console
   loglevel is not set.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/internal.h | 10 +++++
 kernel/printk/nbcon.c    |  4 +-
 kernel/printk/printk.c   | 87 +++++++++++++++++++++++++++++++++++++++-
 3 files changed, 99 insertions(+), 2 deletions(-)

diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 96524aa2ae69..9e26a9b9b121 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -14,6 +14,16 @@ int devkmsg_sysctl_set_loglvl(const struct ctl_table *table, int write,
 #define printk_sysctl_init() do { } while (0)
 #endif
 
+enum loglevel_source {
+	LLS_GLOBAL,
+	LLS_LOCAL,
+	LLS_IGNORE_LOGLEVEL,
+};
+
+enum loglevel_source
+console_effective_loglevel_source(int con_level);
+int console_effective_loglevel(int con_level);
+
 #define con_printk(lvl, con, fmt, ...)				\
 	printk(lvl pr_fmt("%s%sconsole [%s%d] " fmt),		\
 		(con->flags & CON_NBCON) ? "" : "legacy ",	\
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index a27db513a620..93db0c6a931c 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -982,6 +982,7 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 	struct nbcon_context *ctxt = &ACCESS_PRIVATE(wctxt, ctxt);
 	struct console *con = ctxt->console;
 	bool is_extended = console_srcu_read_flags(con) & CON_EXTENDED;
+	int con_level = console_srcu_read_loglevel(con);
 	struct printk_message pmsg = {
 		.pbufs = ctxt->pbufs,
 	};
@@ -1014,7 +1015,8 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 	if (!nbcon_context_enter_unsafe(ctxt))
 		return false;
 
-	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended, console_loglevel);
+	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended,
+						console_effective_loglevel(con_level));
 	if (!ctxt->backlog)
 		return nbcon_context_exit_unsafe(ctxt);
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 87c1962ae8ba..98d1a0e36606 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1285,6 +1285,90 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(ignore_loglevel,
 		 "ignore loglevel setting (prints all kernel messages to the console)");
 
+/**
+ * is_valid_per_console_loglevel - Check if a loglevel is valid for per-console
+ *
+ * @con_level: The loglevel to check
+ *
+ * Per-console loglevels must be strictly positive (> 0). A console at level 0
+ * would not print even KERN_EMERG messages, so 0 is treated as unset, like -1
+ * (LOGLEVEL_DEFAULT), and means use the global console_loglevel.
+ *
+ * Return: true if con_level is a valid per-console loglevel (> 0), false
+ * otherwise
+ */
+static bool is_valid_per_console_loglevel(int con_level)
+{
+	return (con_level > 0);
+}
+
+/**
+ * console_effective_loglevel_source - Determine the source of effective loglevel
+ *
+ * @con_level: The console's per-console loglevel value
+ *
+ * This function determines which loglevel authority is in effect for a console,
+ * based on the hierarchy of controls:
+ *
+ * 1. ignore_loglevel (overrides everything - prints all messages)
+ * 2. per-console loglevel (if set and not ignored)
+ * 3. global console_loglevel (fallback)
+ *
+ * Return: The loglevel source (LLS_IGNORE_LOGLEVEL, LLS_LOCAL, or LLS_GLOBAL)
+ */
+enum loglevel_source
+console_effective_loglevel_source(int con_level)
+{
+	if (ignore_loglevel)
+		return LLS_IGNORE_LOGLEVEL;
+
+	if (is_valid_per_console_loglevel(con_level))
+		return LLS_LOCAL;
+
+	return LLS_GLOBAL;
+}
+
+/**
+ * console_effective_loglevel - Get the effective loglevel for a console
+ *
+ * @con_level: The console's per-console loglevel value
+ *
+ * This function returns the actual loglevel value that should be used for
+ * message filtering for a console, taking into account all loglevel controls
+ * (global, per-console, and ignore_loglevel).
+ *
+ * The effective loglevel is used to determine which messages get printed to
+ * the console. Messages with a numerically lower loglevel than the effective
+ * level are printed.
+ *
+ * Return: The effective loglevel value to use for filtering
+ */
+int console_effective_loglevel(int con_level)
+{
+	enum loglevel_source source;
+	int level;
+
+	source = console_effective_loglevel_source(con_level);
+
+	switch (source) {
+	case LLS_IGNORE_LOGLEVEL:
+		level = CONSOLE_LOGLEVEL_MOTORMOUTH;
+		break;
+	case LLS_LOCAL:
+		level = con_level;
+		break;
+	case LLS_GLOBAL:
+		level = console_loglevel;
+		break;
+	default:
+		pr_warn("Unhandled console loglevel source: %d", source);
+		level = console_loglevel;
+		break;
+	}
+
+	return level;
+}
+
 static bool suppress_message_printing(int level, int con_eff_level)
 {
 	return (level >= con_eff_level && !ignore_loglevel);
@@ -3148,6 +3232,7 @@ struct printk_buffers printk_shared_pbufs;
 static bool console_emit_next_record(struct console *con, bool *handover, int cookie)
 {
 	bool is_extended = console_srcu_read_flags(con) & CON_EXTENDED;
+	int con_level = console_srcu_read_loglevel(con);
 	char *outbuf = &printk_shared_pbufs.outbuf[0];
 	struct printk_message pmsg = {
 		.pbufs = &printk_shared_pbufs,
@@ -3157,7 +3242,7 @@ static bool console_emit_next_record(struct console *con, bool *handover, int co
 	*handover = false;
 
 	if (!printk_get_next_message(&pmsg, con->seq, is_extended,
-				     console_loglevel))
+				     console_effective_loglevel(con_level)))
 		return false;
 
 	con->dropped += pmsg.dropped;
-- 
2.56.1

