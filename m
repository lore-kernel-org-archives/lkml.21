Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836850;
	b=o83H3kmv5yXb2hLFMIVlXCyxvLRPpDAUoskPRuvJCXcmDwYEAtWCF8GsYWlsxpjrA5ae
	 czGoyJs7F8t+wJbxpYI3a6u52U+S7rgSrtlOQ/JoUEONXcHQtvJKdGAmooi+APief+Y4C
	 LMl56joJQfT3/Oi4Ic7D/VuV4xN+heFd0XQu49q5Nv/g07tfPNpmymfGYUxxwQVUQe/0O
	 cB3I+HHcPnk3oX8h3MEKZiX9OGWjy2TUDSvxt2Tpridi11aW54MZCjnR63aGTP0g1PQk8
	 +thSfpRS6KXSEWPF/e8N/CO3g/wpdpqu9PIujBZYokCvjTN0dsdVDnP/g8AkhIHw+MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
	b=2Pn22Ba6IH7q2+am1c4LZOrmIIrr1mZjef1c7MRL/APyLbcYB0hU+o9mWSrs8TV200g2
	 nCebijOGCothwfk0sAdWB+Up0Z50MfwTBDtPVs2zbQqcN6XPh+vC2s3cCAr0stJDP6p2o
	 wCKKjcc2mK2+zAVLMmveT6VjMCWnNoyluYLg+NZPrp2+mHfaoplMq3Vo4ruIrf+dNrydh
	 cp8xK+mDcH30vFIUMOXUDocgT9s2lqoqS+lzR+pNXMWhjJTE83UlbyiGpXWZkh2jwbNb8
	 CmIwTTq/y0fkSjMtbm3+SbYyEM6K5KSPlP9JoKgzL/I57ymOkZ92vEMq37J/9TlK+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcGX6Z6;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AF3606A684
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66AF3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcGX6Z6
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso144719eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836849; x=1797441649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
        b=oYcGX6Z678lkWybv0mn6/s7prWOTvpf8sxWokppIP1jxjyLmR6667l/KpCjVRU1ojI
         a60J4SKjc6rJ8KIl69F7D5rNUOZbozDS7NbA9e+LpdcUSf2JjeA5pcFy3E5jMEv0V1ZS
         7xw4v+xAChBl925JhDE9L+Hc55OmSKAbzDmrcB6gRHHj8FIUffcEErepvztWtZHE2FWk
         WtdwErF1qr7h5uPNSpx9KWczKSiqs5ej4JesyV08cTz6G9OqZJamnEONAqFfSrL4tC64
         FaIgRdO9FxpxuGpWnQC9aFKVIt1+PtVEGDX1YKWjg/Cl7pSgW1KiKDrEiWOQRa5EHdeb
         zrLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836849; x=1797441649;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EK3GORwvi4SKnwKc3cxYDX1gp7Ixk4DQblEawGL1Lp4=;
        b=Clpstoex9veD8KSF0A4m6nWPcuRsb7vAZB0tbaZuIHIUok6J6nrenbj9Upv6X+mVA+
         ABIeoEPeXeUrD3td7hWCVnv45eLPIFNyC8iwGinWoChuckXViTiQSK6pt7Pl1NVoeUYp
         XO45urIBdogHSLipm5kAneRe2YCmhsuidisW5c5xWa5ZM7KtUq1hJLmToItYWmK4LVDl
         k2s6dyGl6g0truMziZ+TdDWlq4Cp8Jt+TuwfOeq8qhAq84r9+zLcLN3rLMktFPcaBzDn
         s7ysZe16XOU1iZReoTrNo6A1Ar5hsySJoPAvyFRFi44qZtyiomaWFoIYudItYuxeNiCN
         MsdQ==
X-Forwarded-Encrypted: i=1; AL+hErHQLHUAcOYAuM7EGwXApFdCc88QrUZqI9wYJPeE/RN5unnHxXtbgPjKTqAVjtqF29cka/HsHuRTx4Luvsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt3VYS4njE7TJ9SQW6cUFa9HzG6j6sTpRqSX9dsPFKr7onQqZG
	izECOUvy15aVZyT1AIVGFr8EU2hrHjff8y+zW86rBPeU6lgEXiFaUG1P
X-Gm-Gg: AZFdTZeWJ3KaMGc4UM6SjxzzyItCxaltWnlrmv418Uk2AJH5ueGGyb1aohD1WN69UXz
	7zGEDD5MPXjB9eG0N+umP+F5uEhdDsTPq3MEuKbxENl6h7abLlAY+w71kLC6BjvLE9O9HuK4SW0
	gwHRbgsYh5vNZdxfV/IcT+cfEKN1L/IhMbHG166i6QIBFfMtkowdSCW6XjbYdv+HeNmZEE5xW1B
	Z4drp2m6HrtY9gDFsZ9YET8w6+/Lo9NVumGn0T30RMMRwfIa7Mo55LUzsPinS97cSuR/7Ef9iMy
	/Fi4ugZP1ubWf2zC7uWfBLGRooc/QgLDypquqAhzUY6HKNl4Nw3jm7KyeF8cfo/8ak8g7iitcrU
	xOc0NjJkvbMxNxgFLZevIpqG6VKO1XtGrsPuYu8yPmUVpT43jlcxoeW3mvWilZWwaqCM70mwHKo
	9vdfzLJRyM4ZykjJFelvPuVvK/6JwYQmKFvgog8LS9AlcnwSE3T+NjNnc5u6MNUezPLTwD/67+P
	bFx1QpfxLYhwT7LIWcDWUoPEoSJ/K9a1K3/ftGFBD9UQL5pboAIXUqiojOK9bCf92MRzR69cjhC
	GT7Punp0l8PGFCKa
X-Received: by 2002:a05:693c:26c3:b0:386:240c:19dd with SMTP id 5a478bee46e88-389bc32f03emr2954493eec.9.1796836849455;
        Wed, 09 Dec 2026 09:20:49 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:67::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm9142055eec.19.2026.12.09.09.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:20:49 -0800 (PST)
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
Subject: [PATCH net-next v3 1/4] selftests: drv-net: kperf: support request-response tests
Date: Wed,  9 Dec 2026 09:20:42 -0800
Message-ID: <20261209172046.715934-2-sdf.kernel@gmail.com>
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

Let KperfResult tell the rate of the transactions of request-response
tests and, when the client is asked for them with --time-stats 2, their
latency percentiles and maximum, as seen by the source, which sends the
requests. Request-response tests should run one connection; of more,
the first value kperf reports for each metric is kept.

Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Stanislav Fomichev <sdf@fomichev.me>
---
v2: https://lore.kernel.org/netdev/20261130174609.314114-1-sdf.kernel@gmail.com/
v1: https://lore.kernel.org/netdev/20261123174120.505808-1-sdf@fomichev.me/
---
 .../selftests/drivers/net/lib/py/kperf.py     | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/lib/py/kperf.py b/tools/testing/selftests/drivers/net/lib/py/kperf.py
index 8ee8c5ba2ff7..3092d3c56b7f 100644
--- a/tools/testing/selftests/drivers/net/lib/py/kperf.py
+++ b/tools/testing/selftests/drivers/net/lib/py/kperf.py
@@ -2,6 +2,8 @@
 
 """Run and parse kperf network performance measurements."""
 
+from __future__ import annotations
+
 import re
 import shlex
 import subprocess
@@ -13,14 +15,29 @@ from lib.py import cmd, ksft_pr, rand_port, wait_port_listen
 
 _SECTION_RE = re.compile(r"==\s+(Source|Target)\b")
 _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
+_RPS_RE = re.compile(r"\b([0-9]+(?:\.[0-9]+)?) RPS\b")
+_LAT_RE = re.compile(
+    r"\b(p25|p50|p90|p99|p999|p9999|max):([0-9]+(?:\.[0-9]+)?)us\b")
 
 
 @dataclass
 class KperfResult:
-    """Aggregate throughput (Gbps) of both endpoints."""
+    """Aggregate throughput (Gbps) of both endpoints. Request-response tests
+    also tell the rate (per second) of the source, which sends the requests,
+    and with --time-stats 2 its latencies (usec). They should run one
+    connection: of more, the first value kperf reports for each is kept.
+    """
 
     source_throughput: float
     target_throughput: float
+    rate: float | None = None
+    p25: float | None = None
+    p50: float | None = None
+    p90: float | None = None
+    p99: float | None = None
+    p999: float | None = None
+    p9999: float | None = None
+    lat_max: float | None = None
 
 
 class KperfRunner:
@@ -133,6 +150,7 @@ _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
     def parse(output):
         """Parse human-readable kperf client output."""
         throughput = {"Source": [], "Target": []}
+        rr = {}
         section = None
 
         for line in output.splitlines():
@@ -149,9 +167,20 @@ _RATE_RE = re.compile(r"\b(Tx|Rx)\s*([0-9]+(?:\.[0-9]+)?)\s+Gbps\b")
                 if (section, direction) in (("Source", "Tx"),
                                              ("Target", "Rx")):
                     throughput[section].append(float(value))
+            if section != "Source":
+                continue
+
+            # Request-response tests run one connection, keep the first
+            # value kperf reports for each metric
+            match = _RPS_RE.search(line)
+            if match:
+                rr.setdefault("rate", float(match.group(1)))
+            for name, value in _LAT_RE.findall(line):
+                key = "lat_max" if name == "max" else name
+                rr.setdefault(key, float(value))
 
         if not all(throughput.values()):
             raise ValueError("incomplete kperf result")
 
         return KperfResult(sum(throughput["Source"]),
-                           sum(throughput["Target"]))
+                           sum(throughput["Target"]), **rr)
-- 
2.53.1-Meta

