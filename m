Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342741;
	b=zNN2ixso1FN8y+lo/eoKLpZ33sfwDvkMJP4CpJAGZb4ijCapwcOWC+iVe9t5F5TRVXnR
	 GMMCcPLV/G5g75QMWqzVcQ5HwQtm0NVuEaj9HgP/eoFE0IfaCAX9bT5EsRl8OrCUnf66p
	 1sXKh5l+3n8urunm138TR7go/CiF7kUJoZq+QvWdm4x7T/LZPQyM5lmXdZxcRhJk953xd
	 VwAvngNSvGWCTFJCf9EH1720iwvb/RQlXElcyzoqW+bYfrWp6mkqcLLCYz9RxG6ltQAG9
	 qFfb06FWRHw9ljEDaUdsEz6MXL5z+Hc5lPpCjbcvNHBAT2qn4V/N16hNEqyfa6MUwkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gsXoP6kjKXvWEElwaLibgpYc6AVIlhcjNUDWlFMTr/Q=;
	b=D4NLuCWoTftj2ZXrYWGKhUPEljwElcmb+IhPxH53UbkPIbbl67yGYAO12W1MhZho51c4
	 0MGmiN9d/9cUNplZmhhkvdlKcC78Ea5u7o8p+t3NSAwXABzqn/LfvdbfxtYp8rNq0cGFh
	 5k0Nzvg5rzOPQPgo/oPFziQuh1Mci/2ycfXYmsgkeBQeT7jDRwkmK30i0rdx0iG0t9iEI
	 Y+Is0U8tR30OOHUtJ1AHcifb6k3HFHr1Kd+94l+S4uPoqrQDGeZbhaZVbPauMCL75YA74
	 9sXbWGf3kE/A8mSGeF5BoErdDeqVpDWxIM2t2iPyGt6X5ri5F3rNlqAUyTL/bQ6SZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcKcbZK;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55241606A687
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55241606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oYcKcbZK
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso1825895e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342740; x=1796947540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsXoP6kjKXvWEElwaLibgpYc6AVIlhcjNUDWlFMTr/Q=;
        b=oYcKcbZKeM/LOM4EsJc6UL//egH6AdxXkpcqMf7haZGnQEUi1ecRX2PdsXux6e1e4Q
         lbRrA01wDQHgdYDeNaupXJH/bdpkHnqBtiXHn5idjRfVpkmxCNdipPF7Ehh4RZ1Rrol5
         zulo3SwJ4U1/fITLjwaqivyI8CmGHFatHUmCYog+Hk0KjBsnGvgkFkttutZ0lob8oBbS
         o95Jd9xZuywatmvB77jXCNn9cF0ljjtFBatz5jJjDwF54YdWk05MUuWep3/KOtm/KcQ1
         KRWZt29irMbZw7QjnfOVOyTGcMo8WVx8/FLD79vJyokmIY24+XirhLMbjZ3iDOjv/OSp
         INpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342740; x=1796947540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsXoP6kjKXvWEElwaLibgpYc6AVIlhcjNUDWlFMTr/Q=;
        b=R/j9SGY26sZ+vBks38PlFZfIITEQm8/Vt0jFifASixQoXudMfvM747nftg0+oNEAwC
         ryn4XifuMVGe7IOWTRkpYFfH0QtD8XSwAtqigoMDYMWpjgclIDy0SitqWsLzix9DWNQ/
         F7Fv3yqjomISFf1AuiTz/fk6SF5A2N6x9mQQPs5Zfhq6iToSt//ioHanDNDXrwOT1sAb
         BHBkOEsLAGCMgTrIBefMgAwNpQYBqzT2UQh8eoX1DHWMRWgfze9kQu3cz6+0f/E2B5Q2
         3KTXSLA8etkx5y9KRr/ZYXUEKmuS3UFFiR+NNZOvSxkUlbcqPdpKZg4aqE7UHWMnJZjQ
         OeYA==
X-Forwarded-Encrypted: i=1; AL+hErFMJHzpZNU9gFq3B6/xWPl87ZluUmhzvUNVgXvPUL2+Gaj1tCTgOadseEFcHOsWLM6xsV9GZQrqYLs5seA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gzeWrSMyf+vQ5c/aHz7ODe7dt5VmkIhEw99e82EvGZLSBexJs
	c7rj8b6ArOyUezdWClyIpS/G8NM7gjm+Z5vddT9jwYomFZtkDPc8ZL1R
X-Gm-Gg: AZFdTZcsS1Mlh+a4BpM45oqixGblottm+laTgjLcxHxf8AMu3idZvtqRATcq7F0860J
	UlgcaMXHW8pVOUm0WHlYc9BlCruIz/TexM7y5roQqjugSFGz+fI5/idx/7Qlcd/wdMbzSS1xP2l
	LZEJ2gNDhHhyYJWXZxxNOSkaPEBOJiVMf4daU9wL0sxSZb0BcKLFo8DE0wC3sOth9Dpv4rQLBoa
	hX7LD1kwceBCRphzG2sULg2zv0tfEAi6Tcu08c1Lj41r9r3wat/DWpNmx93aIZup44mGfIyS1h0
	O6NFUZAR8DomRvPXTrsGehFD3fhEHOdA6vzyAS9P9VkD8s002iabbGfcOlEphu6J1/ztXy1rOq8
	hDq4zyRkiM3m15nwjFz2Q49Y0aRr9Bh+kXdUSZj0ilb/4nYHQLoGlSSGKpVCV/LzAg6tjyROtR3
	Zvd9BwIts5ANckCb3tZgBMGRP3CjvO6XVTeAdSA42lVHEmRLqnN9zhcuP46Oe5CdcI50ibZb6jr
	9jHqtt8OK+ez7HZ/NzWr0YRrsY3ElnfjFuJBe/tkyFN1Wr5B7DhLwSIvO3v+bXsR7kqHhDDaQxs
	lBp/Yip8LocL2cQW6/sifs0br6g=
X-Received: by 2002:a05:600c:4504:b0:4bb:60bd:53b2 with SMTP id 5b1f17b1804b1-4bbeb84cce6mr4560785e9.6.1796342739555;
        Thu, 03 Dec 2026 16:05:39 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:59::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm11955695e9.7.2026.12.03.16.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:39 -0800 (PST)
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
Subject: [PATCH net-next 06/11] selftests: drv-net: tc_flower_police: Test police parameters
Date: Thu,  3 Dec 2026 16:05:16 -0800
Message-ID: <20261204000521.3396802-7-mohsin.bashr@gmail.com>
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

act_police supports more than a rate and a burst, and drivers usually
offload only a subset of it. Add police_params to cover the pipe exceed
action, peak rate, overhead and packet rate, and verify that traffic
shows the effect of each option the device accepts. If the device
rejects an option, the test checks that a plain police rule still works
and skips. A rejected rule must not be left behind.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 56 +++++++++++++++++--
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index cdff5cb6b6a3..66d32f6e13f7 100755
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
@@ -68,9 +69,9 @@ def _add_secondary_addr(cfg, want=None):
     return addr
 
 
-def _police(rate_mbit):
+def _police(rate_mbit, extra="", exceed="drop"):
     return (f"action police rate {rate_mbit}mbit burst 1m "
-            "conform-exceed drop/ok")
+            f"conform-exceed {exceed}/ok {extra}")
 
 
 def _try_filter(cfg, rule, action, pref):
@@ -82,10 +83,16 @@ def _try_filter(cfg, rule, action, pref):
     return res.ret == 0, res.stderr.strip()
 
 
-def _add_filter(cfg, rule, action, pref):
+def _add_filter(cfg, rule, action, pref, dst=None):
     added, err = _try_filter(cfg, rule, action, pref)
     if not added:
         raise KsftSkipEx(f"Rule not offloaded: {err}")
+    if dst is None:
+        return
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    if not _check_rate(got, RATE_MBIT, f"rule at pref {pref}"):
+        raise KsftFailEx(f"Police rule at pref {pref} not at the "
+                         "expected rate")
 
 
 def _filter_info(cfg, pref):
@@ -330,6 +337,46 @@ def police_dst_prefix(cfg):
         ksft_pr("LOCAL_PREFIX_V6 is a /120, shorter masks not checked")
 
 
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
+    reject it, and a plain police rule must then still limit the traffic,
+    after which the case is skipped.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    added, err = _try_filter(cfg, rule, action, pref=10)
+    if added:
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        _check_rate(got, expect, "policed flow")
+        return
+
+    if _filter_info(cfg, 10) is not None:
+        raise KsftFailEx(f"Rejected filter left behind: {err}")
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    reason = err.partition("\n")[0]
+    raise KsftSkipEx(f"Not offloaded: {reason}")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
@@ -339,7 +386,8 @@ def main() -> None:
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

