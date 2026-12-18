Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572463;
	b=W44yrPzmPrv6atEyFcpE6hQkA5P+5pNWlzKVobI2GYN2a6AmdkbhRbfeRf3b1RMpP5bj
	 rehg84CIT0DrscCZPKnV51RTYHV1PZ+uE9quUgAAL1YzeokamNAdknkI7bVnBeSuOsRIu
	 mTJ7rxqTU2BUDfEx5ZEEalC4GzO7dM4Ojq1Ii6jsrgfqrN8m4zaiGjMMjY8CXPva7e0SF
	 AYwYITuY6NClk2sTr5JdcsxHXl5uQGzkHxUmkGaL8ADmgU3J8I6Je+HyBDPBOz2mSe9If
	 mAf/xi9GMJD5QIoNRfSSobnrH3DItoluQNNUhr4GKYN6EE1qE+Q309NG4PxbsNxamCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
	b=a+ChFEIcJd0u29RzvjnjgUMDQyrYXBVlRklW8TlL5JsCFTcGjQlrsou1OIhKYQQkhNad
	 UdnBv0zmzGJGcWB+r9e9+HzgIgrJOYxcqdRTqlLGKUVEQ5LoVw/wH2TUT2Xfci4YryL9u
	 hjqytN+UaYlY9wVHdkJ1+UyD2aIs2U4AhLFx9YRABsRSnyAOnsBJfzQdfvKWhhEyE74J9
	 /YD///Ue3FbRulm30cEVAvw5YBt6X1Sm+iqfT4dKLSQqWLWOWaCcaqF3EGemp3YRPERMe
	 HaVfX12WK4ykqcHNQWBpDs/CdL5F+ZRe7j/OlvA1JMaVaY2lvchfVn1UZcE0SYgVd2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6mqhAoZ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A70606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6mqhAoZ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so11846855e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572462; x=1798177262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
        b=n6mqhAoZvSQw1esnWsVjNcpHspN2CpIX+/DH53KKm9g9TF0H/fhSd6XEKti8xxw0J3
         VoYrflOIfTXvDgbmYhLOvvMJzs/n0mwxroC02kFiDo9X+AiBASHVP06xKICh1+XlUh29
         Yi0xAmZ19EEEknpHmy68Lo1WTND4uZ5NHetWYtsvSHRLgnCFd2lnj9XC/xhU0/kN7G8+
         isa3qyVdRWr4gdB9E8TOkErbIqA5iCSuDxc1knpjKW3tXfnMISrWymi190pvkSwLDNYt
         7yR/4vduK9Oz57TWQMpBb2tsznCQ7Zt7aROdsTFmwraUC1al3wU4bu2caIWwpWNNy1Lp
         ThnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572462; x=1798177262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cIfiF4peGvq86sPO9AKA/izlIyGGZa5CDBYtADeWy9I=;
        b=VebhyTDWPbvsOFUu71higoFoRwE+Kfwk2nKABYwfiVaIYW9TbV6DfjI2y1sCAHon85
         Q+zl2Is9uuF4A/mWrqjVLuGHvPkZH2x4DjvavIU/aPU9cBtnG4gMrPgJzsRpJ7LRJX1z
         GfQ1yQ2HbYIKmAuGBnzRnH3gN0MgOD576u2V3lSM594tHPtnauAtw+JvoIRG/jWUamem
         eyl0QRAu+ohigQTdyK8rvO/0veWCNi+b7cLvYPJnun5SGWHbCasI7MoHlPfL5KDTHoDP
         pWih18iDWuJZFrQXn06DfDcZdXTGC/+6CgJxY/5jAueUGBhRuOOzPYldROjZ0CDnEnkk
         1pgw==
X-Forwarded-Encrypted: i=1; AL+hErEP03gtTKmpIMhAcGtxZwPVsPgh/oe2XXw7XyzpFhPJ84ZJH5bqEKFVty0ZZrx4Jtfwz7Mu/AQ0tmhLG7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkKWVI4TlDh7x/UmYdvm1guX7Nk368+a56wkSeqeSRUQZ1bzBV
	ZTUhjeTxorGuL1SYwfY9eGoWHOelX2W50sBaUOvv5uBpXx1R00m6KReJ
X-Gm-Gg: AZFdTZckp8nMl1BwX5icqzNwzx3j6bL/3uHNWGRmWhF6Uh88NuZo/BEGwhw/yMJgeTh
	ICPWA0Ns/r+ooBARHYnzDrUoyy1YaUNQQQhvQN3rW/M4lCDZx9ixcIsjsy2tFvmRXc5tbvnXAC/
	nMfSuqmPTOCxFhBNZhicWE6ge9W/muI9IiWi/3Rs2O8bBp0U3+XfdmfPdZ+Y6RzAqsCAi5ghKtv
	OrznXqh46lw1AXrAwqFFF6hGIuGsO4RyR1Ik0lz0t7HlTx6pvqLpc3oIQaghYKNuWhmoE6F2+Wg
	NBKoLqRmSXEH0N0pPJhFLwH+4lO1HoIrwTPyHAhc30HtKK6BL04j5XNfT/I5u0mx7ZK3jzb4yvm
	10DSJVk4+A4abvmR29+ZDkKiycoopHWMBNXv7Hs7ci//xCvzd1WlnW5X1GTUZz/KhqNfB68Gx8v
	xCXNI4AXLpWKzuYQs9MOVEEhvNBFD6sKQSEDadGayu0ZPOge28SU+tlIGtYWVdQACLOhnOz9Z/6
	xPMRiDPRtpUPgcDGQc4Q3HLJwbHINIEFSVO9phieKqQEtXOVDkIHlnB4U/O3sKEju5TQuEp9M/i
	h0x6BzxcE9GCzKb2AxJQivmGEP1x5gCjjuZVhnVOA/k3FbN/oWReRPkkpa5EdrpaCcZcO09AgZQ
	l5SYLX/ebBWT14LIuTM4KdBn8EgqwfGL7Eo838ZJPTT6URDgj1nxZNh9i
X-Received: by 2002:a05:600c:3e19:b0:4bc:2553:87af with SMTP id 5b1f17b1804b1-4bd9e0f7d1dmr60629845e9.33.1797572461590;
        Thu, 17 Dec 2026 21:41:01 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm264898845e9.13.2026.12.17.21.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:41:01 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()
Date: Fri, 18 Dec 2026 05:40:58 +0000
Message-ID: <20261218054058.11514-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ftrace_dump_buf() saves tr->trace_flags in an unsigned int and writes
it back after the dump, clearing every option above bit 31 now that
trace_flags is 64 bits wide.

Save and restore only SYM_USEROBJ, as ftrace_dump_one() does.

Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_kdb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..0795e6da7c81 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -23,12 +23,12 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
 static void ftrace_dump_buf(int skip_entries, long cpu_file)
 {
 	struct trace_array *tr;
-	unsigned int old_userobj;
+	u64 old_userobj;
 	int cnt = 0, cpu;
 
 	tr = iter.tr;
 
-	old_userobj = tr->trace_flags;
+	old_userobj = tr->trace_flags & TRACE_ITER(SYM_USEROBJ);
 
 	/* don't look at user memory in panic mode */
 	tr->trace_flags &= ~TRACE_ITER(SYM_USEROBJ);
@@ -77,7 +77,7 @@ static void ftrace_dump_buf(int skip_entries, long cpu_file)
 		kdb_printf("---------------------------------\n");
 
 out:
-	tr->trace_flags = old_userobj;
+	tr->trace_flags |= old_userobj;
 
 	for_each_tracing_cpu(cpu) {
 		if (iter.buffer_iter[cpu]) {
-- 
2.55.0

