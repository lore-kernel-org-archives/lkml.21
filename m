Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260566;
	b=WG85dYDbyuVdOXpVMI4l2Q5LnjwHM19wrX248K4oGA32fLVaVleVRGSnQjbR3uXid68B
	 SHdXXqUlHhE/du1jLaYT/PoD9U2xndHdfEAJdPSX2ygmiOqWvKmtrmBRztp0zBpfQBYHq
	 wrZUFAGwozHWnJUy1luk4xEKXUn3yI4Ruxc914UWqXFy0VZsTyM77eCkZQw/hH04Zb86d
	 758eRXnMgMzv7+dI9ShHp76imLKt4Ml8Epuh8xRhrhXeEv7RpKfR3SF+KkH9lB/pyAWhS
	 Zm1nbKO1D14GlDt2TwCeAC5mTVMUEDnzUInQLcv7F7WQvtUMBSVFV1rUxP37tpysJyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0vc4uwIyt+2XlN0wgzGQl2N8qhie25hw8P+Z5xdqO/I=;
	b=xIga0zPrTW55tWe4CPxC8M4/skAeG7nmo5V7AcbwIkgvAro5756LzkPerUpiQ6fuwaiW
	 zi80WUIUdvEr3nmPAhENbJgYLVuk7y2yE3yOz4IqZarI+ykkiXJEJrRxdz3+FGl1XwFH2
	 1KvmsYvtMcxORAEMOI0WrKv3Is3W33IX0gon6GMsLyIXRx+zsYpKZwOQHxTh2sUVQxjMt
	 GtOvXh5mEo5DBqq9JLb5acWxatUBMme2ZNzuY17BHQKXkO5MhvZ7A036ow4LzNCE+ECfQ
	 6TWpTpFsYx5UBJveif+QWA/Mvs7ygs8HIo0U5U6uU5PFm201lM3/eaf6TSQ7fzlpDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUU+PthM;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D8F606CED1
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D8F606CED1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xUU+PthM
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so21062705e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260564; x=1797865364; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vc4uwIyt+2XlN0wgzGQl2N8qhie25hw8P+Z5xdqO/I=;
        b=xUU+PthMl1dQ0kn5xk62N1wiFkcCq++h9yaTA0Sm6+6zHAT/zZwDD/WtMgeShe2aHy
         78GW1sDjBhJFIxZdgjXEitGyj3vC3mR/U7Z3KqR6g9b/JJ4uavznYny0gwYnCxJjQa2m
         t2vVeCa8gCL632q49RdUCSHKDPUytiELkvx0MeKqy1R7pE1GjIhYxmjZ02yG9BGkCBPL
         KlxSeOzAVGusxbV+KPGQI+rgD5ltEVkrF8/6NplTjOvoRGbNZWiE/DPwEsAHbfftrxQC
         ziw4TFBUwZa2FYtUfEnzGuu924k25t3Qj/BMBgJcSFwuQ9nlUmTbp4kF1CVwy/vcp4XB
         Bn4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260564; x=1797865364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0vc4uwIyt+2XlN0wgzGQl2N8qhie25hw8P+Z5xdqO/I=;
        b=FTRG6tg6eUfRrzm1jrrjN9KEm3vvQDMoBK1Fhfd3cYnhdx/8Bx38cm53eznVE6wA3w
         O+K0mxA5ykZEotuL4To+ufWJh1A3GyY2Ozys1qZC7R8wS0X9VpaRnOiStktStKECCM3z
         sM+lVWJP8k4bgusJY1PCb43MpoXdWL//NIYgXDUpvK0EFwuUc6XaC0XxxvN6B2isB16i
         oY4YLNJGVlno03k8EBjqAekD/JDM1Ir58c8zLK8mt7PFB+COTj2escRocgLPq7Pfk0D7
         0a+O/Hix4/R0ZiBiM7GNGAhTyaZN9B1dTxytd4nJloeZSlH11icj2UWkhlmVjxvQbxxF
         HRCw==
X-Forwarded-Encrypted: i=1; AL+hErEIsBMCY6Sq5BZwnMEhsgge/+j82D0nE0POiv1ZH26r5BB0f1V4M4X9S2oOfFqR8o7MpJ9N3weWFHuyDOI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CaphNuDMUlRjr7QYb3D/2bRAE50UYXIFstmpc8qIG68CGTbtV
	kyOuXqCgSCZBR0CpuNBjBUYU4CHwKBGaZgLvI3inlxyvfQnKBJ6Sb6wZVcSeF03ug7/AvyuNUsS
	xOU2L
X-Gm-Gg: AZFdTZcgtBs+RVDCSKgqk6efmNoNn/T4n6HUYXpNysw6jpqDQDNJ7MMGYcWjMA0ZKxj
	wXexfgNB83x4ZPNX8xr5dfTwhLf53Rtpx8wLukSSpcGd86MoDdy69j9Js8Gt6oe0QxwtHc3Fryx
	NS+8Feo8rDmObbyUeYfbQpqZmcW92oUf3xY0C7/5DLhW8Wf8f8D13Su2sF+VEVMcsIbJrsUfZ/8
	w2jRQ/CARog6yD0QFLCtXZy3mkFYDCgJp+1OhlF01T2nNcuJHAd552szPApZWsLZP3uHrC/B1Bl
	KpHRv45H8wJlcKJGZwBmh2e8oQhTltw8R602cdwugXd2MCiyoH8VJEnwpfh2KQdYEo+OzfKDqrz
	+CAynLzlwh2LPII7mTpvKH3Z2CsrMfUTIBuMeFGq1YuXccYqSmNGm701IfkYSfH8unpHmbLRfFV
	KSVEQ4yZYdyPlxE9ZUpw3o6adGv4RKjPiNMffoG1Us6N//CCvkoV5vD3eeELMpAgtDf/Xti5hjH
	UZqvSAFRm10Qf/fi2Pa/L7fa3y4nttsqlhqon0UqUsWbtMwQzKVAq3Zy+TJ/uxOvCzO6CKGs9SS
	N6n4YpgF3ovBcnL+3FC3O/G/tWqVHaGx
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr83182685e9.5.1797260564523;
        Mon, 14 Dec 2026 07:02:44 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:44 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:39 +0000
Subject: [PATCH v3 34/36] perf test cs-etm: Test decoding of kernel modules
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
Message-Id: <20261214-james-coresight-jit-v3-34-ded477841da5@linaro.org>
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

If kernel symbols are available, test that recording the kernel results
in etm4_enable* and etm4_disable* symbols. Use these symbols because
they will always be present when using trace.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/kernel_module.sh | 59 +++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/perf/tests/shell/coresight/kernel_module.sh
new file mode 100755
index 000000000000..e1de96a06e7a
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/kernel_module.sh
@@ -0,0 +1,59 @@
+#!/bin/bash -e
+# CoreSight kernel module decode (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if [ "$(id -u)" != 0 ]; then
+	# Requires root for kernel trace and symbols
+	echo "[Skip] No root permission"
+	exit 2
+fi
+
+if [ ! -r /proc/kcore ]; then
+	echo "[Skip] /proc/kcore is not available"
+	exit 2
+fi
+
+if ! perf probe --dry-run --module coresight_etm4x \
+	--add etm4_enable > /dev/null 2>&1 &&
+   ! perf probe --dry-run --add etm4_enable > /dev/null 2>&1; then
+	echo "[Skip] Kernel debug symbols for Coresight aren't available"
+	exit 2
+fi
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_kernel_module.XXXXX)
+
+cleanup() {
+	rm -rf "${tmpdir}"
+	trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+	cleanup
+	exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+if ! perf record --kcore -o "$tmpdir/data" -e cs_etm//k -- true > /dev/null 2>&1; then
+	echo "[Fail] Failed to record kernel ETM trace"
+	cleanup
+	exit 1
+fi
+
+perf script -i "$tmpdir/data" --itrace=b -F ip,sym \
+	> "$tmpdir/script" 2>/dev/null
+
+# enable_* and disable_* functions always run so check they were decoded
+for symbol in etm4_enable etm4_disable; do
+	if ! grep -q "$symbol" "$tmpdir/script"; then
+		echo "No branches decoded in $symbol"
+		cleanup
+		exit 1
+	fi
+done
+
+cleanup
+exit 0

-- 
2.43.0

