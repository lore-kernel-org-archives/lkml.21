Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396131;
	b=NdRjJJpGT3y8dAyzm/DTcxlmWgJdrjv1c9iMScbHUrNktfOdhPzBL4Z3NsB0yW0i9IhL
	 JWYPTPXwF+QNLC91rbcIkg1GbomAtYIvlBrjLPzBIRtjrXpXFeGuVPb+JaFHZgTEMRZcE
	 W6mR37kmvSJVJXMCy1jiTJMQqG7sP2BUjU+jfe2MOThDl5gKY67X3HtU7nmIrrH4/2bDg
	 +BlaAgxuK1O2Mv2USZNqr91CiEGXahmwndUlUcUUT9wnRxSRHcTPexGredhBFHHn3sJra
	 2v+HDzGKTe38njn2+TbWbgXe6B+nbZuYM0uvzoxYVaElLuW6cade9WDMPcSZhulk+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396131;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=dFIaEQ1CHjU31ddWlh7gGda4WkrSnUe8iHFMmeVzWJM=;
	b=T7J4HIUMJuCVwMtJt7oz07A3d+xrk4K9p/k8BKFjd0f/Fa5187bozoLhgCV4BrZviHkN
	 KDyxhH0vqEtIAVqV5md5YjJYHIU6R9UEwl10dPrw/mUqNsg4y7mIGlwMfpWiAsQJWmg7K
	 0SJ2rv00uMWeHEH5QwcCCTgRycuJhWQ+semI9mgrBvzOjpKf/agDA8ixyNYHGdi8VJa5W
	 +cmPGyUyuY9Qpxm8nGP4M3dW5qH32QdeK8MGbXrg0aTJtIJcjU/nYeLcIdB8MrowKS6bt
	 Eg7Pg+vShEoIHWmba0quz5WvQzpYhEwAF6DmYwVI66mXIiQ+vkKOGilybRnh4HOH5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=m6tsonIa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QgIHVCVz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D34606A32C;
	Fri,  4 Dec 2026 14:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=m6tsonIa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QgIHVCVz
Date: Fri, 04 Dec 2026 14:55:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796396128;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dFIaEQ1CHjU31ddWlh7gGda4WkrSnUe8iHFMmeVzWJM=;
	b=m6tsonIaeww056X+5ZJE/5qc/7uoiAX0GWBPWlvLngTmnKD4Ty7ZQT3cvxagfJ/itffpig
	HLpuhwHs6so+7SfcoGFLUd+SVdulKp7sIWdGJusZwC1wFs0CFPxH6Z/IHrbpsDnd74DWcL
	/AXcFJSCpBuVCa5W3PvGXc78qmB2/MlXoA0oUYigs/pv4Wd6RX/vE0t10Zap4AkJ5F7TEy
	gJHsIwqAVG2MAdkTXVXU9UCYldPb2fq7Q8ExGcwEpaiko/VwAIVQFM9Y05oJ7lEw4nYvhB
	JVTJUSWnDZGnZNE8IPFDOwEqLuVq0lQc6HOit6SCXfod+eLadPKC3zvcpOE81g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796396128;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dFIaEQ1CHjU31ddWlh7gGda4WkrSnUe8iHFMmeVzWJM=;
	b=QgIHVCVzNlc7gAhR1bLOuZVOgIS3TFBOtkFU5mHn92cAz1Ghfo+9L17jps9UmIY7j0O0oz
	BDtchF+AkugEbTAw==
From: "tip-bot2 for Sasha Levin" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/futex] selftests/rseq: Mark variables only some builds
 read as unused
Cc: Sasha Levin <sashal@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201180855.740952-5-sashal@kernel.org>
References: <20261201180855.740952-5-sashal@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179639612681.2082270.1915668586148236949.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/futex branch of tip:

Commit-ID:     67aa84810c861eb94b8997386e723fa02330038b
Gitweb:        https://git.kernel.org/tip/67aa84810c861eb94b8997386e723fa0233=
0038b
Author:        Sasha Levin <sashal@kernel.org>
AuthorDate:    Tue, 01 Dec 2026 13:08:53 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 15:52:38 +01:00

selftests/rseq: Mark variables only some builds read as unused

loop_cnt_1 to loop_cnt_6 are only read by the x86 delay injection
assembly, and verbose, opt_signal and signals_delivered only when
BENCHMARK is not defined. clang 23 warns about them in the other builds:

  param_test.c:29:12: warning: variable 'loop_cnt_1' set but not used [-Wunus=
ed-but-set-global]
  param_test.c:36:24: warning: variable 'verbose' set but not used [-Wunused-=
but-set-global]

It warns about loop_cnt_1 to loop_cnt_6 on x86 too, as it does not see
the assembly reading them.

Mark them unused, like yield_mod_cnt and nr_abort.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261201180855.740952-5-sashal@kernel.org
---
 tools/testing/selftests/rseq/param_test.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/rseq/param_test.c b/tools/testing/selfte=
sts/rseq/param_test.c
index e1e98db..d40f60f 100644
--- a/tools/testing/selftests/rseq/param_test.c
+++ b/tools/testing/selftests/rseq/param_test.c
@@ -26,22 +26,22 @@ static inline pid_t rseq_gettid(void)
 #define NR_INJECT	9
 static int loop_cnt[NR_INJECT + 1];
=20
-static int loop_cnt_1 asm("asm_loop_cnt_1") __attribute__((used));
-static int loop_cnt_2 asm("asm_loop_cnt_2") __attribute__((used));
-static int loop_cnt_3 asm("asm_loop_cnt_3") __attribute__((used));
-static int loop_cnt_4 asm("asm_loop_cnt_4") __attribute__((used));
-static int loop_cnt_5 asm("asm_loop_cnt_5") __attribute__((used));
-static int loop_cnt_6 asm("asm_loop_cnt_6") __attribute__((used));
+static int loop_cnt_1 asm("asm_loop_cnt_1") __attribute__((used, unused));
+static int loop_cnt_2 asm("asm_loop_cnt_2") __attribute__((used, unused));
+static int loop_cnt_3 asm("asm_loop_cnt_3") __attribute__((used, unused));
+static int loop_cnt_4 asm("asm_loop_cnt_4") __attribute__((used, unused));
+static int loop_cnt_5 asm("asm_loop_cnt_5") __attribute__((used, unused));
+static int loop_cnt_6 asm("asm_loop_cnt_6") __attribute__((used, unused));
=20
-static int opt_modulo, verbose;
+static int opt_modulo, verbose __attribute__((unused));
=20
-static int opt_yield, opt_signal, opt_sleep,
+static int opt_yield, opt_signal __attribute__((unused)), opt_sleep,
 		opt_disable_rseq, opt_threads =3D 200,
 		opt_disable_mod =3D 0, opt_test =3D 's';
 static bool opt_rseq_legacy;
 static long long opt_reps =3D 5000;
=20
-static __thread __attribute__((tls_model("initial-exec")))
+static __thread __attribute__((tls_model("initial-exec"), unused))
 unsigned int signals_delivered;
=20
 #ifndef BENCHMARK
