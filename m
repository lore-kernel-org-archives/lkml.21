Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342739;
	b=F0BtB7HnE2G7ySkwCYq9lJEmx0nLNrOtVQc4K0PGtyv53fTM1rbdld3rvU+li849SlBN
	 2SNUWcC2QsmK/w8ysPNjWndVs+ay30JdSoK1kS3ueEjcx9nUFz6Bn2TvwEYYpY+jpRxia
	 7Abg6ywdEswabKo+zw+x0Zp78p/8PgPnhxHw8MYBocUTXMr8ly/x/4i5Etpq5MYFrshko
	 8VTsW+ulOqHLhUEboG/a/IS559/zUXpS0e3a3y8c0f7eSe0sZab/tufBdqYm48NELXAHb
	 /RYcENc6EcEcDhBSQAvenlA7rBX9DWvV8nqa3E4B/1l4TEiIiZNM+iQOoR+NDaQssuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NrOCHDMjgbB5KnHiB5/n9+Ppa8bXmsnp6nCqqq7aDXc=;
	b=P93azz3OzzRSjOHPItjZIgKKJRK1OvCwzRE8tME+tjYxP191R0nwIUFjrPXaxkUZ8iFk
	 6nXa+ETuOlaneLrsWXm0M3HuwZofbkjG8mponqMiW8lWsCXuR4aYatCMD1VR2mWglx5et
	 2dju9AG0lu7iBiT8YWbiq79pHd1ZxGykmF6kLEXkKfex/LrAh5ZfZqugyzFsS/EMdPgw2
	 J+DqB0UhzBWZWic993ffYOwZfQnF6gaVyKhIINb9fntSHrxPzhexQaisMgB75GKq42/eA
	 HrOhE4UXNsuSgW/fWd9VkGdckZi+QJNBYlWIXZrB8rt9dagovx/63AQi2tXpYHpgTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xnGr/2VN";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A33606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A33606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnGr/2VN
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3502365e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342738; x=1796947538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NrOCHDMjgbB5KnHiB5/n9+Ppa8bXmsnp6nCqqq7aDXc=;
        b=xnGr/2VNuMEFv37oGb54oDozaJp2U4HJe3FuBPcEeqcq75s98J4VHwZHur9kJnQsyN
         0ph/TGQLJHQaW0vnUQfR1w+rqTRsIS6OCtK6lME554jseDDG7SIvElV8DoeTAEz13Su/
         Mju17anfIYYQoVolZUeOHBe8SWQZrNzWrFgyuDybo5sJmCAKmw7RW53Fw8Td1+oq422x
         rJilD6B4LnYSxvJS1ZxjMIGSY+l6D2uRp97Py7kN/h8Na+Tnrm8kgOW4cKilDo5l7ntw
         QKk1PBBddYgYf6aen+eJ2DUc86j/9GMD+9nNpT8HsSEKggA9v6bS6CgvDG6iXEjtrrfH
         nzlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342738; x=1796947538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NrOCHDMjgbB5KnHiB5/n9+Ppa8bXmsnp6nCqqq7aDXc=;
        b=PbHhF2Flw1pftaG6P89jN1UTkixQSkNkCoigDB/DjQ3G6/Xyxr61AOI9x7Ndo0ScxD
         83BmaQAq8TinM3a5pb3EqXZCJdjgOOke/Z/wJnPpKtoEO0sPDUREwjyP/dAoIjbcyp7M
         Fxd1WMMB+Jb8LyRbwZOyO21rw0CESX1OclL0t86jtE+G3b78hQSzhOvuzXhjfRTaup5G
         swLpOQPkiZYipT9vKSHafZmYl9jhiNY97FOeizPXIGOpXXKUzyVjSde2Citixj8Povl0
         n/voFTr/iCVkrOHxZIZsL8mAeTE+TEhXi18nyabifcaGVRxUUta+7hXt7qN+/PEOFZjT
         S7Xg==
X-Forwarded-Encrypted: i=1; AL+hErFAZ47tFMAk/JutvuL6S4yvS2VpIHkriOHHWrTBoZChJv55eDArF89iMVw2cgDy6Sc7Je882WNYYalDQ90=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jxr5s0FRIBvxPKaLHbqyYUcPZoU2IDv15aEebTfumHHbDotaH
	SreVqV8MFl2BFNTsTJJCAnkkLYeG0Qvt3zGb9sKj8KUgoyqLC098Fxxc
X-Gm-Gg: AZFdTZc/F76rHzhtU/iv2YNPSPa+EUHvFJ7gM6Cc4fNQB04Qbfi+EXwF8XyAaG95GY1
	Prc9cVwBUS16+qY7Gkp1Y0DlcXKsuSMhlv1BXdS56lnQbahz3+R6es//uLkUQzhE06bkzCXKVge
	U8H4J7vH7fJ8+bIdPD+YnppVf22qBjBoBXKP6KtEcFbfWLGgVt93IETulKR8y/uz1L4/grzpWyU
	VoMUwwIVS5VR/IPSvJYwODSVComCvkGSS73uDpsgm75nTaGtlMFE+G/e0GBySFenjai2RJZEd/j
	lpE530R4t8lVcPW7IEiWUSDLLZLhDhKfeyGgieGZw2QjRK/yh21fuBShrv3Yicvz3WRnWBaIYGI
	PCOXgxPso46SvXC0KGaM6i6EKWMaFwa7epFmWg46Fv9XPwow+oJOdG9ymiJbbEMrBQvQyVF0OUB
	kwXFv33Dn7byIlxZDxOjyirr5QWEx2UnfygO3BqCJR7/aE6ZLisfvDWJJR+UtrVUOuDokMbkLU0
	5BSsAn0Rm7McaZQQJ0L4Ks4PiVP3XK+UJmq+XIXBZVl9COAbPa9MQziYcqBUxrcBFI2mhn7W7aS
	Aer/bAPDzl6ZES+tLB+/Jo+XSKg=
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr6310155e9.2.1796342738101;
        Thu, 03 Dec 2026 16:05:38 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:4f::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm1872814f8f.48.2026.12.03.16.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:05:36 -0800 (PST)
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
Subject: [PATCH net-next 05/11] selftests: drv-net: tc_flower_police: Test destination prefix rules
Date: Thu,  3 Dec 2026 16:05:15 -0800
Message-ID: <20261204000521.3396802-6-mohsin.bashr@gmail.com>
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

Flower can also match on a destination prefix. A device that ignores
the mask, or applies a longer one, polices only part of the prefix. Add
police_dst_prefix to verify that a /120 rule limits traffic to an address
in the upper half of the prefix and leaves traffic outside it alone.

The test skips if LOCAL_PREFIX_V6 is longer than /120 or the device
rejects the rule.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index b42ed22419ad..cdff5cb6b6a3 100755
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
     with NetDrvEpEnv(__file__, nsim_test=False) as cfg:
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

