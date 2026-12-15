Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361390;
	b=kIxaJ92rcEfvMME3cxZpP0sYxnGLfXB8Ly9OJlEsu7v6yf8k6TWPOzuOqkZE6qOVzyJo
	 c5aL9pddCoCJ1jurmSbEfwBSQjaz6rhaGQQkBdP+U3gKidYRsAiO0/4E86R1WGBvjq/vq
	 8W25/XVK3+PFCsJoW5/je4YV5VSqgn43CRmGa/+3vzdQe67qmAR9Au6u6187iRl/svnKE
	 bE/IVEJQ9zT6SsceVbGvMUjKCWIF3d06BeiMwulYT1qnSa3jiuc93Q57mn2TvOLmVMxOe
	 QREZmD1T9smqZDR61StM9Q6LTWIHaivEa2ptaH0Gz+0D4bu8jql1GcuNRxP0gUNZpPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
	b=g9TGtTWQOIm8ZqnHn5IYVTNhz0vYWTPkzf5gNlGdrldrsPz9dtf+JFVte0Y6TMUrpfur
	 9tiSUkuOzI8NuH3kNBJS/IMIIjI9HLF/qp0bhSVo8JNYigoiadgnIr+CrW+XMy+XJU6pN
	 /1f0QN64ihoQNA1+PH5GXg/Pymidi0Av5REM7rIUDJruOgMai+uNfKZvpPpmp1iupjK0C
	 AuH+mZpIyt8W4fqx1+pdqO8mjqOivDv6/ebV8XO9Lm1qbPYYYLMjyKartdoowK/rrZD0p
	 rniN5GwmIljdrRIqn3XhE4H6w0dD/gG7+8/9LLv5p/md/YbrWAkhCJTSibGOu0sPzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoRXEdbM;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9C5606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoRXEdbM
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so581069a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361388; x=1797966188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=QoRXEdbM1/BehjKyypHNWFjnWMf+ax6LVX4IgHnozP9wo9Dv+yHihxKuRIckvFlZNG
         iwf0DLV641GHddOlh8wHZ5x7zxNvUqgwiwi0pibfOin4jEMhvyve4+KPZ9582LOAfgSz
         La+1UHr9LezxeXn2G7adVN0kBpm1QzprxsuH36rx30pR75nq6LPI7XwcGyf5dyAsRfA6
         0Uqcs7qZL/Wep6HpK/Pz78+76+FwSvZa37niQwuy7hA4MHjI4fdbRHLcTPRaQmsS6sGv
         4+6ZsEiJ5LGshMnyMSmQDr7Zf7RdThTX8cB0nc/KGmHiRh/FYiBAgBy2mmVHm8MB1bO9
         bzPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361388; x=1797966188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81pB+7IxOj1JIFRbnFGuG+Ebf120vc1g1oVisMJhAcQ=;
        b=ep/NpV3Fsre1cZABzQvZYIj3TtP8Npdw/O1Vg01On0TGFplfJ2+Peo0Q8CbzVOYUTo
         Zuve5oWId8cGBWwMnA3RcKvy6sWozUzNrRpnbU4WgeAQohxlxOF79FEAwb8XvWGIBiV4
         otDFBxjvotSGOPhpXTJ+QtfujYrI3ULFPY2p5zWG/ZDcCMUuMCB+V45slUKM8Ywgql1/
         Na/qluBd3QbBBtk/g8GnoW1qS9gw9l5cVtT2yZDWy6Y03E9XE1yTKUU60j/60rhmU3A3
         6FEYNiUmbgdPm0BlvY+r2jHuk/8MT+y52aysEUDoYbdFuZAnEwvHQcVBfcY8w+hIB6oK
         np0Q==
X-Forwarded-Encrypted: i=1; AL+hErHDrhOqPzgdn3bJE9Ji79v3W36Clf1BQpV7tx4wG2JFBe0zZJsav9kHgXEKAsTOATFlLixWrJWmT3MR89Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsMR+IMTiBNIzGernQ7oHQee6Ubagg0EirqkP1hwjW2LAkEqFc
	rR9sd4CP7QbecbQESht9/ygFqoKyFAVIjLcRZ4JG7dWKSAapd6EyOOF0
X-Gm-Gg: AZFdTZchvDy+EO/3m9bVqYYgFcZgc8NDDWWlxnXAsip0BYHkatOWBQ1SrJXBNDLTb5U
	COeiOTNdmqvQ7OepYBL3oGcz3Pz2pwxDrsUOP1h/aarKZw8+ozUrAgiIUHwvG+xPekqxKQ33bV7
	MwGTNj/9EucBhm2+Ge5DZXQ5JHd95Zj9i62vRP9N5TKMOg+zxIUkBEZZr6bLmaseIsSHuD7u1zL
	xJKWu1UIp169oNcAtjyvQhbTOfLm/1tbklJ8BednCgPV0MXCeGRDvOpeM+ogeEyc1Cr1giGDWiC
	SwJjwKXHxhcHG8u81JWH6zh0dNGBwzr5aby+IGNcnHK6Lm+NlVYku5UMnbyi4xZUSQ/1Elp75kr
	wfRaPt88kAuwP9e9p+tFOcslgZOsMfkNGIgx+xTEZoJFP/kZmocuuP2iZ1067loXrSkNOxzOCL8
	7oF+MTHWbUTJG5xiM8uvVGDc0hTbH4mQ+RhYFbgsv5rPJNfJOCceLgrA2O9bxDFVygkKpDt5ilk
	yLihBy03jywbZfhXZ2rpCPEa6DeJiXeB/L6Vw82Mo8XQnXmo83WlpxGbola8VVlH2FRtFxUEtgW
	5XVljtDx5uFANp81tvpu0RUyh3gf5E3hFgBS9mjgjGMfwQGsS3oGT1Y78nT+KNZl1NlCqhMq8da
	m4dygDxzRCA+xrQqdkK+RwiiyeEo=
X-Received: by 2002:a17:90b:5847:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b945ef6a69mr396189a91.28.1797361388485;
        Tue, 15 Dec 2026 11:03:08 -0800 (PST)
Received: from Inspiron-14-5420.. ([2402:e280:21c6:671:d2:60ce:e9d8:8ac8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm5599847a91.13.2026.12.15.11.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:03:08 -0800 (PST)
From: "Hemendra M. Naik" <hemendranaik@gmail.com>
To: netdev@vger.kernel.org
Cc: jiri@resnulli.us,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	vishy0777@gmail.com,
	tahiliani@nitk.edu.in,
	"Hemendra M. Naik" <hemendranaik@gmail.com>
Subject: [PATCH iproute2-next v11 2/2] tc: pie: print avg_dq_rate in human-readable format
Date: Wed, 16 Dec 2026 00:32:43 +0530
Message-Id: <20261215190243.408192-3-hemendranaik@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215190243.408192-1-hemendranaik@gmail.com>
References: <20261215190243.408192-1-hemendranaik@gmail.com>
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

Print avg_dq_rate using tc_print_rate() instead of displaying the
raw bytes/second value.

This converts the kernel-provided rate to a human-readable bits/second
string (for example, 10742Kbit), consistent with how other tc
schedulers display rate statistics.

Update the tc-pie(8) example to match the new output format.

Signed-off-by: Hemendra M. Naik <hemendranaik@gmail.com>
Signed-off-by: Vishal Kamath <vishy0777@gmail.com>
Signed-off-by: Mohit P. Tahiliani <tahiliani@nitk.edu.in>
---
 man/man8/tc-pie.8 | 2 +-
 tc/q_pie.c        | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/man/man8/tc-pie.8 b/man/man8/tc-pie.8
index 5a8c7820..ec0d4af2 100644
--- a/man/man8/tc-pie.8
+++ b/man/man8/tc-pie.8
@@ -115,7 +115,7 @@ is turned off.
    qdisc pie 8036: dev eth0 root refcnt 2 limit 1000p target 15.0ms tupdate 16.0ms alpha 2 beta 20
     Sent 63947420 bytes 42414 pkt (dropped 41, overlimits 0 requeues 0)
     backlog 271006b 179p requeues 0
-     prob 0.000092 delay 22200us avg_dq_rate 12145996
+     prob 0.000092 delay 22200us avg_dq_rate 10742Kbit
      pkts_in 41 overlimit 343 dropped 0 maxq 50 ecn_mark 0
 
  # tc qdisc add dev eth0 root pie limit 100 target 20ms tupdate 30ms ecn
diff --git a/tc/q_pie.c b/tc/q_pie.c
index 04c9aa61..97690d49 100644
--- a/tc/q_pie.c
+++ b/tc/q_pie.c
@@ -220,8 +220,8 @@ static int pie_print_xstats(const struct qdisc_util *qu, FILE *f,
 	print_string(PRINT_FP, NULL, " delay %s", sprint_time(st->delay, b1));
 
 	if (st->dq_rate_estimating)
-		print_uint(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %u",
-			   st->avg_dq_rate);
+		tc_print_rate(PRINT_ANY, "avg_dq_rate", " avg_dq_rate %s",
+			      st->avg_dq_rate);
 
 	print_nl();
 	print_uint(PRINT_ANY, "pkts_in", "  pkts_in %u", st->packets_in);
-- 
2.34.1

