Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621599;
	b=cuXg5Ipaf5RfZHwZia5IcVZAvbhbJB/80+gwRMKaguX87vtJ+EQ2F5tQ+KbuMjUssPzb
	 ZwWtCGOFSMznos44UhlMhbL6DS89K7juqn48LykbERIkXbEC4GvHMhGQ1bdoaSJsBUe0p
	 EMESZDkgbYh33+tbMifX84+mjTVicE1t3jAkKZo7XbFLsrcr/kXIoMAQXQBVE+nnRxFuF
	 j7zceSLGJ/O6N0EQv0SOptRUTp+BXop5OWFzu3YVKDxAoaE8TKArO4wmyBGptmXR/Hiia
	 FgNdY+R5UKvyJtS8I7oTnA2bwPQjzeClA0efZX1zKlp8b9ubEN7kS4KhaSHBml/cIxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
	b=lOpxC67kGFSCHLqPzvvK871np+vtCN9k8B3kEDn94jOs69/0P5SV3N+0aProfDjiaCrb
	 Y7PqJlpDxXrAAOFK3r3tzSpmp43fXEifLGCajR1qbdBJrcwOGLlo1ORyiejBYHQLUzFM3
	 s0ucgatZbO7geWxqH95/U3QkRnraQM1pTBTpQgsmRM4dbh/nQWeTVBKdSANLiV+ncOOoX
	 ihF16zXHxjE+a2Wx/R3rOzdGBUVRgEgoZ9bYy28HYb/DGYA1Yv2+SZgtzze0mA6TrjlpB
	 8T9AHd8O2cOhPQsuj1pXhTndaeCmBodRRbGyfbVVvQ/MLzJU7BVuVWXIjrkPwShy+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zg4k1G;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACFD60A263C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACFD60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6zg4k1G
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso16520435e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621597; x=1797226397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
        b=Y6zg4k1GZtrjCMhefS3gmHKx26OYp09yuzT7yBZYC3oBqliv+wSHlcjMWZAZgPp0c9
         UcqEGuGHtKjsk/0lMwZKMwrmyYOuJNoMJARK4n9yvEBrvNW2iiUJL68BPVZuPMRoHJ7s
         zv6Ah3M8QuGlt7xOFlYvd7drttDDtT82bEFpEPBoTfJDQcnAImE6KMEM1IBW0MNaY2Qc
         hF38EVOm6jrlZCi5AMQ8ql+Cya/W04hQ1g+aixgWx+WitnJx5kjqybrJLTHZYdo6cDx3
         SbqP8O9LOgyfsolk0qrDrYmW4QI8+I3hQK8kM0chnOlvFn3xjn+NzSXP7eWKW8dXRaCe
         2IZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621597; x=1797226397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MJuu2cNOTLlEv8EqjcXplZba9V3LaRYzoYcFTD8PFlk=;
        b=bnZ7npOhpTAwTfGpuMBwSaJpSIWRhM9Nf83KmfZUghekSLZ1qEgIR3ocTNL4q46iNz
         tQQLwxX7PUZGwn6xciOqHih0NJkgrhJS3w6Lw+StjWSzgfHg7ju/ErsHysdX5SZo+kV5
         +ZxvSMJ1dioCHbppcniS4ETFtcAXtCCnRV6hCoNQqeOcgssozmkh1SiMs+SD9O3yye7y
         k0/z9EKDelYu03iezVvymqdQkSejVJCsHUawfxJ/UUXToRtc/hyfX85l3EIX9lgQuCWV
         84j00wR2vqy3Q12Ucom5C8egrM12rQjuW+kxV64Ba5AQ7P9XA5H02Vl2BvQdokJvoyBn
         aXIg==
X-Forwarded-Encrypted: i=1; AL+hErFKLdhcxzFhXIvUNzJCjHUthCPoytuYy5TJ8Wf41p1dqodVapbkjs9NYOCGCyVT+3BF3d1v7G1Cg11Rqlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E6Hj1C7C7ka+KsJqBsA+b3Hphw8ZkeKXpt84ypXEREG9FEkGk
	4C6aWvXvdXO+/RgCHCed3o6pK3CQRURY7938mDgutAK8wBSZ+/hQEs/m
X-Gm-Gg: AZFdTZchKEK96ktfdlfrmzTvLcJgjhgVdYppvxbSAYH0AFEZTata+KR147gFb31pO89
	Lf1UdmAybIjGgbhEAGkAzohP5GaAYviX2fiX1Z/jOnQ+a7p0KMhg1ne7Hpt21kz9DNvFr+puUb+
	/CxmEFcP4ByOElMmce935P2ALwSTLR0S29Sko/3EiGMmOsA2hmXOs90J9WBa+6xdvUdx7jx0ahn
	HIoUb8ubYq1Sa6FYiRtCNSEgL1ka42h1l4Ipxm8hvTgLTC1bvb6UXH25MoC6IJyHD0kQN0l2w6B
	P7ziT7Q5gJakGErsunhTIjh3qK5HCI0ov32IsAbJ3dvbHf4Fwyh5O3Zb0UbjDfO99nZNDE7vodu
	VESYbzlhqTqlUUOMDsqb0/kB9Cioh+AhOWERZZTGbAf0HD9BDK4WsS+OvYGXy7GHxynGdddgTwt
	gT2CzZ9gy8jWDRYPyXGd/NSrMwKRC6hC0y70SNQ9aerlx70+zLm/ZVpmGrUCyDegerlWrlHe1Nl
	eaiw5OsklyG0MBCoP1GceKHF1GiAxF8Hxuny2hpjGC+sjWlTh4yuDnA52aiHWm1K/Xy7inwFjsP
	h9F60yXWll1AnPTi+c4NyMOlXz4=
X-Received: by 2002:a05:600c:a113:b0:4bb:f02b:a2bc with SMTP id 5b1f17b1804b1-4bbf02ba419mr120380425e9.29.1796621597246;
        Sun, 06 Dec 2026 21:33:17 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:13::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm356925075e9.10.2026.12.06.21.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:16 -0800 (PST)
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
Subject: [PATCH net-next v2 08/11] selftests: drv-net: tc_flower_police: Test rule removal
Date: Sun,  6 Dec 2026 21:33:02 -0800
Message-ID: <20261207053305.1619757-9-mohsin.bashr@gmail.com>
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

Removing a policing rule must also remove the rate limit in hardware. Add
police_delete to verify that a flow is no longer limited once its rule is
deleted.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 26 +++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index c48cb2b69574..ee58885579f6 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -83,10 +83,16 @@ def _try_filter(cfg, rule, action, pref):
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
@@ -469,6 +475,21 @@ def police_priority(cfg, slow_pref, fast_pref, expect):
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
@@ -482,7 +503,8 @@ def main() -> None:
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

