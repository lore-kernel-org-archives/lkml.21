Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621603;
	b=pjTJHuDeENDHDFeiwgqz0FxtYWcXG1sXGt7V+frJRyqnmJVEe+YZmPBxi5Yn6phAf9Q3
	 5VMp05iSOE+NJ+wiVh7r5Xqhk1OhiJPfSXwKqnvnhiRpgbi63xnFWN/vwV9CEauXe36NY
	 c91HQC+mVNenLciEeX1CU4D0c6mzaXbYKrLKt38OrIbfdb0LWhvBIedzQ9/Zw4jE6LsNA
	 t3O0CclPwnZt8VSkc28JD3i8m1VkiGIvAo1nYwCBmRrg01LU9kNgSHACxHunbYGWyOYr+
	 9from+kUSAx7f4uiKFJzLXdg/JSYgrw1g1QA+O1HONJaihLG2UZ1ReIV4H0VWQhgaMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KE0RxWJun3Qhbm+27MRjhsUPAdVJKA1B2eX0gsOfWTE=;
	b=Y6Lf/VZGVA6khP7qIU82qNUQynsn/bnAGLWCCwc8kW16YOWitZsz38NiUXHXLYZPbE8h
	 aI8Wi0V2knHBpedUXGf2jE8gOYvlaKCaHqUzwClrK7dlwL+HYj6dIuc3yn7EcqIiYucs7
	 jtbV16i+YqNbURsBUg4zkxyJk7+buf+EIu0bXV2Cym5zOC7fof56lFQkV0AR98k4v11nV
	 4IGBxW1aEA1JfLvSbHOm4LIM9pnWQUzpKZ7dfVoffWuEHRDszt9rnpMxHmLvdZkIHKYfv
	 OkfkSEch1xWWC6IXAbJY0vhKzl3CQ81qaJVK/0BUubArNHrM7e++pOQ/CTjye6IuVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFfk69Ue;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D869C60A2613
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D869C60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFfk69Ue
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1928852f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621601; x=1797226401; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KE0RxWJun3Qhbm+27MRjhsUPAdVJKA1B2eX0gsOfWTE=;
        b=NFfk69UeioBmqfOBNQA5kd0yy+wKO8xFGw67M0lsQ/SfSoroiz8HluW1OQBjbEHu14
         LxSCt+Wh06YBzKBPBv5pZhWV4qsQCSlDL95Y8d4JFbHFB3mp6t4PW3U7aQQFEa2rtrgi
         4TOKIKdimVGNHdJxNDJQriUc9PNZICiCQe5tcSs/sYDGSoveUi53TBuGt06NRAAeP3Gs
         azL7vpCehRZbTyMlsedn4BP4f3q3LbCUlSbQvJaPIRDq8tmbdXnZDDGuWhhRe74pF6pp
         /Ih6Q8QBbvIYX3Ku9HS0Yk7d5YDavILYIR0XN9xhKi7JkWANtKbj9zzPqw9k7SktjK8G
         lc2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621601; x=1797226401;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KE0RxWJun3Qhbm+27MRjhsUPAdVJKA1B2eX0gsOfWTE=;
        b=BIleYG/5c58HRSfzZhdcmylXsQEpTgENZnSu3qx6R3AjObTXmdsX6clLkK/gIkKBIa
         ZnSl6O+xdUY8iNfDhd116jSQJkjiRiFshov+VQ5YZxfWl7QgEqg+3pLVnHYW7J36ItCW
         jILuWry0FMatoTBygLOeB2mS4sL/bo7Jp162/Hzf6D2OGNlB+G3DX+f9H6+7CmTBRNou
         gMlfMxElpFY+AdsaCFfVlYzAI+hRh/n3uk56titQxdRIkdTTD9aVMkBBGiTFUdMLoQ7r
         5MXxmsZulcr0iKoSNxiDY3tJdD5cIGBculcL032GfOEhGSOIYwXuaqw4jeJPIe3i5BDC
         eYjQ==
X-Forwarded-Encrypted: i=1; AL+hErHkbl3Qd5z5/dsdU+imocP3M3lhqa164oNGUjU4Wqf06oV24O9vZZ0kku4utSujVDPdHoix1IJvfaoBcgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEz5dfTxWSWLXp/ZhS61Oihwr96ofidaX9YaGV5KLcIYBRgzgz
	4+lT3NvQ1dQXm3svpUWh5BfbPmCnQ7uMXg/uJx+fE3k1D9iXWmtADKJb
X-Gm-Gg: AZFdTZdtUNWaJsslMTIcA8MU0cw/A9jPzKR9oDqg1ARDTrl65tRkkaSToFj0iu9nG+z
	mVcRNJOh1Dia6FKKybPhG30bZkX5BMdEim8X0NsVuuq/pc7P1AfdVDa5tr6hO7NOKiAteYVhPGH
	xwe8Jm8hRDrj1JbQxnTxgrHAYofz+spve+aErr0LNNL/XwAh4DEc5fOCR7JleX/hguZ9zGgCZIf
	eFaMOrsvhf41Ckf6GsYJc+NIdSCMzuws8o8Hus1cW3eciyJOHp8rCKTvd5/KuwsW7Cvflf2ikUW
	4K6HfkfOIC7b6PgUohMSbyfGeB7WpfRwETwF6WAs5ZfVQ266kS7wXY90JH07tG51GnmgEaGunCz
	R3TAdbFwHpIjzxYdx3eN2lSBz05o7j3H9lOFvBDTtPNGG65TPrWG/jBsu/L4r9jsH990Uu98H65
	HOwUob+JwSzl5OJm70Xb/Eta9roY118NNWNCA/msxjhkUYF+9syO4fMBexa6Jn1HgPE79PONuCT
	7BBLCcP6AGeCDwSCS/fpOhWXxVttAg4yEpPf/yF1B67RrTRXxGQMGQSZ0qftpTqSjHEyHj5U4J/
	RuULdBNiQbYfPLvOob2l7uXZyzlq4hgOPu2ilmNBTrbjhOw=
X-Received: by 2002:a05:6000:178a:b0:4aa:2afc:e63b with SMTP id ffacd0b85a97d-4d1eb125e56mr20802248f8f.36.1796621601243;
        Sun, 06 Dec 2026 21:33:21 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:f::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm18016691f8f.31.2026.12.06.21.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:20 -0800 (PST)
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
Subject: [PATCH net-next v2 11/11] selftests: drv-net: tc_flower_police: Test policing with RSS contexts
Date: Sun,  6 Dec 2026 21:33:05 -0800
Message-ID: <20261207053305.1619757-12-mohsin.bashr@gmail.com>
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

Containers often get their own RSS context, with an ntuple rule steering
the container address to its queues. Add police_rss_ctx to verify that the
policers of two such containers limit their own traffic at their own rate
once it is steered to their context. The test needs 6 combined channels,
ntuple filters and RSS contexts, and skips otherwise.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 77da58d6989c..d58e194ac0e8 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -678,6 +678,70 @@ def police_with_ntuple(cfg, ntuple_first):
     ksft_eq(idle, 0, f"Traffic on queues other than 0 and {queue}: {delta}")
 
 
+def police_rss_ctx(cfg):
+    """
+    Check policing of flows steered to RSS contexts: each flow is limited
+    to its own rate and stays on the queues of its context.
+    """
+    _setup_clsact(cfg)
+    _require_ntuple(cfg)
+    _rx_queue_pkts(cfg)
+
+    ehdr = {"header": {"dev-index": cfg.ifindex}}
+    try:
+        channels = cfg.ethnl.channels_get(ehdr)
+    except NlError as ex:
+        raise KsftSkipEx("channel-get not supported by device") from ex
+    cnt = channels.get("combined-count", 0)
+    if cnt < 6:
+        if channels.get("combined-max", 0) < 6:
+            raise KsftSkipEx("Need 6 combined channels")
+        defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
+              lambda x: x.strip() == "1", deadline=30)
+        defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
+        try:
+            cfg.ethnl.channels_set(ehdr | {"combined-count": 6})
+        except NlError as ex:
+            raise KsftSkipEx("Cannot set 6 combined channels") from ex
+        wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
+                  lambda x: x.strip() == "1", deadline=30)
+
+    # Steer all other traffic to the default queues 0 and 1
+    _set_rss_indir(cfg, ehdr, [0, 1])
+    flows = []
+    for i in range(2):
+        queues = [2 + 2 * i, 3 + 2 * i]
+        try:
+            ctx = cfg.ethnl.rss_create_act(ehdr | {"indir": queues})["context"]
+        except NlError as ex:
+            raise KsftSkipEx("RSS context not created") from ex
+        defer(cfg.ethnl.rss_delete_act, ehdr | {"context": ctx})
+
+        dst = _add_secondary_addr(cfg)
+        _add_ntuple(cfg, f"flow-type ip6 dst-ip {dst} context {ctx}")
+
+        rule = f"protocol ipv6 flower dst_ip {dst}"
+        limit = RATE_MBIT // 2 * (i + 1)
+        flows.append((rule, dst, limit, queues))
+
+    _check_baseline_rate(cfg)
+    for i, (rule, _, limit, _) in enumerate(flows):
+        _add_filter(cfg, rule, _police(limit), pref=10 + i)
+
+    for i, (_, dst, limit, queues) in enumerate(flows):
+        other = flows[1 - i][3]
+        before = _rx_queue_pkts(cfg)
+        got = _iperf3(cfg, dst, OFFERED_MBIT)
+        after = _rx_queue_pkts(cfg)
+        delta = {q: after[q] - before.get(q, 0) for q in after}
+        expected = _expected_pkts(got)
+        _check_rate(got, limit, f"context {i}")
+        ksft_ge(sum(delta.get(q, 0) for q in queues), expected * 0.9,
+                f"Context {i} traffic not on queues {queues}: {delta}")
+        ksft_eq(sum(delta.get(q, 0) for q in other), 0,
+                f"Context {i} traffic on the other context: {delta}")
+
+
 def _link_down(cfg):
     ctl_file_write("/proc/sys/net/ipv6/conf/all/keep_addr_on_down", 1)
     ip(f"link set dev {cfg.ifname} down")
@@ -753,6 +817,7 @@ def main() -> None:
                   police_channels,
                   police_ring_size,
                   police_with_ntuple,
+                  police_rss_ctx,
                   police_link_flap,
                   police_add_while_down],
                  args=(cfg,))
-- 
2.53.1-Meta

