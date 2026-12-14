Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269559;
	b=BqlkwayXvN8h53AWaHLc6tAdsGiCWtUALZgl8fo2FWLb4J7YQb+iXqZo+EJizrqX0XaC
	 Ar3XIuQOEScvBiNWZzj95vxI9uipJlbQLJywYTBEZclFiHw5KmYTrFwPZ/cj00oqVjToR
	 TK6Oi/vGNSuGt8IpPyakRqWmwKfbrvobAWedGMY/DswI8CgEYzLTPTvwi7jZB2kis8n1t
	 bdQ0dzlfBMKj2pF+mGk7qbJgcg7Sek33mb/QKGjXEgaA/2hxbz4fAZA3YcJR03ZVHjpM6
	 5V+qA5ByeqHWVeygfucTKcOrKEtb+syQ2gxtFRVHE6j1B2+OJk7RDXbdZ9ZnzL/NdaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269559;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=398UlIkxLJ7RpS9C/iLPncqBuKgZEby3u6xfKSRMb+s=;
	b=SJTqjN+xFhWshZUZSNKFHs4Sc+m0EBnRtByMXhjfv9smKZzBC+JLiH69YXCECJWLAaUE
	 w6XdhH4hVtuG9bQ3hutXOKc4Ae3uE+RpCryJoyV9ICLcQ4eSy9pioKTJSwVJ6MWFoI9t9
	 CX/YQ2qvo147Z98DLm7Ua/7TEYU7ovJv043iVI1p+G34+VUjxMrQ8XNQ0LpU07gQbkJby
	 KTnzDmsl/ktYE/h4vNKdtu72QX0cue2bqGQh2otZH9flJ5w8kBQStiJg03NSAfvu5WRDp
	 JFxJWtxxLbiebWaz1fMSv7jWR0dQhZRhedC1rhMIs7360bM/w/QdaUKXqepWKqU1CKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QptbhXQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD16606A6AE;
	Mon, 14 Dec 2026 17:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QptbhXQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76ECF1F00936;
	Mon, 14 Dec 2026 17:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269559;
	bh=398UlIkxLJ7RpS9C/iLPncqBuKgZEby3u6xfKSRMb+s=;
	h=Date:From:To:Cc:Subject;
	b=QptbhXQ5GvBhyKzxLdo8lPkWePaBCVACRCyAt+gfcbB6pvUaHAg/yFo6uowHnhCaP
	 WLepq0vfzfiwXQEht3kkxUDY7+sF5WTOQgzU/N19YCsFOeL9MKBW9fAfgn9PMcoZ4d
	 9UowD0ZBEz+EJx4lSokG/rlpsjhrslR+V1qHrekmgaJjZUtWdFoXP6snoxfvvWylUa
	 T6PDeA6ZOHaaAgboK3j+fbv5XTKjr2F6tp+uqYdlrypcJbeg5eBNExABQKfHKkkTA7
	 Zaox23sg8ntQUaiM6/9/b8TZqLagX32xYy+J+qEyWffOqYaMU+5WR5POUPVHYVZr3b
	 IsH46xXciCWhg==
Date: Mon, 14 Dec 2026 17:32:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Hongfu Li <lihongfu@kylinos.cn>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wilson Felipe Pereira <wfelipe@google.com>
Subject: linux-next: manual merge of the cgroup tree with the mm tree
Message-ID: <ayAoMsUpNdgoESEg@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="zE++DR6RjWTmEvIM"
Content-Disposition: inline


--zE++DR6RjWTmEvIM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the cgroup tree got a conflict in:

  tools/testing/selftests/cgroup/test_memcontrol.c

between commits:

  0e9c67f65e61a ("selftests: cgroup: fix unsigned comparison in the 50M cha=
rge checks")
  e7d46072537e9 ("selftests: cgroup: check the initial memory.current read =
in tcp_client()")

=66rom the mm tree and commit:

  79922ba71c838 ("selftests/cgroup: convert cg_read_*long*() helpers to s64=
")

=66rom the cgroup tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/testing/selftests/cgroup/test_memcontrol.c
index 8e4b91dd3d6fb,30f33349e3557..0000000000000
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@@ -205,8 -212,8 +215,8 @@@ static int alloc_anon_50M_check(const c
  	if (!buf)
  		return -1;
 =20
- 	current =3D cg_read_long(cgroup, "memory.current");
- 	if (current < (long)size)
+ 	current =3D cg_read_s64(cgroup, "memory.current");
 -	if (current < size)
++	if (current < (s64)size)
  		goto cleanup;
 =20
  	if (!values_close(size, current, 3))
@@@ -239,11 -246,11 +249,11 @@@ static int alloc_pagecache_50M_check(co
  	if (alloc_pagecache(fd, size))
  		goto cleanup;
 =20
- 	current =3D cg_read_long(cgroup, "memory.current");
- 	if (current < (long)size)
+ 	current =3D cg_read_s64(cgroup, "memory.current");
 -	if (current < size)
++	if (current < (s64)size)
  		goto cleanup;
 =20
- 	file =3D cg_read_key_long(cgroup, "memory.stat", "file ");
+ 	file =3D cg_read_key_s64(cgroup, "memory.stat", "file ");
  	if (file < 0)
  		goto cleanup;
 =20
@@@ -1342,12 -1350,9 +1353,12 @@@ static int tcp_client(const char *cgrou
  	long budget =3D 4 * MEMCG_FLUSH_BYTES;
  	int rcvbuf =3D 64 * 1024;
  	int sk, ret;
- 	long allocated;
+ 	s64 allocated;
 =20
- 	allocated =3D cg_read_long(cgroup, "memory.current");
+ 	allocated =3D cg_read_s64(cgroup, "memory.current");
 +	if (allocated < 0)
 +		return KSFT_FAIL;
 +
  	snprintf(servport, sizeof(servport), "%hd", port);
  	ret =3D getaddrinfo(server, servport, NULL, &ai);
  	if (ret)
@@@ -1691,389 -1694,6 +1702,389 @@@ cleanup
  	return ret;
  }
 =20
 +/*
 + * A vfork() child borrows the mm of the process that created it until it
 + * execs or exits. The three tests below have such a child in a cgroup th=
at
 + * runs out of memory. The oom killer may kill the child but it must not =
kill
 + * the process the mm belongs to through it.
 + */
 +struct vfork_test {
 +	int ready[2];
 +	const char *child_adj;
 +	bool clone_parent;
 +	size_t size;
 +};
 +
 +/* Runs as the vfork() child: no more than a vfork() child may do. */
 +static int vfork_child_wait(void *arg)
 +{
 +	struct vfork_test *t =3D arg;
 +	pid_t pid =3D getpid();
 +	int fd;
 +
 +	fd =3D open("/proc/self/oom_score_adj", O_WRONLY);
 +	if (fd < 0)
 +		_exit(1);
 +	if (write(fd, t->child_adj, strlen(t->child_adj)) < 0)
 +		_exit(1);
 +	close(fd);
 +
 +	if (write(t->ready[1], &pid, sizeof(pid)) !=3D sizeof(pid))
 +		_exit(1);
 +
 +	for (;;)
 +		pause();
 +	return 0;
 +}
 +
 +/* A process with OOM_SCORE_ADJ_MIN that is stuck in vfork() or clone(). =
*/
 +static int vfork_parent_fn(const char *cgroup, void *arg)
 +{
 +	struct vfork_test *t =3D arg;
 +	size_t stack_size =3D 64 * 1024;
 +	char *stack;
 +	pid_t pid;
 +
 +	if (set_oom_adj_score(getpid(), OOM_SCORE_ADJ_MIN))
 +		return -1;
 +
 +	/* What the child would be scored with if it wasn't skipped. */
 +	if (t->size && !alloc_and_populate_anon(t->size))
 +		return -1;
 +
 +	if (t->clone_parent) {
 +		stack =3D malloc(stack_size);
 +		if (!stack)
 +			return -1;
 +		pid =3D clone(vfork_child_wait, stack + stack_size,
 +			    CLONE_VM | CLONE_VFORK | CLONE_PARENT | SIGCHLD, t);
 +	} else {
 +		pid =3D vfork();
 +		if (pid =3D=3D 0)
 +			vfork_child_wait(t);
 +	}
 +	if (pid < 0)
 +		return -1;
 +
 +	/*
 +	 * The child is gone. If it never told the test its pid the test gets
 +	 * to know now. Stay around for the test to look at.
 +	 */
 +	close(t->ready[1]);
 +	if (!t->clone_parent)
 +		waitpid(pid, NULL, 0);
 +	for (;;)
 +		pause();
 +	return 0;
 +}
 +
 +static bool task_is_alive(pid_t pid)
 +{
 +	return waitpid(pid, NULL, WNOHANG) =3D=3D 0;
 +}
 +
 +/* Wait until @pid is the only process that is left in @cgroup. */
 +static int cg_wait_for_last_proc(const char *cgroup, pid_t pid)
 +{
 +	char expected[32], buf[256];
 +	int i;
 +
 +	snprintf(expected, sizeof(expected), "%d\n", pid);
 +	for (i =3D 0; i < 100; i++) {
 +		if (!cg_read(cgroup, "cgroup.procs", buf, sizeof(buf)) &&
 +		    !strcmp(buf, expected))
 +			return 0;
 +		usleep(10000);
 +	}
 +	return -1;
 +}
 +
 +static void kill_and_reap(pid_t pid)
 +{
 +	if (pid <=3D 0)
 +		return;
 +	kill(pid, SIGKILL);
 +	waitpid(pid, NULL, 0);
 +}
 +
 +/*
 + * memory.oom.group: a process with OOM_SCORE_ADJ_MIN in the cgroup has a
 + * vfork() child with oom_score_adj 0. When the cgroup is killed the child
 + * goes and the parent stays.
 + */
 +static int test_memcg_oom_group_vfork(const char *root)
 +{
 +	struct vfork_test t =3D {
 +		.ready		=3D { -1, -1 },
 +		.child_adj	=3D "0",
 +	};
 +	pid_t parent =3D -1, child =3D -1;
 +	int ret =3D KSFT_FAIL;
 +	char *memcg;
 +
 +	memcg =3D cg_name(root, "memcg_test_0");
 +	if (!memcg)
 +		goto cleanup;
 +
 +	if (cg_create(memcg))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.max", "50M"))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.swap.max", "0"))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.oom.group", "1"))
 +		goto cleanup;
 +
 +	if (pipe(t.ready))
 +		goto cleanup;
 +
 +	parent =3D cg_run_nowait(memcg, vfork_parent_fn, &t);
 +	if (parent < 0)
 +		goto cleanup;
 +	close(t.ready[1]);
 +	t.ready[1] =3D -1;
 +	if (read(t.ready[0], &child, sizeof(child)) !=3D sizeof(child))
 +		goto cleanup;
 +
 +	if (!cg_run(memcg, alloc_anon, (void *)MB(100)))
 +		goto cleanup;
 +
 +	/* Everyone but the parent is gone. */
 +	if (cg_wait_for_last_proc(memcg, parent))
 +		goto cleanup;
 +
 +	if (!task_is_alive(parent))
 +		goto cleanup;
 +
 +	ret =3D KSFT_PASS;
 +
 +cleanup:
 +	kill_and_reap(parent);
 +	if (t.ready[0] >=3D 0)
 +		close(t.ready[0]);
 +	if (t.ready[1] >=3D 0)
 +		close(t.ready[1]);
 +	if (memcg) {
 +		cg_killall(memcg);
 +		cg_test_proc_killed(memcg);
 +		cg_destroy(memcg);
 +	}
 +	free(memcg);
 +
 +	return ret;
 +}
 +
 +#ifdef POSIX_SPAWN_SETCGROUP
 +/* Spawns a child into the cgroup that sleeps in a file action. */
 +static int spawn_into_cgroup(int cgroup_fd, const char *fifo)
 +{
 +	char *argv[] =3D { "/dev/null", NULL };
 +	posix_spawn_file_actions_t actions;
 +	posix_spawnattr_t attr;
 +	pid_t pid;
 +
 +	if (posix_spawn_file_actions_init(&actions) ||
 +	    posix_spawn_file_actions_addopen(&actions, 0, fifo, O_RDONLY, 0) ||
 +	    posix_spawnattr_init(&attr) ||
 +	    posix_spawnattr_setflags(&attr, POSIX_SPAWN_SETCGROUP) ||
 +	    posix_spawnattr_setcgroup_np(&attr, cgroup_fd))
 +		return 2;
 +
 +	/* Returns when the child has exec'ed, which it can't, or is dead. */
 +	if (posix_spawn(&pid, argv[0], &actions, &attr, argv, environ))
 +		return 2;
 +	return 0;
 +}
 +
 +/*
 + * memory.oom.group: a process outside of the cgroup spawns a child into =
it
 + * with posix_spawn(), which is clone3() with CLONE_VM, CLONE_VFORK and
 + * CLONE_INTO_CGROUP. When the cgroup is killed the child goes and the
 + * process outside stays. The kill isn't counted in its cgroup.
 + */
 +static int test_memcg_oom_group_spawn(const char *root)
 +{
 +	int ret =3D KSFT_FAIL, cgroup_fd =3D -1, status, i;
 +	char dir[] =3D "/tmp/memcg_test.XXXXXX";
 +	char *memcg =3D NULL, *outside =3D NULL;
 +	pid_t spawner =3D -1;
 +	char fifo[64];
 +
 +	if (!mkdtemp(dir))
 +		return KSFT_SKIP;
 +	snprintf(fifo, sizeof(fifo), "%s/fifo", dir);
 +	if (mkfifo(fifo, 0600)) {
 +		rmdir(dir);
 +		return KSFT_SKIP;
 +	}
 +
 +	memcg =3D cg_name(root, "memcg_test_0");
 +	outside =3D cg_name(root, "memcg_test_1");
 +	if (!memcg || !outside)
 +		goto cleanup;
 +
 +	if (cg_create(memcg))
 +		goto cleanup;
 +
 +	if (cg_create(outside))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.max", "50M"))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.swap.max", "0"))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.oom.group", "1"))
 +		goto cleanup;
 +
 +	cgroup_fd =3D open(memcg, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
 +	if (cgroup_fd < 0)
 +		goto cleanup;
 +
 +	spawner =3D fork();
 +	if (spawner < 0)
 +		goto cleanup;
 +	if (spawner =3D=3D 0) {
 +		if (cg_enter_current(outside))
 +			_exit(1);
 +		_exit(spawn_into_cgroup(cgroup_fd, fifo));
 +	}
 +
 +	/* The child shows up in the cgroup, or posix_spawn() failed. */
 +	if (cg_wait_for_proc_count(memcg, 1)) {
 +		if (waitpid(spawner, &status, WNOHANG) =3D=3D spawner) {
 +			spawner =3D -1;
 +			if (WIFEXITED(status) && WEXITSTATUS(status) =3D=3D 2)
 +				ret =3D KSFT_SKIP;
 +		}
 +		goto cleanup;
 +	}
 +
 +	if (!cg_run(memcg, alloc_anon, (void *)MB(100)))
 +		goto cleanup;
 +
 +	if (cg_test_proc_killed(memcg))
 +		goto cleanup;
 +
 +	/* posix_spawn() returns and the process outside exits by itself. */
 +	for (i =3D 0; i < 100; i++) {
 +		if (waitpid(spawner, &status, WNOHANG) =3D=3D spawner)
 +			break;
 +		usleep(10000);
 +	}
 +	if (i =3D=3D 100)
 +		goto cleanup;
 +	spawner =3D -1;
 +	if (!WIFEXITED(status) || WEXITSTATUS(status))
 +		goto cleanup;
 +
 +	/* The kill of the child is counted where the child was. */
- 	if (cg_read_key_long(outside, "memory.events", "oom_kill ") !=3D 0)
++	if (cg_read_key_s64(outside, "memory.events", "oom_kill ") !=3D 0)
 +		goto cleanup;
 +
 +	ret =3D KSFT_PASS;
 +
 +cleanup:
 +	if (memcg)
 +		cg_killall(memcg);
 +	kill_and_reap(spawner);
 +	if (cgroup_fd >=3D 0)
 +		close(cgroup_fd);
 +	if (memcg) {
 +		cg_test_proc_killed(memcg);
 +		cg_destroy(memcg);
 +	}
 +	if (outside)
 +		cg_destroy(outside);
 +	free(memcg);
 +	free(outside);
 +	unlink(fifo);
 +	rmdir(dir);
 +
 +	return ret;
 +}
 +#else
 +static int test_memcg_oom_group_spawn(const char *root)
 +{
 +	return KSFT_SKIP;
 +}
 +#endif
 +
 +/*
 + * No memory.oom.group. A process with OOM_SCORE_ADJ_MIN and 20M of memory
 + * creates a child with CLONE_VM, CLONE_VFORK and CLONE_PARENT, so the pa=
rent
 + * of the child is not the process it borrowed the mm from. The child rai=
ses
 + * its oom_score_adj to 1000. The oom killer must not select it as that w=
ould
 + * kill the process with OOM_SCORE_ADJ_MIN.
 + */
 +static int test_memcg_oom_vfork_clone_parent(const char *root)
 +{
 +	struct vfork_test t =3D {
 +		.ready		=3D { -1, -1 },
 +		.child_adj	=3D "1000",
 +		.clone_parent	=3D true,
 +		.size		=3D MB(20),
 +	};
 +	pid_t parent =3D -1, child =3D -1;
 +	int ret =3D KSFT_FAIL;
 +	char *memcg;
 +
 +	memcg =3D cg_name(root, "memcg_test_0");
 +	if (!memcg)
 +		goto cleanup;
 +
 +	if (cg_create(memcg))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.max", "50M"))
 +		goto cleanup;
 +
 +	if (cg_write(memcg, "memory.swap.max", "0"))
 +		goto cleanup;
 +
 +	if (pipe(t.ready))
 +		goto cleanup;
 +
 +	parent =3D cg_run_nowait(memcg, vfork_parent_fn, &t);
 +	if (parent < 0)
 +		goto cleanup;
 +	close(t.ready[1]);
 +	t.ready[1] =3D -1;
 +	if (read(t.ready[0], &child, sizeof(child)) !=3D sizeof(child))
 +		goto cleanup;
 +
 +	if (!cg_run(memcg, alloc_anon, (void *)MB(100)))
 +		goto cleanup;
 +
 +	/* Whoever was killed before the allocating task has had its signal. */
 +	usleep(200000);
 +	if (!task_is_alive(parent) || !task_is_alive(child))
 +		goto cleanup;
 +
 +	ret =3D KSFT_PASS;
 +
 +cleanup:
 +	/* With CLONE_PARENT the child is ours to reap. */
 +	kill_and_reap(child);
 +	kill_and_reap(parent);
 +	if (t.ready[0] >=3D 0)
 +		close(t.ready[0]);
 +	if (t.ready[1] >=3D 0)
 +		close(t.ready[1]);
 +	if (memcg) {
 +		cg_killall(memcg);
 +		cg_test_proc_killed(memcg);
 +		cg_destroy(memcg);
 +	}
 +	free(memcg);
 +
 +	return ret;
 +}
 +
  static int read_event(int inotify_fd, int expected_event, int expected_wd)
  {
  	struct inotify_event event;

--zE++DR6RjWTmEvIM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgKDIACgkQJNaLcl1U
h9DTxQf/Wifp6z7YM0rXu43sWYvGv943HJUxqs7N6LWem0DD1ZAup8JlKbUnulqe
jaraYaexxlQ/wR2qjR1+XAPIMAlWODlkB2MPCFUOQeEZByYhCnTATUVAWweeDNSc
7CLkSsypshrBOA9a1eLl4L0HVDDag85KMI/hxtA8gxk974oXGU5JL02ESnmV2sPk
jqILhFbFtRFJtHJ48IxLSUZCTFDFS0WjGRpFifJ9UFrDXTWVSjqTYW+tYQUWK3p9
ccg7+PnfdwJPpDReWytxbu9MSvmB+nymbRhruXpV8ee9x5E8dmGrWcSbxhMHjA8T
wpyL3j1VCBUnGl4TaDiqkncHirb72w==
=mJyj
-----END PGP SIGNATURE-----

--zE++DR6RjWTmEvIM--
