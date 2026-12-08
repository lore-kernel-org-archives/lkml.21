Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708118;
	b=iyWiBKIkQN4qL+s5l/faziAUKMhSO5kPjUp7RtF7Txuo6aT65V9QcIBgQAc1qH1abZ9M
	 1ahitzXc7tGlOCRQKEBJiwA1XHVCwBzpi2hVfEo9AzLX9t0xsObJvr2XkpbAPEWj2El/o
	 oNJjzKtIx3PKnbz4LtmFK0KVSVsKKdAdluHTV45DQR5Ir3pIb9Z/TClec1UV2Kg3VkFYK
	 yFP1a1sUngfluUzN4rGYkXSbYn8cLAdRocBkssXP3QYyBLAQAhA2O7I2acgHurQm967O7
	 FZSkKbldLFW6dO3Ip8OtLwrQODbq8+ClWSkFyqnloyREKyt1bccgnx2GkBxoOeqiILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
	b=LmYZt/P+hAo9hmN7T4qIOLysQ8Wmi/I5NeLBeiR9J7clgU3cGOuh7I/31AAGB/+BANn0
	 BIMeh5dWxeqbUScGM4nEDveBk1u8LDp/gE1j6by/LZxMDunnXwpxkoaDie3C9pdCtCDZn
	 aTxVYE+m4pOSdr2yEtHNITE4jUHoicjnvdZwXuR3b5DvtkaOPwtT55b2XINNh08+NJH2c
	 du2+Jqfb/TbJ8DzpswCa0dPZaxOMIePz7t52Jexlojasj2ITXGeeHJL8MI++dXXtVYFun
	 DQVS//qLx8LLtGE7r9Qom3xVHLnPEte7ErBt7PoQQ+YQRS626wi0zBN2NEUqL9ML56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AHVeh3h3;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283E0606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AHVeh3h3
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b30cbfa628so23776467b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796708117; x=1797312917; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
        b=AHVeh3h3Tkv4DtSMdXjPasqN/DQiPty75bk4S1OSX1ekqZCu9QmQggtK/tpiEiAiTZ
         8skuhKkYFwxFRLukVGgD5F8dlzTC3sdUYByfTIvRWwBUK2oU9oR1g3zgkeldiPap52XG
         QjqIHeaIfmbTMAlUH85YyWdM/AaoP+v+EVsOw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796708117; x=1797312917;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=65JrBNODLC8FD6tXqI/pmp17SJm43W0bcwYTAfekQGs=;
        b=XVWkxGdi54vt1gy10v6MLj6P1Ylhr9o6CU6THOwVJHV7eqGTWU7hv5Lj5kZwxOw3+d
         +Zmi7ZOaPFSq2Rb5499znFOwsYMk2+pTJJMS6M1jauw8eT65vRJehGD+lJ8AjMXlPG+S
         AdiiBEdnw6rxPjXCIrgVsyHPFTSviA5O0x/LlSSqorgmtN8l9QOP8FfMEFD9KsvGUzOR
         Sypw0iwKOqPwHLArrxE9H1k/1zvR4BYS473FdT3L8B/E2RnKuYTV1jdwjCBU1dwqaYWY
         42qNfMDD/BWGsTE5lYmhFJFLd8uDCoES5gLn9V6JzSH5Ge4KqtlOuZMbqkpTo6L2OBNn
         2tGA==
X-Forwarded-Encrypted: i=1; AL+hErGsjjP60FcbObGnUz7C+mljdXp9A5+LMvXpvP+RQkdEVNqxYiOnNpjsfF/ebLclxKCxFm/DbDdzO+v+5yo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRgFcuHaQd0U+XeSkGzseRtR6K0TIT+tC3tcLLXt9JU1fU6pdb
	Vk+Erl5dKsoYP5lX7J5vIn7EPSBfNlvG70GGscwKnHGtVE4Vu7j483+waQsBY2ylMxk=
X-Gm-Gg: AZFdTZdZBtrh3AvKWc/507zskGFPDLGFQuTGz3uqXbXRiVDa0Gb/yneFnFr02tuEMEd
	1Q5iF/gjCECs+L55XprCpsL/r6fcTCLj90KxTaS0VfDsHAM5k4JmurCmITY1r83YWYu6vNldtcD
	oewEb3kF/jCq5D/A+lAo1lZ8w/hQ/zH77+vbxPmcr0Fy6j7RhKfXKKWK8pg1azL4JWignFBUpSs
	qvM3OUBYORGYJ+g7fpEFiAghhteocN60jhH0DCbmrlYg3KsIlOu+RssSg+d7u/vpIjVEfwISAZv
	FZRwCFn36879QZ8dQm8nEszpFB5c+iA0TogV+C7L2w1VyqpjGb8mQtg8k2S9E19wAFB+ynU7Zxs
	+S8ocmiQaJT1Zm7wV/xFcMbvw+JEdhc0+5uawOcsuWOIF/hHqtFkpo+Nh8glk1BBsQ1upZz8bJX
	7GiMGWKYbcGpsw6epQ0m54gmzgOPyFdzqRh9XYbA9uhqEHZtzCvcwac5VLjELqUlWkRl/veHEsS
	aBgfbmY2z1/iP0j9J1oyc0o5aBQxwhBtIx0YgUaBx/F7AFwhb7/Sut4ucqXWoZMbZp+FDhwaWZE
	1qmk6EtnvnAo1+t8AyjvctLAdvYvrK5JJU4Ha6P3RCNpw9RL8Cx8TQiSKhCdLq0qno/d9M5KDb/
	eocOh5L2Rr8C2LAhKyc64xhrfo7Wht8CrtBfMGkptSXdPf8UEIU9eFm7lZ3E9bp3sXbUd2Uf+Bk
	MQz1ZRr9b/fnBlXNnVajs6Nc2bsWZMVw1oI+7oH00/m5zeobhU2UX/5NscwfXN9+YXETMypd3fH
	C6uR29d6GXTf91JS34l104=
X-Received: by 2002:a05:690c:660e:b0:8b4:cba5:fd6d with SMTP id 00721157ae682-8b660e16282mr50574577b3.66.1796708117086;
        Mon, 07 Dec 2026 21:35:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm56081187b3.25.2026.12.07.21.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:35:16 -0800 (PST)
Date: Mon, 07 Dec 2026 21:35:13 -0800
Message-ID: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] proc: consoles: Stop repeating the last console when the list
 changes between reads
To: pmladek@suse.com,
    john.ogness@linutronix.de
Cc: rostedt@goodmis.org,
    senozhatsky@chromium.org,
    printk@lists.linux.dev,
    leitao@debian.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org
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

To fix this, let's show the whole list from a single show() callback, as
/proc/filesystems does.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/proc/consoles.c | 47 +++++++++++-----------------------------------
 1 file changed, 11 insertions(+), 36 deletions(-)

diff --git a/fs/proc/consoles.c b/fs/proc/consoles.c
index b7cab1ad990d..b35867542726 100644
--- a/fs/proc/consoles.c
+++ b/fs/proc/consoles.c
@@ -12,7 +12,7 @@
 /*
  * This is handler for /proc/consoles
  */
-static int show_console_dev(struct seq_file *m, void *v)
+static void show_console_dev(struct seq_file *m, struct console *con)
 {
 	static const struct {
 		short flag;
@@ -27,7 +27,6 @@ static int show_console_dev(struct seq_file *m, void *v)
 		{ CON_ANYTIME,		'a' },
 	};
 	char flags[ARRAY_SIZE(con_flags) + 1];
-	struct console *con = v;
 	unsigned int a;
 	dev_t dev = 0;
 
@@ -65,52 +64,28 @@ static int show_console_dev(struct seq_file *m, void *v)
 		seq_printf(m, " %4d:%d", MAJOR(dev), MINOR(dev));
 
 	seq_putc(m, '\n');
-	return 0;
 }
 
-static void *c_start(struct seq_file *m, loff_t *pos)
-	__acquires(&console_mutex)
+/*
+ * A reader has to get the whole list from one walk of it. Finding the
+ * place again by position on a later read() repeats or skips consoles
+ * when the list has changed in between.
+ */
+static int consoles_show(struct seq_file *m, void *v)
 {
 	struct console *con;
-	loff_t off = 0;
 
-	/*
-	 * Hold the console_list_lock to guarantee safe traversal of the
-	 * console list. SRCU cannot be used because there is no
-	 * place to store the SRCU cookie.
-	 */
 	console_list_lock();
 	for_each_console(con)
-		if (off++ == *pos)
-			break;
-
-	return con;
-}
-
-static void *c_next(struct seq_file *m, void *v, loff_t *pos)
-{
-	struct console *con = v;
-
-	++*pos;
-	return hlist_entry_safe(con->node.next, struct console, node);
-}
-
-static void c_stop(struct seq_file *m, void *v)
-	__releases(&console_mutex)
-{
+		show_console_dev(m, con);
 	console_list_unlock();
-}
 
-static const struct seq_operations consoles_op = {
-	.start	= c_start,
-	.next	= c_next,
-	.stop	= c_stop,
-	.show	= show_console_dev
-};
+	return 0;
+}
 
 static int __init proc_consoles_init(void)
 {
-	proc_create_seq("consoles", 0, NULL, &consoles_op);
+	proc_create_single("consoles", 0, NULL, consoles_show);
 	return 0;
 }
 fs_initcall(proc_consoles_init);

base-commit: 855c33cbf9070ef363e8a9769167e332d41c84f5
-- 
2.56.1

