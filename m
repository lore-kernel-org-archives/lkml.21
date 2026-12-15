Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378109;
	b=K1YDuJrpCQUcrmBbyI3G3BM9SKMoDLai/xrkVZa/BYhN8TlAxc+s0xQg1lyc4mR+LcK/
	 7hhWY/vPdVoTs3exWfsBBsqh7YlCaDZzf0VPwNw4CbVl9OQrUQQRf70gWoR64ScOV/PC6
	 qqkV3FXPuLOpbcYlbBqvQQRb8oll063YkDFm0os+LqpQ3srL4M5uN9BlYQo7ebHtkapuM
	 5uF1ALuI8ut9FDj2VY2gb2Qo/rscyxHtxk6wso7m/X4gwzo14S2eWbxwVtX4qqLbSam/8
	 T8A70Aqz36kHPjHdKra2dacp/EPEO9js0yHfDMEE6N8Sqv796YcnvCim7HAusg23O/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zcK9LiDVn4j3uqyIyh+/vz1uEy+JNKR9lIHFTCfIB/g=;
	b=LldC+6Ry8oBRoZ5A9xen9Rkcm9KJEiBFUkafeROS9CEHVVbzO8RbOp2sdW5UmVXeUtlA
	 V4+8ecGfN2XcZN53vIo2Fj0KUnl9WSnK8kWJ6PG1KCLhhZ/YHsiuUqv84u4EryhVKv8PD
	 m8NA6McpH8Hpkp4msODvjp+BiURB8Qs5VEL3kDsgN9Trr+vNESpgU3YDc4kFjyFlm5Z5c
	 dM3+Xoj62TG8IyDKsIPGFbIeZtSdoBOKMnTP+wvf5IAy7dNO4OA9cXx/jvjc7XSGil/JB
	 fUB0DiKO6QmBVTlhWm5CQxCLM7nvqcaVSceaCkfQ8o2QwA91ALuAnkRKMjbAsu+VTcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTW09Qos;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872D6606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 872D6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTW09Qos
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56031b4d70eso10738991cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378108; x=1797982908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcK9LiDVn4j3uqyIyh+/vz1uEy+JNKR9lIHFTCfIB/g=;
        b=NTW09QosNPdT0X6DC1FLl8/nIQrSd4OAy8f/mf+YHTjZl1rz2yhkz9RyGMIi1lLgZB
         LdrmnlT+eVe5X4WCwE6Xwa380/kWZhJCsVAcC2ypb+Z9G2eyQxzvYxVaI2JuR8BS78ph
         ob67/yXAzAeCSyKn4EpmDf+BuY1UpQGf26r/C5zEYB62f+zSuLqMbJIBtCUwaDZ7dI8D
         j62A8J3OI8q0NmF+tlz+JpcYOTBE5ljd0HpR8N9oEXRHYgU74cRkJ8KfMgqJ69glIkvv
         ZU/P5lRlnbYL1r2/h6ulQ0FQjj1lPowspnHcUsniltIddgcqIUeHeLarjFug4Q6TJJLz
         HE6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378108; x=1797982908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcK9LiDVn4j3uqyIyh+/vz1uEy+JNKR9lIHFTCfIB/g=;
        b=sJ8XeBnqpDTXu2Yuwm9bIMTOlmVcfN9FPyT6ocN+pwIA19LzZqsxxGc431sJ50FLq/
         r/tRhppR8w9LPzarKaLQ3CKXip5nhUzfb/fjv47GfjxyiW0w/ZntakF/o1t8CX8I5Sh6
         IoxHb0wwqj+fKXW/WWhzB8xcsCY1s3QAR5yUVP/r1aNmdwY31ojiTpGTtTiuJnjVYcYG
         V7rc3jR/aznz0yqNk0HjE2WZy8bEzF2vrPZ1/adKCUdV4Jx4J2nnNtKACqDdINS8nrqM
         SadhOy7/h/Bi1ksXHyRukY1T+IKZeGgsFVsFbK6beudgvoNQUYMfgoqNlHuuSVOQ6Z0x
         +91A==
X-Forwarded-Encrypted: i=1; AL+hErGQGB+zuTt8bIbhsL9KITJaQGDjwygnIywOXOjLLunpg2OHtJIFCdbs6TNKq1qTxb3vHj+qvyy2Xy7zJMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0X8n2hr24590mRsiUwBfi+1cDG8lcraBbt966YS30nwV4bjMJ
	I5kkUyzT2nLmelxL4IZxEDbgDYEjIp4cNHg15WcPilt9ymOD+j0D9qr3
X-Gm-Gg: AZFdTZf+pQfppfYqrKiy5G1qpVQmdsxQuSYIdpCwrsTowSP0gVx/7xnJSA3fAn7yody
	uzX4Vd3lY/zX28UsDWWYI3PyWY4BjkpBPaOmOJ9HYCh3HchaKAnmto4gJofbfSxt5a080hCGRq7
	yqDqUQ/JfHJTvxO3oU7jg3Snmb1mbTRTEvmR9VWxmRUlBp+zVQcMs1VfwhAxLlMDBQWV3mz11m4
	3w1SltHD7cs9e0cS5a0gwFX0te2fKKvYRyl7LzhBPINkpjPuoKan6jDJmnwsSq2qrsIvhkfTCks
	OA+qa7V198I6aRAki6L9QqrBYaUn5JotPp5EQbPTn8SkQBAE3EOtCXGZGqP4h27zbkuCBy5rR8a
	l97CQudCceI23DGdsFShxei3XT3kngH0QcMG7/YD1tFeFu3rsJLU5IZTrTSGPpzUhU5Zucy6Y7i
	96WfGpNaIeOZX34CZ1DhpWdNqGfvptwBPrfmE+gb52eBb9FHYfvAfmbBvBjUkx6g5fgj03Q1JU0
	KaLrjGfc11U4tjZi7ZunMaebT0y0Net7gj0IrDzKoMix7dY+gRdYPqQYD56tCQQb0/TuPzHA5SZ
	C4OHrMSmO0X68ykHqvNQoU5fxNBZ
X-Received: by 2002:a05:620a:4407:b0:94c:901c:85c3 with SMTP id af79cd13be357-94d8071727fmr45579785a.51.1797378108552;
        Tue, 15 Dec 2026 15:41:48 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:16::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df62fdbsm58974485a.8.2026.12.15.15.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:48 -0800 (PST)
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
Subject: [PATCH net-next v3 05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
Date: Tue, 15 Dec 2026 15:41:30 -0800
Message-ID: <20261215234136.574254-6-mohsin.bashr@gmail.com>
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

Flower can also match on a destination prefix. A device that ignores the
mask, or applies a longer one, polices only part of the prefix. Add
police_dst_prefix to verify that a /120 rule limits traffic to an address
in the upper half of the prefix and leaves traffic outside it alone. If
LOCAL_PREFIX_V6 is shorter than /120, it also checks an address in the
neighbouring /120, which a device using a shorter mask would police.

The test skips if LOCAL_PREFIX_V6 is longer than /120, and reports XFAIL if
the device rejects the rule.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 37 ++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 47d56e498141..00175747c466 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -299,6 +299,40 @@ def police_isolation(cfg):
     _check_unpoliced(got, RATE_MBIT, "other address")
 
 
+def police_dst_prefix(cfg):
+    """
+    Check that a destination prefix rule polices traffic to an address in
+    the prefix and leaves traffic to an address outside it alone.
+    """
+    _setup_clsact(cfg)
+    if _local_prefix(cfg).prefixlen > 120:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 longer than /120")
+    # The device gets the rule with the host bits cleared. Setting 0x80, the
+    # top host bit of the /120, puts the address outside any longer mask.
+    dst = _add_secondary_addr(cfg,
+                              lambda a: int(ipaddress.IPv6Address(a)) & 0x80)
+    rule = f"protocol ipv6 flower dst_ip {dst}/120"
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _check_in_hw(cfg, 10)
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "matching flow")
+    got = _iperf3(cfg, cfg.addr_v["6"], OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "address outside the prefix")
+    if _local_prefix(cfg).prefixlen < 120:
+        # Just outside the /120, for a device that uses a shorter mask
+        near = ipaddress.IPv6Address(int(ipaddress.IPv6Address(dst)) ^ 0x100)
+        if str(near) not in _dev_addrs(cfg):
+            ip(f"-6 addr add {near}/128 dev {cfg.ifname} nodad")
+            defer(ip, f"-6 addr del {near}/128 dev {cfg.ifname}")
+        got = _iperf3(cfg, near, OFFERED_MBIT)
+        _check_unpoliced(got, RATE_MBIT, "address next to the prefix")
+    else:
+        ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -307,7 +341,8 @@ def main() -> None:
                   police_no_leak,
                   link_baseline,
                   police_rate,
-                  police_isolation],
+                  police_isolation,
+                  police_dst_prefix],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

