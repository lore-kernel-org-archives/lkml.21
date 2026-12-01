Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141989;
	b=yEw4WFuDDyZynRQ9LBwn+mwYC/3v4HTGipu58S0ndN5ylEqeBqb0exGf5L/pD++QFGz1
	 rizxikkRmyOnmURK4UzNfYaJ1JSkBkSStWpkD9O0t27wxbmCFGi2IY/UPLeaaVTtd7bJu
	 cicGh/zFhY8vUzJHxepOzQnQRKNT6Qh9z++BW5ju1zeAXc7mcBb6/27yyekhlvlVwKQmw
	 fPirEOGp27VzMMJskLiHvtK1kNPTZfvPRivgKdcujnFP8oI7iRIAxuL16wxDwh8icIJms
	 +WZi6gA4y73LHX5wosArcWkckk5fdv5aaA+lh7eQLmbSfjvbZ2XVcy+GlROT4rmaKjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
	b=QK1ymd7Lq5Elos/zHSxSDgrg539U7cPwW/I0d4y0/J0CsmPfuW8XDPSMQy0LP7FyuoRL
	 wRezrqDYNoCNcjpXPyYxFf4hOPrHl/AzuLgFQPP7PJBJL50v/FrBnZf8HmPEiTUJKKJ6u
	 5v/Zdg6FAZ5hrnrwXhFDCbi/XOe9Tc1PSqMosaCWn/S9KMnyj2+aVwUnewMAE3EmigsDi
	 w81pXjF5NcSOVhN1Eb/iHzBT/Bl57xoHe6cbpC9+IQfIkPQ5Y83rr7GU18/jGnSp30oxp
	 euB9MtB1yy1w+tFzLI7GvwFg7Nl+xFyTMhXebdQXDKyI7T3lDdj9qB40EsTXOUlerHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ3kpOHx;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C7760A3829
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C7760A3829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ3kpOHx
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so22416445eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141988; x=1796746788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
        b=dJ3kpOHxDcmZPXJVBwsG/MKS79Q639uW2Ky3poadxP/p1iVfJJpnBpYYah26mkdSBl
         mCS3A+5aA9svO0Y2mbWl2DdgPFHRChBhWhIotSUdXceyREPEk3HjVMtn/USlPTeRJ/5q
         4VyQTOrBL2lRdOkKOjXorpkrU6LkUw//UhCprUXvOw8WOQC+mLT+qTwWHNCk0I7CXDzq
         E1ODosfncqGspSN60AF7ig1b2+OArw2xrP2KkM2+j3EBK9EZHoDMYRoLU236+4Xtrx50
         B/lekoqqq37QzgWgVKJk/9w8Im6aZHzGoWK5YZfxn5U99HbDilQWVNY/fRGbQ0JTQhOt
         2kNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141988; x=1796746788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
        b=2i5U6Msz5GI5eflQcy2aFKK3NYhIMtCDkw9oH/7jUQpBtoZ7rmS5suaIlDZ6NY0Zb3
         Ojzdf0OJHMUfKfdxHqlMmC96xsTHb+lPk4IRuI+dHgJPpEx2g6QlQKWftXk2FXI2W3zN
         7MMTMPXYsOzshlAL9CsYOsrHKYLWGaYCljUbmopBEHDxnFz5HucLlc/mKrYgNp2SDDyR
         j+pJhMPJuQvgSC9ALXlAaCI6eYZ2o3TIhex2JJM8mGBV3AePs/ngiGLS+U3FfXMo6q3x
         jXoJnMxWTvP/PsLRpl98moRE4bzrTrssi2SWotQ04DAMCeQaskIBeEPL5/cVK575X2Ks
         No5w==
X-Forwarded-Encrypted: i=1; AL+hErFnnhan4olz/6IVfCWwbkw5iC02Y7hcchcX14TLeeHf9sAcUmhrYDwiatCEIGin9thi2D/VK2UbQEjFrSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rtNKP9fmSHoGV7VEhtdoLMQeapW0FR9odlWLCLarRHjzAgjkb
	G6t3LTHelxeN2ObqUC2AqJhp+mb42FYUHYLxqQeMO5tvZDEP655QIEnL
X-Gm-Gg: AZFdTZdZMn9Q/KtM5Qsw04UjKVjAONcxWDU+RqjORZtnHqzgC/d/ZewwJt0zxJBqoqz
	ESNGIa7F7YiLZt8mQSZBCoGI0qDat0jx7gPmJ/Wv/moRowrSNdjDM566zzdqFYZQvm4S7/KLO5e
	oIUE9uMSHNsrid+6anPWZH/Q1g5Q1DBSB/OK1EdcVmAqkCEOerIgI5azIIYdCkJfa3URVKL1fmS
	UIjmNPfbi0aESn7Z0gc+qHuZGErVtS2Mls2Szd7b7rG87QJdPTnTDTKigSFYu48aoLHo2ebZCxW
	LvIzreePEg51SHiS0LqgtxcpZao7G7KmI8mhedR6ntbtBft22s4Hnt0BZad1EFm5MxktJmjSG1p
	drg2mtC5GLkEocIvtkcziJzTYfBN6FQ0Diyoy2vnjmmw6nVpmqbWTnTYvX/iApzsDSRikODDkaY
	UfYUC1XKRFYCsV0pMuE83Y0UPAqA4VMjAmwmF33EXkpN5kdGKUGfDQ/KtzZp7q/IzMkgJs7x/ta
	BBXFSdIgqypj0xRWeFiTJzhSzpTYAWlTXvoijOFa/MxElp3qXOK8/WMNPfXj0u7xYjIsEGhJISw
	iT4I4HcSMIefiJUEzH2FzY2pmqdeRyKcc7O6h4DnWzmKkAP8t4BjhOJDUVzZaNAXU2Hr6XEg2p0
	xeKPvxEY=
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr28195422eec.41.1796141987275;
        Tue, 01 Dec 2026 08:19:47 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:46 -0800 (PST)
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
Subject: [PATCH 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Wed,  2 Dec 2026 00:18:08 +0800
Message-ID: <20261201161815.1637481-11-kunwu.chan@gmail.com>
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

Only diagnose a writer stall when both ver and wgps are unchanged.
Use the samples reported in the console statistics.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8b53a68865fa..3b01c2e5bb5a 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3319,6 +3319,7 @@ rcu_torture_stats_print(void)
 	unsigned long version;
 	unsigned long writer_gp;
 	static unsigned long rtcv_snap = ULONG_MAX;
+	static unsigned long writer_gp_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
 
@@ -3433,7 +3434,7 @@ rcu_torture_stats_print(void)
 
 	if (cur_ops->stats)
 		cur_ops->stats();
-	if (rtcv_snap == rcu_torture_current_version &&
+	if (rtcv_snap == version && writer_gp_snap == writer_gp &&
 	    rcu_access_pointer(rcu_torture_current) &&
 	    !rcu_stall_is_suppressed() &&
 	    rcu_inkernel_boot_has_ended()) {
@@ -3456,7 +3457,8 @@ rcu_torture_stats_print(void)
 			cur_ops->gp_kthread_dbg();
 		rcu_ftrace_dump(DUMP_ALL);
 	}
-	rtcv_snap = rcu_torture_current_version;
+	rtcv_snap = version;
+	writer_gp_snap = writer_gp;
 }
 
 /*
-- 
2.43.0

