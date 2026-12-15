Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378114;
	b=Ukq2jtmRiM5luoRvpiF0YFh1/F9uPJBiv+p4GKEfc7I1uacI+aOpTXpsLEWG6eoArMe3
	 BE6Iw8ZIKiTXcebnD3Sbv1PNHbO7bTy5nKWZNqnkqIR45t83PhQhcpdMOp7BbrqWKsxfz
	 5C6czM6t9U1Bo148sNTJGSZ7HzrkYaXHupwO5F0ZSmM6oiuH6eqjqHWsoAII4bGFUNBMa
	 dqyABBHxJHfosJAj93dMkyxP7m/leiLpoOcc4XTuo0jLSKYGYmkaMymjQEhJlHcTI10+z
	 16ek6eILjJaDgH6sXdeOCRDLAII3z9VyTb0hnK5UzCzho9WPtljpFID2n/R4hRAxyeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xhlRkH7HCVqahaH55e7jZ87jnqkekIOKw7jLLUF5I5Q=;
	b=xYUE15OFM6wV0fwwH6fF9uc/ue68I02JMedlILgUdIHduF4dNY9qlzCymD31mijYhOz/
	 eEbH1lDCpopa16OlWEZBc4Cu0C0Pg9S4AC2ajUKrl0atArQBOM9OEdUhZWqjk3xVAVXGv
	 7HffhAYCBuU4psn3dBy/fmdKwX5qtsMEeQI6uvSHIsnafNbiOkRVhrDYARFq1Nwe9JOzQ
	 W5XbTt0JAOfUG/5QbIoDRc8Eus5kdO3ZH6KhTWvfh5d4Arl6ZbSE/YnSLRGhkdy68AoVZ
	 L1puBA+cM8sJQ+/WMkCqSSZtJyZso9VHdDaCLkYi7X3MSlz10SJ0eP3zOm7FodIdwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+b9lPDK;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98904606A689
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98904606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+b9lPDK
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560211b9935so13195481cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378112; x=1797982912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhlRkH7HCVqahaH55e7jZ87jnqkekIOKw7jLLUF5I5Q=;
        b=T+b9lPDKro/hjqltIMNiNIEIcmojvixuXkPOz2oB87fOk4LO9SICWDISU46Wf4t2np
         gvJqrndESTVocK0CJ9fsSzmuxarFVItvgJA1anlcnOazr4/mYcsVJ+qYPKwoDSm+0zQo
         7Pa9SZW/bNEg5536hUKvWdBWgu0EsxZK/Y10f02xx7aD6dXpo72vJWiJ359X+2uFYip3
         YLyfo/zB7A9gkkBnJr8hVX/NpbLYxe51216E1GskkMMKwgwP1rDw+lxfRUvlA40Auzpc
         YQ+aGXAqmrr7mHExZ9PEIN97SW0Zd69KXSM3RTDA6VM72yJs8rRqwSLCVymGm4tuxI1S
         co1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378112; x=1797982912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhlRkH7HCVqahaH55e7jZ87jnqkekIOKw7jLLUF5I5Q=;
        b=dlaQV0LBPxvI8NxyxML6by4psESoLCOkqOvQeQRJZGmw78Qsuk7LcdS0pBdwBaqOB3
         fWOSRNoL0HsZf4bGQnwkvN3Uc2sibg8C3Tqo7CM9PJYyZg4gm2PH2uAJNWRIMmnum7uW
         1kCxcGVD5v/9k2st1CH6XRVcsOjjMLJE/i00yWcGJb9NM99w/EeIMyZW08JFimi6C5Xt
         5XCXnsRKjrsHUEt+13FiznP/1U71IeNSx32fijvONIERc4s4xIKTL1SIFs9ME/G7UJ1V
         fKr5tfQMn5r/BXqbt5TVxjQrBU0+QxMO6ed588KCY0Mjqqr56K9797HbhK822ErqRJv3
         HGuA==
X-Forwarded-Encrypted: i=1; AL+hErHEidI33o1z847iN2kcVZA9jxmc9C5TIoThzI8XVj0+PyEYx2+rGXEM//6zLyDI2RIKAiazw6v3JCCwMTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxbTRHWbAMIYreaD6px84Y1F5v3RsHsLzkEhsGW6dPyKNEdqsi
	lWI/jav5ZeSX4ZZu8ScqkincaDbyCjqC66yn6sU+7RM+5oCrQDgMfGQk
X-Gm-Gg: AZFdTZdAQTz6C9+FmGu0fepKCddkG56re/KdprToVoAemkkMwNQn0CrBU/zOu22HVd7
	z3RpyzyfPWpWJnwahdTTAZ1JTnCgy27A5Q8tLGWjQumbtK8i9HfEL8tO+K4F91RxhBLefWbBJD5
	tSF8J2AZMMMXGHK3fzwutTYms3gvJtx/RSNFFrsFnUztGpUgzKr+eyh7sy0PYI9a8P+37PWRIkM
	dZGUrR0XalpplIA4YZp3m+3Y4Pdt8CFTzVvHgVBsH9GE5emd1e1pfO+7C30hopxQ0wZs+OsLYJe
	MzE3yBfjINrl96KvrKgpTwLcvVinpIYifNi9ukruGTTecmYbR0DII2et6lXRisJfSb/BuM6ijMD
	C7ezJVAQZKivBINIMOyGv1ZvJsrmk5sQ+YBaiKqqx0yIkmwypx2djyXG2/AYh7OsAkYyqKFZ1Bg
	qRYuROZ/BKn3nAY3TQVzID2RbyJQe9WVm6f1kQ25TGWJ1I366kYOdd0j+1a1mXf9sBkwX+crsJS
	MK0sPdB984tcySmW40ON7R23WBWUdgyDBxJinjLY5eyey2jaPir856J072AUqq16rIa/z0JEqCV
	maOh6xpN2EHx6571UPLTPZPsEdw=
X-Received: by 2002:a05:622a:4d8a:b0:532:caba:3ade with SMTP id d75a77b69052e-5603dc94a7dmr18478401cf.28.1797378112557;
        Tue, 15 Dec 2026 15:41:52 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:38::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm6178771cf.10.2026.12.15.15.41.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:51 -0800 (PST)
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
Subject: [PATCH net-next v3 07/11] selftests: drv-net: tc_flower_police: Test multiple policers
Date: Tue, 15 Dec 2026 15:41:32 -0800
Message-ID: <20261215234136.574254-8-mohsin.bashr@gmail.com>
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
rules is reported as an expected failure.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 99 ++++++++++++++++++-
 1 file changed, 98 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 95f99bf0e199..0940a25c29f3 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -14,6 +14,7 @@ from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import Iperf3Runner, NetDrvEpEnv
 from lib.py import set_ethtool_feat
 from lib.py import cmd, defer, ethtool, ip, tc
+from lib.py import rand_ports
 
 
 RATE_MBIT = 100
@@ -381,6 +382,99 @@ def police_params(cfg, action, expect):
     _check_rate(got, expect, "policed flow")
 
 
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
+        _xfail_rejected(cfg, err, 11, "Shared police action")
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
+        _xfail_rejected(cfg, err, fast_pref, "Second rule with the same match")
+
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_rate(got, expect, "rule with the lower pref")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -391,7 +485,10 @@ def main() -> None:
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

