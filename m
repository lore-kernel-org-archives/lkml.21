Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935098;
	b=TrvMbwp2mDoGCJFzA2G92fJ4cxunO2ZRZQjgFLCjqe+BSWPGO7AyNPs25zUYgO6yEWYB
	 ZSV5IS7KAyXSb17srQcY0/tnTHRxxO/Jo+2WRC5vYrqgMsqaKvLyIkybLi1cdiCYhF9HU
	 xVqzNlkme8qJN9ZA1OVZ1nFs2sJnTDS7mBo5eg4EbWFLZ9Y7OIL3+bkdg9Y3PLWFhC54G
	 a3h6JaOyjZpGgTISUWdOx7d+0CIIaxjbzpJBbILd3O/KIKJyJfOecBM07Gp9n5T+o5TD7
	 +y8DBBi9JOW/LAKaPlwiY5bJGVj+YTU6EiLfUCRb1dqlhGZfjhbIpHlr5MuAOzASm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o0vYbZmW57KfW/rRBiIswJABXyzv1Uf5wG6ZBPooRmc=;
	b=usUcnFt+G6TCatsNgW/gGlQaMGmLk/A5uStSd4O4SgeXeKSJQgCSR/lwsdCEXmbEqz9W
	 9oU7rsg4raV17kf5k6HGThS+ZRHFb5eOLLa8n/OvRXtorxM8nyhbO4aFre7KpINmkgSbl
	 YJiv1sse/SchF1HRBPoAm6/h6jt9EovGL2NP0xbGninaLJmsEYhr0F61SOnq3fxyK3HWY
	 GEEcrqdS5M/7uB2xmqz86dJyUV0E0rjF63/gPJX9qYSv/5kBJmrVc9vct0YQErpS1oexa
	 PyJ4w7SwItbKN3rvqsFBl9I7axFg/alzq5ch8lnsaN6ZJWsoRIwa4VZDbHllKPgSbQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JWiXx+/1";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13011606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13011606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWiXx+/1
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so308460b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935097; x=1798539897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o0vYbZmW57KfW/rRBiIswJABXyzv1Uf5wG6ZBPooRmc=;
        b=JWiXx+/19MaxYl/WaUCK+G6sUh3vMVb1R5SV8eRSwBhWMQpvXr8VJKyjZqK9N6fWn7
         7+3A+DNaPF13A5WbVGSCxxnNlZxF/KYtAWBKXclxwdXKytaLv59Ir5Z1VOJ5aFCHttsz
         XuHOgtqU8UThYH83HDqmH3H7wGj+F/UQfIKiAppUnkQcF6y18y+qDoWT/doC1AfwdmH6
         VExkSRg3qI8Ghha/0TO3l4cOYn2+i5qUS1dXn5GtjBUho7NAhemkZEYQlVxGu6hIc+XJ
         fJdmirOe1UBpj246ZWLBDVHC1Fh/WBLs61sGrdFqmfAAOrPidffHgxgbsENq3u/cPdfy
         dZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935097; x=1798539897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o0vYbZmW57KfW/rRBiIswJABXyzv1Uf5wG6ZBPooRmc=;
        b=JMRu6IVAo5WdoaaSzTrd34RdvwIz+fP0dz88TNhiiV2Lb+u7V9iOmOTvHXV64NjCQO
         2HDhQc/08x+QdKfxHma6jgYsdpcsGJanDzoqTCokVWOHN16kejZ+Es9/9UyPQAkkYiHw
         0ndyEAJtTsEKCiKBxaoCY5qKBpt5XoxmndG7pm0uWx+/znn70StB2sFK4Kglgg/a2da1
         8No29kKIKNp+Bya1esV+qa4ubHPJ/zXPEEjBzoRRgxmx+OLADEM70o+Kzo3FKT9nTZs4
         mX5XpWJdzVieYTeecmfJEzg0OaG20JlLAA9PRYKCRv5XAz2XZPJMtFqmSb/0s9ywDjaT
         nbMw==
X-Forwarded-Encrypted: i=1; AL+hErH7Emtw2sO7JI3VieaXUXaAeyNLFBNpXYizVZH02MdpARNbAHIAaIXbQbvIAR3uLwHboXCD90JXQjwsL+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3gos3/Ovs1vpJLv13J/gWa5icUBycEYU7gRmNlms6qbzK4Hik
	AqFdoMtRT/53HSLYAZRVRloOFyTfHWeFgbrxDcVZaBlqOA9LV0gf1hLcvDVLSg==
X-Gm-Gg: AZFdTZepUI7fNJ+T3pkTsXVSDd+frH7SH3i5ohWZfQ9NyFWqxP81SVQGjsFdu/HnjD9
	1KtlQn1R60S1aUVWj7jfRtX9FO4zctxkhI8+p6bGpYna+6soVZTzCuhPWApdrpXR+v283n1q56v
	i1Wf7/NUn2yFMZ5D2en7vztZTpldkhs6UmVHx7hAnAGYsfpzBE9EIJFI7WLK1tPG4Y78YYEzVFq
	XkUBKgKZfh7x/+pNlEQSdUZGC+QdWGXJUOzBhRjodnc86vPKJ2dr8udzJ7lZdcv6UVQGFQNtigg
	1n6thlLDlu2IHAnHc9QwPKPHH7z3bjCsneHJuySYza4mC1RUDaoR+pLNrvHdFHlckhhX8Hx+VPz
	K7eo1ldgRwlZeCU0SO+633x5ADRMv6+IiII9nKLCj/BWcKzALQyVROaXmu0q0VaAluWcshcJl2q
	PLa311W/g0DyOuqzDT8HndF5ShNJGuFLsm97dwRlagbvDxH8X1uoYb3haANagP4T/DlXYx8N131
	cLAtzEl+5u8HwDfsSiC4z09uOxToavdFPdnknjCBE25phmFQ+2J4A6tpvIxUu9FNfhsKUGizH6j
	Gh1ws0/moIFzux4uEfet+94545hPL+6QB7uxC8Ow9XNRZ9p79XKWqek=
X-Received: by 2002:a17:90b:1a8f:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3bbbb8e2a16mr1481005a91.56.1797935097265;
        Tue, 22 Dec 2026 02:24:57 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:56 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 04/15] powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
Date: Tue, 22 Dec 2026 15:53:51 +0530
Message-Id: <503e189ba751b42473724393b4a0bbb1ce1eee19.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

This adds Clang context analysis annotations for the lock used in the
memtrace driver i.e.:

- memtrace_mutex: This protects memtrace_size, memtrace_array and
  memtrace_array_nr.

memtrace_enable_get() reads memtrace_size without the mutex. Mark
that read with data_race(READ_ONCE()), because the value is only
reported to the user.

No functional change.

Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index c77ff3c6369c..db2e433bbabe 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -12,6 +12,7 @@
 #include <linux/memblock.h>
 #include <linux/init.h>
 #include <linux/moduleparam.h>
+#include <linux/mutex.h>
 #include <linux/fs.h>
 #include <linux/debugfs.h>
 #include <linux/slab.h>
@@ -31,11 +32,11 @@ struct memtrace_entry {
 	char name[16];
 };
 
+/* Serialises writes to "enable" and protects the state below */
 static DEFINE_MUTEX(memtrace_mutex);
-static u64 memtrace_size;
-
-static struct memtrace_entry *memtrace_array;
-static unsigned int memtrace_array_nr;
+static u64 memtrace_size __guarded_by(&memtrace_mutex);
+static struct memtrace_entry *memtrace_array __guarded_by(&memtrace_mutex);
+static unsigned int memtrace_array_nr __guarded_by(&memtrace_mutex);
 
 /* Open trace files (> 0), or -1 while "enable" is reconfiguring */
 static atomic_t memtrace_users;
@@ -147,6 +148,7 @@ static u64 memtrace_alloc_node(u32 nid, u64 size)
 }
 
 static int memtrace_init_regions_runtime(u64 size)
+	__must_hold(&memtrace_mutex)
 {
 	u32 nid;
 	u64 m;
@@ -189,6 +191,7 @@ static int memtrace_init_regions_runtime(u64 size)
 static struct dentry *memtrace_debugfs_dir;
 
 static int memtrace_init_debugfs(void)
+	__must_hold(&memtrace_mutex)
 {
 	int ret = 0;
 	int i;
@@ -242,6 +245,7 @@ static int memtrace_free(int nid, u64 start, u64 size)
  * them back to the kernel.
  */
 static int memtrace_free_regions(void)
+	__must_hold(&memtrace_mutex)
 {
 	int i, ret = 0;
 	struct memtrace_entry *ent;
@@ -335,7 +339,8 @@ static int memtrace_enable_set(void *data, u64 val)
 
 static int memtrace_enable_get(void *data, u64 *val)
 {
-	*val = memtrace_size;
+	/* Lockless on purpose, the value is only reported to the user */
+	*val = data_race(READ_ONCE(memtrace_size));
 	return 0;
 }
 
-- 
2.39.5

