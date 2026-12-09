Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788791;
	b=A0ZMe7eRgTe1YX1fwFpOIHTrT47BquHD3tqS3BaxvEGQkyuSJSGXgG01wWPr0Pw1pcDN
	 0+vsspYUsCoNL5FgE+swU8opn+kI1iqmqc7/y0JyDbSQC2xBRFP9WlU3MZLvGEm+PGOV5
	 pKrmYnbtL+5CdYysPJDwAsws4get11qq3PxyUe3ZF56QPIDTRHMA/chZnuOXG/h15NZbf
	 LmfvtIBpfpqJ4EJkcrigW8xq/9lYPMQEArTkHEguMHfBy4JKWRKQLtOHjyHkdz7lrnjtS
	 FJvKmuEY+OOBVCDF1Rfp0DNBEhAwrNV50NHmanpwQGm3FJYMW6Fb/k8LBydJKPPuSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zlayTF0jJZ2OtY+rbRBy0a5wZ/YkZsGtTkLty9sFcNU=;
	b=SLxBJ1qCe38d6L/I0i0WK9ECuynggUlQ5gXtOMX7djyclUYKZavC/O9mtwKxX0T9EEzz
	 3TOHi1ROBdP/IBiMI0rinfjS9qJlU+o+eqewQ8MuhPvW6lrMJT+lf3DEkGWLTy5dd4R7g
	 jL6uT5riLZ5V5nYx65G2xdnG4WJQ+B0ku+/qcS9yiIK6EROJkQ+GUGlBTIpkC0tMsT67m
	 dSriSmq0hGQ7FTKPTJP054o9NO/tmFCAnqLhaE4HbCsfWBoGCWcLAFDIkiebHD5N+YMYk
	 6ODSlvwZC9v4agCBM9+ZiRl+mMvmUnHKZ55rs4AHHf+YrjyNKUB5XU+7zz+1d5JjVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwB7PpIK;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E062606A693
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E062606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwB7PpIK
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso431514c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788790; x=1797393590; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zlayTF0jJZ2OtY+rbRBy0a5wZ/YkZsGtTkLty9sFcNU=;
        b=lwB7PpIKwdkhLkEwAkZbVXsRnBAVjj+OPgmYl36Ayo3cXt6Aghbi1TTPhMBRN4KBTj
         uJunb8mvh9xMllbfXwZbYcwk0JyTkXnxtBA9cKualQw86oIMQFYJcUWNUphde8Zg6vZY
         QAE7vmIeiQXGwm+vqNTdodVPHa0F3xACfwzoAmnDIjZC0P5HJaXV2qwl7hepkQvennfb
         /NKtMg0UEAW11s9/K7W7yNAwDW0Wi5a1xENMQOEF0miYfN8VWJGyu3V8G4IOcSTV2x0n
         PjrR7J5upcRcPb/j1nW1rO/igrV70NLLU3k5OW021mYnQCGtUGj0n0Ujme54ZRbP1HTn
         MhuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788790; x=1797393590;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlayTF0jJZ2OtY+rbRBy0a5wZ/YkZsGtTkLty9sFcNU=;
        b=HxzEW0qq2fbcXwrLrVdiuvOIJmbXsXBAfbGJ6zKOQVyED1wS2/jK9gDvnXobqb2IcI
         hmsFMsLrTTsmFWLHxJ7HNbGEPzOLA6C0vAhwtOBnWUGqEFSn8LgKXz6pxSyDebtsFUV+
         1f+yOZCEeLnT7SOJpg9P+/UKQh3dCbHM0gub5hDSNzCPMByFxnCA+SeMX3G5EN+1/Nki
         WktgdG6Xrd+FGxVpa/ABpTDYzcgFw08WPOctjRfrkxabtuQzU5FcC/KwJca6tsqxWstk
         zLDJh7Neh+HgUFiVefESHaRiN6Ze68ch5ucyfy9tH0QNv+hjSMNxaiMhW7M0n8bU+iCn
         n2oA==
X-Forwarded-Encrypted: i=1; AL+hErGM0RPp4cNeldneh5YoMZK/RQ9Jtwztqc0fmSD9iow5I745RxSEYsewKWoguRiFhGoCcKdJ5YnhvxhI2g0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxwXLLKNdX5pjEGc7RKDo+wK87Yohimq+4gV7ekAIrJm6qDE5f
	sKgofTVPHjJEEbK1t7UuDuA6giaQtBSVx/WPfK3s0ixwftAiYrOR1WRzRAx3lMv9KSbB/BkcOYc
	UkksdxwfPdA==
X-Received: from dybvh10.prod.google.com ([2002:a05:7301:52ca:b0:358:2c8e:30e3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:1894:b0:386:b823:d6c0
 with SMTP id 5a478bee46e88-389bc42d3e9mr1968681eec.4.1796788789899; Tue, 08
 Dec 2026 19:59:49 -0800 (PST)
Date: Tue,  8 Dec 2026 19:59:28 -0800
In-Reply-To: <20261209035943.18788-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com> <20261209035943.18788-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209035943.18788-3-irogers@google.com>
Subject: [PATCH v2 02/16] perf env: Make lazy perf_env initialization thread-safe
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Guard lazy initialization of kernel_is_64_bit, nr_cpus_avail, e_machine,
cpuid, nr_pmu_mappings, pmu_mappings, and numa_map in struct perf_env
with env->lock, and use DO_ONCE() to initialize the cached host utsname
structure. This prevents data races when multiple threads concurrently
query a shared struct perf_env.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/env.c     | 228 ++++++++++++++++++++++++++------------
 tools/perf/util/session.c |  20 +++-
 2 files changed, 172 insertions(+), 76 deletions(-)

diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index ce1f9ab2c40a..e8ecc7d9010d 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -316,37 +316,45 @@ void perf_env__init(struct perf_env *env)
 	mutex_init(&env->lock);
 }
 
-static void perf_env__init_kernel_mode(struct perf_env *env)
+static const char *uts_machine(void)
 {
-	const char *arch = env->arch;
+	static struct utsname uts;
 
-	if (!arch) {
-		static struct utsname uts = { .machine[0] = '\0', };
+	DO_ONCE(uname, &uts);
+	return uts.machine[0] != '\0' ? uts.machine : NULL;
+}
 
-		if (uts.machine[0] == '\0')
-			uname(&uts);
-		if (uts.machine[0] != '\0')
-			arch = uts.machine;
-	}
+static void perf_env__init_kernel_mode(struct perf_env *env)
+{
+	const char *arch = env->arch ?: uts_machine();
+	int is_64_bit;
 
 	if (arch) {
 		if (strstr(arch, "64") || strstr(arch, "s390x"))
-			env->kernel_is_64_bit = 1;
+			is_64_bit = 1;
 		else
-			env->kernel_is_64_bit = 0;
-		return;
+			is_64_bit = 0;
+	} else {
+		/* Fallback if completely unresolvable (assume host-bitness) */
+		is_64_bit = (sizeof(void *) == 8) ? 1 : 0;
 	}
-
-	/* Fallback if completely unresolvable (assume host-bitness) */
-	env->kernel_is_64_bit = (sizeof(void *) == 8) ? 1 : 0;
+	__atomic_store_n(&env->kernel_is_64_bit, is_64_bit, __ATOMIC_RELEASE);
 }
 
 int perf_env__kernel_is_64_bit(struct perf_env *env)
 {
+	int is_64_bit = __atomic_load_n(&env->kernel_is_64_bit, __ATOMIC_ACQUIRE);
+
+	if (is_64_bit != -1)
+		return is_64_bit;
+
+	mutex_lock(&env->lock);
 	if (env->kernel_is_64_bit == -1)
 		perf_env__init_kernel_mode(env);
+	is_64_bit = env->kernel_is_64_bit;
+	mutex_unlock(&env->lock);
 
-	return env->kernel_is_64_bit;
+	return is_64_bit;
 }
 
 bool perf_arch_is_big_endian(const char *arch)
@@ -544,7 +552,6 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
 		pr_debug("pmu mappings not available\n");
 		return -ENOENT;
 	}
-	env->nr_pmu_mappings = pmu_num;
 
 	if (strbuf_init(&sb, 128 * pmu_num) < 0)
 		return -ENOMEM;
@@ -558,6 +565,7 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
 	}
 
 	env->pmu_mappings = strbuf_detach(&sb, NULL);
+	env->nr_pmu_mappings = pmu_num;
 
 	return 0;
 
@@ -569,23 +577,27 @@ int perf_env__read_pmu_mappings(struct perf_env *env)
 int perf_env__read_cpuid(struct perf_env *env)
 {
 	char cpuid[128];
+	char *dup;
 	struct perf_cpu cpu = {-1};
 	int err = get_cpuid(cpuid, sizeof(cpuid), cpu);
 
 	if (err)
 		return err;
 
-	free(env->cpuid);
-	env->cpuid = strdup(cpuid);
-	if (env->cpuid == NULL)
+	dup = strdup(cpuid);
+	if (dup == NULL)
 		return ENOMEM;
+
+	free(env->cpuid);
+	__atomic_store_n(&env->cpuid, dup, __ATOMIC_RELEASE);
 	return 0;
 }
 
 static int perf_env__read_nr_cpus_avail(struct perf_env *env)
 {
 	if (env->nr_cpus_avail == 0)
-		env->nr_cpus_avail = cpu__max_present_cpu().cpu;
+		__atomic_store_n(&env->nr_cpus_avail, cpu__max_present_cpu().cpu,
+				 __ATOMIC_RELEASE);
 
 	return env->nr_cpus_avail ? 0 : -ENOENT;
 }
@@ -702,7 +714,21 @@ int perf_env__read_core_pmu_caps(struct perf_env *env)
 
 int perf_env__nr_cpus_avail(struct perf_env *env)
 {
-	return env && !perf_env__read_nr_cpus_avail(env) ? env->nr_cpus_avail : 0;
+	int nr_cpus;
+
+	if (!env)
+		return 0;
+
+	nr_cpus = __atomic_load_n(&env->nr_cpus_avail, __ATOMIC_ACQUIRE);
+	if (nr_cpus)
+		return nr_cpus;
+
+	mutex_lock(&env->lock);
+	if (!perf_env__read_nr_cpus_avail(env))
+		nr_cpus = env->nr_cpus_avail;
+	mutex_unlock(&env->lock);
+
+	return nr_cpus;
 }
 
 void cpu_cache_level__free(struct cpu_cache_level *cache)
@@ -850,7 +876,7 @@ static const char *e_machine_to_perf_arch(uint16_t e_machine)
 	return "unknown";
 }
 
-uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
+static uint16_t __perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 {
 	uint16_t e_machine = EM_NONE;
 	const char *arch = NULL;
@@ -864,14 +890,8 @@ uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 		is_64_bit = env->kernel_is_64_bit;
 	}
 
-	if (!arch) {
-		static struct utsname uts = { .machine[0] = '\0', };
-
-		if (uts.machine[0] == '\0')
-			uname(&uts);
-		if (uts.machine[0] != '\0')
-			arch = uts.machine;
-	}
+	if (!arch)
+		arch = uts_machine();
 
 	e_machine = perf_arch_to_e_machine(arch, is_64_bit);
 
@@ -881,18 +901,44 @@ uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
 	return e_machine;
 }
 
+uint16_t perf_env__e_machine_nocache(struct perf_env *env, uint32_t *e_flags)
+{
+	uint16_t e_machine;
+
+	if (!env)
+		return __perf_env__e_machine_nocache(NULL, e_flags);
+
+	mutex_lock(&env->lock);
+	e_machine = __perf_env__e_machine_nocache(env, e_flags);
+	mutex_unlock(&env->lock);
+
+	return e_machine;
+}
+
 uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
 {
 	uint16_t e_machine;
 	uint32_t local_e_flags = 0;
 
-	if (env && env->e_machine != EM_NONE) {
+	if (!env)
+		return __perf_env__e_machine_nocache(NULL, e_flags);
+
+	e_machine = __atomic_load_n(&env->e_machine, __ATOMIC_ACQUIRE);
+	if (e_machine != EM_NONE) {
 		if (e_flags)
 			*e_flags = env->e_flags;
+		return e_machine;
+	}
 
-		return env->e_machine;
+	mutex_lock(&env->lock);
+	if (env->e_machine != EM_NONE) {
+		if (e_flags)
+			*e_flags = env->e_flags;
+		e_machine = env->e_machine;
+		mutex_unlock(&env->lock);
+		return e_machine;
 	}
-	e_machine = perf_env__e_machine_nocache(env, &local_e_flags);
+	e_machine = __perf_env__e_machine_nocache(env, &local_e_flags);
 	/*
 	 * Only cache the e_machine in perf_env if env->arch is not NULL.
 	 * If env->arch is NULL, the e_machine is just a fallback to EM_HOST.
@@ -900,10 +946,12 @@ uint16_t perf_env__e_machine(struct perf_env *env, uint32_t *e_flags)
 	 * thread-based session e_machine scanning later in
 	 * perf_session__e_machine().
 	 */
-	if (env && env->arch) {
-		env->e_machine = e_machine;
+	if (env->arch) {
 		env->e_flags = local_e_flags;
+		__atomic_store_n(&env->e_machine, e_machine, __ATOMIC_RELEASE);
 	}
+	mutex_unlock(&env->lock);
+
 	if (e_flags)
 		*e_flags = local_e_flags;
 
@@ -916,13 +964,11 @@ const char *perf_env__arch(struct perf_env *env)
 	const char *arch;
 
 	if (!env) {
-		static struct utsname uts = { .machine[0] = '\0', };
-		uint16_t host_e_machine;
+		const char *host_arch = uts_machine();
+
+		if (host_arch) {
+			uint16_t host_e_machine = perf_arch_to_e_machine(host_arch, -1);
 
-		if (uts.machine[0] == '\0')
-			uname(&uts);
-		if (uts.machine[0] != '\0') {
-			host_e_machine = perf_arch_to_e_machine(uts.machine, -1);
 			return e_machine_to_perf_arch(host_e_machine);
 		}
 		return e_machine_to_perf_arch(EM_HOST);
@@ -954,45 +1000,67 @@ const char *perf_env__arch_strerrno(uint16_t e_machine, int err)
 
 const char *perf_env__cpuid(struct perf_env *env)
 {
-	int status;
+	const char *cpuid = __atomic_load_n(&env->cpuid, __ATOMIC_ACQUIRE);
 
+	if (cpuid)
+		return cpuid;
+
+	mutex_lock(&env->lock);
 	if (!env->cpuid) { /* Assume local operation */
-		status = perf_env__read_cpuid(env);
-		if (status)
+		if (perf_env__read_cpuid(env)) {
+			mutex_unlock(&env->lock);
 			return NULL;
+		}
 	}
+	cpuid = env->cpuid;
+	mutex_unlock(&env->lock);
 
-	return env->cpuid;
+	return cpuid;
 }
 
 int perf_env__nr_pmu_mappings(struct perf_env *env)
 {
-	int status;
+	int nr;
 
+	mutex_lock(&env->lock);
 	if (!env->nr_pmu_mappings) { /* Assume local operation */
-		status = perf_env__read_pmu_mappings(env);
-		if (status)
+		if (perf_env__read_pmu_mappings(env)) {
+			mutex_unlock(&env->lock);
 			return 0;
+		}
 	}
+	nr = env->nr_pmu_mappings;
+	mutex_unlock(&env->lock);
 
-	return env->nr_pmu_mappings;
+	return nr;
 }
 
 const char *perf_env__pmu_mappings(struct perf_env *env)
 {
-	int status;
+	const char *mappings;
 
+	mutex_lock(&env->lock);
 	if (!env->pmu_mappings) { /* Assume local operation */
-		status = perf_env__read_pmu_mappings(env);
-		if (status)
+		if (perf_env__read_pmu_mappings(env)) {
+			mutex_unlock(&env->lock);
 			return NULL;
+		}
 	}
+	mappings = env->pmu_mappings;
+	mutex_unlock(&env->lock);
 
-	return env->pmu_mappings;
+	return mappings;
 }
 
 int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
 {
+	int nr_numa_map = __atomic_load_n(&env->nr_numa_map, __ATOMIC_ACQUIRE);
+	int node;
+
+	if (nr_numa_map)
+		return cpu.cpu >= 0 && cpu.cpu < nr_numa_map ? env->numa_map[cpu.cpu] : -1;
+
+	mutex_lock(&env->lock);
 	if (!env->nr_numa_map) {
 		struct numa_node *nn;
 		int i, nr = 0;
@@ -1009,14 +1077,14 @@ int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
 		 * it for missing cpus, which return node -1
 		 */
 		env->numa_map = malloc(nr * sizeof(int));
-		if (!env->numa_map)
+		if (!env->numa_map) {
+			mutex_unlock(&env->lock);
 			return -1;
+		}
 
 		for (i = 0; i < nr; i++)
 			env->numa_map[i] = -1;
 
-		env->nr_numa_map = nr;
-
 		for (i = 0; i < env->nr_numa_nodes; i++) {
 			struct perf_cpu tmp;
 			unsigned int j;
@@ -1025,27 +1093,41 @@ int perf_env__numa_node(struct perf_env *env, struct perf_cpu cpu)
 			perf_cpu_map__for_each_cpu(tmp, j, nn->map)
 				env->numa_map[tmp.cpu] = i;
 		}
+
+		__atomic_store_n(&env->nr_numa_map, nr, __ATOMIC_RELEASE);
 	}
 
-	return cpu.cpu >= 0 && cpu.cpu < env->nr_numa_map ? env->numa_map[cpu.cpu] : -1;
+	node = cpu.cpu >= 0 && cpu.cpu < env->nr_numa_map ? env->numa_map[cpu.cpu] : -1;
+	mutex_unlock(&env->lock);
+
+	return node;
 }
 
 bool perf_env__has_pmu_mapping(struct perf_env *env, const char *pmu_name)
 {
-	char *pmu_mapping = env->pmu_mappings, *colon;
+	char *pmu_mapping, *colon;
+	bool ret = false;
+
+	mutex_lock(&env->lock);
+	pmu_mapping = env->pmu_mappings;
+	if (!pmu_mapping)
+		goto out_unlock;
 
 	for (int i = 0; i < env->nr_pmu_mappings; ++i) {
 		if (strtoul(pmu_mapping, &colon, 0) == ULONG_MAX || *colon != ':')
-			goto out_error;
+			goto out_unlock;
 
 		pmu_mapping = colon + 1;
-		if (strcmp(pmu_mapping, pmu_name) == 0)
-			return true;
+		if (strcmp(pmu_mapping, pmu_name) == 0) {
+			ret = true;
+			break;
+		}
 
 		pmu_mapping += strlen(pmu_mapping) + 1;
 	}
-out_error:
-	return false;
+out_unlock:
+	mutex_unlock(&env->lock);
+	return ret;
 }
 
 char *perf_env__find_pmu_cap(struct perf_env *env, const char *pmu_name,
@@ -1113,12 +1195,13 @@ void perf_env__find_br_cntr_info(struct perf_env *env,
 
 bool perf_env__is_x86_amd_cpu(struct perf_env *env)
 {
-	static int is_amd; /* 0: Uninitialized, 1: Yes, -1: No */
+	bool is_amd;
 
-	if (is_amd == 0)
-		is_amd = env->cpuid && strstarts(env->cpuid, "AuthenticAMD") ? 1 : -1;
+	mutex_lock(&env->lock);
+	is_amd = env->cpuid && strstarts(env->cpuid, "AuthenticAMD");
+	mutex_unlock(&env->lock);
 
-	return is_amd >= 1 ? true : false;
+	return is_amd;
 }
 
 bool x86__is_amd_cpu(void)
@@ -1136,12 +1219,13 @@ bool x86__is_amd_cpu(void)
 
 bool perf_env__is_x86_intel_cpu(struct perf_env *env)
 {
-	static int is_intel; /* 0: Uninitialized, 1: Yes, -1: No */
+	bool is_intel;
 
-	if (is_intel == 0)
-		is_intel = env->cpuid && strstarts(env->cpuid, "GenuineIntel") ? 1 : -1;
+	mutex_lock(&env->lock);
+	is_intel = env->cpuid && strstarts(env->cpuid, "GenuineIntel");
+	mutex_unlock(&env->lock);
 
-	return is_intel >= 1 ? true : false;
+	return is_intel;
 }
 
 bool x86__is_intel_cpu(void)
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 4d9450ef5df8..3f22e8252112 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -4240,8 +4240,15 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 	 * more accurate threads.
 	 */
 	env = perf_session__env(session);
-	if (env && env->e_machine != EM_NONE)
-		return perf_env__e_machine(env, e_flags);
+	if (env) {
+		uint16_t e_machine = __atomic_load_n(&env->e_machine, __ATOMIC_ACQUIRE);
+
+		if (e_machine != EM_NONE) {
+			if (e_flags)
+				*e_flags = env->e_flags;
+			return e_machine;
+		}
+	}
 
 	/*
 	 * Compute from threads, note this is more accurate than
@@ -4254,8 +4261,13 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 
 	if (args.e_machine != EM_NONE) {
 		if (env) {
-			env->e_machine = args.e_machine;
-			env->e_flags = args.e_flags;
+			mutex_lock(&env->lock);
+			if (env->e_machine == EM_NONE) {
+				env->e_flags = args.e_flags;
+				__atomic_store_n(&env->e_machine, args.e_machine,
+						 __ATOMIC_RELEASE);
+			}
+			mutex_unlock(&env->lock);
 		}
 		if (e_flags)
 			*e_flags = args.e_flags;
-- 
2.56.1.987.g2ec0ab4260-goog

