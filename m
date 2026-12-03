Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318320;
	b=ZEvrN6YM+vh1eVdBVGOax6Oa2aMnhxK1RXXww1i/GiOTEs0kko4+CXScLRi6/egOodm/
	 2woNscH5Rv8TNVun+MiAJpaz5VvmCL9EKSSYOiIeJ1jdCMlGHr32dWNC0B9Ma59NG1+mR
	 vlqA62mFtgLcwRWH3PDcxxNVLwFpr1KhwCKuG4kuVI4kL5w3wBw5i1Nzy19qkOhvEfDVO
	 Hhqp02yLvkiEX+jEiL/Hwe7uDJg8pUkrr54UEf0IurGjmeFlgYZeRsqTACBcQs8kqKu4g
	 osITYJGFD9BWd0yha66Ho3xHKclCP7TV2d9Zh87uJaVaJjBuLs1HSEEw7NUR5EML1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
	b=qiBqLiF4R54sd3xyhB0t/UPAbxv2h5Ap+00W+bogUZmIzNMs5+TqKa8hEsT/tZ89lhoQ
	 31EWt17SzP1gw822rGbkJCL3U/ERO8284ornhat2L+Q7onnUsWwCj+Ep70eooKtxyMAGU
	 4bznkrE2nLlOFMJSDBLx0M6J6xa4SIylsdTRqHErXMLRN22FWRzYkmQZtb+FIcHo3u3fE
	 zW+djnhZ3LbXvAytMz6Gra1beFIHU/sI6i6K2JWin5n0IQIlRlj7lHE4SZbpT3jIwSGdH
	 7umlbE3fWFn8SGDOifjZfBylUj01zDvOXbA+eVj9375knAlsRzmQnrf9Jf8uYk7EFmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BlC5ZfiH;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB28606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB28606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BlC5ZfiH
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso21374403eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318319; x=1796923119; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
        b=BlC5ZfiHv7vMV45Cd/liGBC8NfvvSZGf1lrFsevyAmxamUkOgXozQlx7VQvI5bSsld
         tiLuDadzFnQIqxlxddaUqgf3wEhNw9va7rzQARdqUwefykPobNqPmBIWTMCTXG8D+8r0
         PD10Vlylzpcvf7/BRS0DWngP8FGWacD3u+Gs3dYdQenQPmg7tqZSRoNgeClj6SEDoBgN
         eIQ3qxdOAGAcWwc/SuoGY/sUG3PphlTxJHoDCQtTpMxL99xn1KUhMsjZBtEpUbffzspl
         gnhSQ17zeXlsGsEytId02WbpL1/ITbpEb9w5qnEJqAswzaoJBm7QQyplr9igldV8BIuo
         BWvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318319; x=1796923119;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2B0jeMQQhY7+8kS/2gqNw+Q5I5Qk6FWCdwH33a4VuI=;
        b=IH0W6qLHg/yevn6fBzFNZBglnrio792IQI9rbUoKzpTHn6pX77Rlb4JWHeEenfBqL6
         WSi4vmxZqBofXUMRwK5ZOHPLIezdpXc5c9/uK1Yw9S+TwOnUSdJPt/XCWK2m3DPFo01C
         5pRvkxrqJ8dlmthQmp5QklVdMpy/TJmOiBXHQQBZHOwNYdMFA2vEVPGuPGdPl5I6WtAQ
         MpOgpjK1EzS+XEaTlZP/Psv5ZHF/my+t9idzUgTJQU2wzU1eXoMpv61jsS/BnfzzEx9F
         3w36qZPcldd21b5cn8fgdofiUBnDsc8m8J88hC0AbtCXD2rF6RyIfo0pQLQEfgMlBaNa
         3dYQ==
X-Forwarded-Encrypted: i=1; AL+hErE3hyqaA8r05QaumuPKzEw5vog61hI5yK/HsjYrKH6QcIM0cCn3YlfhFTCzEnR1CVzPI+4SkgWCRJ1oWWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Vu59uJ2OppdkmnYyOaPVvz311/XPmU7Np2Y3V5fVhIGvNiGB
	v2r3tHFRGvCSJO9wwJyUAYtOtabLevyffqczNityy5oWauxeUtlIUh/5y3L5kMeu7BbaeVg8/Nc
	RJt63WWk9bQ==
X-Received: from dlar8.prod.google.com ([2002:a05:701b:21c8:b0:1b5:345d:ed30])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:ed0b:b0:1ab:faad:cba
 with SMTP id a92af1059eb24-1b5568d53ebmr35067020c88.34.1796318318559; Thu, 03
 Dec 2026 09:18:38 -0800 (PST)
Date: Thu,  3 Dec 2026 09:18:16 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171816.444053-1-irogers@google.com>
Subject: [PATCH] sparc64: Fix missing SYSRQ_ENABLE_DUMP mask on 'y' and 'x'
 sysrq keys
From: Ian Rogers <irogers@google.com>
To: "David S . Miller" <davem@davemloft.net>, Andreas Larsson <andreas@gaisler.com>
Cc: Nathan Chancellor <nathan@kernel.org>, sparclinux@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Both sparc_globalreg_op ('y', global-regs) and sparc_globalpmu_op ('x',
global-pmu) dump diagnostic CPU/PMU register state, similar to MIPS and
LoongArch sysrq_tlbdump_op ('x', SYSRQ_ENABLE_DUMP).

Because .enable_mask was omitted in both struct sysrq_key_op
definitions, it defaulted to 0, preventing 'y' and 'x' from being
enabled via the SYSRQ_ENABLE_DUMP (0x8) bitmask in
/proc/sys/kernel/sysrq.

Found with Clang's require_explicit_initialization attribute on
struct sysrq_key_op.

Fixes: 93dae5b70e7c ("sparc64: Add global register dumping facility.")
Fixes: 916ca14aaf12 ("sparc64: Add global PMU register dumping via sysrq.")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 arch/sparc/kernel/process_64.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/sparc/kernel/process_64.c b/arch/sparc/kernel/process_64.c
index e889da8e4835..295f3d067b94 100644
--- a/arch/sparc/kernel/process_64.c
+++ b/arch/sparc/kernel/process_64.c
@@ -304,6 +304,7 @@ static const struct sysrq_key_op sparc_globalreg_op = {
 	.handler	= sysrq_handle_globreg,
 	.help_msg	= "global-regs(y)",
 	.action_msg	= "Show Global CPU Regs",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static void __global_pmu_self(int this_cpu)
@@ -379,6 +380,7 @@ static const struct sysrq_key_op sparc_globalpmu_op = {
 	.handler	= sysrq_handle_globpmu,
 	.help_msg	= "global-pmu(x)",
 	.action_msg	= "Show Global PMU Regs",
+	.enable_mask	= SYSRQ_ENABLE_DUMP,
 };
 
 static int __init sparc_sysrq_init(void)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

