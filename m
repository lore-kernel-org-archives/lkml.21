Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617513;
	b=at7MjVfNrXwzZBrkVBIdYCdx/AYHqBjhWujq948/f7xFyuhhm8Nush34uc6Ix2VofxrC
	 Q+OMq/LOzsidnsvx71nEviQRbcVCuj27AtRiznE0kIfRKdBnReIdugftPanlCDcT8/SWB
	 U3eCcosH32EE1d2ewF3YN22E977CnUw5M4PX51+R/FV/0HWakkLOl4pcqxNMTERFrxVr6
	 oS/8GSMaioKj7FZbGskXJZLesu/pTQ6bRLvFwRleeOYo3kmso6vi/dRgDYznV6xCl8hgj
	 yK1njzZyClGpTsS4UnbE04x0EtDVHLm635EazL/29B7Y2XteuTriJLjjr0bcpu1SB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=eK0Il79/tYTzs4LfltFSIbhrun4t+q0FlYdyLGcU4N8=;
	b=Hhh1PwQb+6vCmZH93OV7UtXRDeQDjBn3WjfPmrRbEDqmXZFQP1m/ijYEaSRYE0LBAiCi
	 SDIj9Yt3psqUwXu24t8Md61cMY1xamAMev1lSawCYJBQ5Pg2G6JSTzaA9QPFeL5NMj8z+
	 Sc8naQ9EVttyJZoGDihNBpY5zqnwuZkVsUP5ltgj6WZrh5BSpFEsxtUmJW1BaL/76i+dY
	 dp0JgQ4aShnBRkLOCOYTh1FKmve1EenLbuSJNwRmvZleVXODnF5EQ1cTlN0Smt5AfQs1r
	 drgCKAtHbZ5sm4uAm1k90K79JLYizunfJ0QNk3RZraOl8KYQHnGwbGPR4kAaxwqE4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NP9NbGAU;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA211606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA211606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NP9NbGAU
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b60548d721so21883157b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617512; x=1797222312; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eK0Il79/tYTzs4LfltFSIbhrun4t+q0FlYdyLGcU4N8=;
        b=NP9NbGAUAHqeXhJ3t3+WyVf4PWHWau0rfPLvti6ne58ApJwXvZqmDFaHxr7VGRrhBo
         UDzpf4aLHSFmwF1lPEKDw97hKDZXyubDpImvIakqs8iKrScy63X36EYKVfDPtjGmwhMT
         QKsB3Kk8nexZ+kGQXqZDEuG1HJoyagXsBN2N0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617512; x=1797222312;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eK0Il79/tYTzs4LfltFSIbhrun4t+q0FlYdyLGcU4N8=;
        b=lkpHkKIfj8j65Ibsbt/7jRcnyo7IV0eTD4L+MZNHXRveD50EDPO91E7Tafr7EB4jPR
         BJe8PN69hWtDQg6/rigdnO+KjuOHYN2GdP0ZdVYvbuVZ4iZRjnDOEr2jGGPNFtZK3PKL
         Li7jOlV728+e/CUwdFL7OD1Pr7G4cmLCg4T7aF8vPgW/Y3uQ/ntQ28Iany0tRelgxQ1x
         lQbjlBKR0YkdjE0u7HRDQqfboiKaxp83BybB3vWeDs9ILphAdBgN85FwjGZUHaEIHgc1
         drj0Y3KAaBsVsTAC2t14FkNPJFQZMZsmHomeh3HTLOvWmfXoLd2R2IdSknXFAzC6g5CA
         zXNw==
X-Gm-Message-State: AB4q+uHbIj/6jS+2t0YhmdSQkFkLfaMUJbYXj1DviLShSO8Em83tlOfq
	Mg/YFqN5qEp9d2+1j5/VY2gx4+e20hH7ZQBWPGByzzR/7t51jejJR/psxxt4KS2X5Fc=
X-Gm-Gg: AZFdTZfMnhu9K0jQAKi6gvSRCjdbHP9RUYGXpS5XUGNoGYmwP9/2wanE8+aLZBBkQBt
	bi/SRUAytdO3lqmZQySFcaJ/b+TkPCCdcn1wJv0FopyIB6nppyYCGO0Srn4JPUKD2G9d31iR4No
	gbfRF+d1MHtOhTW7ZUQoQJLhyfkkuD6aFuxpocWqXws3UZamB1ZavQQVmqMZ7elZOcqGNcj+PBe
	sk+6PWmErVk8gl942iI21htw6Xra4Cdn85QXvhCfDx5JWHqiP5pw9Yv9wQquLOhRVMD255e9Ajc
	U1K+NUWa3SKPNViiSJULrBJsmWN2Kwes9epAx1JrFVdV4iDGZL95TaT9sXFxAohb7Q732DFXDS6
	Tx37TtLlENJPu87hBal7I/FUPiYNoR/btDCiRKYepJ55kURyY4oHl/K2gGOMFNp1DWuT6h8b4ja
	+4psrGXOoJvUves5fHT2p6qO+tKhBXIzTteqhK87ueZpMw7QFPFaMaEsDN39c9s2qZS4uybhyDI
	+MfUZEmeH5kiXbbU4cXxnewjgLGLlcRFZ1WgVEYjWzPom2w/UFA68yjfZmYrtIESHRyVEk89FjZ
	x8HQRjJitsqzsL7+p2z0KlEEwMKpNLisN9dR/tcKMMbxvi3fGHl5qol6Zjo8GWjG0CdpR+vd9WX
	wRIvGJJwLbAwfpRrG8l0AuR6DeCNoms03FDG1YALY9bMVzDoqjXrhK1wKtLqIzbFVPyV6fPXx8V
	wnUnSvnCKp1a6oDYrHTp1+vNaRBTaskHq2iFokFWmG7tEMsdx1u+Zz8U96lNkYLku+D50Gvtdgq
	AFLuhqUY3BAjJXb3xvO2NG97iVVmBZ29V4UkXJUGNFs
X-Received: by 2002:a05:690c:6301:b0:8b4:d9ae:5fda with SMTP id 00721157ae682-8b6606398d3mr28778637b3.12.1796617512050;
        Sun, 06 Dec 2026 20:25:12 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d59e7esm40970857b3.19.2026.12.06.20.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:10 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:07 -0800
Message-ID: <4e07ff0540a4d2ba36549cfd619ec77ba0a44102.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 04/18] printk: Pass the effective loglevel to
 printk_get_next_message()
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

In preparation for supporting per-console loglevels, modify
printk_get_next_message() to accept the effective console loglevel
instead of the may_suppress flag. The caller decides which loglevel
applies, not printk_get_next_message().

devkmsg_read() uses CONSOLE_LOGLEVEL_MOTORMOUTH to never suppress
messages. The consoles pass their effective loglevel (currently
console_loglevel, will be per-console in later patches).

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/internal.h |  2 +-
 kernel/printk/nbcon.c    |  2 +-
 kernel/printk/printk.c   | 23 +++++++++++++----------
 3 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 183f237212e6..96524aa2ae69 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -304,7 +304,7 @@ struct printk_message {
 };
 
 bool printk_get_next_message(struct printk_message *pmsg, u64 seq,
-			     bool is_extended, bool may_supress);
+			     bool is_extended, int con_eff_level);
 
 #ifdef CONFIG_PRINTK
 void console_prepend_dropped(struct printk_message *pmsg, unsigned long dropped);
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca8866..a27db513a620 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -1014,7 +1014,7 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 	if (!nbcon_context_enter_unsafe(ctxt))
 		return false;
 
-	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended, true);
+	ctxt->backlog = printk_get_next_message(&pmsg, ctxt->seq, is_extended, console_loglevel);
 	if (!ctxt->backlog)
 		return nbcon_context_exit_unsafe(ctxt);
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 06f20858ffab..55cbff58cd62 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -812,7 +812,8 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 	if (ret)
 		return ret;
 
-	if (!printk_get_next_message(&pmsg, atomic64_read(&user->seq), true, false)) {
+	if (!printk_get_next_message(&pmsg, atomic64_read(&user->seq), true,
+				     CONSOLE_LOGLEVEL_MOTORMOUTH)) {
 		if (file->f_flags & O_NONBLOCK) {
 			ret = -EAGAIN;
 			goto out;
@@ -830,7 +831,7 @@ static ssize_t devkmsg_read(struct file *file, char __user *buf,
 		 */
 		ret = wait_event_interruptible(log_wait,
 				printk_get_next_message(&pmsg, atomic64_read(&user->seq), true,
-							false)); /* LMM(devkmsg_read:A) */
+							CONSOLE_LOGLEVEL_MOTORMOUTH)); /* LMM(devkmsg_read:A) */
 		if (ret)
 			goto out;
 	}
@@ -1284,9 +1285,9 @@ module_param(ignore_loglevel, bool, S_IRUGO | S_IWUSR);
 MODULE_PARM_DESC(ignore_loglevel,
 		 "ignore loglevel setting (prints all kernel messages to the console)");
 
-static bool suppress_message_printing(int level)
+static bool suppress_message_printing(int level, int con_eff_level)
 {
-	return (level >= console_loglevel && !ignore_loglevel);
+	return (level >= con_eff_level && !ignore_loglevel);
 }
 
 #ifdef CONFIG_BOOT_PRINTK_DELAY
@@ -2123,7 +2124,7 @@ static inline void printk_delay(int level)
 	 * A forced message, such as the sysrq header, is always printed, so
 	 * it must be delayed.
 	 */
-	if (!is_printk_force_console() && suppress_message_printing(level))
+	if (!is_printk_force_console() && suppress_message_printing(level, console_loglevel))
 		return;
 
 	boot_delay_msec();
@@ -3038,14 +3039,15 @@ void console_prepend_replay(struct printk_message *pmsg)
  * @is_extended specifies if the message should be formatted for extended
  * console output.
  *
- * @may_supress specifies if records may be skipped based on loglevel.
+ * @con_eff_level is the effective console loglevel to use for suppression
+ * checks.
  *
  * Returns false if no record is available. Otherwise true and all fields
  * of @pmsg are valid. (See the documentation of struct printk_message
  * for information about the @pmsg fields.)
  */
 bool printk_get_next_message(struct printk_message *pmsg, u64 seq,
-			     bool is_extended, bool may_suppress)
+			     bool is_extended, int con_eff_level)
 {
 	struct printk_buffers *pbufs = pmsg->pbufs;
 	const size_t scratchbuf_sz = sizeof(pbufs->scratchbuf);
@@ -3079,9 +3081,9 @@ bool printk_get_next_message(struct printk_message *pmsg, u64 seq,
 
 	/*
 	 * Skip records that are not forced to be printed on consoles and that
-	 * has level above the console loglevel.
+	 * have a level at or above the caller's effective loglevel.
 	 */
-	if (!force_con && may_suppress && suppress_message_printing(r.info->level))
+	if (!force_con && suppress_message_printing(r.info->level, con_eff_level))
 		goto out;
 
 	if (is_extended) {
@@ -3154,7 +3156,8 @@ static bool console_emit_next_record(struct console *con, bool *handover, int co
 
 	*handover = false;
 
-	if (!printk_get_next_message(&pmsg, con->seq, is_extended, true))
+	if (!printk_get_next_message(&pmsg, con->seq, is_extended,
+				     console_loglevel))
 		return false;
 
 	con->dropped += pmsg.dropped;
-- 
2.56.1

