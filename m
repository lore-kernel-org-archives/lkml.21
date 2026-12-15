Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378118;
	b=l9jn/YSBCXHmbIoMkFwc683dh/YL0qBQFz/R+mcNB9P3bq7l8b0HjbPJmVxlQ3ySKvX2
	 RLKa7bAZsh/KEdMuHaL+dKsmvEzhj+xtSnbDICvRwgGvDtJ1kRooUfqo50Xbh6uZUzavK
	 ruftG39e1GmdZ92dgpHdKfPTuUR2CjkMGhJE6c0xiecD6Mbf0H4VxUBr2w2+RwalQDqze
	 T+dH/ykXg2IjZeU4+xAO3ox9XbDOWg3FJXROK+EyCVjBABF1K3Byctm3t60FsiQsSy5HH
	 sGsNDGmBmd86rTHuoGwsbbvb0v3s8xw7QzVQD5aYuXhIiLJzgtpdqqYty79cNCkv9zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AJjDV3fNPH2uq1zvQP9h8xcjx4kPVzog/2NBFoPJ0Mw=;
	b=fPOQV1vu7Suy2TDITymnzCtTJDXsMKtId3L2ZJWh9A2yorGb2geIXfJ5KZhA4vOGsBiS
	 knJxNr7nCstn/al5qc2NhPjik89tsRufqmnrzE16rmOiNtSLWZ0qFTylTpFUyjyzcQWtq
	 RJJsLbVHPDcOOjmJF8c366kGMeteRKfAVGlEac0Z6uXFiBV1PmGoViPrB+InyHy9ltNrR
	 bddIMuHDFC2w4IEnDW/Lem1/PObiz4dgsA69bNxjRVwa5/Vmmozyt8mBMd2bilbQZONHc
	 4FrBjZfZVpAhJLnPmY9BFsz12xKOYwhRdsiFMGaj1YRTCR6L4ATdZwCbjO5tliAIGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/V2F2QP";
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D3B2606A69E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D3B2606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/V2F2QP
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9213922de73so16555416d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378117; x=1797982917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AJjDV3fNPH2uq1zvQP9h8xcjx4kPVzog/2NBFoPJ0Mw=;
        b=N/V2F2QPMXORzQyeJAt7eTr2rCTYE8SuHmt6EWMqAPSyhtAVhf3hTc0mG0KsaYUDPB
         hRDyeraCNlKQd30VgSqgHk0lvBzyN61kt7X5YLlQsInTuJ8jY7fiWOU1LneXzziwXvK0
         KEJlQ3veeusWV+nRRohc03KiGe077idUmRNxrghrO782nEGs/bjp4OY+FxY2+DqWAnD2
         SHXGxBF83SOWrXXa1AVU6eE3m27a2OzhW0ZPoTDh19IKRGjAIFkZd70PnkLHVgP/Yg5T
         oTVE6QVDfg6hvkElWikqUTRzwExzlBsvZCvrcOxpPtFtNaLljewBm5fA/9C3uVmCslSb
         NEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378117; x=1797982917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AJjDV3fNPH2uq1zvQP9h8xcjx4kPVzog/2NBFoPJ0Mw=;
        b=Gb2H/WswCB3s1R0NTLU7tSawfNiH7C+sAkAixTWrYBAPJupYnasFYsWXtyiYckiNc9
         iK9Q3fl42DJV8pMMEWEWm9Ye/uNfOxzWyX8Trg9qXKdKVMzDwkhkBLfazI1h6fS/7Dp1
         y6Lue13GXVfNupbB7PlmU4CiZ8aqzpp6zDTfNJqMmRz9NmeN13dvyLgqg7nElxCdvNa9
         fZ7OQgeHC7lK+mstP/lygzkXi/czvi/vt4oaktSFSULJqAGsXT4YxTSIQ1tbQK9zc378
         txLOeFfxk37Y4vhMlbNBj/8DnXXjJoZvCIhN5hobWqpFz4sZUfVsdH1nDfsFXLtCB//A
         7N8A==
X-Forwarded-Encrypted: i=1; AL+hErFRXSOlaKJda4SZnS7MlsKu+jnZa9Vynfdn3JL7InaH+TCRpxqNrpu63MxAmMrBPRdoMHI1BhA45wOYZb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFh0AoOdhgzJ0xf8ZwnkBv5I67VGMy/SpxHK4/cMmHDWLXU/Aga
	vKnS4p5rNL7V5+h9xBCQnVxu0hj+NE9JPn3rgjnGx8vCzXxmnMktxHci
X-Gm-Gg: AZFdTZf7SEC/W8wff6rHFNvJdL9sWl0XkaVexu6bxE/jlLdDQpTwozYpDpJdmM81nqB
	seTgLgcIXMN6EFKCBT9j09U95+golYCgKpc5Dbu4OZgvPv/QlOtbIKPW4zOmM4fC5j3Ei6SkXYy
	7KovHLjv0EkTfTpHC5w/6Sxtx/DJwd+ZdCgmzleQV119e8J3vhXOMky8bwZhjcIjL1YiQ0BUFKG
	PkqWAYBwkZi5H4zIpG37um5STBB5o3J0D5ATTfV6oOl3EOBr0nSyo9+4hwDML/6XSwNBZHQhFvB
	gssnBF6AhVzQcyWnQdnOQ5ID7bqCRQBsjS5e9S+okjfLEGWi+WNUqfngyB4a+2rcADRc+a5ORl0
	1x9fFHiYSfk5WmDauzBY7HXSxZiVqcG6QTivPxj872dExCLSRQYeA+wk5t4hqoSWwR1q07FIuMi
	0GWyizGDkzTGon18Mx2/y6MKfo85+GNrfaisnAsvlgOrkzueIFgBkZnR4+2rN/bPPPbXM0e2hNm
	/yTbcgHxGYyrz4SXGWJgx7+iy+izMSBzt2Uvg8cJZWAfGp2r6uPEXTmjtQxWnIQlVRBMmeJX1n3
	4qZxX1T0ywqdzGZnxxpsEEkkXQ==
X-Received: by 2002:a05:6214:311c:b0:921:c5d5:1e67 with SMTP id 6a1803df08f44-924358b022emr16964536d6.47.1797378117275;
        Tue, 15 Dec 2026 15:41:57 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:c::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm5990266d6.20.2026.12.15.15.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:56 -0800 (PST)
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
Subject: [PATCH net-next v3 09/11] selftests: drv-net: tc_flower_police: Test policing across reconfiguration
Date: Tue, 15 Dec 2026 15:41:34 -0800
Message-ID: <20261215234136.574254-10-mohsin.bashr@gmail.com>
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

Changing the channels or RX rings, or taking the link down and up, can be
disruptive to the device. Verify that a policing rule keeps limiting
traffic across each of these, and that a rule added while the link is down
takes effect once it is up.

The ring test doubles the RX ring size, or halves it if doubling would
exceed the maximum. A device that refuses the change is reported as an
expected failure. A device may reject a rule while the link is down, as
long as the rule is gone and does not police traffic once the link is up.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 151 +++++++++++++++++-
 1 file changed, 145 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 2dbe10eb9535..be4f1e204870 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -9,12 +9,12 @@ import tempfile
 import time
 from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
-from lib.py import ksft_variants, KsftNamedVariant
-from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
-from lib.py import Iperf3Runner, NetDrvEpEnv
+from lib.py import ksft_disruptive, ksft_variants, KsftNamedVariant
+from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx, NlError
+from lib.py import Iperf3Runner, NetDrvEpEnv, EthtoolFamily
 from lib.py import set_ethtool_feat
-from lib.py import cmd, defer, ethtool, ip, tc
-from lib.py import rand_ports
+from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
+from lib.py import rand_ports, wait_file
 
 
 RATE_MBIT = 100
@@ -496,9 +496,144 @@ def police_delete(cfg):
     _check_unpoliced(got, RATE_MBIT, "after delete")
 
 
+def police_channels(cfg):
+    """
+    Check that a police rule keeps working after the channel count changes.
+    """
+    _setup_clsact(cfg)
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftXfailEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if not cnt:
+        raise KsftXfailEx("Device does not use combined channels")
+    if cnt > 1:
+        new = cnt - 1
+    elif channels.get("combined-max", 0) > 1:
+        new = 2
+    else:
+        raise KsftXfailEx("Cannot change channel count")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    try:
+        cfg.ethnl.channels_set(ehdr | {"combined-count": new})
+    except NlError as ex:
+        raise KsftXfailEx(f"Cannot change the channel count to {new}: "
+                          f"{ex}") from ex
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    ksft_eq(cfg.ethnl.channels_get(ehdr)["combined-count"], new,
+            "Combined channel count")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after channel change")
+
+
+def police_ring_size(cfg):
+    """
+    Check that a police rule keeps working after the RX ring size changes.
+    """
+    _setup_clsact(cfg)
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        rings = cfg.ethnl.rings_get(ehdr)
+    except NlError as ex:
+        raise KsftXfailEx("ring-get not supported by device") from ex
+    if "rx" not in rings or "rx-max" not in rings:
+        raise KsftXfailEx("Device does not report its RX ring size")
+    cur = rings["rx"]
+    new = cur * 2 if cur * 2 <= rings["rx-max"] else cur // 2
+    if not new:
+        raise KsftXfailEx("Cannot change the RX ring size")
+
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    try:
+        cfg.ethnl.rings_set(ehdr | {"rx": new})
+    except NlError as ex:
+        raise KsftXfailEx(f"Cannot change the RX ring size to {new}: "
+                          f"{ex}") from ex
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.rings_set, ehdr | {"rx": cur})
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    ksft_eq(cfg.ethnl.rings_get(ehdr)["rx"], new, "RX ring size")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after ring resize")
+
+
+def _link_down(cfg):
+    ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
+    ip(f"link set dev {cfg.ifname} down")
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(ip, f"link set dev {cfg.ifname} up")
+
+
+def _link_up(cfg):
+    ip(f"link set dev {cfg.ifname} up")
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    if cmd(f"ping -c 1 -w 10 {cfg.remote_addr_v['6']}", fail=False).ret:
+        raise KsftFailEx("Cannot reach the remote after the link flap")
+
+
+@ksft_disruptive
+def police_link_flap(cfg):
+    """
+    Check that a police rule survives the link going down and up.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+    _link_down(cfg)
+    _link_up(cfg)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "after link flap")
+
+
+@ksft_disruptive
+def police_add_while_down(cfg):
+    """
+    Check that a police rule added while the link is down takes effect once
+    the link is up. The device may reject the rule instead, as long as it
+    leaves nothing behind.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _check_baseline_rate(cfg)
+    # Check that the device offloads the rule while the link is up
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    tc(f"filter del dev {cfg.ifname} ingress pref 10")
+    _link_down(cfg)
+    added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+    _link_up(cfg)
+    if not added:
+        ksft_pr(f"Rule rejected while the link was down: {err}")
+        if _filter_info(cfg, 10) is not None:
+            raise KsftFailEx("Rule rejected while the link was down left "
+                             "behind")
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        _check_unpoliced(got, RATE_MBIT, "rule rejected while down")
+        return
+    _check_in_hw(cfg, 10)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, RATE_MBIT, "added while down")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
+        cfg.ethnl = EthtoolFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -510,7 +645,11 @@ def main() -> None:
                   police_independent,
                   police_shared_action,
                   police_priority,
-                  police_delete],
+                  police_delete,
+                  police_channels,
+                  police_ring_size,
+                  police_link_flap,
+                  police_add_while_down],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

