Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835353;
	b=TWRYLvsYKbtuGdArlipdm0isWYw2KW2Jvmz92CbaZ8m6+kbpm3gc56uv5QrbCagltylB
	 AqmyedfR+2McOjowJviX5Obbbl6HN8II7f+bu7N8UdbwAZwoII9+gGLmVKMTLAu7FfJ0J
	 zMXQcAVXfb2cU2JJ5hNDaDJCbkYUjtPb2YTP7UotagEqy55f6dhSfQIy1QyGKKw1mx/Ph
	 A75nIv5NiTIx5l06tMq1S8sop3ynXHFsYF8cMCd60EvBvTGPxM9FxgQRFLObex69udUrk
	 vgTBuEM7L/7TwYvND5HDkmJnHZBgFCQgSFGX1qAS938OKXqoyQ74cTjMQigNv4LDZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835353;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hoel9U259/fYFJZcGf7sUQxvkfoIVpeIt9P+uZb2Ytk=;
	b=e3vIufrQtzm+sb/FIz7WAlTFgGLb+UFay/1C4QO+W3fMhqoZkxtUHERXrSi4yp3LqIYn
	 2hLSY8QN4LHbt7gIar8h4mGNIFTd50chpjB36EvWu4tgGfeR8N4yX0esYenWtMQeGahPY
	 9vBQ85aM9d4ugyW9I9n0YsG22rVi7LMvmRF0GUbUdioxZpSXnT9rtyH2ITtK9z63TSLDP
	 5haEGwlpHsWj+FHp62QLMOqldx8LG7P/aSXqvsXWgvxYm4+yeRncnG4cyiUgkAfhUmDiY
	 2eacFfR2imIfzOmKCts1A2ePQHAjFONQQ8Nk+a2WioU4zkEzcFWYM7mmvtZLYmCuWew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UrbYcT8g;
	arc=none smtp.remote-ip=95.215.58.107
Received: from mta1.migadu.com (out-107.mta1.migadu.com [95.215.58.107])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35CD606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35CD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UrbYcT8g
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vhSAnb2OdefSAadE2fhkhpGLDf1kezhcEJ+yaHdzG7w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796835350; v=1; x=1797440150;
 b=UrbYcT8gathoHXMl+zsb5o0yxTiPtLEA8FFUdeUtG+xbRy/fhb2VXY6w06sGDXJMX/Ynphfv
 rAOW5C5nJq00pMQtFCXwIJxDWTKKazRuWvV4Sb+/SxLw/94jfDKebc0wtYmnqJTvATaPxTDVJ6b
 78YoYOcEM4imRxZ49cw+Srys=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dbab82e4a6355da4;
	Wed, 09 Dec 2026 16:55:50 +0000
X-Mizu-Trace-ID: dbab82e4a6355da4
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
Subject: [PATCH v4 4/8] selftests/cgroup: test cgroup.kill in and below a threaded cgroup
Date: Wed,  9 Dec 2026 08:55:21 -0800
Message-ID: <20261209165525.3433580-5-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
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

Check that writing cgroup.kill in a threaded cgroup fails with EOPNOTSUPP
and kills nothing, and that the thread root can still kill a process whose
thread was moved into the threaded cgroup.

This is existing behavior. The next patches change how cgroup.kill checks
for threaded cgroups, and this test shows that the behavior stays the
same.

Also check that cgroup.kill fails with EOPNOTSUPP in invalid domains: a
thread root that became an invalid domain when its parent turned
threaded, with a thread from outside in its threaded child, and an empty
domain below a thread root. This test fails without "cgroup: refuse
cgroup.kill in invalid domain cgroups".

Both tests build their cgroups under a parent cgroup of their own and
wait for the child process to show up in it. So they also work when the
cgroup2 root isn't the real root, for example in a cgroup namespace, and
when cg_run_nowait() falls back to fork().

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
---
 tools/testing/selftests/cgroup/test_kill.c | 142 +++++++++++++++++++++
 1 file changed, 142 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/selftests/cgroup/test_kill.c
index 756bc7193d4b..ed4d1dd557fa 100644
--- a/tools/testing/selftests/cgroup/test_kill.c
+++ b/tools/testing/selftests/cgroup/test_kill.c
@@ -471,6 +471,146 @@ static int test_cgkill_exited_leader_migrated(const char *root)
 	return ret;
 }
 
+/*
+ * cgroup.kill is refused in a threaded cgroup, as killing is directed at
+ * whole processes.  The thread root can still kill a process whose thread
+ * was moved into the threaded cgroup.
+ */
+static int test_cgkill_threaded(const char *root)
+{
+	char *parent = NULL, *threaded = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	parent = cg_name(root, "cg_test_kill_thread_root");
+	if (!parent)
+		goto cleanup;
+
+	threaded = cg_name(parent, "threaded");
+	if (!threaded)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(threaded))
+		goto cleanup;
+
+	if (cg_write(threaded, "cgroup.type", "threaded"))
+		goto cleanup;
+
+	pid = cg_run_nowait(parent, child_fn, NULL);
+	if (pid < 0 || cg_wait_for_proc_count(parent, 1))
+		goto cleanup;
+
+	if (cg_write_numeric(threaded, "cgroup.threads", pid))
+		goto cleanup;
+
+	if (cg_write(threaded, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	/*
+	 * The refused write must not kill the child.  A SIGKILL from it would
+	 * end the child well within this delay.
+	 */
+	usleep(100000);
+	if (waitpid(pid, NULL, WNOHANG)) {
+		pid = -ESRCH;
+		goto cleanup;
+	}
+
+	if (cg_kill_wait(parent))
+		goto cleanup;
+
+	if (cg_read_strcmp_wait(parent, "cgroup.events", "populated 0\n"))
+		goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	if (threaded)
+		cg_destroy(threaded);
+	if (parent)
+		cg_destroy(parent);
+	free(threaded);
+	free(parent);
+	return ret;
+}
+
+/*
+ * cgroup.kill also fails in an invalid domain.  Once a turns threaded, its
+ * child b, a thread root, becomes an invalid domain, and b's threaded child c
+ * joins the domain of a's parent.  A thread of a process outside of a can then
+ * join c, and killing b would kill that whole process.  A domain below a thread
+ * root, such as x, is an invalid domain too.
+ */
+static int test_cgkill_below_threaded(const char *root)
+{
+	char *parent = NULL, *a = NULL, *b = NULL, *c = NULL, *x = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	parent = cg_name(root, "cg_test_kill_below_threaded");
+	if (!parent)
+		goto cleanup;
+
+	a = cg_name(parent, "a");
+	b = cg_name(parent, "a/b");
+	c = cg_name(parent, "a/b/c");
+	x = cg_name(parent, "x");
+	if (!a || !b || !c || !x)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(a) || cg_create(b) ||
+	    cg_create(c) || cg_create(x))
+		goto cleanup;
+
+	if (cg_write(c, "cgroup.type", "threaded") ||
+	    cg_write(a, "cgroup.type", "threaded"))
+		goto cleanup;
+
+	pid = cg_run_nowait(parent, child_fn, NULL);
+	if (pid < 0 || cg_wait_for_proc_count(parent, 1))
+		goto cleanup;
+
+	if (cg_write_numeric(c, "cgroup.threads", pid))
+		goto cleanup;
+
+	if (cg_write(b, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	if (cg_read_strcmp(x, "cgroup.type", "domain invalid\n") ||
+	    cg_write(x, "cgroup.kill", "1") != -EOPNOTSUPP)
+		goto cleanup;
+
+	/* As in test_cgkill_threaded(), the refused writes must not kill. */
+	usleep(100000);
+	if (waitpid(pid, NULL, WNOHANG)) {
+		pid = -ESRCH;
+		goto cleanup;
+	}
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	cg_destroy(x);
+	cg_destroy(c);
+	cg_destroy(b);
+	cg_destroy(a);
+	cg_destroy(parent);
+	free(x);
+	free(c);
+	free(b);
+	free(a);
+	free(parent);
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cgkill_test {
 	int (*fn)(const char *root);
@@ -482,6 +622,8 @@ struct cgkill_test {
 	T(test_cgkill_clone_into_killed),
 	T(test_cgkill_exited_leader),
 	T(test_cgkill_exited_leader_migrated),
+	T(test_cgkill_threaded),
+	T(test_cgkill_below_threaded),
 };
 #undef T
 
-- 
2.53.1-Meta

