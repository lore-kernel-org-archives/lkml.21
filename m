Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621592;
	b=JyUtqzrv03qjFAdkL/nY8BYreml8HF1Ol67gxFRnWlha0cpQPOPdcenYeqa1QOBFlpjx
	 Mww504Z2j/OV2AJrw/7ANe453ljKU2SPvdEkHUevc4iJBrPHhsLngYvEbSI7/HKzobw71
	 N1tPJw3/Csii1fpVNlPZUwXMdhAtUN6HOt5XHPTP1fNcffmm5B4PjWsk1qvB7PDKQHLdE
	 vRH/IPUYh2OxL4g28aY3BEB6Tb5/AS5wHsOiH8Zf2RYh6GhGOOgSBaKS9w8/lhvA1OTqh
	 WNUD14SBGxaIsT+A6ZgtvFyY8r9jXXbMIlKMCxFFtxtHnYwSxRsA6XG9AfbwS5IL+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=47pIpLtcz9ia0Yzdyy9Fk8dKoAyeCFxNYpzikpedmQk=;
	b=2dzaUPal0S8pIY7Hsse7iTAiOnoScrvl82LYUNusJxdxkn5zJcDsmkPdE8hNWkDpF+eb
	 i/8guCB0aXznyrCNlcqDryboLOaNhSY3HEc8Yw9AQV1A07t1r+Jb6JuGP/0hfln9iZ2Yg
	 VsvG0rD7GcBKXpjRrI9Ad/drs41fTUGSRvkdQbY1rmqYH4L2pX4UzZeSkP1+uP6yl9bnO
	 kYE7f4zmB2i5TfYZTR01BrgMAu3BkDhD1rdzvazDU8GuIh1j9em0rFFwvG129bmFpBMTH
	 PFBa2eC9c8BzD2MSXFL3Qiw7SV5VoF0vneamLRoSH3oMbGh7Z0naAFAhPk3tksym+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOpLeiYn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43765606A69C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43765606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nOpLeiYn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso29353945e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796621591; x=1797226391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47pIpLtcz9ia0Yzdyy9Fk8dKoAyeCFxNYpzikpedmQk=;
        b=nOpLeiYn6ytnlOkc6NrANAvWq6H/VGpEboTGU/FEXlWHvGAvTMuCmRF8ygUxMXOnRq
         at6szMaN6O6GtnveB2IVR9SFhX746g/rHXJ7DlcwLF4DzvawWlypQ5sN11g1v3UufMEC
         tlaiXImOyHk6Uj4SSnp83KwvV2x6wGvoUIvjQuu0oQhYxPToS030/xpXLiEgI4D+x97M
         nQKX5kADd3gulFmohrKQ1Q8TguM7/WU7Gy2j0h2hBJ+jkIT6ZQHo/oa9z92d12Zi0gVz
         zsM2W+kBW0zjECugi5LitAkUnoZkny6J7ND0HSembllO69UgDBcr+hDvzdC82NoZprmu
         BPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796621591; x=1797226391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47pIpLtcz9ia0Yzdyy9Fk8dKoAyeCFxNYpzikpedmQk=;
        b=PCONigdwts1ndZFGEpdEitHkdwmSBEQNm65yT6/vVoMzTHtACnGVYtiQTV7eXRPi77
         jYXy1ZQd6TUjOeT3CuzSOg4TSkNYLuggSD6I2lRssWmXwrdyKvsPRFfJsofsGHD+/1au
         v+yvybKkt1Dxi7uOUZL7Miv8PjeZnK7oMfGOIigdUczljcT7PO4l6tKpeTz1x9VJ5aSw
         etPXddOCd4aqhGmAMj6PeylH+P7gS5+EmM9bhdqX3/RLBJx3ItVYDwvz47p5j87DQT8d
         tlm2u/cBjW9lIAAddLxO/UAImEunIiNbyqPbPx6G7uXK0soon/xW8YBW1fcp93jZMBkn
         NFdw==
X-Forwarded-Encrypted: i=1; AL+hErEBPn4f4yE/U1jsNwac9fbTSCN6oz+ZCMowQgj6fY6sni6erbB3lQwrAY7bzp38e3VDwPkJ8IDjER4enBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+H6wR8O2nFDHjOn6GthLoO2UgJpv/vk+Tw0oMRJxv3wzsTqhPy
	UrG9iqlqoEEJ8iP5q1deCY6eH5rn6t7PPus0Zjh8jn7+cXBHV+xgVd0w
X-Gm-Gg: AZFdTZc+d6Cl+QsiAfYNiS0b0HBOQnj7IzIXZa6VIaYtUQbEkx+FOSGwVgLmV6dFl39
	Bm4SjTWAeEF4lR0BkPBALAYvMbkofYALzv7rB9owhegsdY3kaQzm+asRCWDuKtgf2wWon61sbbR
	aNjIF7guQTG6n9/f/m+vbFqX16li+HIyO50nzg9jhgO4uZe2cmD78TMHlGRzRa7rEFlCTR10zmF
	i5Ju8dmYd9nDMpb9gXojS0VKzzjvlItF7sq3LY/tx5DAi4EcGOENnOkrWYwfSyBbGSg0DPuVy+k
	A3MKwj7hkpBRin8GniQkQRcdl9oK9++UnBCnpyOiMHZ51CdxXiPS9mogQjy5CmjUm4G/TdRPaMs
	XwPtGRGviHSV6U8TtSCeRJRA3ZwK4ICOIdZTvFGUydSQ+DSZXxgFYvVX9wrZ118XFPHhZO7q3xv
	yabKo0IyP6hDLk6LXAmF2siOV6xKHdKxR9Sgja37moDE3nTPDYUZ4a4H88d1La6+KGU99PyiLor
	zOdF187gsQKHAMqgdKj+VzBQ8Mvz0WMugtVJ1tl7GaxF580rPy75q2W2cCjquz44hGh0aRSnpHE
	5jtCEl3uqDETjFIiLrWFSZynXM6Wsrr/d6wz1pJu6nvV5Ew=
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr194090355e9.30.1796621590473;
        Sun, 06 Dec 2026 21:33:10 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:d::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm341824195e9.1.2026.12.06.21.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:33:10 -0800 (PST)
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
Subject: [PATCH net-next v2 03/11] selftests: drv-net: tc_flower_police: Test that rules do not leak
Date: Sun,  6 Dec 2026 21:32:57 -0800
Message-ID: <20261207053305.1619757-4-mohsin.bashr@gmail.com>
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

Drivers often reserve a policer or a classifier entry before they know
whether a rule can be installed. Missing the release on rule removal or on
a failed install leaks the entry, and the device eventually rejects valid
rules. Add police_no_leak to fill the device until it refuses a rule, flush
the rules and verify that it takes the same number again.

The test cannot tell which resource ran out, so it only catches a leak in
the bottleneck resource that limits the number of rules. The test adds at
most 1025 rules, each with its own address from LOCAL_PREFIX_V6, and skips
if the prefix is too small or the device accepts all of them. Some devices
use the action index as the policer slot, so both fills wait for earlier
police actions to be freed. Police actions still present after 5 seconds
skip the test before the first fill and fail it after the flush.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 66 ++++++++++++++++++-
 1 file changed, 64 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index a87db0324b71..1a283e8d0087 100755
--- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
+++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
@@ -3,7 +3,9 @@
 """Test HW offload of tc-flower rules with a police action on ingress."""
 
 import ipaddress
-from lib.py import ksft_run, ksft_exit
+import tempfile
+import time
+from lib.py import ksft_run, ksft_exit, ksft_pr
 from lib.py import ksft_eq
 from lib.py import CmdExitFailure, KsftSkipEx, KsftXfailEx, KsftFailEx
 from lib.py import NetDrvEpEnv
@@ -91,10 +93,70 @@ def offload_flags(cfg):
     _check_in_hw(cfg, 11, expect=False)
 
 
+def _count_filters(cfg):
+    data = tc(f"filter show dev {cfg.ifname} ingress", json=True)
+    return sum(1 for entry in data if "options" in entry)
+
+
+def _scale_fill(cfg, count, force=False):
+    with tempfile.NamedTemporaryFile("w") as tmp:
+        for i in range(count):
+            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
+                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
+                      f"{_police(100)}\n")
+        tmp.flush()
+        res = cmd(f"tc {'-force ' if force else ''}-batch {tmp.name}",
+                  fail=False)
+    if res.ret and "Command failed" not in res.stderr:
+        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
+    return _count_filters(cfg)
+
+
+def _wait_police_freed():
+    for _ in range(50):
+        if not tc("actions list action police", json=True):
+            return True
+        time.sleep(0.1)
+    return False
+
+
+def police_no_leak(cfg):
+    """
+    Fill the device with police rules, flush them, and check that it then
+    takes exactly as many rules again.
+    """
+    _setup_clsact(cfg)
+
+    limit = 1025
+    # Each rule uses its own address, starting with the second one
+    if _local_prefix(cfg).num_addresses <= limit:
+        raise KsftSkipEx(f"LOCAL_PREFIX_V6 too small, need {limit + 1} "
+                         "addresses")
+    defer(cmd, f"tc filter del dev {cfg.ifname} ingress", fail=False)
+    if not _wait_police_freed():
+        raise KsftSkipEx("Police actions present before the test")
+    full = _scale_fill(cfg, limit)
+    if not full:
+        raise KsftSkipEx("Rule not offloaded")
+    if full == limit:
+        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
+    ksft_pr(f"Device full after {full} rules")
+
+    cmd(f"tc filter del dev {cfg.ifname} ingress")
+    left = _count_filters(cfg)
+    if left:
+        raise KsftFailEx(f"{left} rules left after the flush")
+    if not _wait_police_freed():
+        raise KsftFailEx("Police actions still present after 5 s")
+    refill = _scale_fill(cfg, full + 1, force=True)
+    ksft_eq(refill, full, "Rules taken after the flush")
+
+
 def main() -> None:
     """Ksft boilerplate main."""
     with NetDrvEpEnv(__file__, sw_test=False) as cfg:
-        ksft_run([offload_flags],
+        ksft_run([offload_flags,
+                  police_no_leak],
                  args=(cfg,))
     ksft_exit()
 
-- 
2.53.1-Meta

