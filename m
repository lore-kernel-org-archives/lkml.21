Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919995;
	b=XzZZrGbkn9RR4J4j0zojysH947xazGnBDw407zvf+a+bGulLQ/jaZY8Rtrbd7fp/Gy6q
	 6Vh484kk2RHwLnCxzf10ExBgki9SRVcgR08u849EAsa3YoPoWqCkd4I7U7oK0/dFnv4pZ
	 SFVR5ihYQvEi6wFId0Ght6nj4LDcQBWPmrCXpT44I/gADeNq+TppNKfkhKWYuZhpairif
	 VyLeI176AZ3bisDwciRuXh9zWsExBgxWa69BQNuksE0DrD7k0hYlzWzApDBbGTaW5Rzfd
	 x/0lBFO8uSh9HSP8n/gLrCoipYPU8BaBr+mLsSSdqtkjU30bx3odFnDEQSuXEU6HxEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FB+QoyUNCGTcWdS358OlVYLl13hqA/diH5QPwbpvnw0=;
	b=bfuVpcgZNzpOHayedPmHZZtYUSX3W1eEqE6Ucsg4rsQ2Ywud1NVtU3fb6sIcM8j7QgV9
	 VLE32CmmHArz+XSKzKdub65aHGcu4TONXQ72YUZONrlsFRRXgc+f08i6HZHnzqKLK8CLm
	 Er90oafJvia6P9UgGUNKp5trnBQsrCvkE6EnDV8tS2xUf2zyvfbHA/3pH3JcHTHSFCQY3
	 Hn3U2znma8XBdhmt/MNuKiPDbPSlZr2wt577/lT2Ze3UeWTikLFLk29vmU4fSXsyU3yHl
	 girjutiAp6EBAk9w2MGV3HhIrB3xFkKfbb/p9T01vw+Bee9NXD/UJ9ncpahhxZzJCrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LAY8Gp64;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058B0606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 058B0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LAY8Gp64
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so45775e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919993; x=1797524793; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FB+QoyUNCGTcWdS358OlVYLl13hqA/diH5QPwbpvnw0=;
        b=LAY8Gp64ezyp12nwHLGouFj6DXeCpi34cczk/Y19rqzHwwObLcXKGdBYcbAOksSHc1
         XNX3Rj1jmQBNl3TxrMx0fD+w1mprifEnde9G1ior5UzxfbjWA1Ca/Mmf+9hkNCXjWpvV
         d2+8Z1Zho89Z4NIcyc8OfNMxqyEYiyxWU+msmXWWSG5Mf3yYF+IpO+e47DwyrS+AIFuO
         aRF7RGjPXrBUS0JhBRHIFGA4UYTkRdP3oz48ZCVM/DHfv5nz8lbtWMcBnd4bv8nuiE5m
         6//RFCuAXmx/m7sunNy+NQp45C1AV/EkvD3khKFedJDUn+QZ6NYOLr5p5jQOOCDv7Zxd
         vtRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919993; x=1797524793;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FB+QoyUNCGTcWdS358OlVYLl13hqA/diH5QPwbpvnw0=;
        b=oDXoEPHC2YbBjqAH0j8AiO1lJvJDwKF22n7qACNp6wli8rMMJE6BdaYBprm9lPNELv
         0qbCe8hcMwCrbRPi3FxWkK3DP1GeiaLMstos/yD4vufTW3/lRIuf+1ZixgATmaKQg5s2
         mrPWNgPA2PMVi1REV/DX454YjjLCfqr52yyixcsjzNpPmYAsysFAUc69O9eae5r2l52r
         +lmTxBITgaUY41Cdhit5HpmOtLm79L57tvZ2/YSqn15N4x0LhYrIR5I6M9XrX0XHOW7z
         CD2z1XuyLcUCU9RlmiW80A/yr66/kr0sfjmLlQXDPt5MLrVn3FP2CLeDvTC5YRSsAp+p
         67kw==
X-Forwarded-Encrypted: i=1; AL+hErGuQo6sobAprnVZjoI99kaZ+7ppVXBUdPX6I8UuLNCTJvdhzC7JfdNKFRhF8uYn1LwfpbN+KjsrUso/AA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jtnOUYcmdgKtFlJ4t3+LO8P7motIVBO84SA/W08MrpCUKc8cc
	ic7hPKZLwsXIFRAzqL0XSXMkF+hwJXN7qacqJVrb6x4H55LL764UhXNk+Ahe1cqXe8Y=
X-Gm-Gg: AZFdTZeMQFVVI1AJBirXKIoMYFqjEY1ebmRss4lXqqqGDonPcvAr4vDtjmlT/0J/Hog
	h67Z+hWirypv+HfQh+7YyuNIgqPQ1gzpfb0npTxD5LVBEXYYWSgiNhkd5LrUrM6vsX7S6jyof1F
	RT8rSbt00aXd6cg5Nq8iX6TEZZD0t9qjcN2plsQLEIVqGLWSE2DM6fb2J9HTqDbf5Quvlp27biB
	2XS2cRt3cZZLuvC2A6FXfRYhbaTx7GnVmAwD6pIPRpIAUaYf6uBHiGq4yKVtSBJSiMzPe7KfpGI
	n3Fol4hJwI+SXl7p6ZTHxC+usDB9E+kfbKiplwzHfrnZtQKUHBCp9EuWfOjc7TOMrqVVNOgay43
	miqijZOQan31ykcGMWsXe1jo9L77Z7A2gQ0UJDyzf1ySfjD34xmn9AdQhe6/USj2DdsnzbFvqDw
	nAXdky7Crc2d6GgJN+p7STF+sItsebHMZy5B+xe0o/ErXNEZwRlOLVzv/OZavSK23hWr8etb756
	BziDLcH/vQhP+koR/I3s4Ht6iSaBvdYXSYa4kAJh8488gfWpY6MrEQqFh3fiS6etS5RBBTZXZRP
	NV/uTJs2/pOkobRkCdD5v86hhu6pnU11
X-Received: by 2002:a05:600c:1d1e:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bc0ed52b44mr122916455e9.24.1796919993486;
        Thu, 10 Dec 2026 08:26:33 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:33 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:53 +0000
Subject: [PATCH v2 33/35] perf test cs-etm: Test decoding of kernel modules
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
Message-Id: <20261210-james-coresight-jit-v2-33-981dc795deb0@linaro.org>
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

If kernel symbols are available, test that recording the kernel results
in etm4_enable* and etm4_disable* symbols. Use these symbols because
they will always be present when using trace.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/kernel_module.sh | 59 +++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/perf/tests/shell/coresight/kernel_module.sh
new file mode 100755
index 000000000000..eb767bb13be0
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
+	--add etm4_enable_trace_unit > /dev/null 2>&1 &&
+   ! perf probe --dry-run --add etm4_enable_trace_unit > /dev/null 2>&1; then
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

