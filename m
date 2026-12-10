Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919972;
	b=0cAoyV11Ag2FGYwRaUeszOlW0SubBbWy8MvOffyDQ75WiZN+IVseod7XXYAIYynT7T5X
	 6tMMYvrW5X5sWK4AIjphoSfDlscU/oR+a8gyfvENyelAWLT05lu5bClxQI7Q33rIaSegi
	 8UpiLBinhD9QuzjuKPhal6LpTxkm7nV2UdjSkM1caqdgQUEuq46g18yhMehuDEXznoW2V
	 cKBGz6Yl6WkU+ZPKGvkeBJl9p41/ehC4U/Vw1I6Ro0MjgcMI0SJWzrkXWv89IWFNIdFtJ
	 bbIsvKhb/sx5jhnPMv6R/Y3Cl9F3EJtGLqYB5wlSayigwpQcaXakDScOyMCCexgx56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8Ahjm7SHnfvoPkYmMKYUTupaALddx1Zwhpfy8S6TUO0=;
	b=5Pw8gSizAg4uN696DPrYlsa893dTPDiGade9uSsQSvD70tq4Y0ZvGQDuZRPdDUakl5z+
	 JMLvRRKgHzKAQbtMERp0w56MdeEiobZx/As+c8oWpPaRSdgV29yRWWI2qL/lLW4Y7XM43
	 ryhkMSHujFqUXmUZgjWi2rvjs1iX7Syk65abxGAglwzRSa7QXK6XE3WDB8V+mCirkyNBp
	 MyAm+0x/y4LBROMDeWQ4mHSSvH/yAjPS2FwClcnjz4hTo1cDsI4KR6Iya3sAGX2L1t/Bp
	 pQHIo8ZijqZ/RtG1k52Wnc/GbjHW4NgyWs092QF5FFS1L72FFJSZ5ADyYzpWYWBU0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BkYyPopY;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B3D60A261D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B3D60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BkYyPopY
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so1463354f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919971; x=1797524771; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Ahjm7SHnfvoPkYmMKYUTupaALddx1Zwhpfy8S6TUO0=;
        b=BkYyPopY8xwRAw4N5ph9fMjoxjKqAlYd/ZHGAcSMjbOGeSr2yRm/8r2fS8akuYKnaV
         TAz1RR1EGHwEeZZb+D9yqSDLK9Kx/u+jR62DSKEHsGXKfWo1908VZaIrVtDo/QvTVecH
         OCxDfhuaQLnCvX0NEXxk0A1vucNL3djXZH4ashYZ0OCrKcqCIx0gG9H2F195r8ykmNaX
         Ed10rd7zrZCCD6Y14sbGSwqUCgA/3ESpb1jFEzFrOC495ytRWYOVO9TWOyWcBTOMBC3S
         sPfA7EespvBkaxvAe8/o0j+NECqKpoyQw/HiJiau4kipTZ8MWIe6GYd896ml/qj+jjM3
         jt4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919971; x=1797524771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Ahjm7SHnfvoPkYmMKYUTupaALddx1Zwhpfy8S6TUO0=;
        b=py/RSyoy3X8+h2zMYdiN+YDY58SM/R7S0h+Sgu8t4BwVQF701fMyM8D1CLE24aC0Le
         OrQGBO0FSPLRDWt4JQMzCOEEx6QjzzcTMW9lD/w8zhcK1ngqEe6Zi1MDVIxTXN95hMGi
         DmxRyOfZaBWoUOSWWkQseCW2EDbZ0oTn5akn0o+FqvXYSVkUWDQpKR8vx0P5+pBX+QYt
         yBDeIxzoGLjninPEQmTL2oaX4mUL7chZYxT2QFr8EEz7A6BPRpovyMSMYg6AsO07nyeV
         XqTyK4doh3FMiz0t5r/rYS3W0fLc167QzvoxSDsngpNCyKDA4TJOMd59X29DveEvxrrx
         tXaA==
X-Forwarded-Encrypted: i=1; AL+hErG3iTRZyjzoqSjl2szpvxci4HHIpqgrsMfzJptU7ZPw/7OPuJhvUwQWEEGHVhrDCna7Ke+FMSWDQRynKBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm18B1afcG5jTRY7Wc3thOCOCBhZb23BWomY9oLk3AMtQo0iNk
	APlzTSYuBMsiuMmlS0jr8LCPV8CjAdRazlDs6ZDctaeISKqzKpPpoI/WVXcQbKkOWbI=
X-Gm-Gg: AZFdTZcMjG0lx9CzDYlnLlYC24FeEVWPZe2zhlbsy9T1rC4UtpVvKJrp3po/Z8tHfjy
	BIAmt2kMUlsv891DZtgFS/tDlUxS1IbYkh/3yMQDSjVKBNsMUoxpBCLP4LW5qXU5ytqD815LxSD
	wk0I6k/Yx+NaBiz/X5cuhXe/4w+3jcjAfJToHVHXNRE3z/wKZo3KLI+tsxh6p2EVvKuVpXyK43i
	Ne3OSbaoO5rAu2b6DUY994+trbU3qoz6GHdNxxQfd//uEpxYxrk4FIXV5hLDI7O8dJO2F1NRm6N
	KInmVW7VjkUTogP4pt5rap/2r3+YgU9NQfdeUxB/3WACEa6xeIICRiQJ/V5rCi8KwxXuAXKS3Rg
	LktRdJyhZIHG+LEb7pVHzvw9+ZJXxFYqK9xEDgAus0mkzIlfYgtlh8h+gErbAuI7Jwxd1JOllxW
	zXdrpHknmTki4rqmxoPXCNHwXNLwL479tBhtuaOFEt/w2QXNvhcQsRLGTY/r4XxgA/OUWM8bpGI
	djUNOlh3nEaFks+/thu1kCsh0Rk4k7FafCL+OilVlZrMJbcsmHf/0s5Wi3QrnMzq7b2g/FfWCTf
	IOHAqxCkinzpKaa1nUSMUe7kMwtPFTW0
X-Received: by 2002:a05:6000:184d:b0:4e2:157d:9ec with SMTP id ffacd0b85a97d-4e2157d0c72mr4593796f8f.43.1796919970654;
        Thu, 10 Dec 2026 08:26:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:10 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:33 +0000
Subject: [PATCH v2 13/35] perf cs-etm: Track sched out events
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
Message-Id: <20261210-james-coresight-jit-v2-13-981dc795deb0@linaro.org>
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

The sched in event might be dropped due to a full ringbuffer, so the
sched out event is still useful information if that thread is going to
be seen again. Call machine__findnew_thread() unconditionally as it's
harmless to do it twice for the same thread.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 016629325b3f..ff6239949066 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3037,16 +3037,6 @@ static int cs_etm__process_itrace_start(struct cs_etm_auxtrace *etm,
 static int cs_etm__process_switch_cpu_wide(struct cs_etm_auxtrace *etm,
 					   union perf_event *event)
 {
-	bool out = event->header.misc & PERF_RECORD_MISC_SWITCH_OUT;
-
-	/*
-	 * SWITCH_IN events carry the next process to be switched out while
-	 * SWITCH_OUT events carry the process to be switched in.  As such
-	 * we don't care about IN events.
-	 */
-	if (!out)
-		return 0;
-
 	return cs_etm__associate_tid(etm, event->context_switch.next_prev_pid,
 				     event->context_switch.next_prev_tid);
 }

-- 
2.43.0

