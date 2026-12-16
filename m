Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451116;
	b=3mcYnh2Q9yQh9kBYiIAxTu+prP1gNf22/DNVw6yKK/F83y0/ZojhhM/Fs3I2Dpdz1/6y
	 pC0cgAhfFnDUauxhlhwkYbKoF3ajklFy25GIPw69pKlzFI3ToluwyxCk62zfoIqyZYKWI
	 qdQR0hmJ+RPoWAbEcT6+mW7yXDRN32s7qHQfxlajMEFo/E5CUiSpkikLqvTcEz8OaaTnq
	 mH3eos2zhQUzbXpkZKbKce630UEcheSabTjOQ69GKzdWi8H6TTenJPFbkFI31LjHp/Ewb
	 X1vba+K2ujiPye97wvmdPiXOfVjp7c+y38yJjX5u5V//94NrCigdRXYCQkueS9YAX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3omTpQAJ+eNFXehuZAsEwmz4ryF66CwApWI9fmN5dao=;
	b=CiVw9P4GPcT0hhAVpvNdmcN+3sUU9QwfG3WR7l+Z6PMsd3HNZdfvNP9LaPBmFI/HJKu9
	 b7oi/2ZvWM/Oka84G+1eGPxcLI34yoU3Vwmhtgk4aWOlljFZmaj88dyZ1h49FbCp818LY
	 zxdXsMuGN9cqnQ6Oq1eziIFg+tqRV+uIz/vw9gcQHSURZQN7qibX34t6mJl+Zv7dxZM8C
	 GhKZgKpt6DkaCSWBzgjyPHBwWcN67fxtghDNt9rNPFxzRHXgzG9OgZ6TuiLuANRgQFihM
	 pW51AA27bR2BfIaJqqkVvsf+d1mtYuuUTPpa9KTdBYZv/ifztYeUhhkYzyzGYsJjE9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpCIQqDR;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 855A8606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 855A8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpCIQqDR
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1538306b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451116; x=1798055916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3omTpQAJ+eNFXehuZAsEwmz4ryF66CwApWI9fmN5dao=;
        b=RpCIQqDRPEct9gfSSU26gFc96jXDjQsiWmFWuooLAoirUjAgJ7S+w4HSRg7F/WUF0s
         ha81GEwF6rg7tIiQl5ua5t4Qgt5UEG0gpVTrWj/WgxWMFtxFkpz+zedns20S9JE3nYLT
         AZvZnUIf1zQ7+yLiIKKoogmmu9AD1LavcirmDt0p1GYX6UKSJTHqJa5ovbnAUzonsfsf
         TiDqy+Zh5pKwSLSdsh0pI1FwkFd81+IVsCWyoXq8I80MaXmMe3RFti0SNTY8bsgcuJyl
         JfQvfUeEGdpg/2DAkOCIa/QCDuMfRGChxo/xAbv8zfVFQEVJQRyZ57UGeU1Fy/TzNHtL
         hdXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451116; x=1798055916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3omTpQAJ+eNFXehuZAsEwmz4ryF66CwApWI9fmN5dao=;
        b=APJ3UEOORB1+BiHSj4BkzubGXGVxh7I00Mj8VLjNZJi9O4e0CQO0Mt8C3EIW0Gt1jb
         32YYcNw0bj9CxnRE29ftyXTyrDaIB1orOb1yxtqxuPkVP9suiMdCxa9UO+ZtW/Wt7vIU
         y6lX7TCj8785kFlM7gbzGoEPxcAbDEAbbsbUFPxG9VKy1M6JlDXAWPXWXZEjp67jXcHw
         jXlQDoa+GDJ/bmiuOVlfhzGRBHhJM5D+mEWUIxjboBj4+231j+/WEqNrbFzJqrxCYawy
         6kiuaYttClemOZR7Ee0pr+7c2jx/xX0HGK1o76XZsGnuvcF4loiE25zV8Pw+tFcBppiO
         kgcQ==
X-Forwarded-Encrypted: i=1; AL+hErEzZPeSHLBM+9xcPcAXpIRqmvxOxxcVqT88pTofOn2P+gbnt9OUBKuOyOk2jyNVUU6xANZLj7Rx9Osf/uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcCLWUYjc/bY/HNLAgjU/wqvF03gtG7p2Ajh3NCl8fOYJZwwkh
	7vimdDxfFWQuxF0keqkNeATlGSSs+gYOtcdJdxFwSy0JLa4i8R7d6GNB
X-Gm-Gg: AZFdTZeHsayC/n6ntIokpU7XFDVu5XlSMqLVjsIYIJiJdq/B1sy1jldtWIu3oVSnuBZ
	ElsuoQgEtxt+SGVc9ZqgWqW6LPS3uXL8ZLtlE48GNU1YzuiJ6rcWX217dAiMMAJ9PlWhvVbFKaY
	+z+/UuSDBKO3EtPDBLhGpVngmPSI6U0pmDwwYtjeMONa8eS8Yb73StIMuY//J3bRnLo9zBGNAQF
	fQ+ADxJfWNPWsJKZj11ZvHeInxklqjbnyZPvroVmyfOMbxhV87TPpG9Xv0/Rdi7DZg3D8SwbWRB
	OhfjZ8ndmn+mk4btEMHZJACFJ4MNnAV/hTmgZgjZxV9J7YOqeYt0WC30GxGHJsCSCTB8tdoiuCE
	F1APPLmsxV3hVbceufSNuxddbJlTE8er6XOsvdqhOFSQc2WLM2w0DoBnC9pN1SWLieCphiU3Mxm
	crajj5NPquAcLo1pMuC1HyMEc9UkpaQ3ys1VkI50P587UKvXhwntK4X1CHmr7gk7sm8o7MX8p/o
	eR4pcl203s8k0rqLXQt/UQuVl9vQxxCri3EVZ9uiiy4SR3OBC3gBD/ZIq5dOA+L3NBzNUEm5pVm
	nj4V+fu8TpzYUUlbM2ESZj6huXJkzCNxlDL2q6no4g==
X-Received: by 2002:a17:90b:3d88:b0:3b9:48d9:45d7 with SMTP id 98e67ed59e1d1-3b94c9e47edmr3042606a91.57.1797451115679;
        Wed, 16 Dec 2026 11:58:35 -0800 (PST)
Received: from a1-free ([2603:c021:8021:f000:0:1865:8c38:18fc])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm5212664a91.1.2026.12.16.11.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:58:35 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-kernel@vger.kernel.org,
	TAKANO Mitsuhiro <takano32@gmail.com>
Subject: [PATCH v28 1/3] perf evsel: Handle a group leader without a descriptor
Date: Wed, 16 Dec 2026 19:58:27 +0000
Message-ID: <20261216195829.2632064-2-takano32@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216195829.2632064-1-takano32@gmail.com>
References: <20261216095200.2230078-1-takano32@gmail.com>
 <20261216195829.2632064-1-takano32@gmail.com>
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

get_group_fd() required the leader to be already open and asserted
BUG_ON(!leader->core.fd).  A tool event keeps at most a procfs
descriptor, hwmon keeps a sysfs one and drm keeps none, and a
retire-latency event keeps none either: none of them is opened with
perf_event_open(), so such a leader has no group fd to hand to the
members.

Return -2 for a leader perf does not open, and for a leader whose
descriptor array is NULL, as the open loop expects.  Report EINVAL for
a leader that was supported and so has no group fd to give, and the
error the leader failed with otherwise.  To carry that error across
calls that clobber errno (evsel__open_strerror() reads sysfs, and a
-EINVAL from evsel__tool_pmu_open() does not set errno at all), record
it in evsel->open_err from the error evsel__open_cpu() returned and
hand it back on the -2 paths.  A -1 returned by evsel__tpebs_open() is
not an errno; record EIO for it.  Return the same error from the group_fd
== -2 path of evsel__open_cpu() as -errno instead of a hardcoded
-EINVAL.  Preserve errno across the debug message that reports -2, as
pr_debug() may clobber it.

evsel__enable*() and evsel__disable*() walk the members of a mixed PMU
group in userspace.  A member that was never opened, or whose open
failed and freed its descriptor array, has nothing to enable or disable.
Treat a non-tool event without a descriptor array as a successful
no-op in these four functions, so the check covers a leader and its
members alike instead of repeating it in each member loop, and the
member walk still runs when the leader itself has no descriptor.

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
v28: Address the Sashiko review of v27 and a four-way review of the first v28.

     Record the open error of a group leader in its evsel and hand it back
     on the group_fd == -2 path instead of relying on ambient errno, and
     guard the cpu probe in the shell test from set -e.

 tools/perf/util/evsel.c | 73 +++++++++++++++++++++++++++++++++++++----
 tools/perf/util/evsel.h |  1 +
 2 files changed, 67 insertions(+), 7 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..ded2254bb041 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -1906,6 +1906,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
 
@@ -1938,6 +1940,8 @@ int evsel__enable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable(evsel);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__enable(&evsel->core);
 
@@ -1976,6 +1980,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
 
@@ -2007,6 +2013,8 @@ int evsel__disable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable(evsel);
+	else if (!evsel->core.fd)
+		err = 0;
 	else
 		err = perf_evsel__disable(&evsel->core);
 
@@ -2365,16 +2373,47 @@ static int evsel__hybrid_group_cpu_map_idx(struct evsel *evsel, int cpu_map_idx)
 static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 {
 	struct evsel *leader = evsel__leader(evsel);
+	int leader_err = leader->open_err ? leader->open_err : EINVAL;
 	int fd;
 
 	if (!evsel->supported || evsel__is_group_leader(evsel))
 		return -1;
 
 	/*
-	 * Leader must be already processed/open,
-	 * if not it's a bug.
+	 * Leader must already be processed/open, unless it is one of the
+	 * events perf reads itself: a tool event keeps a procfs descriptor
+	 * or none, and a retire-latency event keeps none.  Both are refused
+	 * below rather than treated as a bug.
+	 *
+	 * errno is not a reliable carrier here: evsel__open_strerror() can
+	 * read sysfs files before a member is opened, and a failure like
+	 * evsel__tool_pmu_open() returning -EINVAL does not set it.  Use
+	 * the error the leader's open recorded instead, and EINVAL for a
+	 * leader that was supported and so has no group fd to give.
 	 */
-	BUG_ON(!leader->core.fd);
+	if (evsel__is_non_perf_event_open_pmu(leader)) {
+		/*
+		 * A tool event has no perf_event_open() descriptor, or has
+		 * only a procfs one (user_time, system_time); hwmon keeps a
+		 * sysfs one and drm keeps none.  None of them can be a group
+		 * fd for the members.  builtin-stat.c decides on the weak
+		 * group split from errno.
+		 */
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
+	/*
+	 * A leader that was never opened, or whose open freed its
+	 * descriptor, has no group fd to hand out.  A retire-latency
+	 * leader is read by the TPEBS reader rather than opened, and a
+	 * weak group keeps it, so report it the way the open loop
+	 * expects instead of reading the NULL array.  A leader that
+	 * failed to open reports the error it failed with.
+	 */
+	if (!leader->core.fd) {
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
 
 	cpu_map_idx = evsel__hybrid_group_cpu_map_idx(evsel, cpu_map_idx);
 	if (cpu_map_idx == -1)
@@ -2385,9 +2424,17 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
 	/*
 	 * When the leader has been skipped, return -2 to distinguish from no
-	 * group leader case.
+	 * group leader case.  Report the error the leader failed with: a
+	 * strong group that failed with EACCES has to keep reporting the
+	 * perf_event_paranoid diagnostic, and a weak group whose leader was
+	 * skipped is not split by an open that never ran.
 	 */
-	return fd == -1 ? -2 : fd;
+	if (fd == -1) {
+		errno = leader->supported ? EINVAL : leader_err;
+		return -2;
+	}
+
+	return fd;
 }
 
 static void evsel__remove_fd(struct evsel *pos, int nr_cpus, int nr_threads, int thread_idx)
@@ -3093,8 +3140,12 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 			group_fd = get_group_fd(evsel, idx, thread);
 
 			if (group_fd == -2) {
+				int saved_errno = errno;
+
 				pr_debug("broken group leader for %s\n", evsel->name);
-				err = -EINVAL;
+				/* pr_debug() may clobber errno the caller needs */
+				errno = saved_errno;
+				err = -errno;
 				goto out_close;
 			}
 
@@ -3183,8 +3234,16 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 	evsel__close_fds(evsel, start_cpu_map_idx, idx, thread, nthreads);
 	errno = old_errno;
 out:
-	if (err)
+	if (err) {
 		evsel->supported = false;
+		/*
+		 * evsel__tpebs_open() returns -1 on its internal errors;
+		 * that is not an errno, so do not turn it into EPERM.
+		 */
+		evsel->open_err = err == -1 ? EIO : -err;
+	} else {
+		evsel->open_err = 0;
+	}
 	return err;
 }
 
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index 53f3641b66e1..92ef674d861f 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -137,6 +137,7 @@ struct evsel {
 	u8			probe_type:3;
 	struct hashmap		*per_pkg_mask;
 	int			err;
+	int			open_err;
 	int			script_output_type;
 	struct {
 		evsel__sb_cb_t	*cb;
-- 
2.53.0

