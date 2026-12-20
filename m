Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797798072;
	b=gGsY3BX9JjgEulqs7ei6WZn73PM7qUULoKSWJI+4AdP2tQu6V5IQdG9yb+zLVpCqpubx
	 0n8BnYVZ9Ize/nE7WJTO3+B7tN9Sx+nNl4DJPRjiWCadlGsbbPhnJA7mXh7j0m5gje8EU
	 eAHEOOr+Z0zqHykgOuxRmp46E4JzY4KchOVPoaT9CSFHn0fjbCnON8F50Ms/Yrn/t+oPB
	 JrkgxCrWdCdJGO2al7YtxFZRc+7PNy2WrnXMJ1EEPo2vakw4iniayconC/ysmq8JvaVZi
	 k5n8ou3Fhom8nf80alyl6bPxlw1QR//+OauC/UvDb9ZxWPo/2/zxXXfkY/apOerZmsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
	b=Mj84F3O7HaZcfrciKk+ipwDsr8uSZhlmqfHRJ5WS/ffzpf9w1+spXAToG9MkCz7CS/qi
	 qbqaGVAORwjKjXUN9GQbRUeGMl2E0Hd9ot6jfR9uVgYzDapU7jAi+AzZRFV3YrSj3GNR2
	 k5+Eoaw6nEzpOwavwS/KYa7udjM1tKAhMJVPoiwMx3mIPAVRHxHdCJfem0GEdkgN9Mwpl
	 klRb4Uh1DKPHSJMPqwxiPPM7ibpz9NhczZPUPdPDPEVMWYLKnZ07+xG5O5MMuoC5tehmY
	 LphazAAc8/f7+rxiNxd4Q9abE+V31AkgT3pH9mtpqlsxfUPMrYF/7eHo2qbNy1ebClA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sF3IPvHI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7062606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7062606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sF3IPvHI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso7035285e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 12:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797798070; x=1798402870; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
        b=sF3IPvHIyA+uHzTsiiZc0dvYvZ7fmR954eMIhzodIoiNFvjDwzbM0YXuESvbPnHlUc
         kuhQuxdC0Na7x5SfZS1XoPlFE/VAc2XE7Q+x3WmbeO63uBybW2cnn7qV5EThte9rnY49
         CXi63a0MNFHRy8yGJptKknWuHdGjp7yA2Z5eI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797798070; x=1798402870;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YNAbfPyJVPqYBz1h/39ZSqnG7XS7qqEoJdSyfIGJGrc=;
        b=daM5z1caMOgVC+cD4J/Wd1/w+s4QeiQgqUFT6Z8LBwyLmmbvvICjBaVJEAdbzDWrhf
         1CANhpJ2OYt+KdliboGZkIS4eUtVe7ktTuioiFqHXbN9/K2pFucWuuy0eWXr52Bwnk25
         G13dOVK1j/RQ9z4GB3Q5R8UXcFQCw+NQlPKkir2K1FexkSlW054DXxs5tTeElXKanJ+C
         r8SI2D/Hn8BGuklovAoNGARvi1Bw9zyQmV5EbtzDkganvnE/y/xf+BmYkwdIbytHSGv/
         NEkp3/XFLiwpjNizhLmq+W4hhEWTA0gQjn9yxCudzspsnH2yKctA4jouMoyVg2TQ6aNu
         JZRA==
X-Forwarded-Encrypted: i=1; AL+hErF7b1thv2RUm2/T6gfqq6sJFNxLxc95DNT+T5P52VKDTL6JH69ERek/0pQ6Sak0VMsDKdrFbkhSOm7Ymx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJBo8pD5KtZXFU2uLsZtSchyxM3ietqcKv/NOuLdl3gm9zuCEm
	I0c9llooe267CNgwPcA7ifue4ELXqqs/yKU2JLrCNkvCF3PF7G7vPY6wzacoWkapbaw=
X-Gm-Gg: AZFdTZecVOc/0Ton0c5Xq6/ZJWF0upMeOF5TVWIVR1lrOe1D/uah18uYAL8krj7DHwj
	oERafliT0qMkA1yn+Ap9VKQ1lhxvbU45u3ZSF/Wjavjzz9zRMuD4Bz+nWE8hNw04QAI2+tBkkwS
	c+md1RzHzR957MxggiFpKAFH3fBGS+jsll3QrE6ndaZx6Ej4UJioxCdt9/Jsg35yF+Pw8/EcaHv
	VeiJFBiKrtthHz9XZ0+BN4ZmvlXq7E4r3Sf1fTrPjrqCa5a9NNFam91Vks1PTfWPRv3VJh5u1Uv
	k2ghH69sid3e8QXlkgL37srEgY79U2f2onybBHwMnKt+R9SCTovbNgOYaY0Rx5N+T9cf17MC/E0
	OQEoe0GK1Q23Hwbck8l1Nav2bUT7S+0Zrd32s7fudsoX2X58rxAPLJW7MWxnF1XKeq9T/DzxBsi
	9w288xqjptSQRsdm697AD/giROf/6u86EhAduihInW16FnOBu3XXEc3E3u4zzPlxIfvCDdKO1+0
	MrfDYw1fQU+WS2PS2Rv+8dSCNc6wUkonARBabBTj9JBUFP8AvRfkel9/gKXGhD9hCrqJw/COfEP
	FDIDwV1LKh9CXwZLoghhRN3EI53PAnYJh8l0T8X6wOpZeTshXQzz7Vu3RP80HrZexgcYZW4nXiG
	zFelgrnubBV2eDyxK6mGSXVKiovJDpGZ+56jVEnPN1OTtX0c4kQCE01j0+ylZ2sSTdPMH2U5zUi
	cH5MgfgHGym55V47JiU4TClZZgsGLjj3N6vDMxLAVderZrhzNPuk+PXwij5I2o2HH4K76oqiecq
	dw9ouTZj2onQzFCTvK3DFagiPRhTTrXY8Ov4Pic4vqsi3dS3kZqF4WQDKHUDB1s
X-Received: by 2002:a05:600c:348e:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdb7835866mr50071415e9.26.1797798069725;
        Sun, 20 Dec 2026 12:21:09 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm150590595e9.15.2026.12.20.12.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:21:07 -0800 (PST)
Date: Sun, 20 Dec 2026 12:21:05 -0800
From: Chris Down <chris@chrisdown.name>
To: pmladek@suse.com, john.ogness@linutronix.de
Cc: rostedt@goodmis.org, senozhatsky@chromium.org, printk@lists.linux.dev,
	leitao@debian.org, andriy.shevchenko@intel.com,
	gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org
Subject: [PATCH v3] proc: consoles: Stop repeating the last console when the
 list changes between reads
Message-ID: <d4e2883c66228a2b4e0320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name>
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
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Since commit 0d97bae9abbe ("netconsole: register one console per
target") in net-next, a console is registered or unregistered every time
a netconsole target is enabled or disabled through configfs. But this
can cause inconsistent behaviour like this;

    ttyS0                -W- (EC N  a)    4:64
    netcons_1churn10     -W- (E  N   )
    netcons_base0        -W- (E  N   )
    netcons_base0        -W- (E  N   )

The reason is that when a read() needs more of the list, seq_read_iter()
calls c_start() with the number of consoles it has shown so far.
c_start() then counts that many entries from the head of console_list to
find the next one. However, this only finds the right console if the
list hasn't changed.

In mainline with one netconsole target enabled this doesn't actually
even really need a race:

    # cd /sys/kernel/config/netconsole
    # { cat; echo 1 > t1/enabled; cat; } < /proc/consoles
    ttyS0                -W- (EC N  a)    4:64
    netcon0              -W- (E  N   )
    netcon0              -W- (E  N   )

So instead, let's find the place again by a key rather than by counting.

register_console() puts a new console either at the head of the list or
right behind it. So let's give each console a new, higher list_id the
first time it goes behind the head, and have a reader show the head and
then the rest from the highest list_id down. A reader then only has to
remember the list_id below which consoles are still to be shown, and
which console it showed as the head.

Consoles registered while a reader is partway through the list are
completely ignored. Once it has reached the end, further reads return
nothing until it reads from the start again.

Fixes: 23308ba54dcd ("console: add /proc/consoles")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
v3:

- Keep a console's list_id when it is moved behind the head again, as a
  reader which hadn't shown it yet would skip it (Sashiko)
- Show the consoles by list_id instead of in list order, since the two
  can now differ

v2: Don't use show() only (Andy)

v2 at https://lore.kernel.org/r/16413db87c8b5e5a8b0f8e1002bb34c4287b7646.1796763728.git.chris@chrisdown.name

 fs/proc/consoles.c      | 70 ++++++++++++++++++++++++++++++++++++-----
 include/linux/console.h |  3 ++
 kernel/printk/printk.c  | 13 ++++++++
 3 files changed, 78 insertions(+), 8 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..ca36b1372020 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -68,11 +68,46 @@ static int show_console_dev(struct seq_file *m, void *v)
 	return 0;
 }
 
+/*
+ * The console shown as the head may be behind another head by now, hence
+ * @head_id. @in_order only holds until the lock is dropped.
+ */
+struct consoles_iter {
+	u64 bound;
+	u64 head_id;
+	bool in_order;
+};
+
+static bool c_pending(const struct consoles_iter *iter,
+		      const struct console *con)
+{
+	return con->list_id && con->list_id != iter->head_id &&
+	       con->list_id < iter->bound;
+}
+
+static struct console *c_find(struct consoles_iter *iter)
+{
+	struct console *con, *next = NULL;
+	u64 last = U64_MAX;
+
+	iter->in_order = true;
+	for_each_console(con) {
+		if (!c_pending(iter, con))
+			continue;
+		if (con->list_id > last)
+			iter->in_order = false;
+		last = con->list_id;
+		if (!next || con->list_id > next->list_id)
+			next = con;
+	}
+
+	return next;
+}
+
 static void *c_start(struct seq_file *m, loff_t *pos)
 	__acquires(&console_mutex)
 {
-	struct console *con;
-	loff_t off = 0;
+	struct consoles_iter *iter = m->private;
 
 	/*
 	 * Hold the console_list_lock to guarantee safe traversal of the
@@ -80,19 +115,37 @@ static void *c_start(struct seq_file *m, loff_t *pos)
 	 * place to store the SRCU cookie.
 	 */
 	console_list_lock();
-	for_each_console(con)
-		if (off++ == *pos)
-			break;
 
-	return con;
+	if (*pos)
+		return c_find(iter);
+
+	iter->bound = U64_MAX;
+	iter->head_id = 0;
+	return hlist_entry_safe(console_list.first, struct console, node);
 }
 
 static void *c_next(struct seq_file *m, void *v, loff_t *pos)
 {
+	struct consoles_iter *iter = m->private;
 	struct console *con = v;
+	struct console *next = con;
+
+	if (*pos)
+		iter->bound = con->list_id;
+	else
+		iter->head_id = con->list_id;
+
+	if (*pos && iter->in_order) {
+		hlist_for_each_entry_continue(next, node)
+			if (c_pending(iter, next))
+				break;
+	} else {
+		next = c_find(iter);
+	}
 
 	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
+	iter->bound = next ? next->list_id + 1 : 0;
+	return next;
 }
 
 static void c_stop(struct seq_file *m, void *v)
@@ -110,7 +163,8 @@ static const struct seq_operations consoles_op = {
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_seq_private("consoles", 0, NULL, &consoles_op,
+				sizeof(struct consoles_iter), NULL);
 	return 0;
 }
 fs_initcall(proc_consoles_init);
diff --git a/include/linux/console.h b/include/linux/console.h
index df23148987ee..3829c4a4ef60 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -325,6 +325,8 @@ struct nbcon_write_context {
  * @dropped:		Number of unreported dropped ringbuffer records
  * @data:		Driver private data
  * @node:		hlist node for the console list
+ * @list_id:		Set when the console first goes behind the head of the
+ *			console list, and 0 until then
  *
  * @nbcon_state:	State for nbcon consoles
  * @nbcon_seq:		Sequence number of the next record for nbcon to print
@@ -353,6 +355,7 @@ struct console {
 	unsigned long		dropped;
 	void			*data;
 	struct hlist_node	node;
+	u64			list_id;
 
 	/* nbcon console specific members */
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 5dbcf8a9909b..892db158f6e0 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -98,6 +98,8 @@ HLIST_HEAD(console_list);
 EXPORT_SYMBOL_GPL(console_list);
 DEFINE_STATIC_SRCU(console_srcu);
 
+static u64 console_list_id;
+
 /*
  * System may need to suppress printk message under certain
  * circumstances, like after kernel panic happens.
@@ -4041,6 +4043,13 @@ static u64 get_init_console_seq(struct console *newcon, bool bootcon_registered)
 #define console_first()				\
 	hlist_entry(console_list.first, struct console, node)
 
+static void console_set_list_id(struct console *con)
+{
+	lockdep_assert_console_list_lock_held();
+	if (!con->list_id)
+		con->list_id = ++console_list_id;
+}
+
 static int unregister_console_locked(struct console *console);
 
 /*
@@ -4185,6 +4194,7 @@ void register_console(struct console *newcon)
 	 * Put this console in the list - keep the
 	 * preferred driver at the head of the list.
 	 */
+	newcon->list_id = 0;
 	if (hlist_empty(&console_list)) {
 		/* Ensure CON_CONSDEV is always set for the head. */
 		newcon->flags |= CON_CONSDEV;
@@ -4193,9 +4203,11 @@ void register_console(struct console *newcon)
 	} else if (newcon->flags & CON_CONSDEV) {
 		/* Only the new head can have CON_CONSDEV set. */
 		console_srcu_write_flags(console_first(), console_first()->flags & ~CON_CONSDEV);
+		console_set_list_id(console_first());
 		hlist_add_head_rcu(&newcon->node, &console_list);
 
 	} else {
+		console_set_list_id(newcon);
 		hlist_add_behind_rcu(&newcon->node, console_list.first);
 	}
 
@@ -4399,6 +4411,7 @@ void console_force_preferred_locked(struct console *con)
 
 	/* Only the new head can have CON_CONSDEV set. */
 	console_srcu_write_flags(cur_pref_con, cur_pref_con->flags & ~CON_CONSDEV);
+	console_set_list_id(cur_pref_con);
 	hlist_add_head_rcu(&con->node, &console_list);
 }
 EXPORT_SYMBOL(console_force_preferred_locked);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

