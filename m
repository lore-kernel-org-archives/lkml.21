Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043385;
	b=JsyhhV4tkHGk5GgW0MrIzs+u6OJlnca5hgMrK87fCo99ZBy4mUe+cRqO9osiq3XLypv/
	 foe9c1YQjQFi9VBoppetdTVK90JaqpfdxO5IodTePq5qdmE+ha2p+/QdlbJ3aFhMj0COW
	 AqtzEC/VDhJBCCEO9XmJ9oRx37udgzgoSJMHzbb1ZQ9/xjggIg8/Zv/pBoZhpIJQXQisG
	 jkxe2guVEyVd6vfrC8P9F+i8qjpewxzHwcw1VdEqoy7uhNPbb+J5Gt3XdV1dinYFQ76a+
	 vvLAbVzPbh+yquIr19PQUv1gdPnjuJCPyCfVzOQJk3Msnpc1l6UekQol/+W4PNkVO2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
	b=eQWUQZ2vxWxSlFNWBIN9wwMED1qzwyJSWY2vBGunULY0zj2PnX5uRk52s+f2/n8DZt71
	 FijC4rz6dYRHtTqBqW7o/LZ+hRh0G3Tls/pgNBurq6yKZbNAfdfvzQQWxfUu8NQM2/inF
	 Yhys89ndbaofQgRJAJ8mvdiHDjrH1wSQGut+1N49c4htyBcVTJEyAhb9dKaMokQGfyx/B
	 Bv0JwGXWjjyKJEbyjw9/yATN/1WXnWUAyuqG7wIHo47QkkO+LNtJuyozoXGc9t1G1Tzeu
	 JA+CVuS3jBByehoWl0UKpRrND+jScErvji9DT+sxIWT/PpVTtkrtEoDCFVQNtzmY1jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=boPkTMsW;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5072E60A382B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5072E60A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=boPkTMsW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso80058335e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043383; x=1796648183; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=boPkTMsWy0Co6eEltUHJqJxrVf0e7TJungvLHlG5XnzyGrFzb5zKfg+4ZEl+VuBq2a
         j4A4jPFBKuzO0fCxMiFCtzLUC3V/cj7SWwUfOOHjcdYEW6+zvk9adWNRdl5a4OaaYSqv
         0ozHEw1/NswBm3ryRSO6hJ/Ti+bsWaRbkexTGBe243Khjwf0y+I9sWg24EaEqSPUJ1Ab
         ma8cckbxOv9Q/TQs0w6/v8G9YvoL/WZqVAsKAD7n1lJWx8eK1bzG9MbI0cjwN49DRfQd
         VM/WAnpUTmV3B/LcmpPfYXYr5OyQyKnbnH+EcSTUu9fVAA++1BudGbUcmRiD2+/hMOhW
         093Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043383; x=1796648183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1QSb31p/Oi0Ol4yCEQ0wSUGjt3sXDxBet8NmwbGEgY=;
        b=Q4VTwF5PMEzcs3HMoPsS8i/1AFkhAzslaTdSZPHdlDV3S19rdfqZpAeob/So7P64N3
         llrjD0O8gmSeeDvTSifKOxySSZoRhPykuCYeAstjZdPTd+N7b2MHxA69hoF8MttxIrpP
         Ia+XU4ZFCpLz8uzTtzjZhprZOQ3p79taAKkq+/Y14iDp7xj6BRvDlSzTqU9vd22005Mo
         hEC8nY6NAK+Gicekgm2l9LpNkcHY5/N2GYft+KXVSc3g0rcHLaJI6BtCiTS7XbKLREvE
         bBQF0+7oVK6W0mUwCYjkkTpBX4M32H1t5bzUskORouUA9b5sPljeJ//UeFzQqwnWRXvv
         PN1Q==
X-Forwarded-Encrypted: i=1; AL+hErE0aMLNcsDMOz0WDtptUH65BDYdY6Bk6Oqfj4utT+NOZUugAFwPNZawUeiTo+k88s33Hf3Ndy2XcCzug2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ld4LnmEtvr+2nf0q3+sPBZM3+Pb+rvCvB85R49PB4Rq0JgrdX
	xJYd7G/JJjHY2r6nSY7EVLPlBwPvVOYy9k7XRAmSFmoTQ1AQauU+huM/AxziP+MsS+I=
X-Gm-Gg: AZFdTZcrENHp/JeTTG0GNXixxcG8F0ALwqrnV2AF9VQYbrWYzpq0oxUvLwEiSOjG6cS
	brLRGS0ayh4BCP0YgKlLlpMdcrchQsq+GCZlfff1JOqQT2/ZK2zsRG7rvnlfyAHylBF6Y9kC3S5
	Acj5YGVYDOFbApQheKb+FJh7uOaR1U3w/+Z4Cy5i5ATfmBXNwvoCZvAWrGvZ5cCLypdzzguxUfl
	gEzyPNZQR6PWm/Q4+mqpSm01TJDvpCytsZnjzvwUyIVCnAH5dSU8iLliJwIFkXh9r9lSEea9Tp3
	+CG+cYxxTQff+33IduWWTjGsp0IP2/vvXB1hezTQNbynyi5FXanEkl2tXZ6fvAIFpdezjmtpQpU
	XPOyUe77uHW1ofyfPtPBto09ax+RFl8jMuv9tho3xoIDVXO7yYeXXCEdXKAcc+1YNqcDxYUDyBg
	5l1pzb1iXWNPftg87SBLbgKbyFwQSzFYg8mg9bBulXkIqa2f0t5xWfZbhVxcQnTGN+TwG77hI4T
	MY7vrzVmNSdpq8qvuSyXOMihm+lqD4cTp1cJnyVXFzdZtiPMqYgmHpXQ/Jz+xY1erj1Jrrt9O5r
	57faPSXOF4u4BgkpKYkcpbSFGIKMcenoyTwbC0dlclXMzHO9/ehdUQ==
X-Received: by 2002:a05:600c:3547:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bb888098bfmr680328275e9.11.1796043382750;
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:22 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:31 +0000
Subject: [PATCH v5 19/19] perf test: cs-etm: Increase snapshot size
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-19-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

AUX maps require at least two pages, so for machines with 64K pages,
128K is the minimum.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
index 236c4160e480..404317c2b96f 100755
--- a/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
+++ b/tools/perf/tests/shell/coresight/test_arm_coresight_disasm.sh
@@ -48,7 +48,7 @@ branch_search='[[:space:]](bl|b(\.(eq|ne|cs|cc|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al)
 ## Test kernel ##
 if [ "$(id -u)" == 0 ] && [ -e /proc/kcore ]; then
 	echo "Testing kernel disassembly"
-	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,64K -- touch $file > /dev/null 2>&1
+	perf record -o ${perfdata} -e cs_etm//k --kcore -Se -m,128K -- touch $file > /dev/null 2>&1
 	perf script -i ${perfdata} arm-cs-trace-disasm -- \
 		-d --stop-sample=6 -k ${perfdata}/kcore_dir/kcore 2> /dev/null > ${file}
 	grep -q -E ${branch_search} ${file}
@@ -60,7 +60,7 @@ fi
 
 ## Test user ##
 echo "Testing userspace disassembly"
-perf record -o ${perfdata} -e cs_etm//u -Se -m,64K -- touch $file > /dev/null 2>&1
+perf record -o ${perfdata} -e cs_etm//u -Se -m,128K -- touch $file > /dev/null 2>&1
 perf script -i ${perfdata} arm-cs-trace-disasm -- \
 	-d --stop-sample=6 2> /dev/null > ${file}
 grep -q -E ${branch_search} ${file}

-- 
2.43.0

