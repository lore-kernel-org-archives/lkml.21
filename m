Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378121;
	b=WDL7F7fZGjl/qBAfPm5IjfPTXC70qNipAzSM4jPe65Rghgs93Ott4uxSyNXkvTTR5V+x
	 vbBUrzzJJRjghqTXaWtl5kpHhwjCfod7VGRHxBpZlbtPH8LRZPdLzKi1WGTg0kVTTgouz
	 9IRBaiiQF2F1fMjZbC16zxnH8RbpDrU71oGGT8OmmBFjfWktHlsoNLxxp8SQGFpS6dZsF
	 KCBxZ71Pma42+MiRCpKaQcZjBV8U2G/OEg09/8PtZwYVgTIM+7uwF/j29XZopcsaL8JW6
	 fsRXinPtzqzhE/1a/JGI68IXtEPbTcDEtloulPXkGdmQg1NWVb4nkV2wRw2t3wN6jgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
	b=ugzolG5bGG2j3UrCOf60ajKceBoW7HIUoXaPf/aGNXaH0ab7S1ojKYxS2mnJvcu9sPax
	 VU31cBQxoyHhP0z1QIQQRJjW17Gmhm/AyTxF1c3ZxjoyGwbWXunzu4Pwdb8Lm5J9fNaEm
	 Z7paM1hj+G30I6iPhI2/TIZUqBPnZ+Ns7nSAcT6ibJyp3ShFscfhjYc6fWD+s1FIUx01Q
	 qaCeyMUOMgwRsuS4bDSjjeDl4jQuVc/iUOoeaqTl9XBpDraPeteUGSB7WkfSrU6HAQYCn
	 O7tpQdf9fLCH9sAHIuBm4BGNQ209UgfZuHe1gB7ibfJPiDzR7y52UsSEnuvUMjTSA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9d7+qj8;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC05606A692
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC05606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9d7+qj8
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c95320a9fso142842785a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:42:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378119; x=1797982919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
        b=G9d7+qj8nQW58nJT+qXttJZREBZbaisUkQ7XesTWxy9hRcbSJT4btuBwvPGV/tnW4y
         M98/tcW2gOlyriXgwhV1+Wd5amFeEPb34msI4J18sE27ZhHixf5e5xfnAnSHxm5JYs6z
         SQ0ttEyN3pjYa4bEVThxyOk5891lmbKy6cY8HV/T0KGlfLGhbS8u7SqVbWmVlQpTVl0h
         NDJSW05qNoR+tyCdA/sgux4Circ0/27J7gZrBMYY1PYGxqil6+Fwt1avSX17f5tYhwla
         YTbj1AaWsJf/OvmFes5fC4pOBMcVoKP8/e2A4SqHTjtP7Z1GTQQhZcsDKmJeRQDVw/1t
         px0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378119; x=1797982919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cPKYubVPtNuvYo38lOedx88wMZta51YahfJ1jo3GhiE=;
        b=qfQpHDDWxAwsKVDkjRLmFAPyFAmOBdpirhxOwRcYvCCOFGrdY8VDaVa2D2biw3g5wo
         wHn7KDPQzRtMkc2P38GH5mgic+ia8W0hy2ovfu+sSvZ5P+itN8y7zE6wJXpLmVB6FtMc
         FfDFMelhqGh7EmBnJGImK6Pbrz4qQNo/gEWDC1K0v+s6oFrJEyIzGtOEDJoI9A+5lPjv
         tYqmd1+Ff5Bi94kWt20DsiYQK5AdsZoJ8PGqlCkQpXUqs8Ha9Jq6kQWSXEyYk9YqdFuX
         hQXLdswU9pT+R/KRcwcJpwx8+i+HSxKsUZCtsFRP6WgqmF/tE1vtkX9bdtBVkXCsVJPH
         G+mg==
X-Forwarded-Encrypted: i=1; AL+hErG+j0jrTsTw6qmuz05RM2JTFTrP/JU8LAYuVm+pAVrlVqmL9p/tysxQqQzlNxmVOYQle7YFJBuzDMrcJWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVP2wuWuPfR2NYindzSkVHOO7b69AuhujkO/mabxd9dQxTesXN
	q6kzll3PN0cIKIpJQjdWE1dkbuSIj+KXJsqWY7qGInxuxAkYJiRKdXkU
X-Gm-Gg: AZFdTZd+hn5vuLW8NakddMTblumH9qP+g7nsIaaUMbXB4B+jWE85lg+0NAnqjtBADJp
	nMJOXYsR5aNJWsmt5FIsw2+e1oCge0/KvyMcbqwvPttGksagBu7mgjcpWVORmh82XTMDZzgCkMG
	fBnQh35+LFLQmZD1oInWmzjUpJIMA9hJXLv3ZFJxS6rbaLHR2qCrhtPB0FtCvdsqzAApIqYURjm
	XtAgtpo/DEkwOtDtBIHg7JP0FdEFKYSG8tsEMZ2FCv9d1zY4Ggzt2JMoITljLXZVs15JK8MRwqu
	uA6/ZsbXz95zejqwMFjtJWgwptETznr6UzbNNvBIYwOHJvq13s5hcrFRKy9GmzRckj4YIq1t2pu
	w7WcPq88BzOVN8NOSZIhjWkUnAX7HU4mhrvu81oMNb2RkkGIQIHoRAgjeRVyNoQTTWQzClIyZkz
	SG3wFn7yxx+paQbK+vrM9qa7agFCb1qcae/V4bLKjwMBu5XTlc/C57GnF6bSTTVdGoPdlQNYNO0
	OuXJ5psRNShaqLE+vR2mOvONo3I49zmqS5Efq56ORSoTJO753/LwkvMY5GPY7AyNpxGmPlOQw45
	q3PBkB3ZyKOtlkVI4Df7iz/1mb0=
X-Received: by 2002:a05:620a:4403:b0:94a:7baf:a2cb with SMTP id af79cd13be357-94d47c01768mr152969085a.80.1797378119389;
        Tue, 15 Dec 2026 15:41:59 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:33::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm60961285a.2.2026.12.15.15.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:58 -0800 (PST)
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
Subject: [PATCH net-next v3 10/11] selftests: drv-net: tc_flower_police: Test policing with ntuple steering
Date: Tue, 15 Dec 2026 15:41:35 -0800
Message-ID: <20261215234136.574254-11-mohsin.bashr@gmail.com>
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

An ntuple rule and a policer can match the same flow, and a device may
implement both with a single classifier lookup. Add police_with_ntuple to
verify that, in either install order, the flow is rate limited and lands on
the ntuple queue. A device without ntuple filters, or one that rejects the
policer next to the ntuple rule, is reported as an expected failure. A
device that rejects the ntuple rule must still police the flow. A rejected
policer must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 118 +++++++++++++++++-
 1 file changed, 117 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index be4f1e204870..d41b2f7e4a14 100755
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
 from lib.py import rand_ports, wait_file
@@ -570,6 +570,120 @@ def police_ring_size(cfg):
     _check_rate(got, RATE_MBIT, "after ring resize")
 
 
+def _set_rss_indir(cfg, ehdr, indir):
+    try:
+        cfg.ethnl.rss_set(ehdr | {"indir": indir})
+    except NlError as ex:
+        raise KsftXfailEx("Cannot change the RSS indirection table") from ex
+    defer(cfg.ethnl.rss_set, ehdr | {"indir": None})
+
+
+def _require_ntuple(cfg):
+    feats = ethtool(f"-k {cfg.ifname}", json=True)[0]
+    try:
+        set_ethtool_feat(cfg.ifname, feats, {"ntuple-filters": True})
+    except CmdExitFailure as ex:
+        raise KsftXfailEx("Cannot turn ntuple-filters on") from ex
+
+
+def _require_channels(cfg, ehdr, need):
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftXfailEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt >= need:
+        return cnt
+    if channels.get("combined-max", 0) < need:
+        raise KsftXfailEx(f"Need {need} combined channels")
+    try:
+        cfg.ethnl.channels_set(ehdr | {"combined-count": need})
+    except NlError as ex:
+        raise KsftXfailEx(f"Cannot set {need} combined channels") from ex
+    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+          lambda x: x.strip() == "1", deadline=30)
+    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+    return need
+
+
+def _rx_queue_pkts(cfg):
+    cfg.wait_hw_stats_settle()
+    try:
+        stats = cfg.netdevnl.qstats_get({"ifindex": cfg.ifindex,
+                                         "scope": ["queue"]}, dump=True)
+    except NlError as ex:
+        raise KsftXfailEx("Device does not report queue stats") from ex
+    pkts = {s["queue-id"]: s["rx-packets"] for s in stats
+            if s["queue-type"] == "rx" and "rx-packets" in s}
+    if not pkts:
+        raise KsftXfailEx("Device does not report RX packets per queue")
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
+        raise KsftXfailEx("ntuple rule rejected")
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
+    the ntuple queue.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    queue = _require_channels(cfg, ehdr, 2) - 1
+    _set_rss_indir(cfg, ehdr, [0])
+
+    _check_baseline_rate(cfg)
+    flow = f"flow-type udp6 dst-ip {dst} action {queue}"
+    if ntuple_first:
+        _add_ntuple(cfg, flow)
+        added, err = _try_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        if not added:
+            _xfail_rejected(cfg, err, 10, "Policer next to the ntuple rule")
+    else:
+        _add_filter(cfg, rule, _police(RATE_MBIT), pref=10)
+        try:
+            _add_ntuple(cfg, flow)
+        except KsftXfailEx:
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
@@ -634,6 +748,7 @@ def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
         cfg.ethnl = EthtoolFamily()
+        cfg.netdevnl = NetdevFamily()
         cfg.baseline = None
         ksft_run([offload_flags,
                   police_no_leak,
@@ -648,6 +763,7 @@ def main() -> None:
                   police_delete,
                   police_channels,
                   police_ring_size,
+                  police_with_ntuple,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

