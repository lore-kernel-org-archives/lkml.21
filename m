Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621597;
	b=hWN5P03L3sv3XelxyKTZwm2T1cGF/YuThzwSpB9tR0OISl8rFad5A7iNFppHjzPG480E
	 yp4lmqWR3PIAic4LvMEOWJkWaCufpRO8kbuP4CE2i70KdpKpngHWDk6o5mMLrjoH5XweI
	 qrfY18dMX/Wm9d9oxOCq34LFGby289xHjfaWEn7lCg/7rYsgHrzEymjMGJeIw7OyfHi+5
	 RP9W5WhJPA7TDy5FkI7g0ntF70p/xcMk29lv1CuzzQiwxnIYuz27QiIXqee+IGgFfJGOy
	 n1BqjxKrKgdwnhmxxUwkXJvrbpm4lVTlt9M51HJW/9PQfjwt002NuE796YGYROIGzVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dcoHyMachGyeeG4S7E18bz+MAsTIRCmibC5KjYq+sNU=;
	b=ZIyN3yuQDyxNIEeFg1/x/O47nvT2ULDSMnHEvLjsQZmecDlX3sxUMgkKxchP7VEpDG4l
	 iTD5GaYcjLdfYvTRuK+d7bcKAlNn6xzHELQfZuVeXjmZKSNY1rymrFVi3UnzlZrBQggyE
	 npv9pidb0xhYipkBSVXpEFoMFxgXV8F79c+fjfFiKga5hccB6XfMfv4SeGXfrGF3H2qPX
	 p5TR8c1xhT+W8dVO7QvLavNbQwTNKFWmNHMLiCmqpV0HRnv0U9QWsipdQBsmdZKslSTOP
	 OIC2eBKGfz9yqn56/LRgJGr0ATW6nO8C1Yi4auCQkzwmjDewB6XhLY0+RU2N9TJHRIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcd+FMFO;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CE060A261E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CE060A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rcd+FMFO
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1863842f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621596; x=1797226396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcoHyMachGyeeG4S7E18bz+MAsTIRCmibC5KjYq+sNU=;
        b=rcd+FMFOIH5DkCltvy76+16cGz09XEDc8Me3KE6x5c+Ve+zIIAwRVn0Lh+N5ptvBsg
         hkuW04wsk7pwGkKxUonroEF1Va4z8w3xsH7IsstooiC36oxFUDdml2zs/yJbwWzGl/oE
         bnnDpwHQNGi0sf9mjZi5Fe4lNkwr8IdXa8Rqd5R5wL6V1unltTtPRViAe/nXSHZU5TIP
         TqxRoABA4PIPdXVrQkNGczLBCZKDCQMxu3ANLL+rQpqSqsGts9L8/uOCTdWrY5Kp7PGg
         LmdgEzYH95/orRDvuEZ1pO0wQTw/tLioqkJEIdrPnk5alg1Pe7hKfqE2uJjRRXRXEXQT
         gmCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621596; x=1797226396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dcoHyMachGyeeG4S7E18bz+MAsTIRCmibC5KjYq+sNU=;
        b=TH+b8Lp5+g2DTejTUtCLfgnXAii3qmFW0kW0qpoayMFIQcL+0MhmufmXf0v2hmMTSP
         3/Bgwrr8m/tUfUlnx5L90lRR+sbU4dSXjEx4lGwBEVhELiRhS8b+ir0FD+Q91wVFICjT
         YDPciwUqdLCZa9DTc2mbmDmeP5g/GR0pOQiSudC7DEvQVkRwCFkEkpj1UrVleJx2Z8nM
         ryk0hUYKLMW1eg0eq8AdFRpxidotqkODiE53dES53Aj5/E45D50aGNZTmLh8pRlrmN84
         gteuGn4ShVuInN4T+itJ8Eb5ieRd8X3BkEEr0VLcDFcXRPqPALLo37H8Navdg5xku2zT
         haCw==
X-Forwarded-Encrypted: i=1; AL+hErEWTRkPjb183KvXySwwTBxSrYH7RaVT3iQFYHAnv/Lhba6xDduBn2VW4wCWwhoMTGxqxgTFM6HpeBr/7NA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc7c9KIjCFYfey5eHrYO8DqbK6zZGzCNXbJ1d80I8Y/6KO3/jP
	yfjGUMMmJwjyjynLnpTd++1278RkcsG+lVSG/tbPY3/wK+9Y9fssR9uv
X-Gm-Gg: AZFdTZdkQ9VVVZAqgbQvwyayKfDvkC4b7M5HBq6DkKWPp17WBAdizl8c4qCMGp4Xjkj
	Mic0p9civwdn819q07O3e23QI6xh1EY47qLK3DPSwmhahtNesMhfq/Mmd4NFGJ9fn8GRrG0HGNt
	LsZSNSZhOL8gYs8fD8bp/jwKiJniieAeDciVT0SzYAk8Bfz9eQdwOz1ZNmtYtS02Q1+maXkLpAD
	8ckooqY2cHPs7Ugd9Gr9EsAg4fV1DVeazAjkOLZfT6vJQZEdrzP2DYWkV3T4siLPHulTLcb/CoL
	RBujLEhveLf4zYdXTo69GEWX/D25MNYHJixHTwoGo+T2WCXKyAjKEoJOCYq68jOQHWqaiYERflp
	T/FiGbE6k8Aai2pKdHagjdqu7JlvIxlbNbTZ2n2wE04+cZXWUHGZx8fgQKpY/RjF4q9BOIZLYpo
	BRV8hpvGhZnObs2zxbN6GfboXjqPilAnoODKytbFn82bunpvBrn/Rpct6wY9ZjKuIS7ijUzpWsR
	rXoN0XLYK+MWeOYe/ucBUDgj2Cl4tpblLjpkkUlRLUYI+SQiYRDA9OHuuGjyWgaHIX+fjgU6pYJ
	tDmib6MdzBMzIF+Q1uoc2h+8XwQ=
X-Received: by 2002:a05:6000:3c5:b0:4b4:510c:51da with SMTP id ffacd0b85a97d-4d1e86121dfmr17648597f8f.11.1796621595979;
        Sun, 06 Dec 2026 21:33:15 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:35::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm22011205f8f.3.2026.12.06.21.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:15 -0800 (PST)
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
Subject: [PATCH net-next v2 07/11] selftests: drv-net: tc_flower_police: Test multiple policers
Date: Sun,  6 Dec 2026 21:33:01 -0800
Message-ID: <20261207053305.1619757-8-mohsin.bashr@gmail.com>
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

With more than one rule installed, the device has to keep the policers
apart, share them when asked to, and apply them in priority order. Add
police_independent, police_shared_action and police_priority to verify each
of these.

The two flows run at the same time, so that each policer is busy while the
other one is. The second flow starts slightly later, so with a shared
action the sum reads a few percent high, within the 10% tolerance. A shared
policer does not guarantee a fair share, so each flow offers 80% of the
police rate. One flow alone stays below the 10% tolerance, while the two
together still exceed the rate. A device that rejects shared or overlapping
rules is skipped.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 107 +++++++++++++++++-
 1 file changed, 105 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index c1ec94af638c..c48cb2b69574 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -14,7 +14,7 @@ from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
 from lib.py import cmd, defer, ethtool, ip, tc
-from lib.py import rand_port
+from lib.py import rand_port, rand_ports
 
 
 RATE_MBIT = 100
@@ -369,6 +369,106 @@ def police_params(cfg, action, expect):
     raise KsftSkipEx(f"Not offloaded: {reason}")
 
 
+def _iperf3_flows(cfg, dsts, bw_mbit):
+    runners = [Iperf3Runner(cfg, port=port, server_ip=dst)
+               for dst, port in zip(dsts, rand_ports(len(dsts)))]
+    servers, clients = [], []
+    try:
+        for runner in runners:
+            servers.append(runner.start_server(json=True))
+        for runner in runners:
+            clients.append(runner.start_client(background=True,
+                                               duration=MEASURE_SEC, omit=1,
+                                               udp_mbit=_payload_mbit(bw_mbit),
+                                               length=UDP_PAYLOAD))
+        for proc in clients:
+            proc.process(terminate=False, timeout=MEASURE_SEC + 15)
+        for proc in servers:
+            proc.process(terminate=False, fail=False, timeout=5)
+    except CmdExitFailure as ex:
+        out = f"{ex.cmd.stderr} {ex.cmd.stdout}"
+        raise KsftFailEx(f"iperf3 failed: {out}") from ex
+    finally:
+        for proc in clients + servers:
+            if proc.ret is None:
+                proc.process(terminate=True, fail=False, timeout=5)
+    return [_rx_mbit(server.stdout) for server in servers]
+
+
+def police_independent(cfg):
+    """
+    Check that two rules with their own police actions each enforce their
+    own rate.
+    """
+    _setup_clsact(cfg)
+    rule1, dst1 = _dst_ip_rule(cfg)
+    rule2, dst2 = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule1, _police(RATE_MBIT // 4), pref=10)
+    _add_filter(cfg, rule2, _police(RATE_MBIT // 2), pref=11)
+
+    got1, got2 = _iperf3_flows(cfg, [dst1, dst2], OFFERED_MBIT // 2)
+    _check_rate(got1, RATE_MBIT // 4, "first filter")
+    _check_rate(got2, RATE_MBIT // 2, "second filter")
+
+
+def _skip_rejected(cfg, err, pref, what):
+    if _filter_info(cfg, pref) is not None:
+        raise KsftFailEx(f"Rejected {what} left behind")
+    ksft_pr(err)
+    raise KsftSkipEx(f"{what} not offloaded")
+
+
+def police_shared_action(cfg):
+    """
+    Check that two rules sharing a police action index are limited together
+    to a single rate. The policer does not guarantee a fair share, so each
+    flow offers less than the rate, which is then only reached if both
+    rules use the policer.
+    """
+    _setup_clsact(cfg)
+    rule1, dst1 = _dst_ip_rule(cfg)
+    rule2, dst2 = _dst_ip_rule(cfg)
+    index = 1
+    while not cmd(f"tc actions get action police index {index}",
+                  fail=False).ret:
+        index += 1
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule1, _police(RATE_MBIT, extra=f"index {index}"),
+                pref=10)
+    added, err = _try_filter(cfg, rule2, f"action police index {index}",
+                             pref=11)
+    if not added:
+        _skip_rejected(cfg, err, 11, "Shared police action")
+
+    total = sum(_iperf3_flows(cfg, [dst1, dst2], RATE_MBIT * 4 // 5))
+    _check_rate(total, RATE_MBIT, "aggregate of shared action")
+
+
+@ksft_variants([
+    KsftNamedVariant("slow_first", 10, 20, RATE_MBIT // 2),
+    KsftNamedVariant("fast_first", 20, 10, RATE_MBIT),
+])
+def police_priority(cfg, slow_pref, fast_pref, expect):
+    """
+    Check that of two rules with the same match, the one with the lower
+    priority value decides, whichever of them is installed first.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+
+    _add_filter(cfg, rule, _police(RATE_MBIT // 2), pref=slow_pref)
+    added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=fast_pref)
+    if not added:
+        _skip_rejected(cfg, err, fast_pref, "Second rule with the same match")
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, expect, "rule with the lower pref")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -379,7 +479,10 @@ def main() -> None:
                   police_rate,
                   police_isolation,
                   police_dst_prefix,
-                  police_params],
+                  police_params,
+                  police_independent,
+                  police_shared_action,
+                  police_priority],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

