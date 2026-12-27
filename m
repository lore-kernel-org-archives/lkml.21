Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351058;
	b=mlCCXstxlJToyg235uq7bNXLGx0V+lAwfkXI1UQVCa5iPSbp5o3TWCAl+MDW60oHdOmA
	 bn9puWSO0S0rCl0aTFrWOi8r4diQD5RG7wA+g90Y5/0aFOx5boneGvYD/f1LQaqB8vkXX
	 j6zk1rAws35ybgeVjTSTn1QMlCNAOqRW1kAl4FwJ0xVeKo70DMY6ATrzbBkGPgmVilQwa
	 KfE4uckMbPX9z7isFXpZu72YmVGNzV23DOma2dBeWMp31uCGDysUyyR2QvvZeiKGFLVwm
	 k/cHZQoNQvMSdxGU4HIY/5p85+qBwncxxyGNTvnpJToti3vtTlJR1mgMn31srl0354A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oWt65dFkh+ypOVAOQGMBqCyvahZHrRuks3aA59j6vKI=;
	b=e5/2aHUNE1tRFeXcAoqyTiRUypCgLSfWzeUlS4KCUlpQCxv9LC789+eX6djzy2/Nx5Ca
	 cMkE5zUOxm7hnm0eKGHtb1kO9xltX27OYzWR9N0rP7Xyg7+vfqDj1RbJBk0N30jLnobVX
	 gbgZNvT1UUklByEqE5I1lTf//+Bk/qTEWE+S64tGJgb7la5eq+eDzuRvK3hKfZt02rp5E
	 9PbDobxIbvb7nETHQRY8BNWbdssO0IzP+eb1H96GH1o1OkBOajE1QWPtfi3Tu/ZhCgpsE
	 A55p6wDxKRZpiDq5k5XhC1LV9gMfop9xbnvaoSzpljv8cQjla1XxnwhRTWo1ebR1aSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6K9P3ZW;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47861606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47861606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6K9P3ZW
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so1435956a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 21:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351058; x=1798955858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oWt65dFkh+ypOVAOQGMBqCyvahZHrRuks3aA59j6vKI=;
        b=Y6K9P3ZWGxDF161kHISph1226K8p6E7iuJRMkcFArvpmOq5Or6+9yen9Q98wUQ7A+m
         p57zU5FqSTU+rg3Is3asdkXJnObuZrZe1+jLnjZxgdoxMIkT6U02IaRyA++UQR659sPA
         N9cEg5YyWFNSM+X9EFxXhbefmE5YbFngJ3r8VEmpUghGVY6gzuxYkQgyJSoERuOMQAzC
         wkbWTWRoVWp3NqFPfNQTAwxqg43ZjPoaJyPmO0zRtTLi96LSf2ZWi9S7WEvjDjj4ODmJ
         oQdQZJLxtzMuT3T0VE61eHar5351DpUUw4/uH6m2HywIXl/nkRFSj7u4mStWTeWoMB0y
         D/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351058; x=1798955858;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWt65dFkh+ypOVAOQGMBqCyvahZHrRuks3aA59j6vKI=;
        b=XBtYdqUVPM150s7vQTJABWdTaAWfLE4xdok/dnFUlIQsE0+EsB9XCxNpMLtUJDbYn0
         UhDLNc4vWhhGRbtNNCxUG6h3gHbh5JXM0TXOr2sjvRr+EHlmg6Bfyt86rIrJi8kZpAEV
         5YOtFTpJlgviT+hN84/XLtpAx84yjg4W+aVvdTwgc9UGRrBZY2YbcImcsKOIjRD/UUfo
         ly5NhZqsu3l/fSxC1dYvI2cHhhidBCTj0dF7Zw+GliDeS0i/yylxgDA6S9YhAmjJlgjD
         KpFUMx65jq//nTQPyM8+22D1GWmmBHA+OeJs1SxXdVUGNChuEQJ7qzfn8wXwqjbid8pp
         GZPQ==
X-Forwarded-Encrypted: i=1; AL+hErGGDzkavPp7adO3nHKe3JVXeevXW6hvCT/FiMlLV4UDwJHUGLhe9mxdsA8n2o+4dEVK9u2u5R4lEHOo+P4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJNxdlWAxIOWgxbonKVXutMU6ag9JyCeUrD1BriDDdokJRYo/L
	JAhZ65e5ZGFxC1SRP6T0vBKdNyv+HeOUVX0EaKbSY905nUikqJc69seo
X-Gm-Gg: AZFdTZefMbsr77G/RbN6QLOXCOUIRKjb1SUgNwkXPf3Qyy2JtSbvH8iUmhjYBO0vBHD
	lXDBsH90PZQdapuUqgi+k5NkjHQXAdsTjxoqVwxEm626KOsEAy5/sN0sIDUsWXIAz3JFOukn3rx
	rjF1l0oUHvg56ba8wCPQk3sGBb1/UtQwOKvPsHRozpaBPpIB7ZwQSZ3BEXZAK6NLuJZW2q5riUv
	TxaSryqhBnjnfs/swaKo0n39dhin1R+SxGIg2TDPqY5o1MqA7AdtmO1zAVYOvGChgcyUSibCdfg
	Gk39Up+cAeQLU44F4VCwRSaUIAMGNuVDNXOc0v7+AeMvKTKGs5vnWxX0M0y4oPQssb3lcDl51Nh
	z0TOZUq+QW65fqT4dLS7SZw+LygiSltGG/f5PS9J5uttdfVDMJZ39CoMeZBk6ER/MFHtLlIXlLs
	VmieOZteyva1z8ewwl9AkhBkPVbuz3GWpSDulNC5Tl3SGYwyr8/LhiCo2aFQBEULkWErvyI6cjv
	3rwdkEaxRVQ6dcm5SzR5eIl6oMUZS7K+ryn0/QApFxg3Hnbfx8VuQfBp9dLNViB7nQBA4YjHlIV
	EtaJXYej7AHKNwffloLnMpPdsqF7WUjOcwMKR8Ot5yJbPMEv75carWJxyBV0V74=
X-Received: by 2002:a17:90b:4b8f:b0:3bc:2e3c:b7e5 with SMTP id 98e67ed59e1d1-3bc2e3cb8d8mr5954948a91.10.1798351057532;
        Sat, 26 Dec 2026 21:57:37 -0800 (PST)
Received: from [127.0.1.1] ([61.173.158.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm39994237a91.16.2026.12.26.21.57.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:57:37 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Date: Sun, 27 Dec 2026 13:55:57 +0800
Message-ID: <5c69ed9c8a74a9af65335b9a3589f3f0d7986f6a.1798350957.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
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
Content-Transfer-Encoding: 8bit

timeout sends SIGTERM by default, which rtla now handles through its
cleanup path.  Add tests to osnoise and timerlat that run the top tool
without a duration and let a 10 second timeout stop it: the SIGTERM case
uses timeout's default signal, the SIGINT case uses a new
set_timeout_signal() helper.

Pass --preserve-status and expect exit code 0, and check for timeout's
"sending signal" line.  Without --preserve-status, timeout reports 124
for any exit after the signal, so an rtla that failed to shut down
cleanly would still pass.  In timerlat.t the tests are inside the
BPF/tracefs loop, so both modes are covered.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh  | 4 ++++
 tools/tracing/rtla/tests/osnoise.t  | 9 +++++++++
 tools/tracing/rtla/tests/timerlat.t | 9 +++++++++
 3 files changed, 22 insertions(+)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index 1cbc7b9f0388..688dddbf810f 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -179,6 +179,10 @@ set_timeout() {
 	TIMEOUT="timeout -v -k 15s $1"
 }
 
+set_timeout_signal() {
+	TIMEOUT="timeout -v --preserve-status -k 15s -s $2 $1"
+}
+
 unset_timeout() {
 	unset TIMEOUT
 }
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index c7ac5b0a952f..56a576a672d7 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -112,4 +112,13 @@ check_top_hist "with trace output at end" \
 check_top_q_hist "action with no threshold" \
 	"osnoise TOOL -d 1s --on-threshold shell,command='echo BAD'" 0 "" "BAD"
 
+# Signal cleanup tests
+set_timeout_signal 10s TERM
+check "cleanup on SIGTERM" \
+	"osnoise top -q -c 0" 0 "sending signal TERM"
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"osnoise top -q -c 0" 0 "sending signal INT"
+set_timeout 2m
+
 test_end
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index fe53950ca58a..de352381d57d 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -166,6 +166,15 @@ else
 		"timerlat TOOL -T 2 --bpf-action $testdir/bpf/bpf_action_map.o" \
 		1 "BPF actions are not supported in tracefs-only mode"
 fi
+
+# Signal cleanup tests
+set_timeout_signal 10s TERM
+check "cleanup on SIGTERM" \
+	"timerlat top -q -c 0" 0 "sending signal TERM"
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"timerlat top -q -c 0" 0 "sending signal INT"
+set_timeout 2m
 done
 
 test_end
-- 
2.43.0


