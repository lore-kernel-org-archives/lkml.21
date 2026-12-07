Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625240;
	b=dpK4d1Q3H9EF7kIBH4xy8vtuyPdKbAzuCFTZWShTyRPzdOpcyBboIxjdtYXEp4qtaPOi
	 WC9dceX6+NDE6o6r63a3VfMaKLecjmRkrvxrSqWRyfQo4D4+4v32vi8fkyshLgAjlZ3u2
	 EB8TABjurYKelCLRE0/1cs9Feoa7OwwJ4Ke1owwcVfq1+JM+xk54DR+5kLRwLHE/zvyzT
	 tJgobJomMBkvns3kbQpNn4ADeRRMxk34VJ9MwRJXmCcW/P/4G6Bk3TdqwTUfKv9Ji9KYU
	 XJ4ZMSz//iGBzrwY+CMNgmK+PXmCbFBN3vwk5J5AgcJjWLPktDAPmY25/pJLWEbBKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625240;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xmmqsdcRiBzHgt9LTa4of1L+xfpgf32IwAFwwjYVphg=;
	b=Jws1TDhrMkB7/or43CzZCK0XS5dVLqTHqXMRS4WizcHiksR2pN6+p38Q0AYC6tzCOvCx
	 EhX/bkD4S7rZtV8bhsiZ8qLSI5twvpjF7NQ5B3XCeNAV/juhCDYLFbIADGEU6pOQWf/AT
	 4+G10f3Mhn+Ku1mmfCwS9DJrXYQTKefJ7ichuawWf6g5oiud0lgJwItLobDHxPgCI9Bde
	 DrLWe4v/M6OarCkOuFbsGSuHbqQ3PA6k4Q9ZayC+WG1PneI+DRgCOXkMopgDkBAeasuyl
	 fecZsmrZ16RT0knHy9tRa6/QtTR+uU/ytSNJyoXGiMyEKTudKLN3okRmz+xTuq2XrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DHq9jcbA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oiPwJbbT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D77606A31D;
	Mon,  7 Dec 2026 06:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=DHq9jcbA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oiPwJbbT
Date: Mon, 07 Dec 2026 06:33:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796625238;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xmmqsdcRiBzHgt9LTa4of1L+xfpgf32IwAFwwjYVphg=;
	b=DHq9jcbAcy3REWqgchzlU4g103dbJvX2DJ/kIyzBL1BivORe6KRnkSmAwZl23dIqTvktHT
	AQiEvb/HO0/rW5lnPe5TbwVEARVSthwHzMW/To8s5qQ01Crk7vLoScUb/1kac/foS1A8b/
	tYh46DA7Wy6YuEhlLCNS2Y7Ajz5immfJAuxN4UTQMYpua9grKj5T6ocp3z2ixjHRU50cqb
	4qdUQur1+SPS/+nYiOGYUT1wLkTjgK7EqXM47OgC05QGzuI3JGmNmTW6WRC1MlRk8oZqWi
	46/d8hR5T1HOkz5YjzP8l9f0niTcEUIVCKFaxql22a4UsVIwiTVMwP89ALVfvQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796625238;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xmmqsdcRiBzHgt9LTa4of1L+xfpgf32IwAFwwjYVphg=;
	b=oiPwJbbTkoXxR8SLc9IDX1FYt0ybGPK+qwPiYsjvCTFkDUWKWbQZj8ccfd26N7n1cxAr1b
	q4xpYIGJUFHVfkAA==
From: "tip-bot2 for Borislav Petkov (AMD)" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/bugs] x86/cpu: Mark CPUs with BTB context tagging as not
 affected by VMSCAPE
Cc: "Borislav Petkov (AMD)" <bp@alien8.de>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203172111.737288-1-bp@kernel.org>
References: <20261203172111.737288-1-bp@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179662523627.2286038.16402402655356395788.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/bugs branch of tip:

Commit-ID:     e4e26d3aaf03b361447cefa1cf4ef0bb08fffdf8
Gitweb:        https://git.kernel.org/tip/e4e26d3aaf03b361447cefa1cf4ef0bb08f=
ffdf8
Author:        Borislav Petkov (AMD) <bp@alien8.de>
AuthorDate:    Thu, 03 Dec 2026 09:21:11 -08:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Sun, 06 Dec 2026 22:16:28 -08:00

x86/cpu: Mark CPUs with BTB context tagging as not affected by VMSCAPE

CPUs like Zen6 which tag guest/host BTB contexts are not affected by
VMSCAPE - guest BTB entries are never used by host code (including
host user-space VMMs).

Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://patch.msgid.link/20261203172111.737288-1-bp@kernel.org
---
 arch/x86/kernel/cpu/common.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index 7e4eb70..7d05686 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -1617,9 +1617,12 @@ static void __init cpu_set_bug_bits(struct cpuinfo_x86=
 *c)
 	/*
 	 * Set the bug only on bare-metal. A nested hypervisor should already be
 	 * deploying IBPB to isolate itself from nested guests.
+	 *
+	 * A CPU with BTB context tagging is not affected either.
 	 */
 	if (cpu_matches(cpu_vuln_blacklist, VMSCAPE) &&
-	    !boot_cpu_has(X86_FEATURE_HYPERVISOR))
+	    !boot_cpu_has(X86_FEATURE_HYPERVISOR) &&
+	    !boot_cpu_has(X86_FEATURE_BTB_CTX_ISOLATION))
 		setup_force_cpu_bug(X86_BUG_VMSCAPE);
=20
 	if (cpu_matches(cpu_vuln_whitelist, NO_MELTDOWN))
