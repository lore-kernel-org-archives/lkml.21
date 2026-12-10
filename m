Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919966;
	b=Ot3pzqH9TtvaXR4EP77f0qH+6pcHc4mlQfu2aAFLCu2BG5IQrAXwQOhxZdhqicF77Z49
	 kw3Es9syDgtnlLC3ZCrEN8cLyovgNrBKiq7n3GPrq1z3EpGtGtFiCg7Pf2Xt3wRMTiLrI
	 ofkM6uda+adbf2bDhDoh3FEaq35isJV5x8ssUQm4cEXsRTLAhsL7jIV3A5NB16032IUoO
	 UDHOWNTuHarHRSasLGZk7uOfxST2lsa0SVM4nTPXwm+IWCRBz0268wa6pJQAmHB8JWI6p
	 TKu/E4/uAQlLDotwG++2qGaaBUOFnLRJI0Q+xa3USgnno1Lv7dlSx8+eM3cJdA+7spA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
	b=fOoGQRp+7OHGrbdOgNcHyYK+gAh3CIK1VtKgBlZnqhg69dtBQXJLqoE9KEO6QT12/WsV
	 aNJDMKTbhbI/WRWgYk66xlSkgOJmehGeAf8vn1A3gtC+0Y7XxZyW2LPgnaYDRYduRbjrM
	 tZvWhIX0uN3rZio1U1SK409aMuFZNC37Fsfd2AFYhHLGKkqn9ZslqCd/ynxWU70PA6FSh
	 U8ivvt3+TdDxR8ASAgEfNf1cq5uLcOURBkHGS/4vWIuh82x5hw96dn3llL/Ym72o8dX+P
	 rTP2Fbnga7YK5/VtayMB/M9cMPADIQFB6QVSj0UpmQ9h9rMQo5L7+oXIRPH2xVFCO9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjqFZOmt;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A021D60A2600
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A021D60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjqFZOmt
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dee593f18so689158f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919964; x=1797524764; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=AjqFZOmtjPGLUviuGA5Dr0YXsMEhblFq5IojOjyHxyc0g1KmeBLI7LJcv+dntY23po
         G+Nf065P336/1UJS1wQANG5VkcQMHRMaiWzO5ssst+MwyaIoebXfgHQEbT1i5myrfeJE
         uUK0IOwK2WuNF9wxfG62/peqzwX8HdxLYjNtSa0Eh2ByJTj0W/gsoAhi/q6UFqLqyK1p
         cu2lwZWMZ8I672Ty/l5C9j2ZsOD1JDCOwDZ7NDT3AgQ7aaxl9wC6sCU1x2ZPOkTQsrFR
         jodZ+ht8cM/oR9FWOCIKzHn3RXg42KieTV1saNh02PH424UhevhTLGX5U/+UoROURYsw
         6DxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919964; x=1797524764;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AyozaKRNPAMpfQ1axel1NaKI0Lxqp1ou7oENRlVfLU=;
        b=JYp6ZnrVu4NoZdlEjytINR2cBqlmHdYjUXvLbSOJjMXe1Oc36sEK+xekrlEqOn6v7S
         3OZqVuXLSK3xI+sDAhORvS8HWMGKLQtHNeyi6Lbqd4XC8VSin6/3PjsfnbjkCWdb5Fam
         9NnZxqIzmeCSUY44zgq47hvF8hJiq9cRYHLE1zNzvnw2tdahCg9kxpJicb1J7znAI3yj
         9NL49Pc99K1N6iR/IJvRELin95Spx5aPCS3sNbgNxKoWG87+Rl5wQvRDlpfSHBGnc+Vf
         2DF/LQKLtZpGLu1x8hod/d/f1sKuecawVMfy8CLHQJtbBwDmliYO0/RHh/NoQuTI7sQl
         VigQ==
X-Forwarded-Encrypted: i=1; AL+hErGDBrIXufyZ1XFAXCUBWtj/cWHFSYM58UfATW2ZfW1tfWnBsQeX/OaWlB/P3RQqxlwh0pfDZ1AxwiX2yc8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzGlqYic8lSaW5esoHCfkOHnzP+Lagm8yUdy8yxVokKf8QZe1P
	tSPTobyq0p56ffDe7EZzKPyVdDPkxbjnB5VEnwiHG3RxuPxsAztGXrJOjSGmoXcDWxM=
X-Gm-Gg: AZFdTZcRvUyQ6WjYoUlU+eopQ4IjuguyVZQ9ubHth4OC0gnwmILrCQkZFooUVUBonZs
	rku2ogTADz6hyPXipWMqxdmcgTM/kYY9OnxVFY06+O/xXsAxRz1DO1zQMSSHjYr/xSmsxlcEow+
	HaVrL/Infkg89S/6EQK6PmbxBod60vU+n3VaShFkBvFYv51tQNimEwKwjzKLpXG9O7Qd7Ouy/3T
	Mxi4duz3D40zVZe2zil05/48Xv1qGRDEk95FOU1WJ/yp+JIODq051uUrpZJ/f2Hv/VzghoZv3FO
	xS0nlriSwXdhdRpgzJS41sfJCdNcqKTTFm0VExSwn8MABQb78PSoDE21KkjJSlvkcrYx5UlfkwB
	dJSHH4cywzIAFBpPH8nj98T1Px/TBslkCaSO+4Vri3EWrOO/FAPGjscxk4pF/eYDFJz7w6Lc9/Y
	02gx/5BvYR2urQgDw07kMN/NV1EQaVxrKhrfas9flnzDW3f9bcklG+2B1fikq+szbMDAU+ETne9
	7tMpeyX7qKp/lPQSm4imMXVqyOyeByLvQkYDnzKn9giG1A5+ieaCSTjWaVqMUJZ6VXoJA6BCE8H
	TMWgaYn8MZCq2q0PdFEX9yVKkL3Kuke4YaWX/CXLcFYNW6qvKQ90JA==
X-Received: by 2002:a05:6000:1a86:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4e04940bbd1mr11578720f8f.31.1796919963978;
        Thu, 10 Dec 2026 08:26:03 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:03 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:28 +0000
Subject: [PATCH v2 08/35] perf jit: Add name of clock in error message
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
Message-Id: <20261210-james-coresight-jit-v2-8-981dc795deb0@linaro.org>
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

Use the full name in the error message. This is also a valid form of -k
argument and says exactly what clock is needed rather than having to
work out how these numbers map to clock names.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/jitdump.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/util/jitdump.c b/tools/perf/util/jitdump.c
index 8232c58d1101..594bd74e4524 100644
--- a/tools/perf/util/jitdump.c
+++ b/tools/perf/util/jitdump.c
@@ -220,7 +220,7 @@ jit_open(struct jit_buf_desc *jd, const char *name)
 	 * validate event is using the correct clockid
 	 */
 	if (!jd->use_arch_timestamp && jit_validate_events(jd->session)) {
-		pr_err("error, jitted code must be sampled with perf record -k 1\n");
+		pr_err("error, jitted code must be sampled with perf record -k CLOCK_MONOTONIC\n");
 		goto error;
 	}
 

-- 
2.43.0

