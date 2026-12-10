Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919974;
	b=MuvIKBD9F4s/UZx2vIHCv1mwU58nP87EKS86IrupgWoIE3wS2GRL62ix3qam7+E8ur64
	 im4P+HxQ2AGQbCD/u/D8E0Musf6HE7cnpPVHEFWmqZcMguq0J5vf41Jx3io51ieep7qZH
	 NU7qVosElv7FaB/Wt9sjF1L0aA4DK+Mkinl7rPKOJnUzNgnFvbWd3J0c4ECb9+NwSjT9o
	 /FL3cKd4+Ab57kgbuXu5qUnk4Sg+948wGOGTEQgFYGvP+gmM2jhhx4qSLYiPAijilP7uf
	 Ad5sHDsovEei998Z36P+5HKb7nRcIpCMsSN48sc1AsrrIGGvGojFbVc0j9dwBqwmgfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fDkcysWJ8bSX/4OtCGJiiPhQQ1FPsNO8tIdeX1Y+/nA=;
	b=3IkH2IJX5MwJwuP7ntRHgswcDwwW2ANEND894LVa0V5YkcT1cTWhucYq4d8Lw4JtSIRQ
	 lDG84cQ+fHpNcQDNXfCDY1uR/Pz/s1GHnZ42YNZBiqwXVjc+LKSQWSvslvb2DHaLNpLkh
	 ZlYS65Al7hIonYatpYDAFaSSvX97OLSDu5S/wI21BJJ6QFGkke+LZ80wRakkWnfKw4T+M
	 Tt6MnK6fgJ0rGWXdkqHozHZ3c6aLzmHA5G5l39LKYVDEA3/fWAhySq7aHyuz9jw3W6OP4
	 DKTM+ME/zswQ3LgWjl1WG9yCTS9+kcZY8qFp07lXUPuJ91bjiidknIhmGTIkBFeY9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u7ouaa8g;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE35B60A2612
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE35B60A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u7ouaa8g
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so5483025e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919972; x=1797524772; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fDkcysWJ8bSX/4OtCGJiiPhQQ1FPsNO8tIdeX1Y+/nA=;
        b=u7ouaa8gtiV9zVzAcZgr/PIcqx4qLfNLGWHTZQZqVpgtYTrSFppvWCLuxf3llap4lr
         tPYc+7mMPRuNJ8VVAj6PnNU14D4NJThMe0Gsvthb9L+kjZ8jbAt//ICicm09M/hgMbQN
         Dp7wSZg7JhRDX4rSXgK5xId2TW9SQYxzovorUUJgmvbWAvdhvmApPMpUck7UySEICDYn
         NZzuTZYl5R1W1G35Ph+q7tm6UdCSfTq1Q0bo5USpIcmY9H8fMIDSiSkxmrfuxoapN4B8
         p3dreGwdOW+6USSVEjVAq4i6CcTzMrOlah4Gi9qjUm6SpX3elRDMRAVHGKWFo1ZL/HJi
         vfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919972; x=1797524772;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDkcysWJ8bSX/4OtCGJiiPhQQ1FPsNO8tIdeX1Y+/nA=;
        b=upe2ho4439lS6m1+noNZnMeE08Zxj3X/NJrJh50rWxturw/5tx31UFgxR91nWBP4RD
         25oMqXiYbIxcGVQzVfk7QQbs0Y4MdS+nRVpND13gJ2bsZM+Asl3WgMP5KL9om4k66ijb
         YcKAWiTv9WCCYJGzTs/mxTJ2ZiT46SqBiQog6d7zcRGDG3VKtiWall2dVg9xn0oAMa5j
         AXQk0pGLG8Yca2Zfe54v5318OJSPi+djIcIXili/zex0Eacex/9XGTXM6w0HaMzWVOuO
         F6+XMYpLS338nQ581ilK/yn85Ea6fll57DoJbzvGyXeEyCdJ86v8NR0pLiyUC5yf1y1m
         S92w==
X-Forwarded-Encrypted: i=1; AL+hErE6p37cwu586J9JUfWic+nvd1S9hXXnOT/8vJdZ2nSrYvy3NMlkIs2elkQ58QAjcwXsx2IJt5B8ItnnPLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YCgBsPMTweIlvknVYukZw01hWHFD7g+q+5bVuriMbzhlOofje
	2hQsmoR54An3tKGVl0EDwU2jOWRzl0LBwuu8k2rBH9h4mDP1t941gxfJJUyg4608WLY=
X-Gm-Gg: AZFdTZe2KraNq2M5roLEft5g0OsdwosoFMDkCjdy8Bv5zYb30lqJghG2lLF1yTLBCt3
	IvVHyUUt/tMDfXYDWQWNrzPsGvAXywMHnVsUFDkaxw7ZGxHu5BG41IWyXwiJ0TVXtFmuJmYCTGC
	jOAdgrMyOdzwZBjCVyXzXqdc5QCMNFDWKwdXKNFYfiIlk5Mz4fwlWkoWND8jryjgTRzJvadKv+G
	XQp4g43PlSx5PA1mquzNAvwqWJ679JtPg7b4b7jSgGu9IXqmvpcNVcqZ9pp/E6oFwiyt+O4eOq2
	KE8gZdD3RPVRVrP3yLufCmMhDJH9fvHtUNu+donUd5kVd4toyjhXt6p1Tj1ia7Js6lr3egyEFkp
	PH5anNjn80i8YJ9kBV+F95J+vsvuIFmguFXOSw4zeS1DRIf6RSZzANZM4oHeEemhzOG8V6GH3M5
	v1WwQT5BGyyal0cMaLuB68OKJFaQ/Rm4oKhNZYdIxVu+9yvxiRL/8F6Imm3lF2MjOFZ+yKD8O72
	Bcc5In3sR3+rygqcWN8OJz/i2BOaBnH89/MSR99Il9WQgwibC+B619Clz0chLE2iytx1IVsA1Dj
	VoXtV174sspzDvHmWlNhJbftagSKczGq
X-Received: by 2002:a05:600c:3e0b:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc26167200mr8317155e9.25.1796919972134;
        Thu, 10 Dec 2026 08:26:12 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:11 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:34 +0000
Subject: [PATCH v2 14/35] perf cs-etm: Handle PERF_RECORD_SWITCH events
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
Message-Id: <20261210-james-coresight-jit-v2-14-981dc795deb0@linaro.org>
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

Task bound events use PERF_RECORD_SWITCH events instead so handle these
too. Furthermore associate the current PID and TID on
PERF_RECORD_SWITCH_CPU_WIDE events as this is just as useful as the next
PID and TID.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index ff6239949066..18e6b8748d08 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3035,12 +3035,25 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 }
 
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
-					   union perf_event *event)
+					   union perf_event *event,
+					   struct perf_sample *sample)
 {
+	int ret;
+
+	ret = cs_etm__associate_tid(etm, sample->pid, sample->tid);
+	if (ret)
+		return ret;
+
 	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
 }
 
+static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
+				  struct perf_sample *sample)
+{
+	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
+}
+
 static int cs_etm__process_event(struct perf_session *session,
 				 union perf_event *event,
 				 struct perf_sample *sample,
@@ -3077,7 +3090,10 @@ static int cs_etm__process_event(struct perf_session *session,
 		return cs_etm__process_itrace_start(etm, event);
 
 	case PERF_RECORD_SWITCH_CPU_WIDE:
-		return cs_etm__process_switch_cpu_wide(etm, event);
+		return cs_etm__process_switch_cpu_wide(etm, event, sample);
+
+	case PERF_RECORD_SWITCH:
+		return cs_etm__process_switch(etm, sample);
 
 	case PERF_RECORD_AUX:
 		/*

-- 
2.43.0

