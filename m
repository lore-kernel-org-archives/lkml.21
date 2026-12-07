Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621596;
	b=vkatIo5fSaLyRZc5SDCtqQA+XfGVI9Ph3lcdaUzg0JRuErgR8JCRihnucbKCB8VMNDax
	 7zfVxlxycQyz/b6BA6DwlhH9kXjUrlF0LUXpHQmw4wfrjRglaTmRF0kc+RKXhGVCoT5AB
	 AewrzLJ9lkmtWehOEO7IIm/2BrDNrFGXXon09vfDNndgik7Qgg+CgH52b+ZdClidgrsek
	 znd0JTOWzDdmmhUh9Dn97tWuv8n0yp2B/EIzDowl3IM7Jnb9YMydAuyf5pTtgHXSyykCi
	 qPNDToS8hY5YBQ/8WIBXyNaybzLirRB8eaI+FujANtOHWyLD3WkX9fzuOHj6SJYC9Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
	b=SmjOqIAxzVCfqD8JIKXMfW6n3qjW/IBE0G7GtzpuUPQq7fqu1yDeJMFbsbdRp0HSIOnI
	 T01KSqpfRm/fLYLczYmvMkcggSBlw/tWA9r3K9NH6jThlhfiAldsk4xhSVUQbOHVDCV7n
	 e/waw+KXKteGA45J+AQnIBf469iGjk6asDeV7Byt50BYP78KTcZxj+3wLq5R5A//ZFHBd
	 jj8Gcjd/Z9pj7PheDBdXXfQCndc9jaypE2O/sTBr8hIf1zaOY8KOI+gpyC7WuGUqHBcyx
	 f7p59QesxOWItselXvCCogJju+m6/EtLYhLCIAXIKvfqiOrHKPKxU2XMmjxF1/tSwog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKm7eX7A;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D4860A260C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D4860A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKm7eX7A
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dee593f18so3110118f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621595; x=1797226395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
        b=fKm7eX7AHeaB55eYSnUPS+DBiStVWQWXLItx755VDcd4qxgATJtYD9dt8tHiTmuTBx
         HC8J7MZNGaWQoIwzlAmoE1CP2NuJgOwGneocBO81Q/ONAq1HlwMvL0wtYhsNVQxXA3ka
         Qo40Ti8V2Ky9VJOvGasx7JidBi7R27N9CP2Hl8AbEWlSmxaPjpaGXG8LMzE2ko4eYSTN
         Ek5Iinu6O4zyMBOh8rk8nFEsFPlfYnW8mDI36lg6izD4h8vslHJFPgPHNYFuIX3SF1AV
         BHIEBOsDk59lq14703gj4RFwLh/ISiz2UxRhQhf/3LWyrV6uJV9D5Sc3/QwAsYKccGrg
         HPBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621595; x=1797226395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vfAVRaTsjALPh8u+PlDi3a7IBwWJQzhyDNkyJTFHT4=;
        b=XyyGE63cHBfIeP8vqbrCQHL7HpNjt4CWHT/oMU3RCb/UfjwNbcNU4CcL2MeWBMhTkx
         LnINKcwjtv8KNVWblArW/JU7YeH9mBnSmsk7qonyO1GmngS2QbIPn77QPx3oih+fi5i4
         cGLM1ZPLtt6Lqlv5ixfVpwmozX8kMPa5KE7DqJ8m/OhPL5fdJw6OrxpAHYDjQGE84PTJ
         Eu/vGr69lhC5O0pM0ivi3MUIuLme9/gdxAOiahlxJRWQosJ0vPsyGLmlFlw5HQCq7ii3
         lmly9/9mDrO4+RJLSPNWJoRXBY4zv1xjFJwgBFkMMqkI+72g5+ij4UHtOolZ3/Y6iMgR
         hAPA==
X-Forwarded-Encrypted: i=1; AL+hErGZZPgszQVkk8/F9jnwQEA8jsHNqi7WmOgAGt+z/vsYKp/SBa1KCPPgLBA0St/4BZ2/YPMAGjn/mDPpcQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQkH3vDTr77wmtUJFTUyCvGNQWygtNYEusGdyn5AA8JEE26tYH
	CExyy0CP+BLOIGWhbnot5U8Oc4ARLrtuCD2/MvfCQPRFyuvmTxP22Q+l
X-Gm-Gg: AZFdTZfdLEal4aNBmE4eKhYbSVzuqeLyqqCK4oXMshvdSQiClW8FbKVWL2VVMc1Zu6L
	2EwZ7QXRl5wHhJvGjpPgEylswUR8SqpGylTF+0ZwvxfVlM4xJ7wrXGCaDoAldj9o3eUkTvYEzmJ
	Qz38FhfoeV3lbh/UoIT88LmJM+lVqXpGNWweFcY3s5Pni/0D3uehxY2sW9DAsHGrEWT8WOjlh9X
	gblMaE3qe4ZtIiT1MmzurlfswX06CXraktCW1kaJF6OJvFR62HGo6UuUG/UBMqQ3FeH51HAkhAe
	M6gsw1ie3/VYQYC7uULSDBIEFo3i53SocRoA0RVcUJ0LcuKTki7/hjUTypNtrSSVV/pxDTWXkya
	GbmNVkge1cGfkV9P7UK6l4Nn7YPxJDcgK/uJXoUsTlTvrFUiljsf4+RuXGd9SvYi8OFdwuP0kyZ
	wpSvNyXdZ0rUDgr9/nyX0+8r4WMCmf6QqWxF/p1lNEeTmauOxfoPoSK5CmVwaoknKM4iMAEFqXL
	WARm8z6+Z0PLUdvhrQcz/QGLbucrvxjz7ZopapZmGt+zpfhVY0EYarR4Q8AbC25nfgVxI7ZYWTY
	ZfS2XfmYla7RXgSmQK0rrDxwzzZcg6H3Sp4xEq2d5Lp8WsTryQ==
X-Received: by 2002:a05:6000:4207:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4d1e291e169mr17979473f8f.1.1796621594670;
        Sun, 06 Dec 2026 21:33:14 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:13::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm22808797f8f.39.2026.12.06.21.33.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:14 -0800 (PST)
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
Subject: [PATCH net-next v2 06/11] selftests: drv-net: tc_flower_police: Test police parameters
Date: Sun,  6 Dec 2026 21:33:00 -0800
Message-ID: <20261207053305.1619757-7-mohsin.bashr@gmail.com>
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

act_police supports more than a rate and a burst, and drivers usually
offload only a subset of it. Add police_params to cover the pipe exceed
action, peak rate, overhead and packet rate, and verify that traffic shows
the effect of each option the device accepts. If the device rejects an
option, the test skips. A rejected rule must not be left behind.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 46 +++++++++++++++++--
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index 6d99fe036ae6..c1ec94af638c 100755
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
@@ -330,6 +331,44 @@ def police_dst_prefix(cfg):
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
+    reject it, and the case is then skipped.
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
+    reason = err.partition("\n")[0]
+    raise KsftSkipEx(f"Not offloaded: {reason}")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
@@ -339,7 +378,8 @@ def main() -> None:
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

