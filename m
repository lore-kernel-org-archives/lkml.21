Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977362;
	b=OF9g6Y3U28rfbSAt8CGdSXEekONeS9X8lFJRzraIl4c6GR1buUYOfvqEpJvd/x9MdwPm
	 isUbri0+vyky3W3Zp/L4rvHeV7l7g4Q9Zhu8rgzkusldkB3FvjAwmBNx3EeADpsVH89IL
	 6S9IdeMFi2X2/P5cAs3TNZr0Tlxgnt1ssukt7nA2l9aCFgFaV6A73CYp8kHjnlvjqtc2j
	 CxEKLcKfAbeGi67or8KBncf0GwY8axqjzCzp+3R2lkQyEQpU3kkrxpD9SWhao9BLxrqw1
	 BVww6rulEJb+wS+xMhZf39Wltg8mZAz26PJJWGgnnR3jxPAeuhv609A/fNGOojg9BIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977362;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wYrb0Ql4FSDcjWoz2aMRA9BsELhhAOHvIT9aduOkyqE=;
	b=EHU4Tlr2KRCFHks4iVrU5gx8kbzsVUmfl5SJWiJx5qzdtZbrfv3jcWcg0V7Uea89YWjZ
	 TdZ3ktb4RXBHvfmGCbo6qp/qOwA7XZExX/KvjNSjwIxluQ/+WTK98CORZ1u4zTWiyN88E
	 Tw5AGB53Ybu8dr39/a318jA9ye4DSkeDB9tdCHOHN8SSHbe2MKHmYn9jugsvL5BP5gNye
	 JXaCONpBfI0hiSUibRUvfVdGTSNhF0PV4CCQEAHWON/cRb78SVaQCBrZOlFG5GNLDhq0H
	 nLQoDfnzCblpM8id5ZZ0vvsiFDL11BqC462ol/7YtuFxpFXjTD1+0sl3Fpm71HgVkyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="S067BD/W";
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57AF606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57AF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S067BD/W
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H3Tg5ENR46HuWmcCmfiUT8CKn0nwTynWeJjpplsbDd8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795977360; v=1; x=1796582160;
 b=S067BD/WLFZwLPCrCVF3IEpCnWUXB11iFHrRJtVs/XMG5ZgfYUnVNH/PE+c2obN3C6n0jyTW
 lLTMmLu72LgmPla9bvu9T4dMrL5qJewAkCsGQUpZJrmIjXqoxjqU6baO3cdMTPHCmK8DXkv1ZuX
 FeyazqdBIFhaVB2h8Vj+ljbE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1d82cfbf6a1f69be;
	Sun, 29 Nov 2026 18:35:59 +0000
X-Mizu-Trace-ID: 1d82cfbf6a1f69be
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
Subject: [PATCH 5/9] selftests/cgroup: test the frozen state of a cgroup with tasks and children
Date: Sun, 29 Nov 2026 10:35:20 -0800
Message-ID: <20261129183524.1052436-6-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261129183524.1052436-1-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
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

