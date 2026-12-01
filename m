Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141948;
	b=wxS6S+xd3Ljo74ZWYBmxUX8mljIap1a1dHpXcmduZlNNzFA7hqQMFQsGnDt4kjXBU/0y
	 vtEGLCU0cPL/i7xEADjx7dqQv/4MJKqQEwmxA7zZgi4IV5xId6tfeiTG9F6g7I3vnlehK
	 czAhJxXJcl5FQNWaHfvaQZj6CnzSI/2apsLtm3pwYHblx5vXxVlUls/6jGiRTWfSFSQIt
	 jxEk3zi2CuN3Ezucgkr8ZMinMEqPW32kf0fOwB4XM+JZTNwBrcygnscyJbMnyA5O6nVkC
	 oaFcgCui65D+d6f+TiyeAMDs3UNqvy30pmv+87G9XIVBQmj0r+sN14sHKVInu1AHffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
	b=iDjzKU3cYtIJcvUeJz85iIdgs5kJLfJaroLwwPCxK4lknMihrDA1t0xqQKxMiHFHoSj0
	 r3rykkzLrgV09euWGVs0h4DbzClmqbKH5xeRbkOGXS3Px3aUYhKU95NEcDjo1wlpIdTcS
	 ksXh9NQciDRG0RuER0/haQ7yX3X94JdhJGCyGH/a5Hy4KWXXv1UlhS0uBHPng+Dks7vI3
	 0225iSB8cyRjZhxK36sG1xTej0E2SDGOPo/9rwPXMMOQpVoHXek6yJfNtYhmPRCczdsSs
	 GC0hGfHMyF7Hfast3nNyX47fgfSMicwVGH+Unq5oZbcen712CfUjtUc4QOPXgph1SgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ev5l/mk1";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A044E606A6AC
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A044E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ev5l/mk1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so16709121eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141947; x=1796746747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
        b=Ev5l/mk1BZYq/t/7et9JIdJqvhaIGSXTeVbqZkpP1f37KwBMVjbmgkEzjXIQFqyGti
         Cswu+88W9ms/9vlFQe9/BDkfooLj5XEXXK9MxYLXzdzkBeXFZirin0MdY5vD0QOKryZD
         /HE3YgC5tlafzVaUdDNNqLORTILLJlWg5El6J6jsEfKHlSnVcOCYaDcda/mhevrrZNrU
         9LD8ytkE3AazXYwZ3D+D1v0mjwzQe2PAH7jta4lnJAe//Gsm19IJpnlw3D/NGs8waLeg
         OvgBVAM0+VrlTuN2CkLuGVAnqmOSTg1LgGiQIxzCvzTvj8jXmQ7jHeAXaWI4ki7YWaP0
         bJEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141947; x=1796746747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
        b=musLG4gstmdBapJdvynZNTlfuZNE+cMUEiJB/osmPqZWDI8zwxZ6/1M9JmuClPSMze
         lO1yGMhIdCDrUZ6OEI5qwlreDu0g50zrAAamEREPgUIcKX2cINZ2nTZXKN4AKyS4wsVm
         8YNCRtQpJGBk9wN67A6sbzg3QtvbmlOUrtcRc34CIocSy6lIp7sffONWqkHLdXPH9MGJ
         FsMsA9757yGPZ7e/XyorlsbgNUcxOUR+ap9GIN+u1ml9nO1PxYbfaGS/01oE1YhX7qvU
         yb4L77YaNjkHoXCZxN83Dmm38gKAUPEgyq2yblON5mP+ZZVVw6ySQhylrinCE7KnHoLJ
         CXSQ==
X-Forwarded-Encrypted: i=1; AL+hErH4K+bIyy/PmEwiLxpYY+rgDKycXDTM6ovwItCh4cVwjIQEBfcTLbkb/QHErj/RmgGA+XXZk7KtgDashfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BfKRYA11IDP+yp6Hd0sjl2+5K/IV+Tnb2RmsdrC4vMtADhx6/
	Px8Q/6o65W5q6xzwjP8BYohPr4AAmFLF7qDMOhb76DN1cuOu2HpRmuDD
X-Gm-Gg: AZFdTZdFg6y4vuv71APKmH1wsRTkhVuhkeimsjpBgRcoJ3S2/QdNIiqSs2D20plBlhn
	Dtr193xGi88sIdCdgL4/Hu1oovnHyI6wMt00TLLA0H/bkDEVSKQteyCKqP4sFIBfQpjCg62femZ
	jiBKa4RXz3xZfFqC0LDCnuQ3bJjBOR5zZX4SD7rDC0lqLVaS/ivGC7YjRZcBKDBYZGxVJvgoKp/
	VVnOWyWWXwvfJX9VouBFS4OsLNoM/K3yk2DFITGK76tpWmjLA0nUEIBfBKBOpaxX0hvjuxRLMb3
	7R6Ygmb3iydubJovHS/Ep6bYgKeu4NgtLRfyHda49TpTmmFBjfm+gEOgeNQBt3j9o5YbtgANPZn
	Ry1IEup5d3nGadZvKfPsgbQEnFFtezWDC6z2uqaYghdpgeLjaktEP/G8jjktV8JjswCVnMKdMUo
	YYk9DX+2D9d67z3bPxgH82P3opCCRPBkasxAqrO0EsBKhQNQ2Q/XVGDZoOsDB808ImXDO/QaXwZ
	dXtw2qADo8PeyG1avcJ/Z18oHicjuECS5AjnFZaLLiJF/DtNi1b0szFWqa35+7rkMr8IWq+OjIq
	+n98OpK8wnZLuiUhvbwUm40LtuA8tUea8BF3v0QPIF3r7+scjsfPL930/p5oX8ap+mO8tzyXdkk
	vsjnpk2634htMb0TAYXqu+1amAmpp
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id 5a478bee46e88-3869a150409mr33962433eec.33.1796141946166;
        Tue, 01 Dec 2026 08:19:06 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:05 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Wed,  2 Dec 2026 00:18:02 +0800
Message-ID: <20261201161815.1637481-5-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

SMALL domains route callbacks through the boot CPU. Check only that
queue before attempting a caller-driven expedited GP.

In three earlier paired idle SMALL runs on 192-vCPU arm64 KVM, p50
fell from 15.25-15.26 to 14.26-14.30 us versus the all-CPU check.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index d7773825e814..1588973432cb 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1721,6 +1721,7 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
 	unsigned long cookie, flags;
 	int cpu;
 	int ss_state;
+	struct srcu_data *sdp;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
@@ -1728,9 +1729,18 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
 		return false;
 
 	/* Pending callbacks are a hint to use the worker. */
-	for_each_possible_cpu(cpu)
-		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+	if (READ_ONCE(sup->srcu_size_state) == SRCU_SIZE_SMALL) {
+		/* SMALL uses the boot CPU in srcu_gp_start_if_needed(). */
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
 			return false;
+	} else {
+		for_each_possible_cpu(cpu) {
+			sdp = per_cpu_ptr(ssp->sda, cpu);
+			if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
+				return false;
+		}
+	}
 
 	/* Reader hint. Ordered scans follow GP start. */
 	if (srcu_readers_active(ssp))
-- 
2.43.0

