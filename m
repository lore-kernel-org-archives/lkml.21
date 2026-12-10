Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919998;
	b=v4Afjj9Q2kmwtGO6nMVo3jFdtrOfjck771nkKMt5PdyG4NY4qyfpBXsiK00CHTMhvbd/
	 2DfbX9EXo+FsMtGiPXcf7X+r4fpOhrz0g+Zq7z9LdvZI4f185Dc2wInhs+WMykYaYUtT1
	 AM0pPMlwTscMfCM7fZB/vXGPKhtYbjVV85hZTigc45hsxkwIw3upMHoZBHY6zeZRq2MIw
	 V71t8Nx09GWqBWnTptgHQ+WqcEPzfYRWfM6uCVd2PKw+r1Ywd9tvbEzIBzwYyJzpmbDTW
	 FT9iX/DZ3NplVK8DnA7tjogb/uT8uaqSGLR/cFmLyXZb1/oi2P0mBkjwF6srcromW0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SiqY0w/xymf7iq/l61T/GDgXYAk44ZwaGQvD7Af6u2w=;
	b=p02/gUXDK0hcwncDzZEeOnrimeRxdIDORyqQhLVLzpUMkbvOq+jQpccLp53IqYtmrFsu
	 3rcvRVei7Sx0AEA39ndMjlqct41FZB6qL12YlZTtfdSQ0DaNIj7eLKQLwcR4g7bDbLlUv
	 AYsaWtruP8TY7wsYDlUFZVIdlYcX3WGg5qKVmRDbcJQMCndQDMUQDQYM3tlrRdbK7ulgj
	 Ig7SCh5mdotGIUK1BUVUXh3Jspriu1hKE+F3oCrcRYT1HE1BygM3bw1I5xPra+ZBVfKUS
	 q1zVlvxIN39+c4tdLJuFaDN7/K+qeekEn4P+roBWWonOhT2EfUcS0zWTHJpsA/fi/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A9XzTCen;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6106606B545
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6106606B545
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A9XzTCen
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so712998f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919996; x=1797524796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SiqY0w/xymf7iq/l61T/GDgXYAk44ZwaGQvD7Af6u2w=;
        b=A9XzTCen+s+jS9GNb5ZJc/xq2Kv4I++78FAgyQ0SvvFCmAzGUQCjTGN4fbR3M6+cpU
         In3qoyN5kKgIE3FofBclEcLJjYi9lknkQF+on4TTTQ2ApeXi6+UHnKrcfN2RNYbFXaGv
         1U91DMP+mtFzJWuoPGNjpuRigxHKBnuWtt89s8xweupZWfFCg2taPlMDObuaZJZNqE52
         jRlCU8j3uEcu1pLuQlc3NlpmbCM4y6QNLVD9CsPTuHGdX8rhfuZBkHA129vSsKXiJGTJ
         xQ29asPsGmlLB9656MYfdAbHGeSTWiatj0PN33HrtXEQOHdLeOu8YpEsgwa1BryrOAKD
         BJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919996; x=1797524796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SiqY0w/xymf7iq/l61T/GDgXYAk44ZwaGQvD7Af6u2w=;
        b=w55pAz/yQj/HmLZiRnz+khXKjbSMmR0RJZZpg6YhE7ZEXNFH9hO/UmCjZBAD+NK3Ti
         toUW+HIN83+8s2VZWqqul/bFtWeQhlmskhLbEd+Jy2ke6QRx8PZ5Ml5WYRuGrWOm4XCa
         9RQMPP2D+qvetgR7mM6tR+1nUpji/pJD4y6ur4eY1mWgXKO4htcwoJ7ZEXd3dNTlolE8
         ngwgyGNMkUn/RbVIw1iz49Ouuz7q+fmDOd1AJGNqPu8eVFFTgykLD5aOUguSc+nuyZIl
         9ajWt0pg0hnG4YQMMYj0OIT4gcU8NYb+Z+uBwW8j+I2Rqdpf4JCw38cOavttOqgR8+zz
         aHpQ==
X-Forwarded-Encrypted: i=1; AL+hErEN4YjN+gGi1YUUm0obWQGpp+Wg39TvMdmK+jeScf1qo3gffg7LWhE25basnbtURvnYik7R1LJ5UhuTWgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkz1CyLOQuwlTIdy0HbQt2lQJ2+8DO06JmdckQ0sZv97zi+70r
	gskZXc4iR+sv4GIchUCFH38vMgi2mM5pHR5SG7gGv/DQgRop3CGqOmu8q81H2D1gpKk=
X-Gm-Gg: AZFdTZdk53+zH6+PuoakBDADJBaajM6x3stulD7OqGaOt2CR7JN6EGzfphkmF10NcIX
	i9J2NuZoKl9J3fvtg5/HpUFc5RPqLSwbxXB27gYEwVsHuWL6533libw2XS/as2YTQxY/WmD72Pr
	xzDj8o39BcQH4XIrDyWM9by6o6MpjRO8KGAyUQyvLZtGy7lUurDlvLjZTxx5p5Esa5/CRRIfUJV
	hsPo4+Lezr5dlbqxNyNeZMELSzy9dlnU9QWelwbZ++wEtOfeUjWZDUhQ52MfwWbTJp2KwJ8hPJ1
	sORnJOk8o8iLgTz+l+0+hCKeRQiixMDLciuR89cV20t8E346tjEPGnAIj7+0UkRNpZPt2xr8lXg
	jUPiFKpVRGVB9jnW0VDSHf7Qx8umm1I0i74xgPgHKPFj0/0iz3+8QHhIXMQH7hGDbvzxNin2Llj
	uP4lCuhExwsBdU5ySR2GhPWXRgIFzDVM2xxkMJBvTWds5PNpRohzsLI4Yyef3g+Tpy4kxVAIxsX
	CX7yYIsd28tZ/M3xX1qGrOWPM6V0yTtbFSeYvXeJpT4F5bK19REAuiELA2u2mPfvBEAbVLTawdz
	sLoc4TbiUHz18hXS5EGJOoRGgnCCBBhQ
X-Received: by 2002:a05:6000:4513:b0:4ce:4963:cbdd with SMTP id ffacd0b85a97d-4e1b868094cmr4027290f8f.5.1796919996180;
        Thu, 10 Dec 2026 08:26:36 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:35 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:55 +0000
Subject: [PATCH v2 35/35] perf test cs-etm: Test decoding with a CPU filter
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
Message-Id: <20261210-james-coresight-jit-v2-35-981dc795deb0@linaro.org>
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

Filtering out a CPU with -C means that no buffer is queued for that
CPU's AUX records. Test that this is handled by recording trace on only
one CPU, then checking that decoding the other CPU works and doesn't
produce any samples, and that decoding the traced CPU only produces
samples on that CPU.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/cpu_filter.sh | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/tests/shell/coresight/cpu_filter.sh
new file mode 100755
index 000000000000..5477e9b88f8b
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
@@ -0,0 +1,42 @@
+#!/bin/bash -e
+# CoreSight CPU filter (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-cpu-filter-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+echo "Recording..."
+taskset --cpu-list 0 perf record -o "$tmpdir/data" -C 0 -e cs_etm//u -- \
+	true > /dev/null 2>&1
+
+# Only CPU 0 has trace, so -C 1 filters out every buffer
+echo "Decoding CPU 1..."
+perf script -i "$tmpdir/data" -C 1 -F cpu > "$tmpdir/cpu1"
+if [ -s "$tmpdir/cpu1" ]; then
+	echo "Unexpected samples on CPU 1"
+	exit 1
+fi
+
+echo "Decoding CPU 0..."
+perf script -i "$tmpdir/data" -C 0 -F cpu > "$tmpdir/cpu0"
+if [ ! -s "$tmpdir/cpu0" ] || grep -qv '^ *\[000\] *$' "$tmpdir/cpu0"; then
+	echo "Expected only samples on CPU 0"
+	exit 1
+fi
+
+echo "CPU filter test passed"

-- 
2.43.0

