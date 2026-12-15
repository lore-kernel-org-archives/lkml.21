Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343090;
	b=i8UKS9HwJs5Lzr1okYeNyKPRUcj0gjA44Ay3+5oirCdyL5g/Tr7TS/iSJwe+/58JCQ1w
	 tYNGyqUdJAqNn+XfZDCcR69w+yyj5CqQSN2aWZjtm05vCEw5OW+RmfNwe3ypMPyfRNlKX
	 NqwtYtXlcF2GqYkDmszmdEsYlOar+B5j4HyY/jaQGoWYpAPG3ltaRAQchhXDLrTn356aE
	 LFLYYbovu/TuRjCywXI2J7/UojzWgSLsk8DdySq52uf3ucBTzNDQDkRTdXRrVJ1OhVIsW
	 44owSc0FO0ARPtb6LxRcaGQz9CZcCtd981mxHaed2ULEv6NaYC3pUKfF8loBSWEonKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343090;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=2WUwdz7OfmS4GbH0TlkHyOFF0P9u7bXzZdZ6G6SKR6E=;
	b=FNIjK6pLvnCakSN/4V8IBXHkQlUVe3pTNfgSWYEZ1+5fV26DfxToXxSbjxe5sBP3K2So
	 ven1SKutZac0tZxn6zgcYPXfCBaMfR7D0MNV+Oi49uYx/tbemhE6SWN+baeLTYk2Cs2NJ
	 ODec87qKbMRTSbEzu/+G9ZITKUIDb2/ne3Hi1FMcdbS3sFE+5OFUDtDhJy+MFcAQh4mR1
	 Q06DsKAYueoIvKphCZJC0wEfUxAAoMU+kaXf4Rl7xfSU0e/LugGYnCQVTkY7Hy4ngPGw+
	 86u5HEeOKQJbX3llzT7B7SQNiYg1dkyqEPn3h99ccnImrg5kxwRWm77g3C62yS+1Aig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Eba3wZ6T;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8CF606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8CF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Eba3wZ6T
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 104774E419CA;
	Tue, 15 Dec 2026 13:58:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D18E460080;
	Tue, 15 Dec 2026 13:58:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AC02F103C1415;
	Tue, 15 Dec 2026 14:58:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343087; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2WUwdz7OfmS4GbH0TlkHyOFF0P9u7bXzZdZ6G6SKR6E=;
	b=Eba3wZ6TMINYRiCWqgYPH1bJFX4q7BuEAsHPZgMJGmS2nu4/fnpdb4qod0AEC6NSEwHoJ5
	OM8uWh6fdiIdt8l1tnY5kqm+cMuaRUTj1WKvqsb9x88+M5TqJ1P0vrMvyB0nuhSMmisP6u
	Y/r8txHLCYbMiqO26f0DFqglzo7MgYaMbrobLs/jucsBLuZtCfvf9rFDWpPZhXa71wsK0q
	opUVXLbVbExTDPViCTBEHkO6lil8OAe3ZudEsykAVb/qZUpzt/aty9p1AUo1JMXYdngjXA
	TMhl09IqLtdQfWuakaAjevsl4TdMV1LPp1S1BhN0ERQYu86PJXn74I4nRShhQw==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Date: Tue, 15 Dec 2026 14:57:53 +0100
Subject: [PATCH bpf-next 1/6] samples/bpf: Drop stale test_overhead build
 rule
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
Message-Id: <20261215-clean_bpf_samples-v1-1-2095cdeda6a4@bootlin.com>
References: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
In-Reply-To: <20261215-clean_bpf_samples-v1-0-2095cdeda6a4@bootlin.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>, Shuah Khan <shuah@kernel.org>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

test_overhead was removed earlier but its leftover Makefile rule and
gitignore entry were never cleaned up.

Fixes: 118740b87015 ("samples/bpf: remove obsolete tracing related tests")
Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
 samples/bpf/.gitignore | 1 -
 samples/bpf/Makefile   | 1 -
 2 files changed, 2 deletions(-)

diff --git a/samples/bpf/.gitignore b/samples/bpf/.gitignore
index 0002cd359fb1..1f79ab39ced2 100644
--- a/samples/bpf/.gitignore
+++ b/samples/bpf/.gitignore
@@ -26,7 +26,6 @@ test_cgrp2_sock2
 test_current_task_under_cgroup
 test_lru_dist
 test_map_in_map
-test_overhead
 test_probe_write_user
 trace_event
 trace_output
diff --git a/samples/bpf/Makefile b/samples/bpf/Makefile
index c28e65046986..702d4850b063 100644
--- a/samples/bpf/Makefile
+++ b/samples/bpf/Makefile
@@ -63,7 +63,6 @@ lathist-objs := lathist_user.o
 offwaketime-objs := offwaketime_user.o $(TRACE_HELPERS)
 spintest-objs := spintest_user.o $(TRACE_HELPERS)
 map_perf_test-objs := map_perf_test_user.o
-test_overhead-objs := test_overhead_user.o
 trace_event-objs := trace_event_user.o $(TRACE_HELPERS)
 sampleip-objs := sampleip_user.o $(TRACE_HELPERS)
 tc_l2_redirect-objs := tc_l2_redirect_user.o

-- 
2.56.1

