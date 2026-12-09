Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836851;
	b=YsY52mnWXs2u5UBJsF527qOZjBfNNTEXAn7moh1ddXId34XsC6X0WDlgpQjWZUhaBRWz
	 fq3/k9CMlF8DkymAU/AzuUiOM+QkQ2RVapK2UeuxY3u8t71Qm8CmFdPj9nLcLdJb2dcGj
	 tl4j8wFRq6HzJEEeLXS6k3ZknefhOAED5otPXHJ2123NKY6vUG3wHfDLtqYm35MivFt3s
	 2S1FU5dFecPMTRUoOlSCrLyXMkfTOyveLAETGKv6RYl09CVhkTF240U0aPq1WGCEtS5VC
	 hUZyYqk9mX6zP5WRiIYuT5aqqNXsagfOUhGaEHaTDfBp6E+EX1HKtfelj8ItbwJSMqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
	b=r3CPaWe4Nc1R67ToxccrIncLIIC6bENZci1+kcNP/G2GiLnBb3MCRQ1AUI7wbnwR4T7s
	 fgIIibXW5ro3zP0fzyjB/xyU9cm7MLk87BdLIc+jeNM2kcmFKzPEq+NqkolbevvZcsC3j
	 IpSBBz9O+F91byZa8ULbGG0STyfv3LQFLY0WrFnygUMyJLqQzi+R9Qk05EedOoHwuYZmr
	 n+3bEg+SnAigmX6TflXwBJZStEVg6N4rVU2anPtahC3/k9KFXK6WjUjq4A/laKQmvp9wA
	 9l7Edz/RoP+MrsE9GGCNSdCwFLoPNhfBztj7/W1m4lSefanunoPlMMH+zDh8Lp+n+EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USnHIyK5;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CC5606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CC5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=USnHIyK5
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so349381c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836851; x=1797441651; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
        b=USnHIyK5Y2BgwLQQ7gJxt8vK2Zacn5SK4CzwpKTVzP4Nl5uOQLlkMf+cONY7ZuRi1U
         R/zI2nethurSlXzvStUM8TWp6PDUGcOCir/umUc4EitcchsJ7UEtTxSrY/AZU9Q3nvlp
         n8D7e2rp5WBN6yGLXadxDqTQwPLjc1qzxjx5d5+HwDllwtKpZpTiKFuR4DXWkBbnEkdo
         FJgCykenZ7p8QdnynQvtYlBpV2Ew5BR2Q90urFQ+UQ831WVdQgWwNLsUbbM8Bvc7MpW1
         KR48BP4OkhDpWfxE635aayloHYv98DUHDwjXD0ShXsc0Zl0BCPhNtMXNnbMNmy6ZJvt8
         Nm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836851; x=1797441651;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3PVrsInokEaOoHid1Q0tKuSvcW3izi7sznoc2+82UE=;
        b=pTL0tzPQV9/y+anEkZGQXzkyC0TXNPBDfFsAjS8Hf4wzwmepAhenK5F5cNHzTIKqin
         bhNXmI4UEJBllqoFyhyATxg3qTAGSOHhC2MrE9HbjJrWBHQISVaYwL+qcE0jwKsAca+r
         fVeXWf+r8+/j2wR/YbvsTi09t9UFmDBEoTWpxOSUuatEmlQYjozQV7p8P+0qjZ11FCdT
         l2GW7aJbHqHoare4FMkCwd12mhqDAzPx9wOzBwF8FsCzWibzan6mQTX+D937tkPBWE4M
         OGBvlF5N5EN3Wkh+VhPuGtnqir8qrk9cbVlaZpdoCtxRGjUOfSsurix+tBPFi3Act2U4
         my5w==
X-Forwarded-Encrypted: i=1; AL+hErHCFX9hq8GdlB97A8MpM1QP3Dug/8jrorZyIgzNxHHF4irLIbY/ChyYlnLL1ikIJqwu6IRk1NSGCJTG9IE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+An9UPEerSMyUkHsgPONGDF6J9QlysDaN30cKHx1K2yZ5JhF5k
	1BFzAf/bhRDgaap/Du2RpSvWfx9LYtdA6VXazN+Yue2DO9FQSJP1K0Zf
X-Gm-Gg: AZFdTZdEB6VPb+2FN1eYKofyTM49FNEnswaxTXIpC92OuRpGlNCLKeI8Hym/uYm32Gr
	K0ouX/48ZyY6H6sPZfAed6NHJlvNqVP8u41K/JNGdBP31I7s6xoxYpOnYX69qad8Jo6gyPev1bI
	xul591RKg2NJzQZK/zQqO9xM0RhsZGfo9Q+fyx/9V5DjoGGlOkCgkYwLA9KIlASXCfvVXGBgR4f
	JlalWdnVKB3rLBBe1CvuqMgvGmB1kodoZok7b10Q9KWx4t6eKuet9+Td5OImVJdsjwP72DYPkDu
	Bqx0QtDZYhiliVhwBAffpJMs44upQg0Pk/8C3zf2ozQGDFNGaT5noBwfPXszNbKVtaAMO1S0YwF
	ffYFTKMAU7YD+aSADryXD+ADyIFOBNlfCKDPearWsXV/7Caqo5gfw6DzU3HnhxZ18omYx37CzcF
	xLCk3ZikYSVu9Vm/ZcdLV61p1OJpBmB5AMsC+U+d//l+VSf8Vlj3P+yNPWStrbCK4yUlLUJyV5p
	pYgyBYq2q3Cqov9plALdSYAwSOpeVRWKN/x1RJ1OVdtXXFMFKiFIH6u7+dr/jCaowscy1t4Es/v
	gnk4Z77MLQ/zzc/O
X-Received: by 2002:a05:701b:4194:10b0:1b2:3497:5998 with SMTP id a92af1059eb24-1b5fe8cb8e3mr2665294c88.36.1796836850537;
        Wed, 09 Dec 2026 09:20:50 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:6e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm9887348c88.7.2026.12.09.09.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:50 -0800 (PST)
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	shuah@kernel.org,
	bjorn@kernel.org,
	sdf@fomichev.me,
	maciej.fijalkowski@intel.com,
	willemb@google.com,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v3 2/4] selftests: drv-net: add a closed-loop request-response test
Date: Wed,  9 Dec 2026 09:20:43 -0800
Message-ID: <20261209172046.715934-3-sdf.kernel@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stanislav Fomichev <sdf@fomichev.me>

Add rr.py, which measures back-to-back transactions of a kilobyte each
way, which fits in a 1500 byte MTU, over one connection with kperf, and
reports their rate and the latency percentiles and maximum which kperf
reports.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 +
 .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index 1a90537d2726..91feb0d62a7b 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -3,6 +3,7 @@
 TEST_PROGS := \
 	devmem.py \
 	iperf.py \
+	rr.py \
 # end of TEST_PROGS
 
 TEST_INCLUDES := \
diff --git a/tools/testing/selftests/drivers/net/perf/rr.py b/tools/testing/selftests/drivers/net/perf/rr.py
new file mode 100755
index 000000000000..e426de74ef08
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/perf/rr.py
@@ -0,0 +1,47 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""Measure TCP request-response performance with kperf."""
+
+from lib.py import KperfRunner, NetDrvEpEnv, ksft_exit, ksft_metric, ksft_run
+
+
+# One connection, a kilobyte each way, which fits in a 1500 byte MTU, and
+# latency percentiles
+RR_ARGS = [
+    "--time", "10",
+    "--warmup", "100",
+    "--num-connections", "1",
+    "--req-size", "1024",
+    "--resp-size", "1024",
+    "--time-stats", "2",
+    "--validate", "no",
+]
+
+
+def _report(result) -> None:
+    ksft_metric("rate", result.rate, goal="higher")
+    ksft_metric("latency_p25", result.p25, goal="lower")
+    ksft_metric("latency_p50", result.p50, goal="lower")
+    ksft_metric("latency_p90", result.p90, goal="lower")
+    ksft_metric("latency_p99", result.p99, goal="lower")
+    ksft_metric("latency_p999", result.p999, goal="lower")
+    ksft_metric("latency_p9999", result.p9999, goal="lower")
+    ksft_metric("latency_max", result.lat_max, goal="lower")
+
+
+def closed_loop(cfg) -> None:
+    """Measure back-to-back transactions."""
+    with KperfRunner(cfg) as runner:
+        _report(runner.run(RR_ARGS))
+
+
+def main() -> None:
+    """Run the request-response performance tests."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([closed_loop], args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

