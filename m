Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378106;
	b=XoXg/Q/p9xs+Y4LvChvG4F58ROdVGub84OAkgOi/waBgsG6KCPgxHXNtCQbXz4vpoU9u
	 DbcVJNI4V+qcj7QNubSfBanSAWuSxhHT1L77w0CQs1gTq8IRfkt3rXHdy9+px4QN9VG4Q
	 g29y76aNvJTMhRqTEd1YObHwg1te14SUh+Pe0YdLMELEMk0zIYjg5oh/ap7h2kC3yUtLs
	 q9Mh53hPt7s2gwsEpnhflvM7cxOYdTXHYhcm79p5P0BkDV2ln0r69JcPVTLjjuWdytGPS
	 abLwtKuWyG2wtIm0ep1WwL/MmAx1iQNZqb+tWu47oBcGzFLebyJTpoxNg4B/x4EfOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
	b=sD/qfuqCSQ9pJHEz/5VAHho0DYA+qPExH0MZLq9GMNHNS9hxa3NzVm3JFf8PTVit2enG
	 mB/c4Mt+tZ6zQdq9dI89/zY/N2cdbubfofl05XrebDLV4c58r+kXVB/ZN49EWRJVfVnoX
	 qXrHsCTy4Yr7M5MILOfJMdK9GHj6gT800J4Ul3pybSYJLKwPlS9OVIWiA7i10EjvkXU9X
	 IcDKGL45RUOrBVANDDrsEWGmmJHVGjV1lZWVJ7+ScEzWsUOHZdDgLVItWfRQcA9O3ul6q
	 2Arlk1JNm2o9mL/nEWyubgZ+GedEKO0zxQK1tu1tduxUSTGK55kDsTwJdmEOgfz1D+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVgmSka9;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBEF606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBEF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVgmSka9
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-923f3cc84f5so10209696d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378105; x=1797982905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
        b=RVgmSka950YkEGQ6mCUg6sCSccOvSUo3TPaxjivK4h2Jo6/S04oMOYUpnA5cb6z6rs
         hibmprgkb8kmTYPABWt/dhjKDbclYNH7rcqvM8iGlTp4+/pBPqBsCIk+mP/aiUALjxfW
         Ov2z58dVjywxOV4yx2EPd063scFUQYtawD0/FnWftiz9bA2FMY0cZcpJCCgZbDLx68cP
         qqMk3HiJQL4wsBhD31Yp4Y6x4cavCkIFKBa77Zbdu1FLlyO08tvQk+R9WEtZOzmTTS0R
         uW3yDH7A6evvmyL++zsvdQ+9U7keAjy+cRf51v+F522klFqbJm/jmI7bmGaddcVZriGv
         JShw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378105; x=1797982905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xpv1fUNioX9P4MISRPJ24pfcnED5xGh5+ewRP1krh4E=;
        b=pZi6tVMMxfUlPyDRYd+dfCXg9rq/2B+c7jNQzUoYrJLZ+XURdG82zwydxhsPhkiN1f
         0mTQmptoZ7IbqYgPP8hBHMGyQyjM/e3VAz774ZKkOXAaoYXeAtu7xnKNtDq+jfFA8vqr
         398VC6Xnr1/75ccB4gGeSB4AtvpeGbXmHu6GY5dTE7KgVCU+YhcagFfQF0qlAY9iceAa
         vE7NqnA91ru/J/Awgp+26GNorIyuJyhNvboh2o1y23AKZwexcziB2p/Otx2NuVCuhLDp
         JEt6FzdEq80Uh7DlfoiQOCmjyoZ7go+CEv3pX8pK0c/2fx3PmcsKmbK5EyRlXlOAr+F8
         ojuQ==
X-Forwarded-Encrypted: i=1; AL+hErGRguBtHdZwFElj3/hi+jHQdGmPCKkb0iL3Z59K9r/c+9xbatndJxtj0hlU+q42bqyQdTi0e0yIXU7Qy2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG41t3bJLO+yFQzwYTlNG6EA/NX3bP+CWsXYCQvtFNG6dAXVrHj
	+U8n7MDGUck6htcmmlkE9ExjYti8R05Fb8LBnjiglfMh5H+DoBXLDMWE
X-Gm-Gg: AZFdTZfdtRfgMbcwCPwyISp13K6yHFjEJUnJB03OlZyYPV/Cjj24P8zUfoncV0Zm6Fc
	H7SgdabT7EULB8X/SJPj2l6S5a3z360c3E6N/4prHnQ4WbaLrC2PJYOuG4DdK3hQmzhZNxdGzci
	4Oa0463SD+dWIkUBBD6VXB7Y+TqvyGqhk+rPhM+BEbOmtlPdz1dx6DXl3QjZhm8PYktSp1CqVSD
	M4pzOl5q/o76N/buIpjbqBhRQ7jVTUWHYm0EW2EpVwq17tRwfMcl7tkDWjjTisIppGHCacQ0SB9
	Ey5q4VSOBb2RQLbNvHRCqI7smyVVuemtj271w55imo4pYWeSu+GfXkcXW6Zp0NKdMESDSlXp1Y5
	OmbOirosRIAuYvpfRnT16lBQWUhTuJmlbJv8JZXZg8I1sAuWeGxotyPZFpHrOw37jK5fWkGDs9y
	wQDrz+6JvmNgA9o+nR2xwX8TbFT0WvKvLRU96RDEOI+lPlsReeRXEbkciE+5zoviDmtqOIOsvMa
	r+G4x6apzIDqa52WoatfKy8HoX4QmgbAq67oioAN69/vYgOPPN3c78C7JUxFGfHbYpafTKhWIGL
	n0vq+fjXQpu7YLQxiXALu0fHuMQ=
X-Received: by 2002:a05:6214:240f:b0:921:e1d5:9e51 with SMTP id 6a1803df08f44-92436843562mr12677636d6.55.1797378104953;
        Tue, 15 Dec 2026 15:41:44 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:10::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm5768976d6.40.2026.12.15.15.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:41:44 -0800 (PST)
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
Subject: [PATCH net-next v3 03/11] selftests: drv-net: tc_flower_police: Test that rules do not leak
Date: Tue, 15 Dec 2026 15:41:28 -0800
Message-ID: <20261215234136.574254-4-mohsin.bashr@gmail.com>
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

Add police_no_leak to catch drivers that leak resources when rules are
removed. The test fills the device with police rules to find how many it
takes, flushes the rules and fills it again. A leak lowers that number, so
the refill installs fewer rules. The test only catches a leak in the
bottleneck resource, the one that limits how many rules can be installed. A
leak in any other resource is not visible from userspace.

Devices have different limits, so the test adds at most 1025 rules and
skips if the device takes all of them. Each rule uses its own address
from LOCAL_PREFIX_V6, and the test skips if the prefix is too small. Some
devices release a policer only once the kernel has freed the police
action of a deleted rule, so before each fill the test waits up to 5
seconds for those actions to be freed. It skips if they remain before the
first fill and fails if they remain after the flush.

Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
 .../drivers/net/hw/tc_flower_police.py        | 68 ++++++++++++++++++-
 1 file changed, 66 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
index fb4fe2ec6901..25839a713170 100755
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
@@ -92,10 +94,72 @@ def offload_flags(cfg):
     _check_in_hw(cfg, 11, expect=False)
 
 
+def _count_filters(cfg):
+    data = tc(f"filter show dev {cfg.ifname} ingress", json=True)
+    return sum(1 for entry in data if "options" in entry)
+
+
+def _scale_fill(cfg, count):
+    with tempfile.NamedTemporaryFile("w") as tmp:
+        for i in range(count):
+            tmp.write(f"filter add dev {cfg.ifname} ingress pref 100 "
+                      f"handle {i + 1} {_ctrl_rule(cfg, i)} skip_sw "
+                      f"{_police(100)}\n")
+        tmp.flush()
+        res = cmd(f"tc -batch {tmp.name}", fail=False)
+    if res.ret and "Command failed" not in res.stderr:
+        raise KsftFailEx(f"tc -batch failed: {res.stderr.strip()}")
+    if res.ret:
+        ksft_pr(res.stderr.strip())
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
+    # One more than a 1024-entry rule table holds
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
+        raise KsftXfailEx("Rule not offloaded")
+    if full == limit:
+        raise KsftSkipEx(f"Device accepted all {limit} rules, cannot fill it")
+    ksft_pr(f"Device full after {full} rules")
+
+    tc(f"filter del dev {cfg.ifname} ingress")
+    left = _count_filters(cfg)
+    if left:
+        raise KsftFailEx(f"{left} rules left after the flush")
+    if not _wait_police_freed():
+        raise KsftFailEx("Police actions still present after 5 s")
+    refill = _scale_fill(cfg, full + 1)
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

