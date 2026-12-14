Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260563;
	b=XMlguaODw57kAXyvz05RjqnTt7/keOmbsEf4Rup8Xdvo17UH9qDM79nt0mo5JGC8R7iG
	 lKI5AiAzAF1o/q66B1rXCYvOMpJdZcVDtHSNjEtnUOzNpEqwz3QproF2MWUQArnGf0X+Y
	 V9y2bTda3mx95yyUzRePm0CmHIf7jTmZo0gzsu5FnxzdYMI3NRbJy9nc3Je/HfCzjh/E7
	 5lCfDcDwFR+ugfnT5a5Et0XMPzjqWfEz0gmm4sQP3inRZHON9z+lxb7xqSzF0gWtkL5Gy
	 8GyZtqaQLQFJ53zvmWfhjaMFMQrwXmeem0RS63eOvWxbifYphzb2mPXPF6DNzHQBN2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9NtSgO50iTnk+Z/I64R+EqFoOri7Hv4/z7ssWj/iIT0=;
	b=YyYj3sQY0TeTqfmyER6h5PLEjggnTBXtPvlvvOmhGCyXumEfotrA/DrKWL57IaFUaEQ1
	 Vnu9phXtQxKXhHUUgXlzkQoPhh4wlsZ1B87MiQfZRtxzQiimemH1kNS8kPXwRlzj5w6qU
	 kIFKLg4nZZr+1TXX51Gqzc0aoB4QN8K1nk/82Dflck7jrFVqf+cX7bEkrIHd2xqa+llk+
	 CzcbVyQfagV7XcDCj8VxsJKSCoADIGtNzWTTov0wwVuDdx5VOUUGejC2HYvqgdnqWRncG
	 cNwnDmnsFvd6zsi6mE/qQJxmgxSUJXD0qZXb/2818x2+0msERcIfAKJl9DbX8u8adKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbyxmMVX;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57A9606CED1
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C57A9606CED1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mbyxmMVX
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so15685065e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260561; x=1797865361; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NtSgO50iTnk+Z/I64R+EqFoOri7Hv4/z7ssWj/iIT0=;
        b=mbyxmMVXzOY25wBkhQVjZjztGoMVM7n3bwG4wLVhgw2s2vuqEN/v3gjhI8ozh3pocA
         wys/rqyYMIzwNuSArBH41CujD5Gs034Nd/wgN9m8/+9cGMX+c4q7BxxMAsfV2KVuquEs
         CZ8is2hZ6STjzeXtBcs1YY4aseUPlD7bGrB9sORytAnyOkO2ILa6TgWgOgWMC/BXK0SM
         R78eDTHJmSiWzC86llv555W6RbdHP9oPZ7GFTve1hhHSSiOjxkRgejS2OKHk33Ddk6XD
         Q430OqCOUMEgN6SIK+CwJet1pm5vJVIG7N23jP9IBsI0sZv2Y1EuWSX3RN9J/vHaJeXe
         O9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260561; x=1797865361;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NtSgO50iTnk+Z/I64R+EqFoOri7Hv4/z7ssWj/iIT0=;
        b=bDDSmCMvYT+6e/ysZlFB/yNGy8ezYDsDHVtt9lCGQJ3z05Fj07J/NqM6LhPPdPtk63
         87JDGGd2KpmLTena4sROMTkidRmaKu3xZM4itOVApyq5P/6rPwf38ZPV+1UAECiGECcJ
         GJfEu9aNOnC7UHv7DByoDey4PF1kK3I7cKW5BaSX3olO74gLd5rTJj8nRudEzET5H5h/
         E6GBZcCQBmprOJV9bj/AwinrRKJYPiwuWukFTSukXH1fe47dqGStBOsIiehBSLxDwyls
         YXFwZShisP3f8PtAmuh3+e/vWBQZy8xBefomwj8EOQvpMMkSXL+s/ColWwzhkvieM6GV
         C3Og==
X-Forwarded-Encrypted: i=1; AL+hErEOYp+cEuXZfYfXGim7cLqojsugjUA/L8BI2Fb2S/tdnOhHnqmhd1Hk22h3FR7GObS7QiFDXW8EGIldZoY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gAz6XJtV8lMWxWUoq2wwNiRYzgrYwuzpQxHEjazN3+d5SwGIY
	xuUEqid1HvHAHYxjOXXodqWD/ez2wfBaZ8/fVcQsLAyBq0zDhozzz4UiwsxhgRAi1ZY=
X-Gm-Gg: AZFdTZcU+Tz4ybebst1dOcTetta4mRusxlWFAUZvDTBXJyjAdWDeYZ7Moue6KQMx+Tb
	4eZb+WFNauL01DMRe5hpLys3DiyCJYlopid0mK01zaC7AU+tILmAMp9h+cfBhS8fDxdudvYetjD
	31v/xy9cTsknT2/TofFspWobLcKzF5tNcCo6wbJp/N3XyDXAAfTGcXrftrXlbKD3A9sKCJx5IiO
	3NYBSRE1RyY3qj17VzFlk+sCfEGVjIIkjFBAC5lXyWd8u6UOBP8/xf3ttSqY2t1fIKmaKas1s89
	4dG6GNBADo7WYjJpC8FPFugKR3sTGFsbEGrbA/b2oZSWxyz+f5ZyU7EIfOOfUzMNfqbeIJzBoqr
	C+DT27/RxlXCcujXh6cL0Evvc1TafvXQLlZtVBxyN5l6wZvEgYVtQGaVUuwvK2Gc0n0ywHZKQYs
	fYLx0PhkaJ6QpMRW6n8JFmyz1gOVzpXzjmF+mMDo1WETSFOb1ysCT6IT5mdKvKDDwiSbGGNFRv9
	7cLkFcsPXhd4okhJKa8YzQ9QRfSWT5H48Z8k/gGpLA6UysJgAXq7sSVUA1/cRUb7wsqWyH4g7Xx
	hRdeJf7DsXU9HQsDw/GxH6pTTqCLQHzhQjizrLmCsjHzfRKiJgXD8g==
X-Received: by 2002:a05:600c:3f08:b0:4bc:3b44:deab with SMTP id 5b1f17b1804b1-4bc3b44e488mr89707335e9.29.1797260561218;
        Mon, 14 Dec 2026 07:02:41 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:40 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:36 +0000
Subject: [PATCH v3 31/36] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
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
Message-Id: <20261214-james-coresight-jit-v3-31-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

This test only runs on systems without shared sinks and doesn't do
systemwide recording, so it can safely run concurrently with other
coresight tests. Later we'll add some new tests that only run on TRBE
and also don't need to be exclusive, so do this now for consistency.

Make it slightly more robust to race conditions by always recording the
workload for 1 second, rather than sleeping for 1 second outside of
launching Perf, which would also include Perf startup time. This should
prevent a failure due to a slow Perf startup in parallel runs.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/per-thread-multi.sh | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
index bace76cb6a51..0040c59fa0a6 100755
--- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -1,5 +1,5 @@
 #!/bin/bash -e
-# CoreSight per-thread multiple threads (exclusive)
+# CoreSight per-thread multiple threads
 
 # SPDX-License-Identifier: GPL-2.0
 
@@ -17,10 +17,6 @@ cleanup_files()
 		kill -9 $parent
 		wait $parent || true
 	fi
-	if [[ $perf ]]; then
-		kill -9 $perf
-		wait $perf || true
-	fi
 	rm -rf "$tmpdir"
 	trap - EXIT TERM INT
 }
@@ -51,16 +47,13 @@ while kill -0 "$parent" 2>/dev/null; do
 done
 
 echo "Recording..."
-perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent > /dev/null 2>&1 &
-perf=$!
-
-sleep 1
+# Record named_threads for 1 second
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent \
+	-- sleep 1 > /dev/null 2>&1
 
 kill $parent
 wait $parent || true
 unset parent
-wait $perf
-unset perf
 
 echo "Decoding..."
 perf script -i "$tmpdir/data" > "$tmpdir/script" 2>/dev/null

-- 
2.43.0

