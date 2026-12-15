Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326015;
	b=APvlz4lkpnjULr17h4D3Ky0ucTYrf3E0iBk4S3DMfrjIooXX4yKYXqdkxD0HVbB5Yphu
	 Q1qpYSV2ZBM4ySussbKGzOXCNxGMwc+TkSQga0QhPXjwK02Df6c4svA7oyDJdFcsBiYtM
	 p3616sa1yb6WZGS3EvBmILkWQpqMwl91Ao5qA4uPb/6YRcGvrBknUDNzqk1nC0DfwCjsF
	 EpxdixAvLW6fX5mWbQSi7JbJOb5EqhWFmSRefry+08Cc0843Kw0TUmjQFoPJFbyxGex+G
	 bbUIf6M1QkFiPqBt+BRPslCvztRecQYlnFGtLgWvqtteiTDYcF5exQQMtio0reXCF6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326015;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=k/sp5826gvfWrs7qrE2kH5GS43Fl9lwMXCNCpbzB99c=;
	b=bv2h73Dshay3P6TFCPPJNQP9GxBQD2xUbMurnpoyCkz5WFN/KJ1WNTWx7WBdYOw1PJUr
	 SseugeL/WAIE0z3hRtpjgKnqi+SBHIilYWeq3x9piJjXagSdSfgIwf3u0mJWU7dDp8Lne
	 RtiwW89IgEff0CSZ7LPpxkx+deRp9QfvmcgFwrl3PXLLxPaGCZFYVL5Z6HuAO93/R8bLx
	 1j4JOpuaee4oP/ydRZRSHUVHhbPi/C5TZYlj7p+XrwvkTmMQ6PPALqWbJdmmvt2RAs2wz
	 Z+OOvQCRMJHnqdQPvzqCvxQ6yZzEzk2Fc401JUlxH+0dVTpChHJv8CSGXRBTN648M5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JXNJeTjP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mTKTHO2h;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5813606A699;
	Tue, 15 Dec 2026 09:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5813606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JXNJeTjP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mTKTHO2h
Date: Tue, 15 Dec 2026 09:13:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k/sp5826gvfWrs7qrE2kH5GS43Fl9lwMXCNCpbzB99c=;
	b=JXNJeTjPBg9YBzcFKjphGtvew52/ooWZdOnSj23WI91vVSAnI9MiBY52BevAQ4kfTYPP3f
	VqkIshPkWUI4sjTGlphIZpZHpAlqDVCFKkGvNn7NfoWFtF891c6IS7uEvF00EqWoaQC5Ge
	ttaeAyQ4KRaf6FWLFgU1SIQS6r5/zJEO6MeQRqW31besIyrvR/jSaRW96qf8AUNaqWePac
	//oeefeiWdClrDC06sfRsoWcjne4QgtdfMZZgVyL8oO7MLruVEqYjUtbG4zksT1e/yKRuP
	9noa0+8Cl78ATn+NGC1XT51mBx7vmqWLt7jW0XZNZSGNk/6vem74VGEAyvAClA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k/sp5826gvfWrs7qrE2kH5GS43Fl9lwMXCNCpbzB99c=;
	b=mTKTHO2h+GbzttCyQDNX3YSjkVAN1Z+yJSma33U96tT2PLN16wyGOtPlCnksMVRBcaPSVP
	42iG+M9RTPHpezDw==
From: "tip-bot2 for Guanxin Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf/x86/intel/uncore: Fix use-after-free in
 uncore_type_exit()
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213120826.2466008-1-202635561@mail.sdu.edu.cn>
References: <20261213120826.2466008-1-202635561@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600763.3375513.15897087499840156985.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     5be101d64ca8a26a1f513e2f449a9c9fdcfa6750
Gitweb:        https://git.kernel.org/tip/5be101d64ca8a26a1f513e2f449a9c9fdcf=
a6750
Author:        Guanxin Li <202635561@mail.sdu.edu.cn>
AuthorDate:    Sun, 13 Dec 2026 20:08:26 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:03 +01:00

perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

uncore_type_init() stores the PMU array in type->pmus before allocating
the events attribute group. If that allocation fails, the error path
frees the array and its boxes. The caller then runs uncore_types_exit()
on the whole list, so uncore_type_exit() accesses the freed array through
type->pmus.

Assign type->pmus after the last allocation succeeds. This leaves the
pointer NULL on failure and makes the array available to set_mapping()
on success.

Fixes: 629eb703d3e4 ("perf/x86/intel/uncore: Fix memory leaks on allocation f=
ailures")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261213120826.2466008-1-202635561@mail.sdu.ed=
u.cn
---
 arch/x86/events/intel/uncore.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index b2109b3..79299cb 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -1026,7 +1026,6 @@ static int __init uncore_type_init(struct intel_uncore_=
type *type)
 			goto err;
 	}
=20
-	type->pmus =3D pmus;
 	type->unconstrainted =3D (struct event_constraint)
 		__EVENT_CONSTRAINT(0, (1ULL << type->num_counters) - 1,
 				0, type->num_counters, 0, 0);
@@ -1051,6 +1050,7 @@ static int __init uncore_type_init(struct intel_uncore_=
type *type)
 		type->events_group =3D &attr_group->group;
 	}
=20
+	type->pmus =3D pmus;
 	type->pmu_group =3D &uncore_pmu_attr_group;
=20
 	if (type->set_mapping)
