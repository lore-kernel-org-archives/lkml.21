Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378112;
	b=AKBLFUfN0rhGIu5PrrV9AZ7NZeeV5TdGQt4sP23IEdaO3uLX6QViYsX1O2PjD/LzLnL5
	 SG69PlnIIlZtuRTPjgkvYqzxM7j1yrlP0X387YgOxbtCYTEqSCzoqRNwKcpGQ7pUcxcgR
	 dXJ0bE57ZYe+10Cd4DLLNgh5dnzLps3PQnkj93yvuk7UeJES+/0VcfgAgsoMztsZjpPNc
	 4efDvcQ8vMM+eNhbAiM7tg+561CF8miSlV80mYKd6FKIcoNPmlIoh8Qgybbq6PiuPKpv7
	 YKRBtIyACO6vrp0fEurFVBgxlumuQt0UEAU8leUYEIeSWCIx059s6OzhTZJu3g5mqKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekpkxK5hpWCkhvyHieh69s0sR1a8/E8E+D7VHbeplZ0=;
	b=dox1nPwEItjUAHTH2IA4ZmB1TnKoo2l6OoAP2NRgBo46RiFR2VpBzd39aRMzDC2KEK49
	 ZKFhsCWiwqYsW5XC9xVadHbENzKErNjxFiXi3NEdfhavyXVY39rViu2OehxsvpOHycKZO
	 Q4Pn4jNH0MPe7SO9jVoxdcq79/f0m5OhFfI5qO9U9GYYJoAko8UScMODoPeF3142ixLWO
	 bLiPM1a6SKpTSge56lAIyGYFBvPbWfngf9mIsvncLLlIt936KYR5GG/avr4S6O7dejdlg
	 irliviXvFFqpNY2/u1BNXNmbfw6ElZ73DhfJCVF+GVGB+IrP83XBloUGzsp/iTiwnNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjqdtbKB;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6CD1606A697
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6CD1606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjqdtbKB
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923e8a3a857so12733176d6.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378110; x=1797982910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekpkxK5hpWCkhvyHieh69s0sR1a8/E8E+D7VHbeplZ0=;
        b=JjqdtbKBoFzWqB4IWX9jqYvtpJrB74x78MFpKlnLjpSw0sSW5ptOIhKvUnb94Nc5CZ
         7Dl9NUDaKUXdqfRX98bijNK/zKxODOVFEzNm6fVjYX44k46317WJ1fGE4vDmr/4tPQZt
         XE3efZrUfJCUPWBxAmXjIsm1hGv69CX+t9Za6XkYG7d6NgxitIFlppGQhu+pLGwQYLsb
         I64zGa/XGvJzuavLmy4iX7dn/bqrAOUj8hf3WE9GrN8KDvBdOkOxCYdW3HVTM/X/Ghnm
         JW9Eg/r14U1jWQXyIMQr8kwZUN1sovlzQgvLLfDj7bJNN9Fq2+s/Z4aT0d35zGFPEw7n
         DbUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378110; x=1797982910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekpkxK5hpWCkhvyHieh69s0sR1a8/E8E+D7VHbeplZ0=;
        b=sPtqA25amh5NotftJ09/4RiCdD2dg7TjNPHIcPCzdsOr7vJg4aM7wHBHMTiZRSRjum
         df5+lxmw6YzQVTQk/ixu/nEhxXpjpb1uiuVxDd+pxgO2SM95pL4fF4dt9PqyBU33oaAa
         3+xlnXSAlhGwKJ4P2atEXiztmz5TSNfBnlw+wCMLEiVKdxHrrd8hL+g0zsZOlhbUTE73
         rwOLuFuIs0BNSDx745pKsAlujwjSOEhKv4W5GM+nCAS7fMThbZnfA0dLP3EUN8szV5zV
         S6el8gjYzI2RI2vQP2szTiALi2b88j48f4SLd5X/bujHunJl11ue6GKWMktZKecPAmMn
         N9rA==
X-Forwarded-Encrypted: i=1; AL+hErEonXdH6dTQGFYwVcCUQBbwyzfWo7J9unO7OiYcYCN4+nVu3JIjWKaf5/pyEBR6LSqA2DL26ZC7p4l2b+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZe2saVspvtfxfDN50rb6dC/thsnWFmaXQfaqpsqrh0OP2Jdz7
	+Cb0zOnfAVbss6Ufi27LYQZTkk5h1JTLNlTbw2vASy0ZOTjfiQWDpQ7E
X-Gm-Gg: AZFdTZddVIgFlg4+/mezE/XUx7PVeKqWzLnYySWJ6VLNF+r1N7Qi+Fw47Korpxyg5h6
	xZSnDJ6/nQ7Rjv78S19DbjomNjvyCTapw1J0MT/6ZPiU6zYzxgfcrzEtmAsiZzd/rPNtH9z8RVn
	U6jgwaJGH+7z5T70NxqKTjaPOJWY+dhzykXIJW/nevacmSXZ9IAWIkrX7gzj2e9OFola+5UwQdz
	khHr43MQJvoSVp3nr6jBTO4mh6Ob1H2oGq8e5sV+wu1WZZYvIhen1lSk0KPGQAkryIb9eZHFace
	a5jdMlbDUvd3/yPIguLMFfhD/J6rUdAvx4+EoifAqLycPpWVKNpNRzC7oIpKqqTYRR4ccTVku3l
	2PZNdlvjj1kWrE+hssdJAqrpSZOP5svTbpbBhC/SEJJoNzUYb6dHbQSt8e3PsXrwvaSGdNUqX3l
	fGTTLvDYp45oUfPxwPZNfrpchfFRL6F0EszEHQMkq8joI1ZeXMy0TkJG3DNvXv4rTNMDLeKse27
	ySV1PfGE74xEAf3O1k2/nqtjzrhducluTxNC4atjFUugWz/YsPZa+kI7WAcGoYUItwQgwpDknsm
	wJQfvoB2AY/CI+wTf3qXaQMca9c=
X-Received: by 2002:a05:6214:4981:b0:922:4632:114f with SMTP id 6a1803df08f44-9243689fef1mr11727976d6.47.1797378110367;
        Tue, 15 Dec 2026 15:41:50 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:23::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9fcsm5861856d6.19.2026.12.15.15.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:50 -0800 (PST)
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
Subject: [PATCH net-next v3 06/11] selftests: drv-net: tc_flower_police: Test police parameters
Date: Tue, 15 Dec 2026 15:41:31 -0800
Message-ID: <20261215234136.574254-7-mohsin.bashr@gmail.com>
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

act_police supports more than a rate and a burst, and drivers usually
offload only a subset of it. Add police_params to cover the pipe exceed
action, peak rate, overhead and packet rate, and verify that traffic shows
the effect of each option the device accepts. If the device rejects an
option, the test checks that tc did not keep the rule and reports an
expected failure. The test skips if tc cannot add the action in software,
for example with an older iproute2.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 55 ++++++++++++++++++-
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 00175747c466..95f99bf0e199 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -9,6 +9,7 @@ import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
+from lib.py import ksft_variants, KsftNamedVariant
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
@@ -67,9 +68,9 @@ def _add_secondary_addr(cfg, want=None):
     return addr
 
 
-def _police(rate_mbit):
+def _police(rate_mbit, extra="", exceed="drop"):
     return (f"action police rate {rate_mbit}mbit burst 1m "
-            "conform-exceed drop/ok")
+            f"conform-exceed {exceed}/ok {extra}")
 
 
 def _try_filter(cfg, rule, action, pref):
@@ -333,6 +334,53 @@ def police_dst_prefix(cfg):
         ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
 
 
+def _xfail_rejected(cfg, err, pref, what):
+    reason = err.partition("\n")[0]
+    if _filter_info(cfg, pref) is not None:
+        raise KsftFailEx(f"Rejected {what} left behind: {reason}")
+    raise KsftXfailEx(f"{what} not offloaded: {reason}")
+
+
+@ksft_variants([
+    KsftNamedVariant("exceed_pipe",
+                     f"{_police(RATE_MBIT, exceed='pipe')} "
+                     f"{_police(RATE_MBIT // 2)}",
+                     RATE_MBIT + RATE_MBIT // 2),
+    KsftNamedVariant("peakrate",
+                     _police(OFFERED_MBIT * 2,
+                             extra=f"peakrate {RATE_MBIT}mbit mtu 65535"),
+                     RATE_MBIT),
+    KsftNamedVariant("overhead",
+                     _police(RATE_MBIT, extra=f"overhead {UDP_PAYLOAD}"),
+                     RATE_MBIT * IP6_PKT_LEN / (IP6_PKT_LEN + UDP_PAYLOAD)),
+    KsftNamedVariant("pkts_rate",
+                     "action police pkts_rate 1000 pkts_burst 100 "
+                     "conform-exceed drop/ok", 1000 * IP6_PKT_LEN * 8 / 1e6),
+])
+def police_params(cfg, action, expect):
+    """
+    Check police parameters beyond the rate and burst. A device that
+    offloads the rule must limit the traffic as configured. A device may
+    reject it, which is an expected failure. The test skips if tc
+    cannot add the action in software.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    res = cmd(f"tc filter add dev {cfg.ifname} ingress pref 9 {rule} skip_hw "
+              f"{action}", fail=False)
+    if res.ret:
+        raise KsftSkipEx(f"tc cannot add the action: {res.stderr.strip()}")
+    tc(f"filter del dev {cfg.ifname} ingress pref 9")
+
+    added, err = _try_filter(cfg, rule, action, pref=10)
+    if not added:
+        _xfail_rejected(cfg, err, 10, "Police parameter")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, expect, "policed flow")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -342,7 +390,8 @@ def main() -> None:
                   link_baseline,
                   police_rate,
                   police_isolation,
-                  police_dst_prefix],
+                  police_dst_prefix,
+                  police_params],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

