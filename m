Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882756;
	b=si8aBWTXNbNAo6Ro7eB+W7E5y74faTVAs45Ag4wyM3g0HjQuIshnX5LiWrfZq6+VdWer
	 fuAr+Wz6msvuDn2aUNzQ74wvA+AxIZyr7YvyIrSlwtxKtmbDwLDWtqtWcl9+AswwPH4nA
	 D5JepPAwNWubdv3SAZohLdj+o0at0UqpEbn/EUQH0BQjJ5SSzTQX0ez7QP+ryIH8HNL6p
	 fbY+NXbty6G3UrYfKKHCDP9IKz4kC7pJC1CGFB0GJULiyLjBknzuJyffJiNKYZNjucQgW
	 sihvYvrcUN904x7ZcwiLCAZKN4mVs6MlQdeblKm2Ouv72GTookPD0vgHzc72eP8bm5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6/5nkKa7zJUziNBYFhh41oT+JhfVKej23YefoSPKBRA=;
	b=OST3Vyg54U/rdyX/kuRQjvHacNdkcW/5rL5izoohBwb9c+HyS08vz1Wr6N1feP9yj0tU
	 M94S2DMFuzkL6tB8U17eqGK4p+7IUyER2q1COzx4bi0E+yO/xD3f71GzoFsb8P8Yo8Drw
	 fCjSxQbT2GGi+LMZF8/0v8m8Sp7xDT3eIEx+qhx8Vd/iaAlCUnfAeiqaUz/oCbXN/4eHj
	 3qWBpoOXK5ZpaNtJ+5IHWZnck1IHRslLbvL9zDqWia6fJlHdljsi/v/DP/1m6jB71gwmu
	 A5OjpOJGdbLA5xrxuqTo4jFE8WRkPq0916d3B3bRKPgDGUkzDwkAOuy+oZqUgGU44tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ep8543Mz;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B60B606A680
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B60B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ep8543Mz
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso15819a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882755; x=1798487555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/5nkKa7zJUziNBYFhh41oT+JhfVKej23YefoSPKBRA=;
        b=Ep8543MzHLVdmwN+Ldsr6UG4KAiXWtJsiNKWHGXuGXXEXcGXXqVB5HGd8Mby5R4N5C
         0hbrYfLGkc9c46gZThCnAgxvjdI32xVs3Neq57XxX05k+A9UDkMXfj7J3PrJA4ylBPYO
         gzSLom/RGWr7HtpHoegXpKQF/9ZTMBF870Wa4ofzPOTPfuHOwIIpVsWhqEReVVdPb1F2
         IJLrQo1KI7i/8ogYgs/mqbgdI/GkOfS/TyWSK7W4nyh+gCkp1SxQdj3kEVqPrihEv5dr
         1zXXQgljhjAIEodpBMNKa9Km4+OK6MoNhbGzp3X1I3NXTHIvRJd8hMiJR7N88I9MdvMj
         GuYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882755; x=1798487555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/5nkKa7zJUziNBYFhh41oT+JhfVKej23YefoSPKBRA=;
        b=NYTRWdaZ0i3NRCUQjmkm2syDZUKiCI9UZw4UHQwzxh+Vfdt0Jsug3WbqNvwuSLMTfN
         fEYZfjj4k48riIEmlUopuhzUB43lDPNEmqANIShFHRe/xv6DgYXX7DL4U92fLMzaR1D3
         100BxirAIXZv5LUCHwtyIBSH+w/kv17kdaJ9cJ5WN1W2bM4SgC2wE/d5IXXtsSDZV78Q
         r8pzIEgf03MDeXSl31RSTAfMboZ94UzIZk4u79AYh7WKrkO1bge3rolf4ocUSivQW/rt
         WtEtcKHN9/6o3VfidgsVwA471E43c2JpKp2aV/URHbB/4kc2secXtlJEuO5N9xdyF+IS
         ISIA==
X-Forwarded-Encrypted: i=1; AL+hErFMBqz79HTQ6Ams8AQAevl4pfY/KEMkizVUvLIrw92X9Hbpolr/aW0EzxMWKpwJ6UJeu82sMOuotwT14cw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcdsxXUQtlcjpn6FcOVwaXOlf05qi4ZpWOH9MKlWIyKsGO5for
	/I930Uq2/YNzkGH+ELuN1WZtltb9YO1cWtjWJEmRgTc7PH+55NZgR4JG
X-Gm-Gg: AZFdTZcWljuZme62g/kYPM49I4zhN0W7z5UiShC4uP90xnGTzMS+YOWDeNT6A1/dGvR
	OI6NHVWzCaTt0FqqK/Vsec/HiyUxCHKqYch2U5qwd/UolUn8uvqeeq2MzFGR9HmfeM7sFGt2vTM
	Dj45IuGgBgR4y7NaXuFp+/9KXABKGnJykZNQ2705VbKSu4vKI1zY/VqbiPMjsVI0FiQt2y40KOt
	kzCH/K/6rO4kYjcGGgjZLu9eSpRUjU0Hjlz63HeDEb6nrn1K5sBlnVitItlFExmKIUp4FsU7tom
	fyl8OzcS+BQtLOydD4TXldEoYgcz6FySUUFo47iugDIcsAbxw6uGPY04JD25XY2tMpGrH9THVPo
	wf/Zccyy+V8LYKFDizv4GcPA1ApSv1/MLZ5wKisb4KQwrIKGVbV4e2q7jhE7Y/WFx5kedbrJOUb
	C5Kjts1w/jzag+LIDDq0g3rFhLTn0Y9rRDGNAaWNhpAkpVZixVbJD644Wzv059ZqMtnah2FIrW/
	aG6Ly5ZdRswYc/bCuRexfhYmKtmS74NOF/PvHuKiSbqDr/nN53akd52l8jHJdqOXJwMshBBvQ40
	YTSwYG//zRCewU+mjZ4unjVRz3vanMqHoU2SkXTOfAHT5jB7UF3kzOc=
X-Received: by 2002:a17:90a:c56:b0:3bb:7487:6387 with SMTP id 98e67ed59e1d1-3bb748763bdmr3139791a91.4.1797882755146;
        Mon, 21 Dec 2026 11:52:35 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:34 -0800 (PST)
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
Subject: [RFC 04/10] powernv/memtrace: Annotate memtrace_mutex for Clang context analysis
Date: Tue, 22 Dec 2026 01:21:14 +0530
Message-Id: <d125ea8609e6f56d343c8b2b6a7bc6ead4eae5d0.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

Add Clang context analysis annotations for memtrace_mutex. It protects
memtrace_size, memtrace_array and memtrace_array_nr. Mark them with
__guarded_by() and the helpers which need the mutex held with
__must_hold().

memtrace_enable_get() reads memtrace_size without the mutex. That is
fine as the value is only reported to the user. Mark that read with
data_race(READ_ONCE()).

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

