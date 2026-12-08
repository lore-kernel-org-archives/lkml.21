Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696090;
	b=QLg5mHC0t4EMajNZoJrVQ5FWxkDNB1zjCoJM0MhWKpBJz/dmsMI8chTXZYkA0BVlGjiM
	 u9L6emR94XdUpFMHNGWm/MEsOOiKxmvt+BrgPvFlDmknqFX25XokelTGSvUi9Q5t9Qa5h
	 TrvCN8nZlzvXBp2yKvh5q4HNtddkZ8AfGyvnymWmKOyIZ14xyA1zt3KpxNSiDBYqiwjir
	 83xWXQ66DEaW6ms9z5nzE2482P8wDz3/yu5jTgSsSCaPSTKA3R5l9cLWsTiz+1C4a7Osb
	 SsmugyfpLBHbHPZnZdVhAPdkIQSrgyjLcs4xvKD/A3DEt686tVybqo0o3PByzb+ajIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bkgEt+9fyflawAJhyHamqFiXVJF8adzTWtseB1IvFks=;
	b=wIWWKLZU1S+5wz8nc55FYuZ6hUrY/eGzYPlViRSArxX3SV2e6Z8UYhbdns94YSAB6oyy
	 7bXkbnaGfQUHY3ORK2TsTPoLTBRmXZAvyE7lxkzDspqgU5i0cytZns8G5t2e49YcBFEj+
	 6yvHVIwR7f1hL8soYt4duOOqPwOfRD23IP7mcQ+EvrGvs5jvzstpetvUkyXMcqq1UYLcN
	 SqEyj/DqKmqJqShDaz8eYuDwtDr9E/p5FWfCKpzCMRx1PIZwOZxp0UYL9oAmBjfquOq7u
	 SqWI+84DzeuJpk47aMNft6i/FPTl4kjSHI3ob1QoHoblD3Sgzw6EBVoFP6tWy1Fysew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOiNYR5Z;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312C6606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 312C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOiNYR5Z
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d6981c67so2174747b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696089; x=1797300889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkgEt+9fyflawAJhyHamqFiXVJF8adzTWtseB1IvFks=;
        b=YOiNYR5ZcJMFQ/Z/FHGfQm2DHecdao1cqyc/ZtrvFgzItlGeJOIqXOWuotq+6bIn1i
         Kt6rpWSs/aH6AB6x9P0kGTHzt6G1aHy+rkuzLYyXH+rBSujcHaJnjAESF8motHpfL0HU
         V4aMZ86nQe3nap8gtIzUkOrsD/odLJv17oEvVgh9n+JqQtH/IMF3C1vonVX2SsCmAFev
         apwnm74f2rfiuvG/eHwexxUUf7TaKuOTyDnDJKISglB1agUG4SoJkQW/5OZHi/2t4JMO
         4SoorNcEeZBAZxwnvZ+rZ7OUUI8/rnkfAKAQXOAbtwmcgt6qqo3Z7rpyihRr5amIDgP7
         GIMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696089; x=1797300889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkgEt+9fyflawAJhyHamqFiXVJF8adzTWtseB1IvFks=;
        b=B1Tu6Wufjvq0tqbeZNzLExDH268rNkXRguuAdvDxvwtWfl2pm26W3XcPaza32uMCjB
         WThUjM3kT84x4nuSlL8jiHRkB1nLzg/D+Rt+lvffU/On4BnGLPivcpjhakSZ04P9uzhf
         +NosFUMcofpxnLZ/3n9c7tawWz8VDlbaNugLBTW78Kv8WneHKrRh1IaBj7fCGmJP73l+
         xCB29edDp/PMSy7Lh566t/0uWLM5tTGvtZaAVFd1p+Z3LqESueppgt5VJjclvWzRTC/b
         eo2FU/k2dI/C79hh3RxXiGPHU0jYLC9Vv4YPwFND86EWfCTn4ji6uUjGRdw3eC81Ihbi
         Wh4w==
X-Forwarded-Encrypted: i=1; AL+hErHiHGEgXwI5kkrrb2GnLSwEMkjmqDaMKShCcaAKStMscE5sTKn29CIXgGCk5tJdykTKPSIBqjVBECX5rJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfCrKpl20sSCK0U8m3e83eBYcWdM7Z1wd3SkRDh8z8hLTAZRyX
	uLkqcndP5+mDAC2iajctFlHU6xd44lL5w5yUTJHKgCP4nDe9sggWr8ez
X-Gm-Gg: AZFdTZdXDEIagm7N3ITfS43G4dlOeFALjDEkdQ1n0MpXcc1V6p5vKEC7y1WPE3dPhEM
	uN9qZINQhfeJ9xPJD4G3cF48d1oh084OdXtgqkxYYnUQ7mHjuTLFXwpcFrbazcJAmuqqYlwsXj1
	lwQhd49ev9i6E55b+D8ZnEOOyYmjJgQ9E3tg+SG/F00uY4Afj4tnG5MYP0evq9mQr3Z/j5pGImp
	QAXOYskEzdWej6QBaZQLhJCbe74WcnfMyhCSWCoqc0jc1WJR63Qwb6SILoYnlbWP4pgGEPlkCNZ
	mmYyS7waGbSGksWbRCAd58h34TdqR5Awrhgo9SXxkcW4SGa7Bb4P0Z9pwCX/Ldy4/71b4Meg6Xq
	IHrFsnMDUgBI1wUfNIV+sMaJeB3RVxeDKvzMctvOyjJbmtGwGNgSCliczHGm3ucDNs6UQmtjAmC
	Bh6slfPglUPgAZPiacVVi8Kmq1mVp+tG65AjZMFnI1xzr4soSgyPSGIVhya0+RXF7UP0W7vbt8J
	R5fBCmGX23DEeixWrqg0IcI7gndreS4SenFFO9GCIJ1GDCZh6lOuRw6PcvYKy7Wl5+V//ChNW1B
	DJTNkr+8/w1o/l7+sQQ/nl11I7pbjRm9RAJbplJhmK4RudEvzBbuH9mPv7CLsd0kJqyD7rxd+K+
	CcOpee2OCPh+GzT5XZ0KoBhYVqsjDW6UHTQxc6fi8Wg==
X-Received: by 2002:a05:690c:740a:b0:8b0:acc6:8e5c with SMTP id 00721157ae682-8b659dcd00dmr62212707b3.9.1796696089109;
        Mon, 07 Dec 2026 18:14:49 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660db504esm55161847b3.30.2026.12.07.18.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:47 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 07 Dec 2026 21:14:43 -0500
Subject: [PATCH v2 1/3] alpha: Do not oops on WTINT that another CPU has
 emulated
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-alpha-rpcc-smp-v2-1-12c3c524cf34@gmail.com>
References: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
In-Reply-To: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1943; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0KnsMtv3IOpFTxUGjOmxJ2R79wbKoZbjVV2y1O+F4M0=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4QDudVavwZe52L8MOHSgvdf7wg4qguVzi806ooT/
 hl0VOJDx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzjEcvIsG3L9ITpb4
 v43l1qMjr+UmjnvZsWNY9zKlT+7Hl3v22BxDRGhkX7Q8qnLbxVLhR26nNJrOYlxpu8jiuvPF671
 ITbw4RxHjcA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Where the PALcode does not implement CALL_PAL WTINT, the instruction
fault handler overwrites the call with a no-op and executes an IMB. IMB
flushes only the local CPU's instruction cache. Another CPU that already
holds the old instruction in its Icache, or that faults on it at the
same time, still executes the CALL_PAL and takes the fault. The handler
then finds the no-op where it expects the CALL_PAL and calls
die_if_kernel().

Accept the no-op as well: the call has been emulated already, so return
as for the first fault, and IMB to drop this CPU's stale copy.

Fixes: 7f3bbb82e0c3 ("alpha: Primitive support for CPU power down.")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/alpha/kernel/traps.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/arch/alpha/kernel/traps.c b/arch/alpha/kernel/traps.c
index a4209bca3806..e2d37585cf1d 100644
--- a/arch/alpha/kernel/traps.c
+++ b/arch/alpha/kernel/traps.c
@@ -215,6 +215,9 @@ do_entArith(unsigned long summary, unsigned long write_mask,
 	irqentry_exit(regs, state);
 }
 
+/* What handle_entIF() overwrites an unimplemented CALL_PAL WTINT with. */
+#define WTINT_EMULATED	0x47e01400	/* mov 0,$0 */
+
 static void
 handle_entIF(unsigned long type, struct pt_regs *regs)
 {
@@ -235,8 +238,16 @@ handle_entIF(unsigned long type, struct pt_regs *regs)
 			   the insn.  */
 			unsigned int *pinsn
 			  = (unsigned int *) regs->pc - 1;
-			if (*pinsn == PAL_wtint) {
-				*pinsn = 0x47e01400; /* mov 0,$0 */
+			unsigned int insn = READ_ONCE(*pinsn);
+
+			/*
+			 * Another CPU may have overwritten it already, after
+			 * this one fetched the CALL_PAL: its IMB flushed only
+			 * its own Icache.
+			 */
+			if (insn == PAL_wtint || insn == WTINT_EMULATED) {
+				if (insn == PAL_wtint)
+					WRITE_ONCE(*pinsn, WTINT_EMULATED);
 				imb();
 				regs->r0 = 0;
 				return;

-- 
2.56.1

