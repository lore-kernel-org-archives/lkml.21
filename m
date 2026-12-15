Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319016;
	b=GEbhihiIWNmmi25/110SD5K93akO+4ggrxcNaqHu3pnYvZX45kE1QP12IUofbBgZNTy+
	 UZVw1cgj4Hy1TSF9osQEyx1DWguCQR+edXVtiBDE9igzHetoAjblgejXhlApa7gzkVyyZ
	 cG+pBkn93BC3M2/KDJFBfG1a4W+WZtVuTliGA0BTcJuywlt25x2D9hQ6qpleQpfp6PcEd
	 UBG6sGwtjFFSKha6qo3NoyHnsBbiJSVj/g0hIbxR2KqSV64sLjlY5t+kyxRy10fl+It/q
	 rVmHYRsQ74lMN7lDW6NdJVXOASBQzo3yfHemLM27hLgiWNFc+7Bj0KuB/AcHiJ9u1CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319016;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=Y8D5A0pAR5XxUhn0RI+qTUaoYCRsuAYuzP1rYYV31mE=;
	b=h61P2r0Q/6YL83QcrAyA5wIqmd16JQR2ww8MwvQT2/F6MkxJeA/g6LZXj2s08pOv7mgq
	 sVUfiaZoBzv1DgMHXWf0v7ewFdRNFn4vpku+HF/rxdpwqQTPRQUbPsap7oMgZf6WEKGHj
	 IfiL6ro/OOcobi6rPIoWQCWKsISbze3KMc/erVfblOPtSLxYoQRL2JVZDzW/x8OVNO5wq
	 uuD5Lw18IbFAVipau21OcIK9TDI6uKdU9rQbdzA47j4n402ZjeO2BOFRGojoxmk+TkzS4
	 cjrtbgdGyj01rNp26J1Meu+4ia68rmlH3OkvVVx4Yfrna+jpCikjnyOQQ+BR+jKx9OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SOyduwUH;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BAFB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BAFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SOyduwUH
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 02F1820B716B;
	Mon, 14 Dec 2026 23:16:49 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 02F1820B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797319009;
	bh=Y8D5A0pAR5XxUhn0RI+qTUaoYCRsuAYuzP1rYYV31mE=;
	h=From:To:Cc:Subject:Date:From;
	b=SOyduwUH9YzUCktrTXiMk5eHyOoisvdaFAvJImHHqhdXTor3HGP3ymckfJn0GUmuj
	 k0Dq1cEj0JkQP7bBW+2OWnFVGztmR/pC79TfiwjFR/i4if+tXY3iNIoMADn5z99P1O
	 gcniSXFxMV3U3qN3BGDLwLpHAeshkf/78g1V8wcA=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	linux-kernel@vger.kernel.org,
	cocci@inria.fr,
	nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr,
	srivatsa@csail.mit.edu
Cc: tglx@kernel.org,
	peterz@infraded.org
Subject: [PATCH v2] scripts/coccinelle: add check for cpuhp state name suffixes
Date: Mon, 14 Dec 2026 23:16:48 -0800
Message-ID: <20261215071648.2139421-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
/sys/devices/system/cpu/hotplug/states. Several callers pass phase
suffixes that do not match the cpuhp_state phase they register under.

Add a Coccinelle report-mode script to flag mismatches between the
registered enum cpuhp_state and the state name suffix.

There are several cpuhp_setup_state*() callers intentionally use
descriptive names (such as scs:scs_cache or x86/splitlock) without a
:<phase> suffix. Flagging every name that lacks a phase suffix produces
false-positive noise in make coccicheck. So restrict the check to names
that end with a known phase suffix that conflicts with the registered
cpuhp_state.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
Changes in v2:
1. Expanded the function names instead of using regexp. With this
change, the script completes in ~14 seconds while v1 took ~13 minutes in
my setup.
2. Suffix ":offline" is also accepted when teardown callback is
available and startup is not available.

 scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci

diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
new file mode 100644
index 000000000000..82d6d4c614d7
--- /dev/null
+++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/// Check that CPU hotplug state names match their cpuhp_state phase.
+//
+// Confidence: Medium
+// Options: --no-includes
+
+virtual report
+
+@r@
+expression state, label, invoke, startup, teardown, multi;
+position p;
+@@
+(
+  cpuhp_setup_state@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_multi@p(state, label, startup, teardown)
+|
+  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
+|
+  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup, teardown, multi)
+)
+
+@script:python depends on report@
+state << r.state;
+label << r.label;
+startup << r.startup;
+teardown << r.teardown;
+p << r.p;
+@@
+PHASE_SUFFIXES = (
+    ":prepare",
+    ":dead",
+    ":starting",
+    ":dying",
+    ":online",
+    ":offline",
+    ":predown",
+)
+
+s = state.strip()
+n = label.strip()
+if n.startswith('"') and n.endswith('"'):
+    n = n[1:-1]
+    expected = None
+    if s.endswith(("_PREPARE", "_PREP")):
+        expected = (":prepare",)
+    elif s == "CPUHP_BP_PREPARE_DYN":
+        su = startup.strip()
+        td = teardown.strip()
+        if su == "NULL" and td != "NULL":
+            expected = (":dead",)
+        elif su != "NULL":
+            expected = (":prepare",)
+        else:
+            expected = (":prepare", ":dead")
+    elif s.endswith("_DEAD"):
+        expected = (":dead",)
+    elif s.endswith("_STARTING"):
+        expected = (":starting",)
+    elif s.endswith("_DYING"):
+        expected = (":dying",)
+    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
+        su = startup.strip()
+        td = teardown.strip()
+        if su == "NULL" and td != "NULL":
+            expected = (":offline", ":online")
+        else:
+            expected = (":online",)
+
+    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
+        coccilib.report.print_report(p[0],
+            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
-- 
2.49.0

