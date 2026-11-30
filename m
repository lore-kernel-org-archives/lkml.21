Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060130;
	b=pdgmCPHnpMigWpYkiEAqzGlyTjQxNBgRHyEsnG33aVA3BXJ09RfaS32UKfu/HRhQ6QM+
	 fr1BuKd9FumafwotLbvXPeFtbtXpwwZMe8LCGoALP8f9WdcnY6Zfj6Sw4a7Z53goUuf6x
	 jQM4rENHCjgYtEUGvWMc+otwOhDL0I6tlOMgurHeNk66MtorZRNaB5bwxqsdk0n9ShF6o
	 FMtboPaX2VRUKMLike9PY0m2SrItyMZK4tK5aguFqf0fpwO1MYGJrkSn32O5NMoXx81ci
	 WkiqjMZwasU0USzh0m3KLzslMzf30syKklpLvHcog0p/Yvk+FaPAWjmMCGKuRgAEo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060130;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wYrb0Ql4FSDcjWoz2aMRA9BsELhhAOHvIT9aduOkyqE=;
	b=B1sTNTrR6IQC+HiAAm7Ml4q/0A+y1XlkA5Z81s7EclwfpXYkBp2heSD8iK6G7zTOIUR8
	 7oQFdmEkPvvbrNh0NEUAZV03wkBxe9mkU7CGcKNPib/wpbwQbmHNXq5d3+8KSKp+xzybo
	 pboZVuifoW/5LuRpxhEvXzAKdcdr67y5fI1hFmZZUCu+akuBjMaeKcA5qnR75V1Tjnxdz
	 eR0ahItt4EwjCiqvveiaJ1NKE/E76x5OQR+eLAblfqmvgPv/E4InGNMosMojfArieSeFh
	 Zlk2KTZcCP6kVH0Qw1K7CSQobKeoKPxeKHC2poSv/ozw9Rufe0VuGF8ksoZkKPZPyrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p+J0C+Is;
	arc=none smtp.remote-ip=91.218.175.36
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15533606A69C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15533606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p+J0C+Is
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H3Tg5ENR46HuWmcCmfiUT8CKn0nwTynWeJjpplsbDd8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060127; v=1; x=1796664927;
 b=p+J0C+IsPhMAgnbly65d4CDIo5wFT2Fw/tmemHgirEN0LePMHZZY5WjIITDtf71jgMkQ5DHV
 b15eAgJZApCgC9SZGe6ZHwQkEhYmE5YD5U+a6bPrcYFVX0fVSHqDlO3cIpx/PH9frbIZn6r9Aa5
 c8Pm7sWsqv8L5rG0QyXDHc20=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db8e1cc085a67b76;
	Mon, 30 Nov 2026 17:35:24 +0000
X-Mizu-Trace-ID: db8e1cc085a67b76
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Suren Baghdasaryan <surenb@google.com>,
	"T . J . Mercier" <tjmercier@google.com>,
	Usama Arif <usama.arif@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 07/11] selftests/cgroup: test the frozen state of a cgroup with tasks and children
Date: Mon, 30 Nov 2026 09:34:21 -0800
Message-ID: <20261130173425.4117363-8-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261130173425.4117363-1-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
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

Add a test for a cgroup that has tasks of its own and a child cgroup. It
must report frozen only when its own tasks and the child are all frozen,
and it must not stay frozen after a thaw.

To get a task that the cgroup2 freezer can't stop, freeze it in a cgroup
v1 freezer hierarchy. It then sleeps in the refrigerator, where the
cgroup2 freezer can't trap it. A stopped task counts as frozen, and a
thaw doesn't wake it. The test is skipped if the v1 freezer can't be
mounted.

Without "cgroup/freezer: check own tasks and descendants for the frozen
state", the parent reports frozen=1 while its child is not frozen.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_freezer.c | 105 ++++++++++++++++++
 1 file changed, 105 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_freezer.c b/tools/testing/selftests/cgroup/test_freezer.c
index 266b1a0f889f..e24e97742492 100644
--- a/tools/testing/selftests/cgroup/test_freezer.c
+++ b/tools/testing/selftests/cgroup/test_freezer.c
@@ -4,6 +4,7 @@
 #include <sys/ptrace.h>
 #include <sys/types.h>
 #include <sys/mman.h>
+#include <sys/mount.h>
 #include <unistd.h>
 #include <stdio.h>
 #include <errno.h>
@@ -804,6 +805,109 @@ static int test_cgfreezer_vfork(const char *root)
 	return ret;
 }
 
+/*
+ * A cgroup with tasks of its own and child cgroups is frozen only once its
+ * tasks and all its descendants are frozen.
+ *
+ * A task frozen in a cgroup v1 freezer hierarchy sleeps in the refrigerator,
+ * where the cgroup v2 freezer can't trap it, so its v2 cgroup can't freeze
+ * until it is thawed.  A stopped task counts as frozen and isn't woken by a
+ * thaw.
+ */
+static int test_cgfreezer_nonleaf(const char *root)
+{
+	char *parent = NULL, *child = NULL, *staging = NULL, *v1cg = NULL;
+	char v1root[] = "/tmp/cg_test_freezer_v1_XXXXXX";
+	int ret = KSFT_FAIL, frozen_pid, stopped_pid, i;
+	bool mounted = false;
+
+	if (!mkdtemp(v1root))
+		return KSFT_FAIL;
+
+	if (mount("none", v1root, "cgroup", 0, "freezer")) {
+		debug("Can't mount the cgroup v1 freezer\n");
+		ret = KSFT_SKIP;
+		goto cleanup;
+	}
+	mounted = true;
+
+	parent = cg_name(root, "cg_test_nonleaf");
+	child = cg_name(parent, "child");
+	staging = cg_name(root, "cg_test_nonleaf_staging");
+	v1cg = cg_name(v1root, "cg_test_nonleaf");
+	if (!parent || !child || !staging || !v1cg)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(child) || cg_create(staging) ||
+	    cg_create(v1cg))
+		goto cleanup;
+
+	frozen_pid = cg_run_nowait(child, child_fn, NULL);
+	stopped_pid = cg_run_nowait(staging, child_fn, NULL);
+	if (frozen_pid < 0 || stopped_pid < 0 ||
+	    cg_wait_for_proc_count(child, 1) ||
+	    cg_wait_for_proc_count(staging, 1))
+		goto cleanup;
+
+	/* Freeze one task in the v1 hierarchy and stop the other. */
+	if (cg_enter(v1cg, frozen_pid) ||
+	    cg_write(v1cg, "freezer.state", "FROZEN") ||
+	    cg_read_strcmp_wait(v1cg, "freezer.state", "FROZEN\n"))
+		goto cleanup;
+
+	if (kill(stopped_pid, SIGSTOP) ||
+	    waitpid(stopped_pid, NULL, WUNTRACED) != stopped_pid)
+		goto cleanup;
+
+	/*
+	 * Freeze the parent and move the stopped task in.  All of the
+	 * parent's own tasks are frozen now, but its child isn't.
+	 */
+	if (cg_freeze_nowait(parent, true) || cg_enter(parent, stopped_pid))
+		goto cleanup;
+
+	for (i = 0; i < 50; i++) {
+		if (cg_check_frozen(parent, false) ||
+		    cg_check_frozen(child, false))
+			goto cleanup;
+		usleep(10000);
+	}
+
+	/* The thaw doesn't wake the stopped task, the parent stays thawed. */
+	if (cg_freeze_nowait(parent, false) || cg_check_frozen(parent, false))
+		goto cleanup;
+
+	/* Once the task is thawed in v1, the whole subtree can freeze. */
+	if (cg_write(v1cg, "freezer.state", "THAWED"))
+		goto cleanup;
+
+	if (cg_freeze_wait(parent, true) || cg_check_frozen(child, true))
+		goto cleanup;
+
+	if (cg_freeze_wait(parent, false))
+		goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	/* SIGKILL doesn't wake up a task in the refrigerator. */
+	if (mounted && v1cg)
+		cg_write(v1cg, "freezer.state", "THAWED");
+	cg_destroy(child);
+	cg_destroy(parent);
+	cg_destroy(staging);
+	if (mounted) {
+		cg_destroy(v1cg);
+		umount(v1root);
+	}
+	rmdir(v1root);
+	free(v1cg);
+	free(staging);
+	free(child);
+	free(parent);
+	return ret;
+}
+
 /*
  * Get the current frozen_usec for the cgroup.
  */
@@ -1479,6 +1583,7 @@ struct cgfreezer_test {
 	T(test_cgfreezer_stopped),
 	T(test_cgfreezer_ptraced),
 	T(test_cgfreezer_vfork),
+	T(test_cgfreezer_nonleaf),
 	T(test_cgfreezer_time_empty),
 	T(test_cgfreezer_time_simple),
 	T(test_cgfreezer_time_populate),
-- 
2.53.1-Meta

