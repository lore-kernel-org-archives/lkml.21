Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378102;
	b=qjo4FdWWueITnQxqsZh0vFIiWdxhQc+ULWN6NrNPZy498ttSTMW0oC2QSDofTw7S+SmA
	 uxZWAAn4sfXezK9WNwAPO1s/YV672mhzMe1qyuLppfCc17SlQiekjv6Sy7dvNWcpqgoVH
	 MmLidVeED8SejRmsrfsdphNHZO71GhzCz1vrwk6M5j+Gjlv5NyuZtJ9Sc1OK2fuJDlRCI
	 7Li9JMNCVXHQ3uW9D0udnHxWDFPakn7wsKtvdVpU+gaNL9pWsa7IRTX16yZX52Dkj1OxD
	 qDN7Bl1rBABQi1YjA4Ze6nAbQcmppWmqvamEwSc4DU+nfjX1ielwJGOlnffn9uCj3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
	b=vzSKk159o6DfsMXnR5eTBF/uYPXopc1doGgOreQSEDWkxB+eQyo/HVbWF3A3g7rBGQxt
	 eZnXCLFKVREPNO+t1fOgkjpayLKh6nQs8lj9B0qW/NzQ4VhVtYNc76b6ZTouy+TULP6UM
	 3ExOlaTEA+8bc1TJi7WX6y7eMMni6z2v4doV4EdmsSH8jwju2yQem96OkFi2xRzxy17H8
	 O7TR2VPSPFfEEKepXtUuJgrQ9prEaKKnWC+fT7r4BRR2DXRp+COL+3Qoslln+mwSumKk1
	 7/S3taIDUKIswr7NtxK4IE438g6vVsTG8/kwoEv25rMpTArqPy9wOGzy5DhsYg/hGYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EePd3H+5;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979EC606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979EC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EePd3H+5
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560211b9935so13194411cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378100; x=1797982900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=EePd3H+5iCF3HLJnxbnFA0xd7RjfiwBRT01HdBKaNFw7jdNEmk6Y4+7Xwm+WDTGMxF
         7xepYgPZLbenl6ce2zd8j5G2XtkZg5c3IIA+uevn6ONwO2nteHA9Kcfv/UHFVmkzonHa
         NmXIvhhg+QQfJLYEf9sJ4l5I5UJpunB9jjhtKfKsUrOWSGLbdEAf8j675X5AyAWYHdu4
         Niqw8ohaIBC9yL+nIjQ9Jpeihf+v+MMIg0VdeX54Zbhy36GKLBVkkTfcFXsoPGAqMOG9
         zA0AS0qCug3AnGTYpJ4GRpxZuGFz0vrYU0RzdBd4kDXyESjjRbhpowWd0SVl5a4/Af7x
         0dSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378100; x=1797982900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=BWF3+2jGm1SVlWiVeNyVzUVHiRRIE6sAv6+jX02NTWHxyrER6Xu3laX0Lb4wbxXt7u
         a9fn+nAtkWX6ur3VurgzRKEY4MkGODSc5ghQsFmZjf0R6R+A5hlimxpW2RQP6xGZfqVV
         LN9i4bqSKHuF2MpAFNXH1ijphAKhmpXnF/fD0+SBMnlwswaOM9TBLdt2HusciVS5Dn3y
         esheNsrtGju8hPDKanCS6Vx37HJ3AeEAZH6Nzfi0AbCVXQ8+G4P51TvOx9iT28QOK+m7
         /4pgHkgcEguhFV9lX5q1bmTMNj4XNLHkkG8zxdvro2AyjqmJM0tM+LSOse5k90teqa7O
         s/KQ==
X-Forwarded-Encrypted: i=1; AL+hErGdrg3bgP3s45k5FCresdOk9U4JD5tV7W0AWlJ1PHzl886s0qQixalS+VXNEXxpTVV3QptJRqHciYjtOTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKE35STkKcMmbZcc29d2ZlhhdsEAtnCsU0JV3kalHqhLXM0BF0
	Sl+rBoLTxj9405+eHVzj3dztPv0oQfXVv+BXvWG8f/Qx4exkURtsICNC
X-Gm-Gg: AZFdTZfWxjg78kGUWZZb4mJANm2ewocgW9YtzSVLzCuyvJRuT5MA4RqZm4T9IvYB96l
	XPTYfW7AEDoT6l/5kqpzRrsNAewilQbQVYmFhgTQWW1OE8b/avuM4EuClR9OLCPHXmhZnW777ss
	iCmNNQUyukIOnWoqyu+xAadbOeV46bowcKsN43T8+igR09aDVbLtELdxjWhTEGC5gKL1a++WrPF
	giKOqZhL7i/WqCgXoaP4gqUSr32CxRaRXt1BuuHwOu1PR1yeKW8RsHSgrEX5fSQavRwJNtBETQs
	Om3UEDxLSHoXPlD7WzX0Jt2n4C6gYGpvQ2WnTvcKHa4N6i4XeWEzZJ62zM0dur8yOmlxtlnHijC
	wVlmlpg+OWRJ4Zf099+NqCRjUXjGgw7dHBqjZitOUDcv4+nrRcC15USFzCk6hlRw5mg4amzcfA2
	ByQSCkSaS/NS89cZa/A/NJHLZZoP9D+s7+q/PWoA+nWxMIjMarlpc04lF6IQ4NIxibebb8sBiyg
	QakbfLtbuiEd0ulQ5hxmVgo9XOBPZ0P1UGAi198OYHKziKynOUuoNJfmQNgUcatXGITXFBgMBqV
	Fw5vAzFJLSsXanglEhCc+QuQDmQ=
X-Received: by 2002:a05:622a:8595:b0:560:22c8:a175 with SMTP id d75a77b69052e-5603da88c84mr17508551cf.9.1797378100496;
        Tue, 15 Dec 2026 15:41:40 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:1f::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm6455431cf.1.2026.12.15.15.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:40 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	juanlu@fastmail.com,
	bobbyeshleman@meta.com,
	dw@davidwei.uk,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Tue, 15 Dec 2026 15:41:26 -0800
Message-ID: <20261215234136.574254-2-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261215234136.574254-1-mohsin.bashr@gmail.com>
References: <20261215234136.574254-1-mohsin.bashr@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Mohsin Bashir <hmohsin@meta.com>

Iperf3Runner only runs TCP and reports results on the client. Tests that
rate limit traffic on the receive side need to send UDP at a given rate and
read the per-interval results on the server. Add a json option to
start_server() and udp_mbit, length and omit options to start_client().

The defaults keep the current command lines, so existing users are not
affected. start_server() now also stops the server if it does not start
listening in time.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../selftests/drivers/net/lib/py/load.py      | 49 ++++++++++++++-----
 1 file changed, 36 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/lib/py/load.py b/tools/testing/selftests/drivers/net/lib/py/load.py
index f337b576c4b4..97d91f55e11f 100644
--- a/tools/testing/selftests/drivers/net/lib/py/load.py
+++ b/tools/testing/selftests/drivers/net/lib/py/load.py
@@ -2,7 +2,7 @@
 
 import re
 import time
-import json
+import json as _json
 from dataclasses import dataclass
 
 from lib.py import ksft_pr, cmd, ip, rand_port, wait_port_listen
@@ -26,39 +26,62 @@ class Iperf3Runner:
         self.server_ip = server_ip
         self.client_ip = client_ip
 
-    def _build_server(self):
+    def _build_server(self, json):
         cmdline = f"iperf3 -s -1 -p {self.port}"
         if self.server_ip:
             cmdline += f" -B {self.server_ip}"
+        if json:
+            cmdline += " -J"
         return cmdline
 
-    def _build_client(self, streams, duration, reverse):
+    def _build_client(self, streams, duration, reverse, udp_mbit, length,
+                      omit):
         host = self.env.addr if self.server_ip is None else self.server_ip
         cmdline = f"iperf3 -c {host} -p {self.port} -P {streams} -t {duration} -J"
         if self.client_ip:
             cmdline += f" -B {self.client_ip}"
         if reverse:
             cmdline += " --reverse"
+        if udp_mbit is not None:
+            cmdline += f" -u -b {udp_mbit}M"
+        if length is not None:
+            cmdline += f" -l {length}"
+        if omit:
+            cmdline += f" -O {omit}"
         return cmdline
 
-    def start_server(self):
+    def start_server(self, json=None):
         """
-        Starts an iperf3 server with optional bind IP.
+        Starts an iperf3 server with optional bind IP. With @json the
+        server prints its results as JSON when the client is done,
+        including the bytes it received in each interval, or sent if the
+        client runs with @reverse.
         """
-        cmdline = self._build_server()
+        cmdline = self._build_server(json)
         proc = cmd(cmdline, background=True)
-        wait_port_listen(self.port)
+        try:
+            wait_port_listen(self.port)
+        except Exception:
+            # Do not leave a server behind that waits for a client
+            proc.process(terminate=True, fail=False)
+            raise
         time.sleep(0.1)
         return proc
 
-    def start_client(self, background=False, streams=1, duration=10, reverse=False):
+    def start_client(self, background=False, streams=1, duration=10, reverse=False,
+                     udp_mbit=None, length=None, omit=0):
         """
-        Starts the iperf3 client with the configured options.
+        Starts the iperf3 client with the configured options. TCP is used
+        unless @udp_mbit gives the UDP rate to send at, in Mbit/s. The
+        rate applies to each of the @streams. @length is the read/write
+        buffer size (the UDP payload size) and @omit the number of seconds
+        to run before measuring.
         """
-        cmdline = self._build_client(streams, duration, reverse)
+        cmdline = self._build_client(streams, duration, reverse, udp_mbit,
+                                     length, omit)
         kwargs = {"background": background, "host": self.env.remote}
         if not background:
-            kwargs["timeout"] = duration + 5
+            kwargs["timeout"] = duration + omit + 5
         return cmd(cmdline, **kwargs)
 
     def measure(self, reverse=False):
@@ -73,8 +96,8 @@ class Iperf3Runner:
         if result.ret != 0:
             raise RuntimeError("iperf3 failed to run successfully")
         try:
-            out = json.loads(result.stdout)
-        except json.JSONDecodeError as exc:
+            out = _json.loads(result.stdout)
+        except _json.JSONDecodeError as exc:
             raise ValueError("Failed to parse iperf3 JSON output") from exc
 
         intervals = out.get("intervals", [])
-- 
2.53.1-Meta

