Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342728;
	b=FSevC0FtNtllw1EYsVj9YarEjA7mromUrcqwHNzbdh0uLRCdWoFtR/j5SmE17s8GjsMt
	 xCderTQJAMeeDjhOr5SLHmKXNQdIfYBTh77uLaQU8j46yeZbwbgc69md+d2SpbeH1xbSN
	 E8fd1cPOelhoNbPOAHTQDHtXpPPH89+J9wsO/GRyGNbJXRZoiHyTl2BgvzwlKGO1+Sg9h
	 sHkxqqta3vMW9hI7cZPk4dlskh48vu+TLysnkW76a89zOasOyY2RNYN7D0OGvgGhxuHOY
	 fu2LlLC+5nFABHGatYGKPFyXrKY3zJZwxXIWdTiU8ak80dgEkh+duJ1sJfvZrCd3RAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
	b=nq8WZweA39+GVScpgqJ5W2u99wpNw4SI5nvL+z/ajZuqqYHkbNdVQmFcMuD4pJFUO2vB
	 1q0n7Pxfk9bD+4Yb17Wbm/9IC3YQgleRk2KLMcW0GxcW8Qc0caSSU0MrxUAfYdJQmTi1w
	 Be0MdPdW+3Nsaa+ETG40bkbI8dko2bzuwmJLrkVr1cAJ8xi21jNgJlTxINpmWoyu8/9tl
	 m+zlfrKXV8j2PDiEaiNcsjcE7CeJL5g5uW6+0AhqNB6+GP/0S5r+c/EiuFhLh8JfEVDcF
	 fm9i2Vz95hrS2P815NjsQ9CJiHcn/dBMRMOwSJj8uCwxLdRR0wvDITDW2b12DG4kwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMPBQ6bH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4EA606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4EA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMPBQ6bH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so554435e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342727; x=1796947527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
        b=cMPBQ6bHvNH9qMRkvJfobqBaa3p57YNA1AzVJ0me4ATF3VWkHWZfW6Uku/JcKFeNFG
         6OijNkPcvF0TU319oObmBle5JXH1fcQdYSbXHvrAU95r83M8TthdQQa3etu6dRRj3KqB
         aNGXhjnADrdfsCNDUR8eNVRfOQroZ1OEVqolAw3kSKp+PIdCFQAXAYbqrfgzx7DKbQZE
         2rhf14jkbCA1v0+4ijtYXXbYojumw0fpaYzpE35W13OSUGKCYDcBZuvimqRZmYEiB7t6
         T5Sk3HVm5WZMr7CoWDNUr4Z87Gh/EdId3wozN9AHfLULrUZt1j+sKUVMThmkGe6Q6g2V
         cIcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342727; x=1796947527;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1xaNrF5/gLbj2FsQ7eeP0g/mvTuXQcaypzvPdJmiCM=;
        b=GtIHtGH8x8Xi6EExNkjTKvnBwd2Ar7EwIvUiljMkv4DmP+0G671L/7FG1jlKwj/tAP
         sRdC9HOZqocNB0q4HsRx7rUleOgmeXw7my9xtqAEKEBE8WdLq3HBX7ecN8SfCiBjGs0B
         ClJaXdcKBdR6JbmxqcPjqMMTLv11q7/us2pFIMA5jFhu9EUtVGNAibOqq7Ra7uK5LrAE
         aMgd4CG0CntI/e6nVYBbdXF6S9AP+K4M+YORKpbLpRBl3ECdqlgfHlAZQBifDMZVFKa2
         m8y1xYFsNrhh3tN7H3NcOeqBXCTtexYPHldbVx1566EOyMuD7OR+EJzWX48O4kfymT/h
         OMIg==
X-Forwarded-Encrypted: i=1; AL+hErFa7L0JURh8HM94UKR59Q3H7joWGjGmJNqLmLbbx3nXCG7V5bfSW6m4j6WLO4NlUFSOC9lw98tKWFhxhEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/X2u/ic7mM8ZgXsAxUE8tH3BKh/O2uEfgKFwEnoiMfKt5Zseyd
	JX+R4Z6svmEBE7Pltbonm7ubIPIayafpEP9tGeB7wCkO/gImpcLo5del
X-Gm-Gg: AZFdTZfysC7U+Ji5UUotdjMvxsjOdcbbDW1gST87NDsulFPiZIc0hhz3YcO+FJnxD5h
	6ELawskD52Fs80EPkN6uXMaTsIvjYlf+g7H8C4UmRVlUNRfHPLK3w0wrgR0cb+XiXT5qn2oPrC9
	Qsj69wqjcyv+iIyc63S7QFPeMMg6pc8a9amurJsVizN+R2A9szB2zbk+pOZhKST2BwuwMV77gYZ
	JNomVedNALbKRaCNy9yRTwFJZOB9hRV72dcrqcUXf9bHKLXaFP3Rynb5NDZdUukCqulHkzLNL6U
	Q42N/SrObPk0AO+STNxt50tcRmPDMGkuG7IjKc8QykRUqIgDoGZ4TNzfA18/jeN1r7uSeBmHscA
	0vkRV1xKneGbvjT6CSv7csLM7M2hGXZ4hDCl2Egly+O0+mbksw9FbuoiBVWm4MTXqGu/g/YuhwH
	lnJprTVnkcGnTot7u/Hklo50Fc+xzUrEHL6zJ4a3nZv2W93W8BMR5PbMmUVBVH1F8cRrF4VdUYt
	osrD7t2x0apWb7gD/ijTL+20Z1+/NdyfTprQtinZqgqjYx1snwReEHn2iUrn+eC78faBNc8/olp
	Xz069aHbwO4OdyNLlT0K8gTykA==
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr4320185e9.25.1796342726680;
        Thu, 03 Dec 2026 16:05:26 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:7::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm1821987f8f.55.2026.12.03.16.05.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:25 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Thu,  3 Dec 2026 16:05:11 -0800
Message-ID: <20261204000521.3396802-2-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
References: <20261204000521.3396802-1-mohsin.bashr@gmail.com>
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
rate limit traffic on the receive side need to send UDP at a given rate
and read the per-interval results on the server. Add a json option to
start_server() and udp_mbit, length and omit options to start_client().

The defaults keep the current command lines, so existing users are not
affected. start_server() now also stops the server if it does not start
listening in time.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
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

