Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621601;
	b=f4i6J2Yuj1LRKNkdu7IprTIcFArzNSIpO9Z2n5RQj1b4vrXwSXTtkmGCCCEd/CocGgf/
	 QIssk/dFgP09ixBfo3MlezljPfQlkAvdqyv6sP/z9huOXVOOyTZ/OC6Ri8qSX5u8JTf61
	 J3c8y4GAkZelMVfAg4HA5ZWAfUJ8qIDw0GoeAAq2jg5LwEHo2PJWnrgO6dM1pJj58dgKM
	 kVYPElzAH5seMYRGCEj0cOqTTXHFbLVuzO3et2E3NGBweAdpWUuR5B60bQMSsS+sOvado
	 CIwZrkYVwJFbrgHGLfqm1bhte++WjtU+QdxDxvS9/ue9VkiwfNyqXitthmCjUC9KuPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w8hJ/74m19emRApUaav1U8LpBEPN7U3sg2cOQ2ap0cc=;
	b=14pCAQttoGRe+yebPDWAvrtC4qo1jht8ixU2ADdx+sqfWD1EjXLnh0fvsACbmGXXncr5
	 5EkgMWdpb0y3C0iaGLK+5avPntVUUFW5/YpbdeB8YSoRgblmdgu03IUhp90Ms80WjbwnZ
	 jZdbA8nHtCDVOfp33zIl6Rg/7gsYZbNDZBOMmC8wf8k0vnmQAx1iT66f33jpgypLI0FrV
	 dxBv5DchpxP0U3zVI84UcSaee/rJxUBzgoB0vqU+0Xa5xziroXx4HMPxz8x8jfTRY7Njk
	 fTtrIpcbG9r4TILGzWO8Wi15AQr8GnL9AclXRQ4weR+UTqfJ1tStCDI/4JxFbjJv8Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9+F4ITc;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A37F60A2605
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A37F60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9+F4ITc
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so32635685e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621600; x=1797226400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8hJ/74m19emRApUaav1U8LpBEPN7U3sg2cOQ2ap0cc=;
        b=e9+F4ITceLSoawFeb9Yb+dFUPtR4xAyiJXXCKnYNxklbIeymzFjMZz3UDC3pL/7sjN
         e17kpDjK8AHCZazmIfimmGC6TtAMORtE7efnfbr9uIMz6DoPaewbkDD4dGvsyGftvCRP
         ExAOEE1tdADpG1P8WrBCkRAJKrzmM6fHQbFc3JPnAn+wxlsoPQnHyavSiIcNKBQzHFvO
         fbmeEiotx1Dj0KTtaOyB2arWS509DvkEb1OE+7GyKK2MmEadZvGw/0s6ohOpMMNNE4he
         wdrIaRs63VMCQY10l5MG72ekOzc4sbmtwJHrmR8ycYPW0JyCISFHsgIDdOxV3Yd6k2XP
         NyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621600; x=1797226400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w8hJ/74m19emRApUaav1U8LpBEPN7U3sg2cOQ2ap0cc=;
        b=sJvdR47liT7L1W7pxWBO5mC98Y+pi9p41BAqkKWysTxH7KwXjQ8xqyuOF+hJjZev0K
         AbhnqkBB9bw9FPkidvOLoZR0weph/m9/EqkH5mTQ8F2luAkJtpz1hGUddHQn7VKG2FXY
         6bZp/JfBBZ+Y/NBRY6spHbHQMzxgDdvWtwwXbA6eXyOvay0Zq8RTWCSZ55IZHNCFEDpA
         MEN3/VdIgXQGys7SZC8Powjl+JbV4VhMUm6O/HBK0gKVX0BPjWfrZ8RAZgACfOfhQfp/
         j+YeWP/iUBn91Y0b+Poy2o4Np7OH67peZOd6TgoFYXTOujPdODykTiEPPaiwAZ3N8OWO
         LUlA==
X-Forwarded-Encrypted: i=1; AL+hErGJqpyUjXmbIN5GVSYt/4WNcUcn8xWCYxna9COWwxJb5Dt00sCEp8akbczgFyswO9OZe/qjh3szNClJew8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ovVBlBOHHzUnAa15BifmzhmslIjpVMddup888joFsZmyVruHQ
	0sD3z49r5sbHBhuDY6jd0RoVv5Vg9o2ggp+UqxLSidsbs5RGkf5AFU4M+QA3WnkB
X-Gm-Gg: AZFdTZe+s3nozcI8pJnQYAysfqdnVVNKFcGr1A315Zrihmxg6ZNh9vKoIOId5hSLkqV
	oCIGvGn1NnWgcDha/i/gzR/15pnrVg4oSOTGom+g5jw/GbOlF3ZiGEnbylRDCt4m4Bi7CscU4kj
	0tdEqt0uNsmdvT4QI27ewtq7FFGgpAPD9iqapc6ixujM3v3aDT8iMMrZwK8axlcT1JhDrnv4vXz
	EPVrlFuTtFIVprpfFTFZgm5+WUEIkLjjuM9zBzi3qVYUfr8F+QaXa1CYSFxjGrFqNno4Kv5duKr
	9ekpejrs2juijv6EbgLMNPRX222rKhDQZegsMGw6K1fszWpGrIxxEQ8C335CbSVU/GLsjbDxzTz
	SKP+1Mdi4FDczLGLvuWma/842+iWzKLgNsPpY2e2kc0D4pzSRqaF1zsGtvkY6pQdcfS63p2SgSA
	e5uF4hAL8VLTaB8gi0TzWD29uqcjzn5HXcLxVMbpKCyvoHZXqXi/Ny+cVpmZuw7p9CF9JEQfE7F
	oK4C4o/WfV/+d0LCHHcl+UC/lDxi7mbXPD1U2cbcafRgHx3/e2VC2FIq1SdmI0sFCVRcPWHcD0a
	DRW6XIu/rrNOQV/iG6RSucX5244=
X-Received: by 2002:a05:600d:864d:10b0:4bb:aa6b:b7fc with SMTP id 5b1f17b1804b1-4bbe1a06a00mr200739285e9.15.1796621599952;
        Sun, 06 Dec 2026 21:33:19 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:2e::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm21209108f8f.15.2026.12.06.21.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:19 -0800 (PST)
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
Subject: [PATCH net-next v2 10/11] selftests: drv-net: tc_flower_police: Test policing with ntuple steering
Date: Sun,  6 Dec 2026 21:33:04 -0800
Message-ID: <20261207053305.1619757-11-mohsin.bashr@gmail.com>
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

An ntuple rule and a policer can match the same flow, and a device may
implement both with a single classifier lookup. Add police_with_ntuple to
verify that, in either install order, the flow is rate limited and lands on
the ntuple queue only. A device without ntuple filters, or one that rejects
the second rule, is skipped. A rejected policer must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 118 +++++++++++++++++-
 1 file changed, 117 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index f6e966f998d4..77da58d6989c 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -11,7 +11,7 @@ from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq, ksft_ge
 from lib.py import ksft_disruptive, ksft_variants, KsftNamedVariant
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx, NlError
-from lib.py import Iperf3Runner, NetDrvEpEnv, EthtoolFamily
+from lib.py import Iperf3Runner, NetDrvEpEnv, NetdevFamily, EthtoolFamily
 from lib.py import set_ethtool_feat
 from lib.py import cmd, ctl_file_write, defer, ethtool, ip, tc
 from lib.py import rand_port, rand_ports, wait_file
@@ -564,6 +564,120 @@ def police_ring_size(cfg):
     _check_rate(got, RATE_MBIT, "after ring resize")
 
 
+def _set_rss_indir(cfg, ehdr, indir):
+    try:
+        cfg.ethnl.rss_set(ehdr | {"indir": indir})
+    except NlError as ex:
+        raise KsftSkipEx("Cannot change the RSS indirection table") from ex
+    defer(cfg.ethnl.rss_set, ehdr | {"indir": None})
+
+
+def _require_ntuple(cfg):
+    feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
+    if not feat["active"]:
+        if feat["fixed"]:
+            raise KsftSkipEx("Device does not support ntuple-filters")
+        defer(ethtool, f"-K {cfg.ifname} ntuple-filters off")
+        cmd(f"ethtool -K {cfg.ifname} ntuple-filters on", fail=False)
+        feat = ethtool(f"-k {cfg.ifname}", json=True)[0]["ntuple-filters"]
+        if not feat["active"]:
+            raise KsftSkipEx("Cannot turn ntuple-filters on")
+
+
+def _rx_queue_pkts(cfg):
+    cfg.wait_hw_stats_settle()
+    try:
+        stats = cfg.netdevnl.qstats_get({"ifindex": cfg.ifindex,
+                                         "scope": ["queue"]}, dump=True)
+    except NlError as ex:
+        raise KsftSkipEx("Device does not report queue stats") from ex
+    pkts = {s["queue-id"]: s["rx-packets"] for s in stats
+            if s["queue-type"] == "rx" and "rx-packets" in s}
+    if not pkts:
+        raise KsftSkipEx("Device does not report RX packets per queue")
+    return pkts
+
+
+def _expected_pkts(mbit):
+    # The client sends for -t plus the -O second
+    return mbit * 1e6 * (MEASURE_SEC + 1) / 8 / IP6_PKT_LEN
+
+
+def _add_ntuple(cfg, flow):
+    res = cmd(f"ethtool -N {cfg.ifname} {flow}", fail=False)
+    if res.ret:
+        ksft_pr(res.stderr.strip())
+        raise KsftSkipEx("ntuple rule rejected")
+    defer(ethtool, f"-N {cfg.ifname} delete {int(res.stdout.split()[-1])}")
+
+
+@ksft_variants([
+    KsftNamedVariant("ntuple_first", True),
+    KsftNamedVariant("police_first", False),
+])
+def police_with_ntuple(cfg, ntuple_first):
+    """
+    Check that an ntuple rule and a police rule for the same flow both take
+    effect, whichever is installed first: the flow is policed and lands on
+    the ntuple queue only.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt < 2:
+        if channels.get("combined-max", 0) < 2:
+            raise KsftSkipEx("Need at least 2 combined channels")
+        defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+        defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+        try:
+            cfg.ethnl.channels_set(ehdr | {"combined-count": 2})
+        except NlError as ex:
+            raise KsftSkipEx("Cannot set 2 combined channels") from ex
+        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+                  lambda x: x.strip() == "1", deadline=30)
+        cnt = 2
+    queue = cnt - 1
+    _set_rss_indir(cfg, ehdr, [0])
+
+    _check_baseline_rate(cfg)
+    flow = f"flow-type udp6 dst-ip {dst} action {queue}"
+    if ntuple_first:
+        _add_ntuple(cfg, flow)
+        added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        if not added:
+            _skip_rejected(cfg, err, 10, "Policer next to the ntuple rule")
+    else:
+        _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        try:
+            _add_ntuple(cfg, flow)
+        except KsftSkipEx:
+            # Rejecting the ntuple rule must not break the policer
+            got = _iperf3(cfg, dst, OFFERED_MBIT)
+            if _check_rate(got, RATE_MBIT, "policer after ntuple rejection"):
+                raise
+            return
+
+    before = _rx_queue_pkts(cfg)
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    after = _rx_queue_pkts(cfg)
+    _check_rate(got, RATE_MBIT, "ntuple steered flow")
+
+    delta = {q: after[q] - before.get(q, 0) for q in after}
+    ksft_ge(delta.get(queue, 0), _expected_pkts(got) * 0.9,
+            f"Policed flow not on ntuple queue {queue}: {delta}")
+    idle = sum(delta.values()) - delta.get(0, 0) - delta.get(queue, 0)
+    ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -623,6 +737,7 @@ def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
         cfg.ethnl = EthtoolFamily()
+        cfg.netdevnl = NetdevFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -637,6 +752,7 @@ def main() -> None:
                   police_delete,
                   police_channels,
                   police_ring_size,
+                  police_with_ntuple,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

