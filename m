Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378116;
	b=Di62r908JQYZaDil7xMFog1t0GRtBqe0kWWBRdLkN+d3YJjwtLZj9m6hn8w1nBVUOSmF
	 2woXo2MhyeAioxvQj/wb7EOp99oPEQ4FkOtIeqcTTmA1WaEF1ewSqjqOaD2k05qgCQ5nJ
	 MIukj8euO6vqnwatH4SUqlVaUqhuR09GHvjeQs64BoKeCUgluiIRNu/zER3KecUS3OC/j
	 8UhZNV99LOApECkNWZSAQoJt4jFHAbBd56VWpfjn6gpXgUnmOdVGlGwJlT8cYlMQkuAgv
	 mSbGbxjEZc6CFxoiNwJkuCjTq5GJIftEK1cRWoiFLNXn5yLAaqJBuchvoa5BfzeVk6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
	b=eE0EqsqF57g9zyv1tNTr+BBpDC/ezrTo1JWb6l0NF+bxo7yZUWdm4TeIpk/maKIES5nU
	 7x1VkNkb/p6e9UuXXPtzQJnmYUzogCWu6S8KrLsp4Ygu04A2+W36pRmVIGjLrPVaA8kGU
	 e6dGsoBwai7om2PoGNf4xAdGLhIoFy6xKb++qfKMxAfat8q8P42K4EyVWpO/R8OLREdzX
	 LJ12VGpvDcZO5IML4VCz9+AjuihH7lCIYTeAPp98P0vYM+S+OB/INYBbUDVqP1OEHVegi
	 tAxQIpQmw7C+f/hc3DEYFYj1cG21VkfCIsge5YinBEVwPKvys5aTBorzlE8cXkgSoHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4afqZ5g;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D84606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D4afqZ5g
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eba406428so13700961cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378115; x=1797982915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
        b=D4afqZ5gOgA9jgbhGkahyES9vB9+qWsgOA2Uyks7CQefzejWNSno/SVKvRUeP3BJ2A
         UESMv7GI3RTFq60CoeJu6Ra5E4iK3KFrQ+6IE1QSaV5ugHvDSPW4tf1X8Ao9XRqnDGb7
         48KzON8X35aU8062XaFH3WJsVhnpWCrryUQQ0KlXyaahv4BNARy/p07azOfkLOAYxQ15
         imnE7pBp0Bzu6JtanIDuiCKpjmp+PemeWUgI7ReiPCGgpwQUbsnECqOtORc4WpDZ44GT
         ZM/hbxQSKl7tF4ZwnBW0ZqLybC491h0TW8Hl9iULjGIADID/rw9GUuYhpkxTIsf1zN3C
         sx1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378115; x=1797982915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4d4fjEKJm8lFyQy/6xS4JWxUSDBKwhYlK0rU+5LwGhU=;
        b=OnfQIPQ7bxPaWw2Vx+8y0Bu+t/6nHHnKRyp2mAY1zKpCAlOLAw+CJzkT261WRmAPPP
         19ASmsG5J077LutxVFDDKk3NRZYrj5Mi/vzZrBy/ABO0qjvCL6e3a2nmC136FQ17yPIP
         1H9xNSF6Ki0Nq5HoAg52EnpSQe1oHXPB59Wb8nbS/HFHbKBScrK5/nQDSo6LpD92giQN
         XzydMwDcDvxKlz4d+z291xx3Jvv8JBfVVCgrbjYLE0qCNrG7ErID74U/pD8SDucvH6H/
         q2U+rZKYocNQ0AJUS5WVR0/6lEksQ/Nqpna/X4imqT0YwkFykCi9OzM1UBxgEGDw5bHo
         w8CA==
X-Forwarded-Encrypted: i=1; AL+hErGNlpLqW/JU06WkRs+NqnLM8A1pida8ahqRiiwLKJ/YJM040wLBZo7GPceGRAlqNe3bDToN5vOBVZ4rHVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVn5vhjR6auIth7qa5sQYNpcvApHccjgwZdj6BhT1Umv3h51cU
	sYejn+awvh8Eb2qvKLC5nlYWOycOfk/Hyz+JE4nEhS2+u4fDqnq4g5pR
X-Gm-Gg: AZFdTZeEc9U6ywgbhjfoAiTdyJfaIPGVNM/wKedAnC1CU/Vg5daD0YTqEV8oRBhTjT6
	+Lxji4EY+lsIbPmBvnLGnJulcghuxNFDGmse5SHoaSRJCnF0aBy78jDg2YMz9YN2zDuI7eTYj2E
	4Q+1WvvVC4PT9f8Kbfx1tnpXnMJ+BGGPfpIWwNT0xFQAxJB6RRlYQVabb5Rz8F1MaAHaecm0xeq
	diyPwYYZf0GH6+ZkpmDEdh0NroybCXVE8Y+ObzHzio0rRXnLmXVoLNv2dsSThluoKlggzcFUW05
	iFjuNg4BQgTZ1GXYXF/KWzaO0+V9h0wI8rLrXq7yBv/3p5m+qu3H+beWVkXwTnNWTT7H8FY1GhA
	uR3+ACQ7ccF/3z0ObvRljRVMlYTrxhOs5lFuAcfHv/BOFqNlcm0hkWqrAmwP3F+V+vq+eGhDI27
	LWWQb7so8BJAr8gpvTAy8a2fZ9/XgV9WjY5jPKCbHEogBfz5cf8GsdfquRsGIPc+1eN4VhjJtRQ
	QQpx4hKivG1N1GIq6ILEXfvPudwpbbinEkG2YnxjiNT8o+5W4svra6PV03A2kYjum7C+O48agqs
	kkvCbDRe187yTxrarigFqh71DQ==
X-Received: by 2002:ac8:5d48:0:b0:533:31b5:bec5 with SMTP id d75a77b69052e-5603fe3a196mr4509451cf.17.1797378115106;
        Tue, 15 Dec 2026 15:41:55 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:c::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0d0647sm6032721cf.25.2026.12.15.15.41.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:54 -0800 (PST)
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
Subject: [PATCH net-next v3 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Tue, 15 Dec 2026 15:41:33 -0800
Message-ID: <20261215234136.574254-9-mohsin.bashr@gmail.com>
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

Removing a policing rule must also remove the rate limit in hardware. Add
police_delete to verify that a flow is no longer limited once its rule is
deleted. _add_filter() takes an optional destination, and then also checks
that the new rule holds traffic to it at the police rate.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 0940a25c29f3..2dbe10eb9535 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -83,10 +83,16 @@ def _try_filter(cfg, rule, action, pref):
     return res.ret == 0, res.stderr.strip()
 
 
-def _add_filter(cfg, rule, action, pref):
+def _add_filter(cfg, rule, action, pref, dst=None):
     added, err = _try_filter(cfg, rule, action, pref)
     if not added:
         raise KsftXfailEx(f"Rule not offloaded: {err}")
+    if dst is None:
+        return
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    if not _check_rate(got, RATE_MBIT, f"rule at pref {pref}"):
+        raise KsftFailEx(f"Police rule at pref {pref} not at the "
+                         "expected rate")
 
 
 def _filter_info(cfg, pref):
@@ -475,6 +481,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
     _check_rate(got, expect, "rule with the lower pref")
 
 
+def police_delete(cfg):
+    """
+    Check that deleting a rule removes the limit in hardware.
+    """
+    _setup_clsact(cfg)
+    rule, dst = _dst_ip_rule(cfg)
+
+    _check_baseline_rate(cfg)
+    _add_filter(cfg, rule, _police(RATE_MBIT), pref=10, dst=dst)
+
+    tc(f"filter del dev {cfg.ifname} ingress pref 10")
+    got = _iperf3(cfg, dst, OFFERED_MBIT)
+    _check_unpoliced(got, RATE_MBIT, "after delete")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -488,7 +509,8 @@ def main() -> None:
                   police_params,
                   police_independent,
                   police_shared_action,
-                  police_priority],
+                  police_priority,
+                  police_delete],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

