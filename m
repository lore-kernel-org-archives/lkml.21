Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962614;
	b=kijO/WnVZMNajDImuiI909JVWbVkn/93H7SIDwA7umhJuv2wubO2BlObNOoeaX3lV/Xd
	 0/OVykZyspGQXEwd9q+YI+MVsu1c5w33tBFtbE7bvvKU0zYGWBoUCvJcq9NRc/FjGC4nu
	 z17VlUcU9GcEW+6DE39xKRKjpLCzYu3WRWEW8GmVed16+gO+rJfpwnwDSOFJbnmBLQb//
	 uwtRic9nAZ1jxpc66wf9O/jWLyEUEXa+U/GrGC+ZoluVWbCXkx8/f3SIvKEGgS3CBkN0p
	 8lXJjdnNXkuWniuuidRiFQHQXVSPXrtFxG5rzOjESiaHZ2UmCC207kburOwrLPeVf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:Content-Transfer-Encoding;
	bh=5DipnGWcBckZDStBuUBtyi35GND7Hll3PXZCQmpYDME=;
	b=mf7buE3kIyodYwCXpw1vuQnMDIF8lmV0zFJQ+HN2Z2JG0tZ6OmL446wyIWEeDLi8ObpH
	 E7rcFtPIY4RLKf2T4kIaLkYjm4AlnPLxoKcqY5WUT8ZIxOVvoD/gqtbj45xqKRyIthb6n
	 m290gL156UkKA2p7KUdui+f67XEdPr+2GeB+EjaFQ0DFvi8BreyIwuKecZAX3WEj856sf
	 eLpfz2fywoy/ONmbiBU7pVsrIGw5KAz9cViK0u82kfysqWwDwwvbGtweys4kFNB+vOWrd
	 HyClri9qTngvlKnPJT8dehGFlEJmWlFIlRAkWoi4B4U3N+iguFNXMKACTQjjIEoNQNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZjvJbLw;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE88B60A2603
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE88B60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZjvJbLw
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38adaf3b69aso1108678eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962613; x=1798567413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5DipnGWcBckZDStBuUBtyi35GND7Hll3PXZCQmpYDME=;
        b=VZjvJbLw24oH5fEyo3N2yobJSx/FprCeED+2KaHhhplmoO2T+tozhQ1EtQH+bltYP7
         d/gTB+/tL4qAhfUczUlza+VBZHyag68eqOYldhyXjKWcLOgs3q8PcNreaJd2LpQTm77g
         QRmIBN3oVTvCzsqsOISYHXVq3Skimkrm8jGBYnzQYf25p7kfIyZwAxbJbrKiWXEZ+vco
         hoglR1Ew2sF6s1VyqabNcQ9glmsfyuQbzWoRZa4Ji9ee6E0/uhH92tmdqlRUXq2OcsDt
         RoKj3IhjDy3qBsBazAqjkGNz/VPzJNUmBPn3J//Noyq8WwQ69WJZLCHeLF+94iZlLYrE
         fAHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962613; x=1798567413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DipnGWcBckZDStBuUBtyi35GND7Hll3PXZCQmpYDME=;
        b=PSFXM0Nw7/9qKI0SLwYj+Gn1fmolXOeeqWEV9l9OTzW4LLJdWMZl08ZJvPQKznMa+s
         aGvqpBSzykKpvllfsAcnzqGPIFT6xeW6LRGMddMA2d3/6sQVKIqayF7XTO2Yq+r3cI13
         YNJmPcWNRhOeQPDcAJuk0LCcCZobz05nWIC/NP3H47+l9btaHT0lJA5ZI1xasiwymI4T
         pR7inL/GvwI+wLydFzQGwjhE5CVTzBf0Bb5/xkMYKk3aqMPVy2fafQiuC4K38qsCCA5q
         NYiU1g6p4qoCAJ3hj9K6cfOzl/j8p4XIJ3upG0NYoWkm9rFLpVnMIZj7Vj773lh7BFHD
         JZJw==
X-Forwarded-Encrypted: i=1; AL+hErHjVc3x5maTGEFp5T4QPVd+BLIzA0h3HFKkgk8Sz5DrlHFAm5twrE3L6oyFdazAT7lBMiWtE08NnUoONIM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVH4ruel4DcVrO95DOZC3dCu63zJsEP3iT2hybTtaKsqGb5TZX
	76wnLXTR3WNrhwGbs7Ee95cbBrCOoWfIMIoNQA9+pVWI+9m5riVCu/QR
X-Gm-Gg: AZFdTZfNl3oIwwXboYjx7PEDYxXf7nlR/k+V1M/9epMcRX/EtSsdAzqTdeaALeyTRKP
	XFUrwZAwyZczgBi4cVPozvTaCAWF14K4kGPegoxXxfMK/hj5QyR+vnrPHGpOdXflwXKpWwJh3dy
	akrdzVWTOEKPXIlsPghAqSb6X/KLvyG29lqXn/vQuyZ35rGX8vSHlbioRmXWvP3jIuPO1KDYAEf
	pBXbDsOAgdaN69BLs8EO2xIbVrz2HHE2Lp0GNYyMu4c6OpnQX7l6zKsatMOKtRKU2ox61qBQtGz
	Bjpb6TaFKlL1whj8frOc2/FKxy/o0NH4FRTTE3BRYvjXfSmCxK/Mc9ciMgif1DDhigUQ8WlqRb/
	9nvYldKFsdIIJCQBDRPqzBgW9Z9WGMXPg203H7rRdbutSFn0cUbGVrIvVdthnD+lmjrcHjM5elN
	xKjf4nz5VCRWXVmrnXcdtLrk8/bNfRBYUDU6bVDKtUXj9rVYQ+GrJmo0o30p4MJFOHIcBdCkYZD
	ibzBBH84YSai4VDHDu30gJfyMhMCHZ1hRdCQDtrvgmqPSkwTJUlCMlle4elqqzS3bKJNuHHfqXI
	WxSqTi85m7lACoAGDKAht4bsMcrsi4cQbEnPs1xw60ZpxHaKqHxEsI/KcYJEqI6aFbp1j3NEBtJ
	6tH/PpoiKfPn7caMiAn7XNLfxnaL+
X-Received: by 2002:a05:693c:2281:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38b18231599mr3411995eec.10.1797962612825;
        Tue, 22 Dec 2026 10:03:32 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3927a5sm34252819eec.22.2026.12.22.10.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:32 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 2/6] perf dso: Read a missing build-id before looking for debug info
Date: Tue, 22 Dec 2026 18:03:25 +0000
Message-ID: <34029c19-7ea7-4aee-ba35-5f66b2f801c2@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

Loading symbols already reads a missing build-id from the binary
under --symfs. When libdw searches for debug info without loading
symbols, it loses that earlier read.

If perf.data has no build-id for the DSO, the search skips perf's
build-id cache and the system build-id debug directory. The result
is cached, so reading the build-id later cannot recover a skipped
file. The search needs the build-id from the same filesystem root
before it runs for the first time.

The search already holds the lock for shared DSOs. It needs
__dso__read_build_id() so it can read the build-id without taking
the lock again.

Signed-off-by: Dhruva Gole <goledhruva@gmail.com>
---
 tools/perf/builtin-inject.c | 25 ----------------------
 tools/perf/util/dso.c       | 42 +++++++++++++++++++++++++++++++++++++
 tools/perf/util/dso.h       |  2 ++
 3 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
index ce7562fc788c..1033a985a138 100644
--- a/tools/perf/builtin-inject.c
+++ b/tools/perf/builtin-inject.c
@@ -892,31 +892,6 @@ static int perf_event__repipe_tracing_data(const struct perf_tool *tool,
 }
 #endif
 
-static int dso__read_build_id(struct dso *dso)
-{
-	struct nscookie nsc;
-	struct build_id bid = { .size = 0, };
-
-	if (dso__has_build_id(dso))
-		return 0;
-
-	mutex_lock(dso__lock(dso));
-	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
-	if (filename__read_build_id(dso__long_name(dso), &bid) > 0)
-		dso__set_build_id(dso, &bid);
-	else if (dso__nsinfo(dso)) {
-		char *new_name = dso__filename_with_chroot(dso, dso__long_name(dso));
-
-		if (new_name && filename__read_build_id(new_name, &bid) > 0)
-			dso__set_build_id(dso, &bid);
-		free(new_name);
-	}
-	nsinfo__mountns_exit(&nsc);
-	mutex_unlock(dso__lock(dso));
-
-	return dso__has_build_id(dso) ? 0 : -1;
-}
-
 static struct strlist *perf_inject__parse_known_build_ids(
 	const char *known_build_ids_string)
 {
diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 6ee3d88f5894..98415b1d3336 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -2218,6 +2218,45 @@ void dso__set_symsrc_filename(struct dso *dso, char *val)
 	dso__set_a2l_fails(dso, 0);
 }
 
+/* Caller must hold dso__lock(dso) if the DSO is shared. */
+int __dso__read_build_id(struct dso *dso)
+{
+	struct nscookie nsc;
+	struct build_id bid = { .size = 0, };
+	char name[PATH_MAX];
+
+	if (dso__has_build_id(dso))
+		return 0;
+
+	__symbol__join_symfs(name, sizeof(name), dso__long_name(dso));
+	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
+	if (filename__read_build_id(name, &bid) > 0) {
+		dso__set_build_id(dso, &bid);
+	} else if (dso__nsinfo(dso)) {
+		char *new_name = dso__filename_with_chroot(dso, name);
+
+		if (new_name && filename__read_build_id(new_name, &bid) > 0)
+			dso__set_build_id(dso, &bid);
+		free(new_name);
+	}
+	nsinfo__mountns_exit(&nsc);
+
+	return dso__has_build_id(dso) ? 0 : -1;
+}
+
+int dso__read_build_id(struct dso *dso)
+{
+	int ret;
+
+	if (dso__has_build_id(dso))
+		return 0;
+
+	mutex_lock(dso__lock(dso));
+	ret = __dso__read_build_id(dso);
+	mutex_unlock(dso__lock(dso));
+	return ret;
+}
+
 void dso__find_dbginfo_type(struct dso *dso)
 {
 	static const enum dso_binary_type dbginfo_types[] = {
@@ -2243,6 +2282,9 @@ void dso__find_dbginfo_type(struct dso *dso)
 		return;
 	dso__set_debuginfo_searched(dso);
 
+	/* Without a build-id, the one-time search skips build-id paths. */
+	__dso__read_build_id(dso);
+
 	/* Maybe debug info is in the same file with the symbol table */
 	path = dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
 	if (path) {
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index d5f7382d4e13..2a47b6002e3d 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -1031,6 +1031,8 @@ static inline void dso__set_dbginfo_type(struct dso *dso, enum dso_binary_type b
 	RC_CHK_ACCESS(dso)->dbginfo_type = bt;
 }
 
+int __dso__read_build_id(struct dso *dso);
+int dso__read_build_id(struct dso *dso);
 void dso__find_dbginfo_type(struct dso *dso);
 
 static inline bool dso__debuginfo_searched(const struct dso *dso)
-- 
2.53.1-Meta

