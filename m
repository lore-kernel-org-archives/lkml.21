Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400434;
	b=YUKkkdznqO41slNlvi34voAvZlKtTaXci9vRfZGBYgS3N6xrQXE/w/PAnRH/mK1Nzxvr
	 JlBG9cX8+1z7IYiy6CefkYJpQI/Wo4FT2f2x5ftPt13Hv6uyNE94KCej3YKiNnlecuTcg
	 iHPeYeQOL0J2cav32K+kvuWtgbgEqfXhSDPuVALslrPtdTVhsqczJ3+n29vy8jnIe9KGx
	 /0EBozV/fDaQ7/LdxsXIYPQLAwvoUgN50ZMadNhbK/hNGKihfKJYhuUdmw580zNWu3KD+
	 NGsFTbn8KywzJvI444J5wry565rjATjHnpjeBIwoxGSfCvnWLF8U7YXi4JSQ5eCatLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eszuCMlMZgk+PxZIP+jolQmzFAfUAl98nmXM/WEwqVM=;
	b=LvmF2EzVe2DCjb+tofVlrNOePJzjemqw0exl4MroPgLaqvG6i9eFOeK5i7BMibLOfOFM
	 jZTKQJ5nl2vPZjOQ5JVrb/VvL/Z/g7soHeE60EkgaZ5iOVuKUOVcCTs6dlLtV/6y2EIjc
	 hf0Ojanif+iVrGhWed9H0+stRThURxf0+3yLeaYtm2jkfm96YmhiQy+rJpNiCE4qF7CK7
	 xriTEuf3R9gGJe4of0Yz2ip/cLl41ufokUT5wj34ZrDIiJZEL8fIOtCCJP8+kGJE6CpWS
	 CU9J50mFKYqTf7gu/qXWAFRWFzKnln+Y5wXF6KLmYtJ2RwKuqLU04qnwGpiPyNMzR9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jSqopxmj;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517AF606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517AF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jSqopxmj
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8520e83f715so1749555a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400433; x=1798005233; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eszuCMlMZgk+PxZIP+jolQmzFAfUAl98nmXM/WEwqVM=;
        b=jSqopxmjhhnscQqTQaJWSpPdCoaAPg5s9iGV0Y42vpyZuLNuIS3CU0TZZW845G26Pz
         KHuUTf6naqi0KbuOAetYV0zRvROFyLZRgOSa3TkN1dOjJ8XjEkgYBjpoCZCypuwfrdvY
         dpkPtKqauKYuIg4QbMgsOlaLffXl8IDzwc0eVCidu2Nfa3i5JA8bFJ9QiVqMbD94lZFS
         a7um33Pko67ymHR1BgheRP7xPBLltWXuI3v7hYEe9y+RTs1K7rNlXRrws7HdXgCMCIko
         Otl1ab1T39MKwg+wPmuAKHo6sBSSqu27Ci9X4/SYsahXijihSGTbBCegAIALtmOfpYcU
         c3Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400433; x=1798005233;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eszuCMlMZgk+PxZIP+jolQmzFAfUAl98nmXM/WEwqVM=;
        b=IlMvlqCZ/AOBf8t8vlEdWodsqICq1XP2fXw1NWEjpzOOF8hwLT7XLsLVoY+biu/wbQ
         GgcbzToZC261AETh5V8J3U5OHOSLprT3dZqAFNzakoECceDQyd5FIRnPLVT5RsQOCKlG
         xwIGy8jSku+Q3KB2aCvE+glHeEZ3hq4taZmzar2fziR5TdBNhyq7usi7CCPkXzHLn8ug
         f7k6RvezJtmHF97DbM9BMUJI+ODLjyLlIBhqKHHeY7A8A1RQsoDLujZWgXPmebSZokqW
         jsfmmPXQVuY/GNCARFpAS5kx2DWa/Xpcikm6qG3mNFRWlRlvYEojuLPAHeC3Fso04fO8
         fKNw==
X-Forwarded-Encrypted: i=1; AL+hErFax/MhIBqA/qmWiChDTRU0n35SvmwZB4WgrrwGzcvxT3DhHTG97oKqDVRkbld1o1XynJU+vcXe67jF1sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/lHxFWHWWXZVYxxXB5ssV0RmIc2iMmCnQKEY6meqmE78cYmkd
	WzLQ9Bu0YK0RdDDQybgirNxenAtOoHYL7EtzKHSEWJZmMxpw1iPlSu0IkL1BFi5M8ZJyRxvbnYv
	MESlUd9SKaw==
X-Received: from oobhj14.prod.google.com ([2002:a05:6820:608e:b0:71d:ffcd:85de])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:338e:10b0:71b:d4fd:542b
 with SMTP id 006d021491bc7-71ff80b1c27mr721970eaf.85.1797400433184; Tue, 15
 Dec 2026 21:53:53 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:02 -0800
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
Message-ID: <20261216055313.281856-14-irogers@google.com>
Subject: [PATCH v14 13/24] perf dso: Make loaded, binary_type, and
 bintype_searched atomic
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Convert dso->loaded, dso->binary_type, and dso->bintype_searched to
_Atomic fields with acquire/release ordering so they do not share a
non-atomic bitfield with sibling flags (such as annotate_warned,
debuginfo_warned, dbginfo_type, and has_srcline) and can be read
locklessly:
- Make dso->loaded an _Atomic bool accessed with acquire/release
  ordering, and avoid redundant dso__set_loaded() writes when
  dso__load() finds the DSO already loaded under dso__lock(dso).
- Move dso->binary_type and dso->bintype_searched out of the shared
  bitfield into _Atomic fields, publish binary_type before
  bintype_searched with release ordering in
  dso__find_binary_type_locked() (passing is_kallsyms=false explicitly
  via __dso__build_id_filename() for DSO_BINARY_TYPE__BUILD_ID_CACHE*
  instead of relying on speculative binary_type mutation during the
  probe loop, and checking that binary_type/bintype_searched were not
  updated concurrently on EMFILE retry exit), and add a lockless acquire
  fast path in dso__find_binary_type().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c    | 47 +++++++++++++++++++++++++---------------
 tools/perf/util/dso.h    | 21 +++++++++++-------
 tools/perf/util/symbol.c |  3 ++-
 3 files changed, 45 insertions(+), 26 deletions(-)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 2246cdd541d7..b3f52471cb3c 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -3,6 +3,7 @@
 
 #include <assert.h>
 #include <errno.h>
+#include <stdatomic.h>
 #include <stdlib.h>
 
 #include <asm/bug.h>
@@ -165,12 +166,12 @@ int dso__read_binary_type_filename(const struct dso *dso,
 		break;
 	}
 	case DSO_BINARY_TYPE__BUILD_ID_CACHE:
-		if (dso__build_id_filename(dso, filename, size, false) == NULL)
+		if (__dso__build_id_filename(dso, filename, size, false, false) == NULL)
 			ret = -1;
 		break;
 
 	case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
-		if (dso__build_id_filename(dso, filename, size, true) == NULL)
+		if (__dso__build_id_filename(dso, filename, size, true, false) == NULL)
 			ret = -1;
 		break;
 
@@ -857,6 +858,7 @@ static int dso__find_binary_type_locked(struct dso *dso)
 		dso__symtab_type(dso),
 		DSO_BINARY_TYPE__NOT_FOUND,
 	};
+	enum dso_binary_type type;
 	int i = 0;
 	char *path;
 	bool found = false;
@@ -865,9 +867,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	if (dso__bintype_searched(dso))
 		return dso__binary_type(dso);
-	dso__set_bintype_searched(dso);
 
-	switch (dso__binary_type(dso)) {
+	type = dso__binary_type(dso);
+	switch (type) {
 	case DSO_BINARY_TYPE__KALLSYMS:
 	case DSO_BINARY_TYPE__GUEST_KALLSYMS:
 	case DSO_BINARY_TYPE__VMLINUX:
@@ -876,13 +878,15 @@ static int dso__find_binary_type_locked(struct dso *dso)
 	case DSO_BINARY_TYPE__GUEST_KCORE:
 		/* Nothing to do with kernel images */
 		WARN_ON(!dso__kernel(dso));
-		return dso__binary_type(dso);
+		dso__set_bintype_searched(dso);
+		return type;
 	case DSO_BINARY_TYPE__BPF_PROG_INFO:
 	case DSO_BINARY_TYPE__BPF_IMAGE:
 	case DSO_BINARY_TYPE__OOL:
 	case DSO_BINARY_TYPE__JAVA_JIT:
 		/* Same for the special DSOs */
-		return dso__binary_type(dso);
+		dso__set_bintype_searched(dso);
+		return type;
 	case DSO_BINARY_TYPE__GUEST_KMODULE:
 	case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
 	case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
@@ -908,10 +912,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
 
 	do {
 		struct nscookie nsc;
-		enum dso_binary_type type = binary_type_data[i++];
 		bool nsenter = false;
 
-		dso__set_binary_type(dso, type);
+		type = binary_type_data[i++];
 
 		errno = 0;
 		path = __dso__get_filename(dso, "", &decomp, type, &nsc, &nsenter);
@@ -930,18 +933,18 @@ static int dso__find_binary_type_locked(struct dso *dso)
 			nsinfo__mountns_exit(&nsc);
 
 		if (found)
-			return type;
+			break;
 		else if (saved_errno == EMFILE)
 			goto open_err;
 
-	} while (dso__binary_type(dso) != DSO_BINARY_TYPE__NOT_FOUND);
+	} while (type != DSO_BINARY_TYPE__NOT_FOUND);
 
-	return dso__binary_type(dso);
+	dso__set_binary_type(dso, type);
+	dso__set_bintype_searched(dso);
+	return type;
 
 open_err:
 	/* Too many open files.  Allow retry after closing one. */
-	RC_CHK_ACCESS(dso)->bintype_searched = 0;
-	dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
 	return -1;
 }
 
@@ -949,11 +952,13 @@ static int dso__find_binary_type_locked(struct dso *dso)
 static int __dso__find_binary_type(struct dso *dso)
 	__must_hold(&dso__data_open_lock)
 {
+	enum dso_binary_type orig_type = DSO_BINARY_TYPE__NOT_FOUND;
 	int ret;
 	int retry = 0;
 
 again:
 	mutex_lock(dso__lock(dso));
+	orig_type = dso__binary_type(dso);
 	ret = dso__find_binary_type_locked(dso);
 	mutex_unlock(dso__lock(dso));
 
@@ -966,8 +971,12 @@ static int __dso__find_binary_type(struct dso *dso)
 
 	if (ret == -1) {
 		mutex_lock(dso__lock(dso));
+		if (!dso__bintype_searched(dso) &&
+		    dso__binary_type(dso) == orig_type) {
+			dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
+			dso__set_bintype_searched(dso);
+		}
 		ret = dso__binary_type(dso);
-		dso__set_bintype_searched(dso);
 		mutex_unlock(dso__lock(dso));
 	}
 
@@ -979,6 +988,9 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
 {
 	int ret;
 
+	if (dso__bintype_searched(dso))
+		return dso__binary_type(dso);
+
 	mutex_lock(&dso__data_open_lock);
 	ret = __dso__find_binary_type(dso);
 	mutex_unlock(&dso__data_open_lock);
@@ -1857,7 +1869,7 @@ int dso__name_len(const struct dso *dso)
 
 bool dso__loaded(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->loaded;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->loaded, memory_order_acquire);
 }
 
 bool dso__sorted_by_name(const struct dso *dso)
@@ -1892,10 +1904,11 @@ struct dso *dso__new_id(const char *name, const struct dso_id *id)
 		dso->data_types = RB_ROOT;
 		dso->global_vars = RB_ROOT;
 		dso->symtab_type = DSO_BINARY_TYPE__NOT_FOUND;
-		dso->binary_type = DSO_BINARY_TYPE__NOT_FOUND;
+		atomic_init(&dso->binary_type, DSO_BINARY_TYPE__NOT_FOUND);
+		atomic_init(&dso->bintype_searched, false);
 		dso->dbginfo_type = DSO_BINARY_TYPE__NOT_FOUND;
 		dso->is_64_bit = (sizeof(void *) == 8);
-		dso->loaded = 0;
+		atomic_init(&dso->loaded, false);
 		dso->rel = 0;
 		dso->has_srcline = 1;
 		dso->a2l_fails = 1;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index bbdf3318e8db..128f8adad6b5 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/rbtree.h>
 #include <sys/types.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <linux/bitops.h>
@@ -371,7 +372,6 @@ DECLARE_RC_STRUCT(dso) {
 	 * the binary or the debug file.  Let's separate them.
 	 */
 	enum dso_binary_type	symtab_type:8;
-	enum dso_binary_type	binary_type:8;
 	enum dso_binary_type	dbginfo_type:8;
 	enum dso_space_type	kernel:2;
 	enum dso_swap_type	needs_swap:2;
@@ -386,9 +386,10 @@ DECLARE_RC_STRUCT(dso) {
 	u8		 short_name_allocated:1;
 	u8		 long_name_allocated:1;
 	u8		 is_64_bit:1;
-	u8		 bintype_searched:1;
 	u8		 debuginfo_searched:1;
-	bool		 loaded;
+	_Atomic u8	 binary_type;
+	_Atomic bool	 bintype_searched;
+	_Atomic bool	 loaded;
 	/* Under the DSO lock. */
 	enum dso_lazy_names lazy_names;
 	u8		 rel;
@@ -646,7 +647,7 @@ static inline enum dso_load_errno *dso__load_errno(struct dso *dso)
 
 static inline void dso__set_loaded(struct dso *dso)
 {
-	RC_CHK_ACCESS(dso)->loaded = true;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, true, memory_order_release);
 }
 
 static inline enum dso_lazy_names dso__lazy_names(const struct dso *dso)
@@ -987,22 +988,26 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso);
 
 static inline enum dso_binary_type dso__binary_type(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->binary_type;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->binary_type,
+				    memory_order_relaxed);
 }
 
 static inline void dso__set_binary_type(struct dso *dso, enum dso_binary_type bt)
 {
-	RC_CHK_ACCESS(dso)->binary_type = bt;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->binary_type, bt,
+			      memory_order_relaxed);
 }
 
 static inline bool dso__bintype_searched(const struct dso *dso)
 {
-	return RC_CHK_ACCESS(dso)->bintype_searched;
+	return atomic_load_explicit(&RC_CHK_ACCESS(dso)->bintype_searched,
+				    memory_order_acquire);
 }
 
 static inline void dso__set_bintype_searched(struct dso *dso)
 {
-	RC_CHK_ACCESS(dso)->bintype_searched = 1;
+	atomic_store_explicit(&RC_CHK_ACCESS(dso)->bintype_searched, true,
+			      memory_order_release);
 }
 
 static inline bool dso__is_vmlinux(const struct dso *dso)
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index d0c99b9a1eed..54394a0a03a2 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -2494,7 +2494,7 @@ int dso__load(struct dso *dso, struct map *map)
 	/* check again under the dso->lock */
 	if (dso__loaded(dso)) {
 		ret = 1;
-		goto out;
+		goto out_unlock;
 	}
 
 	kmod = dso__is_kmod(dso);
@@ -2675,6 +2675,7 @@ int dso__load(struct dso *dso, struct map *map)
 		ret = 0;
 out:
 	dso__set_loaded(dso);
+out_unlock:
 	mutex_unlock(dso__lock(dso));
 
 	return ret;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

