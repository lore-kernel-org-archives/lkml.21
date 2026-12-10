Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919971;
	b=qkleOrB0RvP6qkNU/LBG60y2sv6E6RaW9Jo7Ko6YgLn0b7vmUsPo6+2teU0jpVURXbLc
	 BDlXjMoY9SHcL2iO1T99ONWPggVfthy4hTG6WaAV6qmu62fwILDUw6jWVEM4wYXEdeeFG
	 MCVQ5BHGbZio83/76JUwjQXIWjqkGFpgFacyeyXHbnzEcXRiBI9v3K/vKhIFXlC+PwYHx
	 x17sPGDes1BNGjYY4WLanpfqLWoiICLioeVs2CCAMBC7GWUYLAo0BvErkj2X4dEx65E+o
	 E0Da9c6+T7DrNFsCS9f+u5gpHXzm7X0+SkTlncthu2S7oLK5OD7+upWJsZ1by6E03cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
	b=HUViRHsbPMxXSnKCrhHfgAQ+fp3YQMPzisG2SmCi7BjyhLf8hCVWYHUMlou/k0GpLYMA
	 YXo4BGiOjZ3ojpjcCmjq633LBWb8gORp5e8XKmAl9ZtD22kf+xGVNjyxsWFDxaOcRtzps
	 vG6f9D3kD8hUTnX2TjUbionXPORZtNqa10gjg160UUXVwapjzZBuWfMcUG5vHtumKqc2P
	 /oWB1U538CMMK+ovtErkxjScAZ3cd4q1k/e3YeTSmaMOdL+2mutm7DKH8AJoC+Axv2P3c
	 GdHhqbzXbtn0uwo0nj4u4y4+jAei/sVMffX+uzEPfz0Kxv3hfjXAeYVi7s+CZOeZH1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cZbo0rUb;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8826260A2618
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8826260A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cZbo0rUb
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1395995f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919970; x=1797524770; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=cZbo0rUb2s6NReMuTCM1PEFBaZLjYVRePJTIYxR8L0Lm8OImcRD/ukb0XqTN5LvRs1
         1Fft5rBK1c7yGv0RmlCMsU+eCphqE+9fqDL1ptpsXcIRDV5ViQSZtXkE4W/E/TyIZAiY
         FgeVZFg98RxswyC9iwm1tLAyRLJ+PBd1hHcpOwL0sN9kjFCRIblyONV6EziNZTa1vUz2
         L5cHSnhQ+y6wXogdfkJNSsggPwZN5LsBMNODLy7FmmlqcKULfiOs9e4g97b2Qasx3lFo
         MLOnXDTQaYPhMqa0lH96XfDtcVVEEKEkLWrH6Am+eZ0zo6caRRVa2UdIBPYxSQgh4u0f
         SnhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919970; x=1797524770;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df+XjEytOQL8LlzkHPStC7zMlrS5lWc6l1BCEPgyfKY=;
        b=uJTyrbBwZeONZXOQ0wSg27QsXjdty59/HTYVLWf3eMMfD5IassOuWhe8GnORdlcmQA
         /tCROCyY6WGYVSNMktN8GHd1tXELbzMqsGrYW7IkflhrU1aP7PWEDSFhLnsfGfyAo/A6
         ACdBNtPuJjx7aFIy9TxRsSzwjuSXhuk8o+mfPmD4SZqAdiswLGyxSGb/3ahTQpZMNL76
         45cRHn1+L+yrgyY748gklSU4qXaksMU2++omWMmxIxfEBBibFoqdRXCwuFy4QE3ew8Iy
         q8pe72cVC4Oz6Y4ynHzYrxZnaWlgpUgpOuX1GNjFRm452YcJlJ1J4qKk/YuWEBD9+fnz
         GklA==
X-Forwarded-Encrypted: i=1; AL+hErGdS3fleDxfk5syl5x5JEoCTUViMTQCsi1DabC5Nst/JO0HFJdpjFFmXfHlSWY1N6nI1flb8lG8Y7pLGPA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMBButYg3C/9Q4BVqBqjA04BTNwuwD3GQBMFzrrzXyTzKoUV3z
	TbtOH0TGQIApv+RXdM8dsmBjz2joNR2SObhQGmk5RBRSlXDdOoCVfTcnpY34AcyKAXQ=
X-Gm-Gg: AZFdTZdZMakt340zovutfD6/ZlyscHMN/hszAhMmXB9MID4hAt+418PU8jEfClE2DaN
	KEA+1dq2q8YLhk9Pxa//haruqYS6m9jz9bHUwxpyKbvk6q3zfvZHnlnp31TbXEed8Gdb2Y8Sd4g
	AMXbxydY1YrOP+c7JmiMFWjD/rXOv2XQCoy4UCMBheAD4/TVJNv8GWQYkng34WfThTihP2IoY6e
	LJ8at4w/wNPpcBfzxeYW5ybzkecEZOIUx0UEP9ixdFx6+YvDoIX6Isn/i9hKUEJTWpgFy3Qntup
	2ZXcHQRwpKklgciv8NpdxtbdBn6RvAjF8WBvX03LA9BBBtshCM4yXLnnDTTa8z6+2pWF1/PjG70
	jXnLytOh3STMqpIQ8l4kNgOyTGJjrTpDXv/M69HtTizvW3bg/poKrWZcAF1IR7/U6SlyJJXhkJh
	VZ5vMlpdeyBo5d6xoiLVrb5OeB//1iFFpHBORJcGGJK7brjU3F8nA7M3r2c4EfGWWkKBZwlnDeJ
	y9nG7lmZggUQWiyk0p/KEyfY0fk3hdvBdO7wnxq4CtlJPq8qudknt9M1jT4lzgyMsxj95ufc1AJ
	k7+cF93IsvRNbCOEiHx8P3h6BlTaUEHM
X-Received: by 2002:a05:6000:29c8:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e03fc98d29mr8881906f8f.6.1796919969689;
        Thu, 10 Dec 2026 08:26:09 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:32 +0000
Subject: [PATCH v2 12/35] perf cs-etm: Track threads in timeless mode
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
Message-Id: <20261210-james-coresight-jit-v2-12-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Associating TIDs with PIDs is useful with and without timestamps. This
is an old assumption from when timeless == per-thread mode so remove it.

Update the comment to say exactly why this needs to be done and move it
to a single function so it's not repeated.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 53 +++++++++++++++++-------------------------------
 1 file changed, 19 insertions(+), 34 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index a2df3801b280..016629325b3f 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3003,23 +3003,22 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
 	return ret;
 }
 
-static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
-					union perf_event *event)
+static int cs_etm__associate_tid(struct cs_etm_auxtrace *etm, pid_t pid,
+				 pid_t tid)
 {
 	struct thread *th;
 
-	if (etm->timeless_decoding)
-		return 0;
-
 	/*
-	 * Add the tid/pid to the log so that we can get a match when we get a
-	 * contextID from the decoder. Only track for the host: only kernel
-	 * trace is supported for guests which wouldn't need pids so this should
-	 * be fine.
+	 * TIDs share their maps with their PID, but the association between the
+	 * two is only tracked by Perf on COMM, FORK and SAMPLE records.
+	 * Trace doesn't generate normal samples, and COMM and FORK may be
+	 * missed when attaching so pass the relationship using other record
+	 * types.
+	 *
+	 * Only track for the host: only kernel trace is supported for guests
+	 * which wouldn't need pids so this should be fine.
 	 */
-	th = machine__findnew_thread(&etm->session->machines.host,
-				     event->itrace_start.pid,
-				     event->itrace_start.tid);
+	th = machine__findnew_thread(&etm->session->machines.host, pid, tid);
 	if (!th)
 		return -ENOMEM;
 
@@ -3028,19 +3027,18 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 	return 0;
 }
 
+static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
+					union perf_event *event)
+{
+	return cs_etm__associate_tid(etm, event->itrace_start.pid,
+				     event->itrace_start.tid);
+}
+
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 					   union perf_event *event)
 {
-	struct thread *th;
 	bool out = event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
 
-	/*
-	 * Context switch in per-thread mode are irrelevant since perf
-	 * will start/stop tracing as the process is scheduled.
-	 */
-	if (etm->timeless_decoding)
-		return 0;
-
 	/*
 	 * SWITCH_IN events carry the next process to be switched out while
 	 * SWITCH_OUT events carry the process to be switched in.  As such
@@ -3049,21 +3047,8 @@ static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 	if (!out)
 		return 0;
 
-	/*
-	 * Add the tid/pid to the log so that we can get a match when we get a
-	 * contextID from the decoder. Only track for the host: only kernel
-	 * trace is supported for guests which wouldn't need pids so this should
-	 * be fine.
-	 */
-	th = machine__findnew_thread(&etm->session->machines.host,
-				     event->context_switch.next_prev_pid,
+	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
-	if (!th)
-		return -ENOMEM;
-
-	thread__put(th);
-
-	return 0;
 }
 
 static int cs_etm__process_event(struct perf_session *session,

-- 
2.43.0

