Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260568;
	b=WJGqOU2vtlmBFYbgTsKY0Yd5apTOzowWJ1BqnaTqzWJFULJRoSRJ2VggR26JkesMQ0Lc
	 xvl/gqGbYxxShOoAEFwIaKuugpTnOHmPYdmwk8Cz2b/4edo/jn3i1urkRQTuJ21ZKjKfU
	 eNt5ujw6eDoS2Nz5pkLwX2nEToENTF995Mp+zngDUZEe5sfFoQ3RFXFUcwtW0hFQUO/BP
	 fEv9Iet2uA4MY7+S1MiqQrcS5EtHwsPgqQWGozowKUfn39aoVOcWnYCtbLghOBBsNP5/z
	 lw8mKE/Z8zN4rE8A9mQtz3zVGtcmW8dWdG1FNnWjvipXnz8tkWmJCHTZvCGvjm0X9qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=lSrLTRxCVcB0Ye8mD++rCWfaHLoHxGHh0DwZMAULOEU=;
	b=yPCP0cO3g6JeppvP/XlTRK5bRA/sZObfHR34jUwsf2g+vBhC57REEDZqu34XF8SigOIB
	 QZEa1Tsm06t4SXD9vi0n5AM1AY478CNvM2UUUqZKI3MYX+dT5FIf4j+wYcLsBzDMD8MyN
	 yJEND2sbGfI9RhWeLodViesgPxM51w3/4rIsxOAkUO10oOcMXfsbEzMgrz0ZDilIZ7VPr
	 2idwn2SIO9kw2ZFrN91NROLHjDZA2yUEQ8H54nU4gVzZ5LCPC0CObGLlt/q+qePYNgWfN
	 ZILpPr921px5wLR7ZJHKViuW15WdosfRWZ0+C6vWRyK2JCmO7Rl0src+6gzbdbAGosw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p6JDIaiD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE4360A383F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE4360A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p6JDIaiD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so22213985e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260567; x=1797865367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSrLTRxCVcB0Ye8mD++rCWfaHLoHxGHh0DwZMAULOEU=;
        b=p6JDIaiDT2LVtgzBQSRlkyTnoV+DGR1JryqbhidWa8ZHxlMO7f9lpZhB8yOFbc8Nxs
         uOsO7EUsOpR7T4yP5R04k3pNKWidxAciJAcDjbblnBwmftsjApgpgHyh9I4qMRy1ZRsh
         VIiwz4abVqWLyivEI3s7FejHG+V1U2FY1pc/RsPfJdE74nYp9JnVh56HZKq6AYjLMIcT
         uSmLqUH6MjCq7/+0u6WOrm/o4ptYNoayQA/J5p06qF3Vyj2ULHmydDelzGaFXP/Jsvy0
         tQ+2+tL2AtuuclEnF/qmJmvE9WCeHph+0K9Warq13NrROY74FVw9FD6ybrknNJVMzVWK
         US8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260567; x=1797865367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSrLTRxCVcB0Ye8mD++rCWfaHLoHxGHh0DwZMAULOEU=;
        b=bfOKiLsde8lJWKvJRzS2FafXAOxxXsSOidlAVZM0AZBIOSzVVxy9mhcjoZ+gtZlznX
         5VpUlnkuZOw8QpYTZdSVkpK1WYVpA6igIXglqNp/X7rZSNRmKRsd0VxUqny5eBJhmVMk
         knzGMNa9YR8AxA5Ovfy4VN2jp1w7W7w44XKqadF9wYLvy2YaSbEOh1KS3qlBpwpLTTvY
         knHJS/LGKLSBRKRbSVZDGOZJvgVniQ5U7lZek49rg0rDOQH3+PkSBuWxO1ib2esvxknY
         civNP3/5uu10jOeVrs0LjAyMdJgVscHI4wjIzu/wL0MuHtc+52FDqdONLC4ScbHmB1fi
         j+ag==
X-Forwarded-Encrypted: i=1; AL+hErHC4ULJGC3VMRFlHmt0kMIjwd0q29jl4KXE65VPnH2w7J7SNRIDGRdjuKNT9Y/cU7ibbt5kcYijUrS3GwA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6H4Xqgo8KPZrCE3DtCAT90yX3Qi2+lQs3nHa3eyZuNVpR4bvy
	K2hmJLnPcnC3RoYTnbb9ySvNRwt6L/m418bQmRvuGxMgxMkJlZ/zfIh5e8Ty8k1G3HfiRGB/bZ8
	VWpxh
X-Gm-Gg: AZFdTZeYOBn2fGDvpLxIHDvrTX4Q7o1RUYOQbxdMre13rDUU7QTCjLdozxRtrrK5DKl
	4xiHB/2BDqfD4VhhDcTeScZ6BEht44Vct0jt33ObVeoPSau+BWl10ru/C8vC/Q4frwoq0Fpo0u/
	9fKVRvUult73mG5OsYMRSuwLGbZnclaK2PgaCMBDBayHSut4EBkcpBaJKywd89K68ElbzlsbK/b
	DHre0dSKf3XpoTnba/rgeRBLjF6LybzDzXW2wi1ww5lEis8Iq5Pv3/DtqfFv8H3t4tOjqhV1Yf0
	m0vxWWdQIiCE33bM2Lp0UxueD9B1XB5c9N6rSvwS0nGLvdQxHqcgUCwXQ7Gi46HcfOnKUz3aaLY
	0qqDYPPv5NmTKT9qVDfrrFOgZQkV9O9XltpvcTCHtqqQ+UTt5+ftY4OdCDlP/a1EZny4UnSYEOv
	g3RAz3wh7Ml1mbihFY7AUnwbfZSAlwjLirs1DZeD4uSehKAFvtNazicPF4OwFrr2PH4qBJRyso3
	VshNm44YdpgFlOgvQuZzkuwMQ3vNZOBDy1yZMVpYyx9POt9xUemBleI+/t1HmXBSveOzTIrXeKk
	shQP1qSRUBWpqwDv3up5/Bt4H7TVWp3r
X-Received: by 2002:a05:600c:3e85:b0:4bc:3a74:5cd4 with SMTP id 5b1f17b1804b1-4bc3a745e7fmr78248565e9.13.1797260567017;
        Mon, 14 Dec 2026 07:02:47 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:46 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:41 +0000
Subject: [PATCH v3 36/36] perf test cs-etm: Test decoding with a CPU filter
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
Message-Id: <20261214-james-coresight-jit-v3-36-ded477841da5@linaro.org>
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

Filtering out a CPU with -C means that no buffer is queued for that
CPU's AUX records. Test that this is handled by recording trace on only
one CPU, then checking that decoding the other CPU works and doesn't
produce any samples, and that decoding the traced CPU only produces
samples on that CPU.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/cpu_filter.sh | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/tests/shell/coresight/cpu_filter.sh
new file mode 100755
index 000000000000..2758b917acb5
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
@@ -0,0 +1,48 @@
+#!/bin/bash -e
+# CoreSight CPU filter (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if [ "$(id -u)" != 0 ]; then
+	# Requires root for "-C 0" in record command
+	echo "[Skip] No root permission"
+	exit 2
+fi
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

