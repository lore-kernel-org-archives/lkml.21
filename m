Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621589;
	b=aSu9my+3N7N6tq/0Fbz7ZhP2PkAtZaUKtXRS2iqUaplIrAHOL3gy0e6lT+lGQCn/HNEv
	 9ALQ2R5uE9BRj8zRlYrh7vgJCW4S3ervqlorktA4yVwh+J5mip8VGzxZc85zrPBTcqz2v
	 dYX2xJkGaPfUzLp8dw38vzKbT3DaOl1DSfTIVOa3vBsNKX46gbVSC9xGnKJZf6cXFS10n
	 UnNAF47UR6nKFiel4LMR33BVaU9FQtfTwk34CXocV/H1NFRcpto/AQkWMTZt26uC3Xmrz
	 +RC6rreBvGpj0COiRDFji/Wlu8n0VFzoMvb4HVe1QPc/1cmOP7qtmghdZUPvJq/DlYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
	b=c4Fv6BFa7aRSDhDx0/1vDXXZF1nKmGMor7vGMjiEJndk16/a5VYlV2ZxwI110mIWhDQV
	 SLkDlk7cX4i4HpYlJEgP5wL1mRrf6/7Bjq4Mvainp1+ith+HJ7zLQzuBFsdqyzZ3wdu6w
	 C9K+apt6Uvqq8HPMiV9C4tqWnb+UqzOS4VVRgu7uiZjstAvT5MVwvIjPzOGL3ogUEu/wU
	 hZk9q8HirzLJg0rCjSLW80CsVdtyD6bjpa4z62oQQlE/k078lsEx5UVl3eNslBIRdFcOA
	 DZe/A+kkLgZonReXfS5YMnZkef8L6ZGF8ldpy9K7fcvFTjakPEYKGTOvL6dyHC/Ocfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKH57ZeR;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD0D606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKH57ZeR
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so21277175e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621588; x=1797226388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=lKH57ZeR9L7wbuic5Skez5wosBfTlb59UmcmWp1r1NMU7/WqTk6ev9vVWt/yxNaQ9Q
         loGyX4WOJYzBhrZ5/BdVOgNox96VtDVWPPejdGT1OGJp1RHn58iVHQSPfiV2RGG+fmQY
         f1V5u0nNgfn/DaiaSnG2Y8QiLl5rkzhbU66PU1D2FqAmKveGwyHsepQAKIVEzJ1rWpbq
         t5WB+Uq0rVAmxEneqU9WgR3XCdx0TViJl+C9F4DmAd33oYblHHl9yqRoXDNDVNj0mlzu
         xDtUybRN/fkBAtGxVf0CuBcpk88bFxGJ/v2NdYKn8oMRWcRWwbNyiDG/s8F3vSb7r+ui
         8nUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621588; x=1797226388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOC56KAC45YHMW57R3rMzc/c+PdLeXd8Ofg2i3Dq9TM=;
        b=KWJ0V75llXcwrg1roVaRsRVtikYaqqw/kZBODNrMJKxUs8gt3TRzvM4W3UVDpIfg3X
         y0Zj+PT73IE21hOZQbv1SJbNqsalKGe0UeUHz1Bk1GN6EfwQSXpZi2BkEKuko+puyAzL
         cuJPnv4U7ZgsfIqlV+CU38Hoy17QdnJmLp4GVDOXvOejHRMpOW9wR+34fBFclTA9x9hf
         nvOT5JskcN/xEXXn9E6fuIDbwsI1yYMeVz5KHG81gAlKMUkFVe2fnJoSec6bCi4zKTEj
         hpzQduCfxVs79hpyIicDYKxv1ewXTKtAScdlCrSEFRTzFzOQ/Gv5WKPxvJZGovHRuSkf
         3qDQ==
X-Forwarded-Encrypted: i=1; AL+hErGhzCskXJxaaaYhrLItxK45Q61U54lGOXnQfn49mu7rQbcEpgSTK2tqasAGWYecj16hsOirMr/DAoDxRLE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8c0p6J8J9O3tSgadaqxhWxZO2RQa3ZWEp1ZCN5PElApeOVT5nw
	VfHZp63k1kP6/p9bpGfUU1eFjgE1fwpBOjrDuhqLBKeeqEZlOJwzTPFh
X-Gm-Gg: AZFdTZeFiFjKi+9WEcbboDSawDSXJEYw5ROw8kYetNkNeRVIYjr1tV5Qi41BGDeBrZG
	uJIx6Ro4YN8bHfFJU7bxwf8XsjTx1MJBKh/Uo0xreWk3+OQ8/FAbTMyH4kv3dW0kNCWFup08Aeg
	zsihABHOk0KgeoH1x+TB7vZHw+Zw4BLTOjPJEcijfmafD65aZ+Tp6BxIRNbTXMfEOJuRBC8G+n4
	QU5SN8IcIPv3pzog7s/2PvCGwu90/8rHCXP7IbiJfINUCh4+2q/EMHKQzNGhZC6a3kOH/ejvFq3
	HZy+Stz1lAn6CjXstjSN/oMKUKQQx8jBW09Pp1O3PB0qtP2xCy36HsgxPqjbuMea0/5LqPGHDqC
	UHote3uNeQ2Di44yARW049u7cwLO77XwQivI34Klmv5O3C9c1ynaQEIZFLVFGLBMCFUPuRpcyKj
	WyJ1cgr3U4rpHps2wM3Zawd0PbtFLDWouN4QPz/R4s6Olpu4tyxe+y14z2H9NyZkTgzy11OvO75
	/xuofPbgQlb44a1X9P+KJnuNcdxrramOGnrbGwT8MY3LIK2nnsk3nLN/JR4CwGEs/exIIjznz5L
	odJUjjzARiOyEi/cWGdLHGxiHJrThb0NGGJEpk8mTl/7YlmN
X-Received: by 2002:a05:600d:13:b0:4a1:f8cb:7d70 with SMTP id 5b1f17b1804b1-4bbeb8e297amr138421445e9.24.1796621587822;
        Sun, 06 Dec 2026 21:33:07 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:5c::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285924sm279793535e9.6.2026.12.06.21.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:07 -0800 (PST)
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
Subject: [PATCH net-next v2 01/11] selftests: drv-net: Iperf3Runner: Support UDP and server side results
Date: Sun,  6 Dec 2026 21:32:55 -0800
Message-ID: <20261207053305.1619757-2-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
References: <20261207053305.1619757-1-mohsin.bashr@gmail.com>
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

