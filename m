Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635757;
	b=Rv65L4QBSDOGwMFP0t5E8s/Dp91KJpPWRS7jkGHYhtsEfjyymQXRtz/ESX4+kl3W1jKD
	 dg8lgBtu5Ez536mxoTzIWc37f7hdKHuj7huKWZeE0XPS3mmWFkQXYR6EJ5xe9tLIZ5aGL
	 W01SuNH0W0ZOUJ9p1+Zo9C7dvOiFYy3tiJx2snZNMH5pxV3SKlVrPqskO13XFBOTqOfrY
	 MBpa4Dt4FLXiJ3uMcAhSJ7qy/S5NkBF/IwcPaJu+WMLV5ICUG+MPW+RIpN3xYNksBer3b
	 ugrb1+oLYXM7nrT5BJHaULMMsYBhnffDfVNCclWv5E9iZbESClbh5r4daV9QuDKzHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635757;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=vtbT/7oalYEtkZj7M0Xq2pHAobhEegZslCyfHChK97E=;
	b=Kp++ezq4P++iU0vzi0euUzRmvlyBuIzwE5TZp+cobinJ809NU1uBNV+lCpv2DNRJDTOh
	 HbIgGhUqDRMOOZqz18k4k/+H+jJ4IA/PQUOSCg3EwfkN5nMufSLGnVU587MB85bHOb+Oo
	 M9eL9XiIYCStcNDA0qvY7rQW6MNCbwZM/3aLTVh4JYEi6QVruxSqn8DxCQWZvEAwY3FNW
	 RcfIuQUlB0HEARg+Frx2Pa07QdaUZ/cfdWIyiWbOilpNFGHhzDnZ54QQSN8y2vEW9XOkA
	 822cavXFIsvY7J1TfJyO1CPqGPyhkCtkXrdkpv78DbiWJ8ao3KCQYofZ6SMN0HZ3JWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BdlK5m35;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A27E7606A6A7
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A27E7606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BdlK5m35
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 1E05F20B7178;
	Mon,  7 Dec 2026 01:29:14 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 1E05F20B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796635754;
	bh=vtbT/7oalYEtkZj7M0Xq2pHAobhEegZslCyfHChK97E=;
	h=From:To:Cc:Subject:Date:From;
	b=BdlK5m35cpx9g59sV8qFQF3VWajygWJPMXaX1ti247VKN+2CrbgT9mfSTYOg/wrhZ
	 X65jw2HcVxTVeuy/0+X8YPDAlnoci76mF3ZQakAyQRR1MC+CQmKMGfHICi/07wiAT6
	 NPuB6ZCDpR7bxfDuausD7iR6SW64pAprO9W4ig4I=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	linux-kernel@vger.kernel.org,
	cocci@inria.fr,
	nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr,
	srivatsa@csail.mit.edu
Cc: tglx@kernel.org,
	peterz@infradead.org
Subject: [PATCH] scripts/coccinelle: add check for cpuhp state name suffixes
Date: Mon,  7 Dec 2026 01:29:13 -0800
Message-ID: <20261207092913.538214-1-ptsm@linux.microsoft.com>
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
 scripts/coccinelle/api/cpuhp_state_name.cocci | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci

diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
new file mode 100644
index 000000000000..26c2bd3f16ee
--- /dev/null
+++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/// Check that CPU hotplug state names match their cpuhp_state phase.
+//
+// Confidence: Medium
+// Options: --no-includes --include-headers
+
+virtual report
+
+@r1@
+identifier fn =~ "^cpuhp_setup_state(_nocalls)?(_cpuslocked|_multi)?$";
+expression state, label, startup, teardown;
+position p;
+@@
+fn@p(state, label, startup, teardown)
+
+@r2@
+identifier fn =~ "^__cpuhp_setup_state(_cpuslocked)?$";
+expression state, label, invoke, startup, teardown, multi;
+position p;
+@@
+fn@p(state, label, invoke, startup, teardown, multi)
+
+@script:python depends on report@
+state << r1.state;
+label << r1.label;
+startup << r1.startup;
+teardown << r1.teardown;
+p << r1.p;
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
+        expected = (":online",)
+
+    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
+        coccilib.report.print_report(p[0],
+            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
+
+@script:python depends on report@
+state << r2.state;
+label << r2.label;
+startup << r2.startup;
+teardown << r2.teardown;
+p << r2.p;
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
+        expected = (":online",)
+
+    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
+        coccilib.report.print_report(p[0],
+            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
-- 
2.49.0

