Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612331;
	b=D1bRy7Y4cQT6nK6BGe1224hfKER3VDnDn3TvXH1jsQHXw42PLJjx1fSHL5f4uhGYjZpM
	 hdKIJPAsScojSEkd6CMgb36LJBafD5hT+XDb6PQ0iqOTnlJyH6AD9c5XUGx5eU9s0U/5l
	 1McRSwHUBt9mH62dM6UbDeF02mSc4Xru5vtlnFs484aTEFO3wT2cF/KOUtKWT7yfUl6Px
	 g3DaAGdRUSOPavojq++m3NknzLUPYRrVd0e0g7DYEHoROUmpWlsUncU33NwcLi6oYecet
	 5c2KY1PBDXchQcZ1Y+Q3rlxnf24IbalBwtWkZ9h1u4apTLrTUHga82iliz1tTv9yW4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
	b=C/SwJjDHbT3DuwFuOrlefHSzy5lw6DTCIZ71uKR7ZXeuSYgm+E5bOeQeHYXhktyncuZ+
	 8XgQJ4c+2ocHU5cR5xH1nl4YZz8ju9dIAjYZMglBscUmXV2JFIH3rwLDnmV065d9/9OUt
	 Xq5fvcXfPFETvRAiG+C6D/Tz0oOuk25iDqYCI7sTOnGEdLkdB4+V9wsXwcsQrCcG5Cy9D
	 /N6GcgX5NQlhnDYe5fQKV5ABLk6qBdPGyn6zKrXbdx41pkOcm0TYWW2GfQdl8ttoOUAoW
	 Axv3syUQFkJQHyHZXXyDyyV2dGHZ1W/uqXliQhXYTxjfb/BQYtuL9QGTIBoNT11dUKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDC3cex0;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE17E606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE17E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDC3cex0
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so8458999eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612330; x=1797217130; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=MDC3cex0DyBkdYT0/1+obBTy/uskaRsiTnsoU5AaHdyOSUc6al1PAPLydJicONkStb
         RIvx5f5UIJ/Ry0eXs7Ij47vEFrhYBEOU7HEJ9eIGE6owjv6SnF/MM4b8epsFTzaxcDfp
         1Dr+O1NEw9xSxrg7Bugr4Ub4Q0jeiHNSdhtFV24guBz9pEtPKQ33d4QauRyMqM2DCb3F
         YByJpmB9zWsI66EZFRIrm54DkRU4fsjtgGFtR8VWrEx5UVlcOqRwbCsynz3Milm6nGS7
         M/82tl9MDSMdj7TYT0vEsKNAxOV/3jya8LFy5DLMTDk6pQj/7QidveL7az64yJEmbV8b
         NVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612330; x=1797217130;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBcexOpFqZBEKUiaXH7IslGaR/ly1cvhC4X2VjlpPwA=;
        b=yYp9AlOxNASzfBg0JJdXxUNt7tO++X3upLyWzvtnuwz2RUVZx9sHkOusLhz/s3hiZD
         42zQF7vGqZBrrnOpOXByfQg9YuAcE2kFDVWDPGyAKu0wt6dqcQqOGPQ2JSMPUJwE32y7
         hCrdcHwI5orNEmBDBspoJH5GrIh6c05erilgjTO6qKi6h6zTNYCDXxhzonVuJPSTHow5
         MS+0LrMZW5yyAgrGtUVG/36GfOQkLq4Mz1zhm1BHwbLEJR8EoJHELZPOmSa33kO8o/Vl
         3LkHnaSwStzEcouLQVXoXQVYgheBl0kMhHM2cd6qmzBtGjnD2M6OFMwpf9sLN/0ckzXS
         wtmg==
X-Forwarded-Encrypted: i=1; AL+hErHzHIEJkb7uCf0Ovw5ifXPPN6c866JLhGpWDzqfm2QAb2tVBuN704PkBgikzCEwOh5fiHpM1QHHaJ+cEkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6w+COq+i5mNEEK4TsF9eGzTyCCmJm2yvSfKpfUNbSeHf+9Oy8
	PQigQ5RmkGoFqykzmqiCzjQhHTdc2Sjt0Bo5Kr1SE6KmIqu24yJRDJtuFZe4+VbsHaOj8G1L5VB
	gIPuv4/0Rjw==
X-Received: from dyw22.prod.google.com ([2002:a05:7300:8816:b0:36a:16ac:9308])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:2a16:b0:386:2184:42a7
 with SMTP id 5a478bee46e88-387520d0570mr10470268eec.10.1796612329530; Sun, 06
 Dec 2026 18:58:49 -0800 (PST)
Date: Sun,  6 Dec 2026 18:57:59 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-4-irogers@google.com>
Subject: [PATCH v2 03/16] perf test: Use absolute paths in common/settings.sh
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

common/settings.sh checks for ./common and sources
../common/parametrization*.sh relative to the current working directory.
When perftool-testsuite scripts are executed directly by perf test
without a wrapper changing into the test subdirectory, this prevents
parametrization files under tools/perf/tests/shell/common/ from being
found and could source untrusted scripts from ../common/ relative to the
caller's working directory.

Anchor both the directory check and parametrization sourcing to DIR_PATH,
which is already resolved to the canonical directory of the running test
script.

Fixes: 241f21be7d0f ("perf test perftool_testsuite: Use absolute paths")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/common/settings.sh | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/tools/perf/tests/shell/common/settings.sh b/tools/perf/tests/shell/common/settings.sh
index cba1b338f96f..9567a5a65f95 100644
--- a/tools/perf/tests/shell/common/settings.sh
+++ b/tools/perf/tests/shell/common/settings.sh
@@ -92,14 +92,15 @@ fi
 
 
 #### test parametrization
-if [ ! -d ./common ]; then
+if [ ! -d "$DIR_PATH/common" ]; then
 	# set parameters based on runmode
-	if [ -f ../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh ]; then
+	if [ -f "$DIR_PATH/../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh" ]; then
 		# shellcheck source=/dev/null
-		. ../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh
+		. "$DIR_PATH/../common/parametrization.$PERFTOOL_TESTSUITE_RUNMODE.sh"
 	fi
 	# if some parameters haven't been set until now, set them to default
-	if [ -f ../common/parametrization.sh ]; then
-		. ../common/parametrization.sh
+	if [ -f "$DIR_PATH/../common/parametrization.sh" ]; then
+		# shellcheck source=/dev/null
+		. "$DIR_PATH/../common/parametrization.sh"
 	fi
 fi
-- 
2.56.1.915.g69d5ec7298-goog

