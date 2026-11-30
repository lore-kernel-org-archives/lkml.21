Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060126;
	b=f5R0RslW/KrHcUn9SVeg417OYtLi7+lvID29HEN/hhw0MWWSXV/+/elZYQgqEQKVKgpj
	 2z5N4BKl6Tn+HxwvvXy8T5GftXm2CAAujIYzRlkBOFJPpVVhYagHlEjLiZVVc8FFezFe/
	 ZYUc1adl3APXonQUlXWRRzK9eFrEFc04o+yGD+7w2vrKu14KHRlUQVnp9nfcgeub8Xr3k
	 zFNzlM6e67zaB0+8QRMEYk26E06kYYyhB2Iy1cSzzDx7n65ly+86tRF1fKPJnUQZKC8bi
	 DgaNAjZ5xYEYnf5QRGtK25Z60SE/daQgoy4SS1xncr4bIMJfVcpLvWSsXNHCXktlKuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060126;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AOW2VPmGGdscfP0LMhHIqZbTD8FNIQIR4q0ekjUhuAs=;
	b=vixFSElW7mCCTxSBpTKc2cLV3ZyQ9RfT5Q8i2jrrYBHnTykw4kJ4cuj2VhAcaaf11gK8
	 ZWfIJsXL2verReSqTgz+CgYDF6ky6uYJQ6LiAw3+FIf7RbaN98ngFVXE+kQyRopN0dJxU
	 NqJUmergup8Bu1/dMaUxs6/0vPMCMp3VgqYbCoFPWpVR9tpfhHCfWM1BE7CRcKN07ksXy
	 iMvVyZjwNP+vrqo3UWxX31r65VpdyqVqbqaxpk1ihaJv8Lt54DYUXR3B5UercbeHEgaUu
	 9QTCpc1+ep3f52dMiyLu0hKkFSxCHJLjWhLi16o8HupwA7qVLqhI2WDgo4IMpWed+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nbsg013t;
	arc=none smtp.remote-ip=91.218.175.31
Received: from mta0.migadu.com (out-31.mta0.migadu.com [91.218.175.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14C9606A684
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 17:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14C9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nbsg013t
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9tccXtbcmhXitMZruX0znSW5iqRxMKp9w4rxnQ7nB0A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796060123; v=1; x=1796664923;
 b=Nbsg013tYFfwFwdLzgUgb8jMbReHxMRa2EnnZyxJv8aR0K/33J1o23NKA0oUMTrIas3SmUzP
 RJSisyN5k7jJeaANK9Hf3Xc9onukLmvvWOtK8jbi2mOQu7ihHxg2w1mhh7y4dX+YxF6XX78SXs+
 YDlIPPm/2Cs7CrYdS82lS5cw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 06ec0f8c036b55a1;
	Mon, 30 Nov 2026 17:35:17 +0000
X-Mizu-Trace-ID: 06ec0f8c036b55a1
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
Subject: [PATCH v2 06/11] selftests/cgroup: test cgroup.procs reads across a failed migration
Date: Mon, 30 Nov 2026 09:34:20 -0800
Message-ID: <20261130173425.4117363-7-shakeel.butt@linux.dev>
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

cgroup.procs keeps its task iterator between reads. A failed migration
used to make the iterator skip the last process of a css_set.

Read one byte of cgroup.procs, so that the iterator waits on the last of
three processes. Then fail a migration of that process, and check that
the rest of the read still lists it. cpuset makes the migration fail: a
partition with one CPU gives that CPU to a child partition, which leaves
its other child without CPUs. The test is skipped if this can't be set
up.

The test fails without "cgroup: don't lose a task in css_task_iter when
a migration fails".

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_core.c | 154 +++++++++++++++++++++
 1 file changed, 154 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_core.c b/tools/testing/selftests/cgroup/test_core.c
index 53592bf309fa..01c268672d6d 100644
--- a/tools/testing/selftests/cgroup/test_core.c
+++ b/tools/testing/selftests/cgroup/test_core.c
@@ -9,6 +9,7 @@
 #include <sys/stat.h>
 #include <sys/wait.h>
 #include <unistd.h>
+#include <ctype.h>
 #include <dirent.h>
 #include <fcntl.h>
 #include <sched.h>
@@ -739,6 +740,158 @@ static int test_cgcore_thread_migration(const char *root)
 	return ret;
 }
 
+/* Return the highest CPU number in a cpu list like "0-3,8-11", or -1. */
+static int cpulist_last(const char *list)
+{
+	const char *p = list + strlen(list);
+
+	while (p > list && !isdigit(p[-1]))
+		p--;
+	while (p > list && isdigit(p[-1]))
+		p--;
+	return isdigit(*p) ? atoi(p) : -1;
+}
+
+/* Is @pid on a line of its own in @buf? */
+static bool pid_listed(const char *buf, pid_t pid)
+{
+	const char *p = buf;
+	char *end;
+
+	while (*p) {
+		if (strtol(p, &end, 10) == pid && end != p && *end == '\n')
+			return true;
+		p = strchr(p, '\n');
+		if (!p)
+			break;
+		p++;
+	}
+	return false;
+}
+
+/*
+ * A migration that fails must not make a cgroup.procs reader miss a process.
+ *
+ * cgroup.procs keeps its task iterator between reads.  Read one byte, so that
+ * the iterator waits on the last process, then fail a migration of that
+ * process: cpuset refuses tasks for a cgroup without CPUs.  The process never
+ * left the cgroup, so the rest of the read must list it.
+ */
+static int test_cgcore_procs_failed_migration(const char *root)
+{
+	char *parent = NULL, *full = NULL, *empty = NULL, *cg = NULL;
+	char cpus[256], cpu[16], buf[4096];
+	bool cpuset_enabled = false;
+	pid_t pids[3] = { 0 };
+	int ret = KSFT_FAIL;
+	int fd = -1, i, last;
+	ssize_t len, n;
+
+	if (cg_test_v1_named)
+		return KSFT_SKIP;
+
+	parent = cg_name(root, "cg_test_fail");
+	full = cg_name(root, "cg_test_fail/full");
+	empty = cg_name(root, "cg_test_fail/empty");
+	cg = cg_name(root, "cg_test_src");
+	if (!parent || !full || !empty || !cg)
+		goto cleanup;
+
+	/*
+	 * Make "empty" a cgroup without CPUs: "parent" is a partition with one
+	 * CPU, and its child partition "full" takes that CPU.
+	 */
+	ret = KSFT_SKIP;
+	if (cg_read_strstr(root, "cgroup.subtree_control", "cpuset")) {
+		if (cg_write(root, "cgroup.subtree_control", "+cpuset"))
+			goto cleanup;
+		cpuset_enabled = true;
+	}
+	if (cg_read(root, "cpuset.cpus.effective", cpus, sizeof(cpus)))
+		goto cleanup;
+	last = cpulist_last(cpus);
+	if (last <= 0)
+		goto cleanup;
+	snprintf(cpu, sizeof(cpu), "%d", last);
+
+	if (cg_create(parent) || cg_write(parent, "cpuset.cpus", cpu) ||
+	    cg_write(parent, "cpuset.cpus.partition", "root") ||
+	    cg_read_strcmp(parent, "cpuset.cpus.partition", "root\n") ||
+	    cg_write(parent, "cgroup.subtree_control", "+cpuset") ||
+	    cg_create(full) || cg_write(full, "cpuset.cpus", cpu) ||
+	    cg_write(full, "cpuset.cpus.partition", "root") ||
+	    cg_read_strcmp(full, "cpuset.cpus.partition", "root\n") ||
+	    cg_create(empty) ||
+	    cg_read_strcmp(empty, "cpuset.cpus.effective", "\n"))
+		goto cleanup;
+
+	ret = KSFT_FAIL;
+	if (cg_create(cg))
+		goto cleanup;
+
+	/* Move the processes in one by one, so that they are listed in order. */
+	for (i = 0; i < 3; i++) {
+		pids[i] = fork();
+		if (pids[i] < 0)
+			goto cleanup;
+		if (!pids[i]) {
+			while (1)
+				pause();
+		}
+		if (cg_enter(cg, pids[i]))
+			goto cleanup;
+	}
+
+	/* Without a failing migration there is nothing to test. */
+	if (cg_enter(empty, pids[2]) != -ENOSPC) {
+		ret = KSFT_SKIP;
+		goto cleanup;
+	}
+
+	fd = cg_open(cg, "cgroup.procs", O_RDONLY);
+	if (fd < 0)
+		goto cleanup;
+	if (read(fd, buf, 1) != 1)
+		goto cleanup;
+	len = 1;
+
+	if (cg_enter(empty, pids[2]) != -ENOSPC)
+		goto cleanup;
+
+	while ((n = read(fd, buf + len, sizeof(buf) - 1 - len)) > 0)
+		len += n;
+	if (n < 0)
+		goto cleanup;
+	buf[len] = '\0';
+
+	for (i = 0; i < 3; i++)
+		if (!pid_listed(buf, pids[i]))
+			goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (fd >= 0)
+		close(fd);
+	for (i = 0; i < 3; i++) {
+		if (pids[i] > 0) {
+			kill(pids[i], SIGKILL);
+			waitpid(pids[i], NULL, 0);
+		}
+	}
+	cg_destroy(cg);
+	cg_destroy(empty);
+	cg_destroy(full);
+	cg_destroy(parent);
+	if (cpuset_enabled)
+		cg_write(root, "cgroup.subtree_control", "-cpuset");
+	free(cg);
+	free(empty);
+	free(full);
+	free(parent);
+	return ret;
+}
+
 /*
  * cgroup migration permission check should be performed based on the
  * credentials at the time of open instead of write.
@@ -941,6 +1094,7 @@ struct corecg_test {
 	T(test_cgcore_populated),
 	T(test_cgcore_proc_migration),
 	T(test_cgcore_thread_migration),
+	T(test_cgcore_procs_failed_migration),
 	T(test_cgcore_destroy),
 	T(test_cgcore_lesser_euid_open),
 	T(test_cgcore_lesser_ns_open),
-- 
2.53.1-Meta

