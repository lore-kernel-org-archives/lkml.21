Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319088;
	b=JF2+w9T9DG+ogTrU5kig2IHc0KM0DWV6AF4VhjC9rjQ8oJptU9ofzM/MmcyKFzQh70AX
	 kUDNDOJxuyMZBXnHYiUiLnC92PkiOFo96CFkLfyaKo1i39C+AlVBAZkpL8Xm5mDg0c/3W
	 TW5/FYKP17LJIP9k1g9XVBHYoInW+6Dt9q5igAthVQwZYM4NfNrBBvErQbXaPwKmQliBM
	 WeNK7oVDL0m5MDWEBGwvI7zBILcvnmfKad/x3fEuacYyDARL4bSFHyzODNz/9zAJB7NN7
	 0BbGjmD5mRpqZ/fzi/qeMIrZK1zBQGa+VoV229h2XVmMi4vJzXEabAqOtU6tVMpSPvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319088;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=Y8D5A0pAR5XxUhn0RI+qTUaoYCRsuAYuzP1rYYV31mE=;
	b=WjMCgTFQgetlBPs4/wbYtzzMQ041N1lK3VPSSvJYPKj9fQ0m8DDJX2nHBmVHaOYPWdab
	 AXqO52UO2OaAtacE4W0BR659nbNtMUkKPomEDzhmdFSoe5wSMZjl90txe3tvDmYDpGizc
	 06fc5gZC0lH5ct5Cx7ayVcj115KnVMlHVYGc5RpK75OWxTc5UMt4qTzgVLoLcGlILh2ed
	 EMoqsRniD1opvSgq5r9SbmWF15m8smI2FHLc3pvSWKMbNn9jPZxfh2Qm/+xWIXoxpvVMn
	 QIwoxKFW3zY6Ko5zh8+iN2gaV7RoduYlMKC9AFMPc6+gD1uCrlINo6Z3Y7RBydeWlKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Kb7NMtAW;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4922B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4922B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Kb7NMtAW
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6E90320B716B;
	Mon, 14 Dec 2026 23:18:01 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6E90320B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797319081;
	bh=Y8D5A0pAR5XxUhn0RI+qTUaoYCRsuAYuzP1rYYV31mE=;
	h=From:To:Cc:Subject:Date:From;
	b=Kb7NMtAWAK8DFuCaIf4MH9r7GJr28ze/f0d+qYn+DDZWYChAe3zeD9V4g5bqXx4J5
	 b6GXZA0Jr/p1DryUe+29iaIEgfVnl/ucEJ63GbAH7wERL0nSpDXXFrXFtowEy9K5rX
	 Z4aEUr92NvWHgXrke+vx2680emag22CL7HFWPxxw=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	linux-kernel@vger.kernel.org,
	cocci@inria.fr,
	nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr,
	srivatsa@csail.mit.edu
Cc: tglx@kernel.org,
	peterz@infradead.org
Subject: [PATCH v2] scripts/coccinelle: add check for cpuhp state name suffixes
Date: Mon, 14 Dec 2026 23:18:01 -0800
Message-ID: <20261215071801.2139537-1-ptsm@linux.microsoft.com>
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

