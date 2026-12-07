Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621595;
	b=2B9sZC0nbmIIAsoREeh71IKVLqzaMfw4JQCpIY826TKgVbjmF/YQD41qY3tYkkZKkl5g
	 GdC3SxSlhMQRzADxSUMqYQPOjfUlNtrLg9+6vfhobOiS70PHqJGeWDnU0/EzimLjln909
	 1o/Dxo1SXXTvvPiyuS8gqAf+SENfSsGZJHWxhoNBaJTMHGcGAdpcopRaF8zYhrhsLaVic
	 2N1R+zxkEpCZ7HjTtIuDJU2dBeaUHt74Hulyn89vKRH9VM1bnDx2K6VxOOPi4B5u9lhvi
	 aNT20dOlxX/Oi8cgu9GBt33ASVfI46KQwuDdqO0kpXNfN56wl7R2WjK1NM0qero867A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
	b=Ju8Yox6HJsqh8Yty+pxkv86AyYnrVAurTmfSgRYDWyGm1xj05apr8zxDL4Jr3vznyOo6
	 uWCVzAPQ8/J3kvpGdYz2cK3JIm4xGAuMljdM4dF5XfGe2oIm5xrHPFGzz8UjUhJX14UCa
	 GCMUqVQo13AOD2urrQBqQHskNDBJWaar6+a6fu1K11GtqD1JoKrQAGHVecfVUqxDIA2zO
	 b+hepSlO0yE1WVg6wfuHU15AC0gL2I+J8FJFitILqZZ3+R9oqgDPm2r4PEt1FpAhwKLpM
	 UhODO7n0pYBjzB9+EjQVMwMUH8RHaectCNKsBhwWIswVd3oTCOvMBJhK+pm9xHQmwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6DRyct0;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F5C606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F5C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6DRyct0
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so30525675e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621593; x=1797226393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
        b=J6DRyct0Yl9KHvsx1aW1KNOrqnmosgnk3i6DTKP/Ehwixs+jwAWX0q7BE5USBsJ8Pm
         xv2lXu81pdPCQuCI1EIkzE5UV7jBbyfrFcgkWI93cbkbkcVDGOikTDv9g1rHx4aCb7gH
         ltmJ/5COsuh5k+fl+01MBGqAZ21m5DSoizMWPD0iaj9LLNJHI6FetNhxzstUk0u+BiZo
         4PSJ8H3/GDB4G8MhHP/Xm16NxEWevVud+OrN6dqKKYYJeUDnAWv1hAQmGnrrIjRK73DO
         /jWPzQH97v49HPvvI9FgOzv0VrsjMM3HfKrrBjI1Y4kXPUakrpo+I+inZK3TR9iKYLdK
         YIDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621593; x=1797226393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lO0L0IxPh+qlIJhND6ywXzOFDCcnf4Zi2uN/RlFhB2U=;
        b=qc37KWpNQcO6hH9+0RGNkvkOxG5j5n7fZI9RwZJXlIqadv9crjqU7Tr78EJ0fhE6t1
         zsN97V1qN0Rx6bNX8H4BxJAvUsO3Yx0j+3wAWqAkuxMRAycgtGLTLozf3u7GmVB2SgWi
         +cvNlZSdi0LDz9ggXmUvvPIIjf1mbYf+e7fqExA4unW5wDbtbjloBa11KvtL0q6G5n4y
         Kk3SV38/GfHEjEqJ8NotFxRiwWogHRu2q+8HNDMkTG7QINZmZHIbAo1DZjNOnYiwLaai
         KdjDIGwAEynpVjsOS+IgYq2XG4ob0n3SS15aqaDn2m5Sy128fc2KcwOGEZQ2KeXPkRcy
         NWWw==
X-Forwarded-Encrypted: i=1; AL+hErFinmq0EK75+SuaWn4JkmWf5p5xjQ1isrOG/d99LUxn8yc2/4OOU6NYBy1hHC8gQEwv4kqSQGhZTjkNM4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IpWHwXGiNYDEDDrIj4M/7wI8Oc4ZjlrpD2BtYpQNbrkEaYCgq
	uhMDphvYP+u8AxdkdpPa7xjGy3VLxUTh3K2SMdUrGbgvCSyyeMTZqh6z78239Iqg
X-Gm-Gg: AZFdTZftyIhdgB+Tr3MCzAGO8yaTXPDUnQ6nNNjh6usDopi5ICiNNUB4CPrK620mU44
	yK68UXwLnP/6hgHLv+d0Y1qJ6dm6T8yBq8tepKIFGszB81d+RVj3DgbJMbKDYK4VOY0ypxU0XkZ
	UvwWz428a4W/txdI+odtPHy0GoWw/s0Z1xtjb4AMj35HgczLNcqvIw7TIoMHFDfoJf0h1IPeY3D
	+Mbp64ZqMdtb+Xd4MMpDi8+bwGEOUCWllX8wsCRGI3TTxfmv8x53LwHbVrL98TPXaKHak9tEPvz
	Oxva+Xx1+WFtZwjpU892B4FJXZtY1pyS3gkWCJ2eNp85rLRV/pK457fxljSosN1oqw/hEj4RmMV
	WCFD2SO5l9F+5exO2669gCWQn6PCjAjZy8HzvfqK/0vTdzX9IYD5FZY2S1U0bzd2NLTdXODvBvX
	vKY8iWwtRZ3UAnPEnaVxnSS1hU47+aysi0B3bgu0Cn9IHkB1AQIFGG3WwlHlmudpoSlyCNnK5k/
	IZfCuFGSlMlLrhSuGmZk57XQmwN1Fvm80V/FLqBBUZ8NuucEiy3N9/wyAnbK6cHCyTkYCBzFV+9
	Y0o7J9Ew4ygh7ihtrrk8/oZw0jc=
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr120379065e9.29.1796621593280;
        Sun, 06 Dec 2026 21:33:13 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:19::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm21281529f8f.34.2026.12.06.21.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:12 -0800 (PST)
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
Subject: [PATCH net-next v2 05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
Date: Sun,  6 Dec 2026 21:32:59 -0800
Message-ID: <20261207053305.1619757-6-mohsin.bashr@gmail.com>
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

Flower can also match on a destination prefix. A device that ignores the
mask, or applies a longer one, polices only part of the prefix. Add
police_dst_prefix to verify that a /120 rule limits traffic to an address
in the upper half of the prefix and leaves traffic outside it alone.

The test skips if LOCAL_PREFIX_V6 is longer than /120 or the device rejects
the rule.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index fa88014399dd..6d99fe036ae6 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -298,6 +298,38 @@ def police_isolation(cfg):
     _check_unpoliced(got, RATE_MBIT, "other address")
 
 
+def police_dst_prefix(cfg):
+    """
+    Check that a destination prefix rule polices traffic to an address in
+    the prefix and leaves traffic to an address outside it alone.
+    """
+    _setup_clsact(cfg)
+    if _local_prefix(cfg).prefixlen > 120:
+        raise KsftSkipEx("LOCAL_PREFIX_V6 longer than /120")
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
@@ -306,7 +338,8 @@ def main() -> None:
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

