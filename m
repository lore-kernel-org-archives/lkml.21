Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836855;
	b=uMTupRZyWYHNN9onmvbO5EKUDWDcYeXxiBuj6elPLBIBTZlLaxxFcwv97tV4/81Fu8iC
	 cO13kfD8TS6zySFkvADDqsgZWRX3rYSZdk5nwOaLHvhInU2VJTOymuTK59LfmBtVOhH7a
	 EVc/QmxadTQyV6bEGIU+U0/ERxTeDSMJ5BHjKULgqqAXvAw5NeKSqg+Lh2I4hi0WJ9QLo
	 00fwCDZ1RcAjAP2k4j8KO7wrSMomJ9cnEjeAo4lZgjBiCsBlSHZp8ZK4gt8ya3zQfYgsq
	 XrHKqhroC66JeAi8PVdMhD4td1ovrSiOJdxHcT7qvT2A8Kwvb3ti61YZdIr8v8zx0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
	b=qe/FPmsPNlRO0pb36DCgJ6i9mCLVa8tLFWjjDbD+BiZiJPsCGqLTBl50UaNg08O11pOd
	 f1EfUXD6CPdhZtyBVBApPyyrsQTccXuFAlCygMzW4tTEN4IAa1chTqNmRWYfUWNKDQ4iA
	 IP9SRLwO5bs2UONtGdF2vc6BGYJPk87cMJWpLHzxWcYl5wi2p3P+jax6n6gFzpYMdjgXx
	 /bh9lDn/s5yTlujeRssT8fFacBXMLt4ubZgGe6xDaVvDxOaMXpnkQDqQDdhJx6rRaMn52
	 kwikJzUS3qY3K3yr8b5Qvz2H4YyIkX/3s6K6hZ4TbHah5V/OuhPlUUzROD1NwdkQFOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olDv4G43;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D488606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D488606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olDv4G43
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-1b5e3f5d364so137394c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836854; x=1797441654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
        b=olDv4G43ouTilCA+O9vVuq7eASvXqAmK9DkbTEKCkqywhkvnAFBFE+/ibWxVsG5Cws
         idlyAMQgfr/iKswVxP8jMVyzE0TEvjmIDm0mANQgwr575irSoalA6+1VJ+bo49GPSD+i
         YBZNxw1pCqDNmZUB0Tri6Q4Rtixml1t6C+0IsvzntuYSM4OR7ZN1Ct39c9AmioShUrH0
         9dWFD+e8Yvj+rdc6Pg+HU+IYljA/fZwI4fAXsKkWSse8ryQ8j0o1t1ScKA3R3zv3Q/Rk
         UNMPgT0+W3RfDd3C/A1RQaOBwcbQxUIWSivv4qvQIJ/4M1KDDOA5dmmqutMvWJldyWCj
         EyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836854; x=1797441654;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkdS1pH2jUS94Of08fTaZ0bfZFJz6KGIVb4WjGbDP+s=;
        b=EcbLGYsOYdg52+vjME4VB08jP2x2qF2E1sR1OGJ+4AnT1gMSCOtJnnzKGnU1xAO6Iu
         MW0RbJj7URkGASrAvm8yfWLYvpmik9B+IqJ1vlxpwf7tea7d3+2YVJhBPy1WcgwFLkT2
         vspKHXNfuBVIZKlAU6HIP8Pb7f7rl2RgLYJ53apS4HEfLHCg5bZAMRliMdxEhXiryhvH
         DwRGaZ1BwFQkR+heu3ju2VXDfhVVZGzxDSkV1F7MS98woz7dDjA/Y8K23KJmKIxZyHSf
         vOsjvnkgTIozL9c4uxF44ZInR1eNqddecBkN48SMdcFJbXkmweIwnmErqGnDlQ8bynwO
         OdeA==
X-Forwarded-Encrypted: i=1; AL+hErGrYuDZYaWcGipdfIf1iX4fyLPueWJOm5Vy8dja4BGCkieGCaEXd4xBZyR62OhJVNlBjeV2K7KJcd2b0+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsI8ng3Y2eEXJ+7gxCsBLq4VLA19OsApbyn7NLU2+nzHZq56kA
	c/vlXbPZMC/LV9DtXz5/Y4pJ13MOf1bN9kE9K2SsYRSiSeAo2QW1pjvB
X-Gm-Gg: AZFdTZceLQe6+u0TnVaZovBeezAomF8LuFKCo09R+H7wSpOAMR4Tbkc3TALiB2bJ9to
	pC44DczQV7CrzXD1b0BXZVYIGUKf+wpDXRmmuoF7wrlr4CXBahlgkvdA+u/eXeUAO7nl2WdFyNZ
	Rzvub+2tCG4Obk7ypoXe6ABoUMU7FKSgVMagUisl4UUEIWdNRJqr4v2HrCb8ONwjHVU7tof4MKj
	B85YA7/vZm6Ah3wdLcvMqYtBgaHJ9fdw7BxiTK3+Yn7UemkNrq5isz28wwnabpGc4OEam96oVri
	cOhH9yHvUJoj/Dgt+ufQeCdyIRK3wDD2KnJTJy28YKIB9crESh71skshlSd3qiGCmeft2o/NyJF
	qBQqD+Ni0MrKu8dUDZ5KHR5C9pTiBdItWYAlMMsHzvgkpNF/FknVFAcBcBZvBLtoYyzbSDaAyuT
	k4eEFJusAKUF2JEO8mKxQ/r2pSLGAQzU6Su1O0HRxF9ik2yvBVO/3B0AS3XAqE54KiELUrvWcl9
	/Q2quNXVzs5RPKUU2XH+0nWOVW404SiJ2AcQPMeNBM0XecBNWnKax0rfSPtNlgpCx2gXT4EsZdr
	a+95/ymGR3swBnlL4/bRS/fiAQ==
X-Received: by 2002:a05:7301:1446:b0:387:481e:77c3 with SMTP id 5a478bee46e88-389bc373b67mr3138383eec.23.1796836854387;
        Wed, 09 Dec 2026 09:20:54 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:43::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm9638755eec.25.2026.12.09.09.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:54 -0800 (PST)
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
Subject: [PATCH net-next v3 3/4] selftests: drv-net: add a kperf stream test
Date: Wed,  9 Dec 2026 09:20:44 -0800
Message-ID: <20261209172046.715934-4-sdf.kernel@gmail.com>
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

Add stream.py, which measures the throughput of one TCP connection with
kperf, with the same settings as devmem.py otherwise: once over copying
sockets, and once with MSG_ZEROCOPY on the sender and
TCP_ZEROCOPY_RECEIVE on the receiver. kperf pins the application a few
CPUs away from the interrupts of the flow, so that the CPUs of a run do
not depend on the scheduler. One connection is bound by the CPU rather
than the line rate, so that the throughput follows changes to the cost
of the stack and the driver.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
 .../selftests/drivers/net/perf/Makefile       |  1 +
 .../selftests/drivers/net/perf/stream.py      | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py

diff --git a/tools/testing/selftests/drivers/net/perf/Makefile b/tools/testing/selftests/drivers/net/perf/Makefile
index 91feb0d62a7b..b3f9dcac700b 100644
--- a/tools/testing/selftests/drivers/net/perf/Makefile
+++ b/tools/testing/selftests/drivers/net/perf/Makefile
@@ -4,6 +4,7 @@ TEST_PROGS := \
 	devmem.py \
 	iperf.py \
 	rr.py \
+	stream.py \
 # end of TEST_PROGS
 
 TEST_INCLUDES := \
diff --git a/tools/testing/selftests/drivers/net/perf/stream.py b/tools/testing/selftests/drivers/net/perf/stream.py
new file mode 100755
index 000000000000..14afb2667fcc
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/perf/stream.py
@@ -0,0 +1,40 @@
+#!/usr/bin/env python3
+# SPDX-License-Identifier: GPL-2.0
+
+"""Measure TCP stream throughput with kperf."""
+
+from lib.py import KperfRunner, KsftNamedVariant, NetDrvEpEnv, ksft_exit
+from lib.py import ksft_metric, ksft_run, ksft_variants
+
+
+@ksft_variants([
+    KsftNamedVariant("copy", []),
+    KsftNamedVariant("zerocopy", ["--msg-zerocopy", "--zerocopy-rx"]),
+])
+def tcp(cfg, mode_args) -> None:
+    """Measure the throughput of one TCP connection."""
+    stream_args = [
+        "--time", "15",
+        "--num-connections", "1",
+        "--read-size", str(64 << 20),
+        "--write-size", str(64 << 20),
+        "--pin-off", "4",
+        "--validate", "no",
+        *mode_args,
+    ]
+
+    with KperfRunner(cfg) as runner:
+        result = runner.run(stream_args)
+
+    ksft_metric("throughput", result.target_throughput, goal="higher")
+
+
+def main() -> None:
+    """Run the stream performance test."""
+    with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        ksft_run([tcp], args=(cfg,))
+    ksft_exit()
+
+
+if __name__ == "__main__":
+    main()
-- 
2.53.1-Meta

