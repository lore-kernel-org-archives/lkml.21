Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135459;
	b=c4624b2sbJDLveq/A6kJj6gJEmn9y1FygW35uexfdx+Wyi4wuUXd2uVqeT07DLQp1akG
	 2YDP1AnfAG2mu1bSkMFo7qjzgNQ0X6eFBXXfi5akgYui1Yp8HkeWLD0DigNjRaZ7M+FzI
	 cW539lW+/xbv9yWIi7wgrkCIEek9IoeOv2Wa7ezNCK3FdZJ4kw72JHPHKEMS6jZWMa/m6
	 qDUeWlMWZ63Bqo+buoXXWPamqBOCcQ1s+Jf5M26r4/EenIVsOFBLzBkJxmOme9vgsGdAU
	 Mvdr57h59yrUYFPvbd/v09sQ6gMeRq6Ae5gVBcYa9jioSV3iwCagYabUC+RdKnQTexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135459;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nRqJNMsJKPl8Tj5fX1LxxtaxIKGOotas1KOEObYUpCA=;
	b=fF4sZYI1kL6f5G/rcAdMgnUHToSXRvNFUDtFiJUAQfEPnpSCmCFsPhytVMyhMkhiIjcX
	 7KWOQ4iR/Jen8fnog6ZknFG31lAV/347PIRZnX/ALHVnT84uytzDvSCmi+A+7M4l8W5Bz
	 b1qrQUFNezNgCIHvIm0lgDy5oy9ucGRGKfXJow14/I67K0bxTwJQnBzlAwFkOyZ4uQ/x6
	 2s1C2Z5d350grleBdmao5oVunG5HKB+6j0QXvlPDUNImdd9KDAXaO09ZKeko7xPW+fnEu
	 I7uoo/zKXMgC9h5URxEtLm3Aw8E+7OVlAb6YYPaDS3sNw53SGJ2/oRz6YTtFbrhmu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Abxg5i5R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CQUwGgHL;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3121F606A6A7
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3121F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Abxg5i5R;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CQUwGgHL
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797135451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nRqJNMsJKPl8Tj5fX1LxxtaxIKGOotas1KOEObYUpCA=;
	b=Abxg5i5Rd3PyaD00sVZxL5sqDVavI2cQm2qef4a4AXB5nmar22m1TE3R+pbtWxSzxcqj9K
	9exKYzZ7VKCS5fMkxjtUj1bjqD8sdZ3tO7vyCVJMW6YE1PLt48j1l9RKG2IB7GzY4jMqUG
	/QnqrYw/niiJ39cXwcvmPI88+W5Dpzx1Er5Aqhe9j7lNQI40hqCMM3EPcnLmAzjNkB9lWg
	/z/ZmqHkfQMsJlXhtZzrMX1R1Mnu9yRaVoI/B8nk9UKzXeew38Wk3mDJV94ijk01RwWKww
	KkRi4nt3CaoNy8s/Z1lIdynQchSYhRCEVS1WqlubF3K21La1N5fO5qD3b1gtIw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797135451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nRqJNMsJKPl8Tj5fX1LxxtaxIKGOotas1KOEObYUpCA=;
	b=CQUwGgHL1C6PPHZbhcPiMHWrqIlj1bYyFerF4VmO11ubcsv+XmwM5QNBsKt/XUVsn89Omh
	g1wqaFsaz0E+HlDQ==
To: Petr Mladek <pmladek@suse.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Breno Leitao <leitao@debian.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Bradley Morgan <include@grrlz.net>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	"Cen Zhang (Microsoft)" <blbllhy@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	kexec@lists.infradead.org
Subject: [PATCH printk v5 7/8] printk: Add unsafe flush points for panic+kexec and emergency_restart
Date: Sun, 13 Dec 2026 05:19:29 +0106
Message-ID: <20261213041727.551897-8-john.ogness@linutronix.de>
In-Reply-To: <20261213041727.551897-1-john.ogness@linutronix.de>
References: <20261213041727.551897-1-john.ogness@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

During emergency and panic, nbcon consoles transition to atomic printing.
However, there are consoles that do not support safe atomic printing
(CON_NBCON_ATOMIC_UNSAFE). Such consoles will only flush when an unsafe
flush is explicitly invoked and their unsafe policy permits unsafe
flushing for that context.

Call nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART) before
performing kexec and emergency restarts in order to allow such consoles
to perform an unsafe flush (if their unsafe policy permits).

Signed-off-by: John Ogness <john.ogness@linutronix.de>
---
 kernel/crash_core.c | 1 +
 kernel/reboot.c     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf8990..ef1ca78f0f8a2 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -140,6 +140,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
 
 			crash_setup_regs(&fixed_regs, regs);
 			crash_save_vmcoreinfo();
+			nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART);
 			machine_crash_shutdown(&fixed_regs);
 			crash_cma_clear_pending_dma();
 			machine_kexec(kexec_crash_image);
diff --git a/kernel/reboot.c b/kernel/reboot.c
index a93c23b9e1948..86060e9f0f6d1 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -102,6 +102,7 @@ void emergency_restart(void)
 	 */
 	nbcon_cpu_emergency_enter();
 	printk_trigger_flush();
+	nbcon_atomic_flush_unsafe(PR_FLUSH_REASON_RESTART);
 
 	machine_emergency_restart();
 }
-- 
2.47.3

