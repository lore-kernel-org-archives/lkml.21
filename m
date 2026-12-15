Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376595;
	b=B8ZbFZWGoSx4dubNckbxGcpc0WQ4n70sO61VigUneIslxy8J4PRvf+csivb8DWiHsgH+
	 FvOOLzpWrYyM6wIu23HyyuprqkIyN+ktXFSqaK1RL5vOaxOARQ9cgA7ENegzuPDcoHyB9
	 dIO/0RNeTtJ2apIw2FFIOGxlZnuKQcwJ/fVehODpz7mRYXZSb4Yke4soCFY4Syhk8ktp0
	 d3pBO4R1ZdYse76fXyEMYaE5DKrvkV2lKj21Xi1KaKlO1qlK9CJxLFCJq62kMvcPgV3EL
	 kDolEyLVa4LDTWY8Wip3i9+UUy9dzZrdW5fyeipABnn+hXLW/0E51Xue5LbIQEQHGnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sv3+8vY9Tyk3BJyIpHO3PWoLq7Vpc015PVOAPcB82EE=;
	b=xjYOHkhGxWJqA3xTxkjdhly4w0fWPpF4AE0HjNiMilihnfTlRY/QnoYzvQDFFtwdGQ/R
	 qvzET2aB9DkPaS+jpA7VNEFIfO9TtYewTyXxyBPzq7UI56PSYc2Xqm6dz/RYFhdhOSBOq
	 /y/r7qQxNZyonSlgCMo1jPmjQKk1wJEpVCrDxKcfVo2HsJsHnzcF6+S5H2g9eUxceFqHn
	 8Ns0+VvWlEdCgjDBVOmey9iVqZaFWReufxbvoeB9y983fyAjnkLjbTtqoHkcEBa4mGi/m
	 NZSwuK8IUV+087okj7guCf+6RijXZ8ZvPgtdz8PATYqxiiX4q61gWcO+/JJQuledprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVY+xeDQ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1ED4606A699
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1ED4606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVY+xeDQ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso7731735ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376594; x=1797981394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sv3+8vY9Tyk3BJyIpHO3PWoLq7Vpc015PVOAPcB82EE=;
        b=oVY+xeDQKPiuEdwKrh9BaN3Iby91FiWeZK3zlcpjwcmjEfn6NxyJoqwQzhm/WNyVRD
         mY4j7Chz3lGJyH7uiRMYLpno0Sy9Omn+ANoEQMCSzngUkwCrOap640pDr5rakcmKK35+
         6+tJiZq8tyPuzxViuPCHp23BErX+zI5fszBEWf4F7k8+8hU9FpigXEeSUKcCORRr4Lqu
         7ms4v9TuqDpZ7MUysWCnzVSNK6M9iRcVAVSzfyDUwTmX0PjNoRSRaeSCNsjqkvtr9zG1
         y+a3Wg6f8iMdWegimu2OYR+wAYrW7OXtk/45rc+3mO9VWniQ12ica8TiqutNIQuTQBaA
         gWhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376594; x=1797981394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sv3+8vY9Tyk3BJyIpHO3PWoLq7Vpc015PVOAPcB82EE=;
        b=1Ndgn7mtpyekk7CFWJz4oFbmPq5AfzRoPCVbevX/9pmNNLhbJ0g447yPWR1G5m126Y
         uwJDtJqIaX6Js29T+6QGW/R5hHE9nTyuvcMUaO+h5aDKbE0U8/3CSYlS8I3hQZLaZIXe
         5whc96M6XZRlyce1GGjVEJFVgRXaqSnPPerOozsP61xTfKrE+KdjoskxsaiWlZ3J3OV3
         wC13AeFo+Pt6CoDVPxTr23niKBGN/7/iYnYs9wNYJvw/SCudrm2hGx4bUeDJkpfaVynw
         RYPFGixEdzVLouHD6G1+nmQ9M1MB4XIX6gWzfAsdmsEyC/k0JR4E61vkJM0vo4dSBRmy
         F59g==
X-Forwarded-Encrypted: i=1; AL+hErFw0Yeh8YpQZdFU1VZcPa6TDstpSyy2+WClCuc9n+jd0fRlJbftX8SqKDhg4hioVrWpKjtjLDpoewZvIY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKh8sXI8Xfdz6fce9f0/PDNFKqSn1zAALeHSov4k4bEUEFLqlQ
	023H36MrWoXtA33lFCJrmYaTxkqMH0wxe0f0bLbxxTt+9e2mCBGq4iX7
X-Gm-Gg: AZFdTZeo4ON9VcfL0xMPcal6nV7S92s01mwFcLICNoQrbjoMWp0zLBHpF5yM/BVRklv
	nEnGjOg8ojFgBfOXumo+lQVlh6Cha0ew4LE0nTj0wfI9mjCrYI0JbIdQFAVUwWtLLJgMjHJd45X
	5T8eF8oGoXyatQceorEbXZMhvNEBP2RwESwEmcN/UDEqKSN7ZlYUkN67a0E81jhuHoWLeqd8asO
	jSe2ktbDvo4dSL3d1WEKXRA4KfkwdoLRKJfEToAZnbOVtnVbl7a8hrF+HFm6QLUsFITmVOPrLhZ
	/LpCIK90U6wglRkqqjwYzBCigM3wcLB34tu86GoYjbV1XukNu10SsWXHfcPVz5xQM+M5Y1CpM03
	mrI2JRcQeuYDnFO9rbkeD/vE3Be/alATzdk9EKwONojTLeNiozDwTDOVigaUghYwrCQqAH5stfE
	lYCeyYodYnLtcYUL1uOWQszcPI8FOdTGktj0q/A3S9ddZxV3BzOu/vNMNvBVF9iJR+e+JNgj9sS
	fMhheFLm+Zcij5+DWF7flLE7JOXW/sIr+CbFnRHd/PgBd5J4Jy53U8V0gJpovodBUpb6JlvzRVM
	Vjw/bz9nrdAMepOV3r3gpX/w8O58/XGuAkqmWaJnrqqvTo7PJB5iIAR32ZLzA2vPnc0TpKqifSq
	43A7Q2NiokgzH/wg9557QlI7UWKFzU6SjvAazeiPAjggQGJ+41nxpFlVTIpju7VjvBJiZabpIki
	03
X-Received: by 2002:a17:902:e542:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f51f217afbmr6527965ad.0.1797376594138;
        Tue, 15 Dec 2026 15:16:34 -0800 (PST)
Received: from lenoq.localdomain ([49.43.113.204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a293cbsm28889065ad.16.2026.12.15.15.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:16:33 -0800 (PST)
From: Priyanshu Singh <singhpriyanshu9838@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	"Yann E . MORIN" <yann.morin.1998@free.fr>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Priyanshu Singh <singhpriyanshu9838@gmail.com>
Subject: [PATCH v4 2/2] kconfig: randconfig: validate KCONFIG_SEED and add tests
Date: Tue, 15 Dec 2026 23:16:15 +0000
Message-ID: <20261215231615.11165-3-singhpriyanshu9838@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
References: <20261215231615.11165-1-singhpriyanshu9838@gmail.com>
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

set_randconfig_seed() uses strtoull() without validating where parsing
stops or checking errno, so non-canonical or invalid inputs such as
trailing whitespace or garbage strings silently fall back to a
time-based seed with exit status 0, bypassing KCONFIG_WERROR, while
leading whitespace, signs, and > UINT_MAX values pass silently.

Emit "warning: KCONFIG_SEED has malformed format" when KCONFIG_SEED
deviates from a canonical unsigned 32-bit integer:
- leading or trailing whitespace
- negative values or an explicit '+' sign
- values exceeding UINT_MAX or overflowing unsigned long long (ERANGE)
- unparseable input or trailing non-whitespace characters

When KCONFIG_WERROR is set, exit with status 1 before writing .config.
When KCONFIG_WERROR is unset, consume trailing whitespace and preserve
modulo 2^32 conversion for non-negative parseable 64-bit integers
(including leading/trailing whitespace, explicit '+', and values
exceeding UINT_MAX), while falling back to gettimeofday() on negative
values, unparseable input, or ERANGE overflow.

Add regression tests under scripts/kconfig/tests/randconfig_seed/.

Signed-off-by: Priyanshu Singh <singhpriyanshu9838@gmail.com>
---
 scripts/kconfig/conf.c                        | 33 ++++++-
 scripts/kconfig/tests/randconfig_seed/Kconfig | 44 +++++++++
 .../kconfig/tests/randconfig_seed/__init__.py | 98 +++++++++++++++++++
 3 files changed, 172 insertions(+), 3 deletions(-)
 create mode 100644 scripts/kconfig/tests/randconfig_seed/Kconfig
 create mode 100644 scripts/kconfig/tests/randconfig_seed/__init__.py

diff --git a/scripts/kconfig/conf.c b/scripts/kconfig/conf.c
index 11cf158c8b4e..f68a12b44d28 100644
--- a/scripts/kconfig/conf.c
+++ b/scripts/kconfig/conf.c
@@ -92,11 +92,38 @@ static void set_randconfig_seed(void)
 
 	env = getenv("KCONFIG_SEED");
 	if (env && *env) {
+		char *p = env;
 		char *endp;
+		unsigned long long val;
+		bool warned = false;
+
+		while (isspace((unsigned char)*p))
+			p++;
+
+		errno = 0;
+		val = strtoull(p, &endp, 0);
+		if (errno == ERANGE)
+			endp = p;
+
+		if (p != env || !isdigit((unsigned char)*p) || *endp != '\0' ||
+		    val > UINT_MAX) {
+			fprintf(stderr,
+				"warning: KCONFIG_SEED has malformed format\n");
+			warned = true;
+		}
 
-		seed = strtoull(env, &endp, 0);
-		if (*endp == '\0')
-			seed_set = true;
+		if (*p != '-' && endp != p) {
+			while (isspace((unsigned char)*endp))
+				endp++;
+
+			if (*endp == '\0') {
+				seed = val;
+				seed_set = true;
+			}
+		}
+
+		if (warned && getenv("KCONFIG_WERROR"))
+			exit(1);
 	}
 
 	if (!seed_set) {
diff --git a/scripts/kconfig/tests/randconfig_seed/Kconfig b/scripts/kconfig/tests/randconfig_seed/Kconfig
new file mode 100644
index 000000000000..28d5cb225b04
--- /dev/null
+++ b/scripts/kconfig/tests/randconfig_seed/Kconfig
@@ -0,0 +1,44 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config MODULES
+	bool
+	default y
+	modules
+
+config BOOL1
+	bool "Bool 1"
+
+config BOOL2
+	bool "Bool 2"
+
+config BOOL3
+	bool "Bool 3"
+
+config BOOL4
+	bool "Bool 4"
+
+config TRI1
+	tristate "Tristate 1"
+
+config TRI2
+	tristate "Tristate 2"
+
+config TRI3
+	tristate "Tristate 3"
+
+config TRI4
+	tristate "Tristate 4"
+
+choice
+	prompt "Choice"
+
+config CHOICE_A
+	bool "Choice A"
+
+config CHOICE_B
+	bool "Choice B"
+
+config CHOICE_C
+	bool "Choice C"
+
+endchoice
diff --git a/scripts/kconfig/tests/randconfig_seed/__init__.py b/scripts/kconfig/tests/randconfig_seed/__init__.py
new file mode 100644
index 000000000000..0ac59ead8bde
--- /dev/null
+++ b/scripts/kconfig/tests/randconfig_seed/__init__.py
@@ -0,0 +1,98 @@
+# SPDX-License-Identifier: GPL-2.0-only
+"""Validate KCONFIG_SEED handling in randconfig."""
+
+import time
+
+
+def test_valid(conf):
+    groups = [
+        ('0x0', ['0', '00', '0x0']),
+        ('0x2A', ['42', '052', '0x2a', '0X2A']),
+        ('0x80000000', ['2147483648', '020000000000', '0x80000000']),
+        ('0xFFFFFFFF', ['4294967295', '037777777777', '0xffffffff']),
+    ]
+    for expected_hex, seeds in groups:
+        expected_cfg = None
+        for seed in seeds:
+            ctx = 'seed={!r}'.format(seed)
+            assert conf._run_conf('--randconfig',
+                                  extra_env={'KCONFIG_SEED': seed}) == 0, ctx
+            assert conf.stderr == '', ctx
+            assert 'KCONFIG_SEED={}\n'.format(expected_hex) in conf.stdout, ctx
+            if expected_cfg is None:
+                expected_cfg = conf.config
+            else:
+                assert conf.config == expected_cfg, ctx
+
+
+def test_malformed_preserves_config(conf):
+    pairs = [
+        (' 42', '42'), ('42 ', '42'), (' \t0x2a ', '0x2a'),
+        ('+0', '0'), ('+42', '42'),
+        ('4294967296', '0x0'), ('0x10000002a', '0x2a'),
+        ('18446744073709551615', '0xffffffff'),
+    ]
+    for bad, good in pairs:
+        ctx = 'bad={!r}, good={!r}'.format(bad, good)
+        assert conf._run_conf('--randconfig',
+                              extra_env={'KCONFIG_SEED': bad}) == 0, ctx
+        assert 'warning: KCONFIG_SEED has malformed format' in conf.stderr, ctx
+        assert conf.stderr.count('warning:') == 1, ctx
+        bad_out, bad_cfg = conf.stdout, conf.config
+
+        assert conf._run_conf('--randconfig',
+                              extra_env={'KCONFIG_SEED': good}) == 0, ctx
+        assert 'warning:' not in conf.stderr, ctx
+        assert conf.stdout == bad_out, ctx
+        assert conf.config == bad_cfg, ctx
+
+
+def test_malformed_falls_back_to_clock(conf):
+    targets = [
+        ('-0', '0x0'), ('-1', '0xFFFFFFFF'), (' -1 ', '0xFFFFFFFF'),
+        ('-4294967296', '0x0'), ('invalid', '0x0'), (' ', '0x0'),
+        ('+', '0x0'), ('0x', '0x0'), ('08', '0x0'), ('42foo', '0x2A'),
+        ('10 20', '0xA'), ('18446744073709551616', '0xFFFFFFFF'),
+    ]
+    for seed, forbidden in targets:
+        forbidden_line = 'KCONFIG_SEED={}\n'.format(forbidden)
+        ctx = 'seed={!r}'.format(seed)
+        for _ in range(3):
+            assert conf._run_conf('--randconfig',
+                                  extra_env={'KCONFIG_SEED': seed}) == 0, ctx
+            assert ('warning: KCONFIG_SEED has malformed format' in
+                    conf.stderr), ctx
+            assert conf.stderr.count('warning:') == 1, ctx
+            assert 'KCONFIG_SEED=0x' in conf.stdout, ctx
+            if forbidden_line not in conf.stdout:
+                break
+            time.sleep(0.002)
+        else:
+            assert False, 'seed={!r} stuck at {!r}'.format(seed, forbidden)
+
+
+def test_werror(conf):
+    seeds = [
+        ('', 0), ('42', 0), ('invalid', 1), ('42 ', 1),
+        ('+42', 1), ('-1', 1), ('4294967296', 1), ('18446744073709551616', 1),
+    ]
+    for seed, status in seeds:
+        for werror in ['', '0', '1']:
+            ctx = 'seed={!r}, werror={!r}'.format(seed, werror)
+            assert conf._run_conf('--randconfig', extra_env={
+                'KCONFIG_SEED': seed,
+                'KCONFIG_WERROR': werror,
+            }) == status, ctx
+            if status:
+                assert ('warning: KCONFIG_SEED has malformed format' in
+                        conf.stderr), ctx
+                assert conf.stderr.count('warning:') == 1, ctx
+            else:
+                assert 'warning:' not in conf.stderr, ctx
+
+
+def test_unset_and_empty(conf):
+    for env in [{}, {'KCONFIG_SEED': ''}]:
+        assert conf._run_conf('--randconfig', extra_env=env) == 0, repr(env)
+        assert 'warning:' not in conf.stderr, repr(env)
+        assert 'KCONFIG_SEED=0x' in conf.stdout, repr(env)
-- 
2.53.0

