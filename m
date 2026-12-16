Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400455;
	b=c0TB9Vy12jSKrIXzan0iBkxbr5cOjAv+U64Lqc5CBgazrJ3AJ0n0i/702cW0e+YlgLF+
	 I4Qho2FO0BGiiybe2pX4jdM4V4uub6/RMEtWVP7r7PCovbFZZzc319zIlGEfQHcWemfdi
	 kTVjnxI1YuJP3gMarZ1KoEQeWkq7RLZ6EH9JhVWMkHWgLJz9+crepUbD+qY+Pt38sm8Uc
	 2e1MgDK8LxoST3bA/zUd5/JB6+sDAttwqboF2p9dixHqa4itOMqMq9OB6SsgpxBJoHWMY
	 inIW2TRJjvskEzwIsUmeJvt2RWZ1JOQqMERK+u4ERYeETXCcWeI79WX83n2jA/JJUcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=g+qVQR3PyEcpmLH3pH66avZeZzU0Gwwpc+Y3wWmo5Ac=;
	b=eXYclm2o0rfOZKdIs7IfcpDD9I0hMCWATLifZ8moF7uYtciA3wZOzA08qrGdiLP+9DWS
	 ulf99AidEj5oBw2mbjQHPEKdS6a9sgxTl4oEdj9PthvFEjuWiiTh/hVNSmSZEpzo5c+tx
	 CYXWlV8D0od9qG+RN2QPaurIX/nviO1cUhFhe3Jg2kfu+PqaDMeOYILilknBWhKJk30Tb
	 Srghz54zc9zMCPsWL3UPvt3En7GXmdIlkEo0un5WP2CPnsXylmlVQYowQXCJw2BrVt8Z1
	 5lOB2e5fMwuY3mnBvcipV13syBZyYr01i4qMgrMDbrBakyV92gz9DgxBclhD1WFYJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onaJiReT;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601B3606A686
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601B3606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=onaJiReT
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so1649471eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400454; x=1798005254; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+qVQR3PyEcpmLH3pH66avZeZzU0Gwwpc+Y3wWmo5Ac=;
        b=onaJiReTRxaoRejECicKqymcqj256e21zcOoh5czNPHhOJBfWte+HKynCn3zR8txSu
         R8zwfIjx8YY2NZoh+1mh6l1qWOEfTJ488cif9Lwn6BVn2DkbTeY4PdWddEchPbMnpfOe
         kXo4JLGVNPMZGyQtPODf/fmW/2RqM9i6u7ePVd0t8P2vivuZnLC7C9gcfBWzRmYcend+
         MPPeCKaJ4CqZAVGNvPakuo6yij5OaYpP8OM6BxMw3+wVSwvaz3VcFvs9C25ANW22qLI4
         pFjSQxTnzpX6Lh8q9y9fti7+6qaPm+q5pi5dex5EZj10Av9z9VeU2IDxgflrFnyshzTR
         iEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400454; x=1798005254;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+qVQR3PyEcpmLH3pH66avZeZzU0Gwwpc+Y3wWmo5Ac=;
        b=j3XyyC9D2ObUi9kMboBqt/Io7k2fOIZ9PodjXInbiSauIx1eB1HdkdnMJqBIzdPxJl
         ot239vU2J/zjCHY2hmsCDnOXCeJSCszGPpVxV4dBgaR7znOUnHLtwaUc1OMWN7LwVzYe
         vPylZqp+CagKm9QzahiXDmfzAJb8OJlvQTq7VK0if3VCBJOZboA5jBwdg6Rrat5Vqu1B
         TicYLCwLbDvXyBjoaireQHMERwyG9MhtBzrF88fJCMFmKd9iTsIsrpaCKH7+yPq08wLs
         c4A9xp5WtAb2h2hCyicFMGTwlHK/Ozw0okbYgdc2aMvSBEQu0ygRtk51o/7t+ARwNbtW
         YOnQ==
X-Forwarded-Encrypted: i=1; AL+hErGgi02a6FAEgmf8Prh9xT4k4vat7PZMqa/dIA6gw3bAaqkiVvIwclq5aD6vbHA4Gy2vlHZC2hTCUO7YnSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaxuhEulf+wbD2ufsA1tSgzRheZ5anorIkkfn7QQ8N6uaL+Hin
	5+ZdQ3ylyLoyzL1eNzL71eL4dqKSIdhj2kK/7RDSmI4Khnb9DDtoda9xkTHWjQMLBAJ/BhpHDrf
	b/W78j7D1KQ==
X-Received: from dybmi43.prod.google.com ([2002:a05:7301:fab:b0:387:48d8:26c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2207:b0:386:9f89:aa80
 with SMTP id 5a478bee46e88-38a5713772emr1553460eec.0.1797400454138; Tue, 15
 Dec 2026 21:54:14 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:10 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-22-irogers@google.com>
Subject: [PATCH v14 21/24] perf machine: Unwind locks on machine__init() and
 machines__init() failure
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

machine__init() initialized machine->dsos and machine->threads before
allocating kmaps/root_dir/mmap_name, but its error path left dsos->lock
and threads locks undestroyed. Likewise, machines__init() called
init_rwsem(&machines->lock) unconditionally even when machine__init()
failed, leaving callers split between skipping machines__exit() (such as
aslr_tool__init(), test__nsinfo_thread_liveness(), and
thread-maps-share) and still invoking machines__exit() (such as
__perf_session__new() and the hists unit tests, which could even jump to
machines__exit() before machines__init() ran).

Unify the initialization error-path contract:
- Destroy dsos and threads in machine__init()'s error path.
- Return early from machines__init() on machine__init() failure before
  initializing machines->lock.
- Update __perf_session__new() and the hists, kallsyms-split, and
  vmlinux-kallsyms tests so they never call machines__exit() or
  machine__exit() when initialization failed or has not run.

Fixes: 8a4506595857 ("perf machine: Propagate machine__init() error to callers")
Fixes: 1324aa051bed ("perf machine: Protect machines->guests rbtree with a rw_semaphore")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/hists_cumulate.c   | 7 ++++---
 tools/perf/tests/hists_filter.c     | 9 +++++----
 tools/perf/tests/hists_link.c       | 9 +++++----
 tools/perf/tests/hists_output.c     | 7 ++++---
 tools/perf/tests/kallsyms-split.c   | 5 +++--
 tools/perf/tests/vmlinux-kallsyms.c | 7 ++++---
 tools/perf/util/machine.c           | 7 ++++++-
 tools/perf/util/session.c           | 7 +++++--
 8 files changed, 36 insertions(+), 22 deletions(-)

diff --git a/tools/perf/tests/hists_cumulate.c b/tools/perf/tests/hists_cumulate.c
index c4a11a3255bc..539ae01c4daa 100644
--- a/tools/perf/tests/hists_cumulate.c
+++ b/tools/perf/tests/hists_cumulate.c
@@ -720,11 +720,11 @@ static int test__hists_cumulate(struct test_suite *test __maybe_unused, int subt
 
 	err = parse_event(evlist, "cpu-clock");
 	if (err)
-		goto out;
+		goto out_evlist;
 	err = TEST_FAIL;
 
 	if (machines__init(&machines, /*session=*/NULL))
-		goto out;
+		goto out_evlist;
 
 	/* setup threads/dso/map/symbols also */
 	machine = setup_fake_machine(&machines);
@@ -744,8 +744,9 @@ static int test__hists_cumulate(struct test_suite *test __maybe_unused, int subt
 
 out:
 	/* tear down everything */
-	evlist__put(evlist);
 	machines__exit(&machines);
+out_evlist:
+	evlist__put(evlist);
 	put_fake_samples();
 
 	return err;
diff --git a/tools/perf/tests/hists_filter.c b/tools/perf/tests/hists_filter.c
index 6c7e4cdc71a7..a3811fc83590 100644
--- a/tools/perf/tests/hists_filter.c
+++ b/tools/perf/tests/hists_filter.c
@@ -125,14 +125,14 @@ static int test__hists_filter(struct test_suite *test __maybe_unused, int subtes
 
 	err = parse_event(evlist, "cpu-clock");
 	if (err)
-		goto out;
+		goto out_evlist;
 	err = parse_event(evlist, "task-clock");
 	if (err)
-		goto out;
+		goto out_evlist;
 	err = TEST_FAIL;
 
 	if (machines__init(&machines, /*session=*/NULL))
-		goto out;
+		goto out_evlist;
 
 	/* setup threads/dso/map/symbols also */
 	machine = setup_fake_machine(&machines);
@@ -332,9 +332,10 @@ static int test__hists_filter(struct test_suite *test __maybe_unused, int subtes
 
 out:
 	/* tear down everything */
+	machines__exit(&machines);
+out_evlist:
 	evlist__put(evlist);
 	reset_output_field();
-	machines__exit(&machines);
 	put_fake_samples();
 
 	return err;
diff --git a/tools/perf/tests/hists_link.c b/tools/perf/tests/hists_link.c
index cd32c8277627..3f1cbe248f3a 100644
--- a/tools/perf/tests/hists_link.c
+++ b/tools/perf/tests/hists_link.c
@@ -297,14 +297,14 @@ static int test__hists_link(struct test_suite *test __maybe_unused, int subtest
 
 	err = parse_event(evlist, "cpu-clock");
 	if (err)
-		goto out;
+		goto out_evlist;
 	err = parse_event(evlist, "task-clock");
 	if (err)
-		goto out;
+		goto out_evlist;
 
 	err = TEST_FAIL;
 	if (machines__init(&machines, /*session=*/NULL))
-		goto out;
+		goto out_evlist;
 
 	/* setup threads/dso/map/symbols also */
 	machine = setup_fake_machine(&machines);
@@ -353,9 +353,10 @@ static int test__hists_link(struct test_suite *test __maybe_unused, int subtest
 
 out:
 	/* tear down everything */
+	machines__exit(&machines);
+out_evlist:
 	evlist__put(evlist);
 	reset_output_field();
-	machines__exit(&machines);
 	put_fake_samples();
 
 	return err;
diff --git a/tools/perf/tests/hists_output.c b/tools/perf/tests/hists_output.c
index 35d230a83e43..8b149d7aa8e5 100644
--- a/tools/perf/tests/hists_output.c
+++ b/tools/perf/tests/hists_output.c
@@ -607,11 +607,11 @@ static int test__hists_output(struct test_suite *test __maybe_unused, int subtes
 
 	err = parse_event(evlist, "cpu-clock");
 	if (err)
-		goto out;
+		goto out_evlist;
 	err = TEST_FAIL;
 
 	if (machines__init(&machines, /*session=*/NULL))
-		goto out;
+		goto out_evlist;
 
 	/* setup threads/dso/map/symbols also */
 	machine = setup_fake_machine(&machines);
@@ -631,8 +631,9 @@ static int test__hists_output(struct test_suite *test __maybe_unused, int subtes
 
 out:
 	/* tear down everything */
-	evlist__put(evlist);
 	machines__exit(&machines);
+out_evlist:
+	evlist__put(evlist);
 	put_fake_samples();
 
 	return err;
diff --git a/tools/perf/tests/kallsyms-split.c b/tools/perf/tests/kallsyms-split.c
index 244daa01bd5d..8bf399c0caf0 100644
--- a/tools/perf/tests/kallsyms-split.c
+++ b/tools/perf/tests/kallsyms-split.c
@@ -115,7 +115,7 @@ static int test__kallsyms_split(struct test_suite *test __maybe_unused,
 	pr_debug("create kernel maps from the fake root directory\n");
 	if (machine__init(&m, root_dir, HOST_KERNEL_ID)) {
 		pr_debug("FAIL: failed to init machine\n");
-		goto out;
+		goto out_no_machine;
 	}
 	if (machine__create_kernel_maps(&m) < 0) {
 		pr_debug("FAIL: failed to create kernel maps\n");
@@ -152,8 +152,9 @@ static int test__kallsyms_split(struct test_suite *test __maybe_unused,
 
 out:
 	map__put(map);
-	remove_proc_dir(0);
 	machine__exit(&m);
+out_no_machine:
+	remove_proc_dir(0);
 	return ret;
 }
 
diff --git a/tools/perf/tests/vmlinux-kallsyms.c b/tools/perf/tests/vmlinux-kallsyms.c
index 38f5c9584e15..69fc7df0cfca 100644
--- a/tools/perf/tests/vmlinux-kallsyms.c
+++ b/tools/perf/tests/vmlinux-kallsyms.c
@@ -290,9 +290,9 @@ static int test__vmlinux_matches_kallsyms(struct test_suite *test __maybe_unused
 	 * both vmlinux + .ko files and from /proc/kallsyms split by modules.
 	 */
 	if (machine__init(&args.kallsyms, "", HOST_KERNEL_ID))
-		goto out;
+		return err;
 	if (machine__init(&vmlinux, "", HOST_KERNEL_ID))
-		goto out;
+		goto out_kallsyms;
 
 	maps = machine__kernel_maps(&vmlinux);
 
@@ -380,8 +380,9 @@ static int test__vmlinux_matches_kallsyms(struct test_suite *test __maybe_unused
 	maps__for_each_map(maps, test__vmlinux_matches_kallsyms_cb3, &args);
 
 out:
-	machine__exit(&args.kallsyms);
 	machine__exit(&vmlinux);
+out_kallsyms:
+	machine__exit(&args.kallsyms);
 	return err;
 }
 
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index c695a9a276db..9b66fe21d4bf 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -129,6 +129,8 @@ int machine__init(struct machine *machine, const char *root_dir, pid_t pid)
 out:
 	if (err) {
 		maps__zput(machine->kmaps);
+		dsos__exit(&machine->dsos);
+		threads__exit(&machine->threads);
 		zfree(&machine->root_dir);
 		zfree(&machine->mmap_name);
 	}
@@ -243,11 +245,14 @@ int machines__init(struct machines *machines, struct perf_session *session)
 {
 	int err = machine__init(&machines->host, "", HOST_KERNEL_ID);
 
+	if (err)
+		return err;
+
 	init_rwsem(&machines->lock);
 	machines->session = session;
 	machines->host.machines = machines;
 	machines->guests = RB_ROOT_CACHED;
-	return err;
+	return 0;
 }
 
 void machines__exit(struct machines *machines)
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 3af3e1196340..1eae095b50c0 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -166,8 +166,11 @@ struct perf_session *__perf_session__new(struct perf_data *data,
 	session->active_decomp = &session->decomp_data;
 	INIT_LIST_HEAD(&session->auxtrace_index);
 	perf_env__init(&session->header.env);
-	if (machines__init(&session->machines, session))
-		goto out_delete;
+	if (machines__init(&session->machines, session)) {
+		perf_env__exit(&session->header.env);
+		free(session);
+		goto out;
+	}
 
 	ordered_events__init(&session->ordered_events,
 			     ordered_events__deliver_event, NULL);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

