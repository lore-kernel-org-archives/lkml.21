Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751652;
	b=wO41kTc3fCOORoTxrm/3Ehx8A6aLg5dxrU2y1Am2D5Bg8RHYl/8zzKj4hSAOMSbiidok
	 N6WgztBZKcAYrDfSL74ZMxNMBXNL9k6WESsZuTv3z+9EZQ+pyi7p/OloM82/JRs/Wrz9r
	 8UJkyKmRRU6I+h2cgiFXVMz1NdvaM24fxYcJKFQmkM4WrZ3tEE1NXtuKgseGCqpp4qm0Y
	 QZyESPz7DFj8eL/NorI1cCdLmd2PBJtrn1afYcAlLmqNmiNgdq8MHwnjcHgpDPDVIW2IP
	 tWdR8xYQxf+aoEIHvImk/wpiimABTfblmHcZ6eGoa16y33qQn3XJ2fzH0KtlYleQYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FPz/EBYyeDh2I6eTeQWujmJYccqz4NmWa8bpT2US9+0=;
	b=p4XAfdOFZIbvaSj/J9HSu7XaxOBLjdn1qQrDKjA7OP3JShcdTI3U6RXJZpDFcDc2bIzi
	 xRFxdsLskaVzHhSLwQtFkPnC/DrxMq3iwkCIZIzROj3SWw6H+xC+HxSHoqPoVe/MVXMI3
	 cNTkNOJS/tfUJzYR25gBQvF0LolkB1BvyhIYXcVMqlHu/tKvwQF0fJy23u0rdOx0KCDKe
	 pj7M/eFi5BgtLbTiBkKT/QztsV4Z8wrxaWQG5aWYEMVD5M7LDw4hto1ZhHtYtNEd5KPQz
	 o/iO+Yd05nP2dd1TOO6kqvcVLJhYsS/vMxk5Gy/KL+Ji3sIsEyjmZiAQp38krMVJuOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hFF/YAIB";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D95606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D95606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hFF/YAIB
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4a7de733fa9so5569029b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751651; x=1797356451; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FPz/EBYyeDh2I6eTeQWujmJYccqz4NmWa8bpT2US9+0=;
        b=hFF/YAIBLbxTl8eWmhvBpldchhICeb+u/pC9XNOlgEy2+kpufOA7FET+G/rLCg6D3T
         gRYe2zfauB/aIsDPz3ErE8HvuYFxu03VrbbSe/G1tXw7XAQPm/9p4ydsBEytFIlEAwpo
         +rOkns5PhCUTzyQCiLiC3AQiGdDn/iGEryKht8fGVWOmQXt3G+6n67Ywfp3a31QLY16f
         56OpZVLcIY0ni5PBKbA6ZdVVob+oHKUkNFFO38VB/MQ4rUXcvY/m9smhDdcM0wkwOCQO
         AFMlvCAAVgxjrXieawYUKtIJomQrcxN5UbGaxUkbdNZb+qRC+JVIXXcPO6ZHyEwVXwkI
         doFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751651; x=1797356451;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPz/EBYyeDh2I6eTeQWujmJYccqz4NmWa8bpT2US9+0=;
        b=fh8w0XVhiiq39Cg95n0zlNjEFY89+SVXp6OKW2jdep/mBY1X9ikOJXnCeRq63jYr4V
         xTCpIgeYXAVch0beKqIAkNmzhG5GeCbGIaD7BktLOAAnr2YvDRRVxgyqERDbHhrf05Mh
         rs+NINTnA66tL8T0CNfOboZSVeDGeutWWaAvOU0/LkrvR7pe54p3cVP+IKWhLBJf6e+s
         VNjfp7P15DANf1EKkZI8599fsoKur6CU4W6i5O2s0lrImLqkS75iv4bCZdRlIba94SPt
         pB1GKtt2gCyYGPuaS1qcEN6adb4s5f9NUJUmUZzen8gKZF+f94Q7gjSq39h8PD/McHAT
         kXMA==
X-Forwarded-Encrypted: i=1; AL+hErG+b1laKsA67bI8ow4zapVtfMapMdtkvY0bqx31vzw53ggaqBaOMJn/OohdfXkLHsZLPcfSYBilWLPf4ww=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tbcNWZDXFrPyGnFDirN2x2OqYUli+H7P2yQ3keefkplCUvnyF
	nxpO+N6wl6F4NyXdJsSJs3JZsJpyobmIjDh5cPR3fJ2tmGrZO85mIc6b2afq4sdSMBiVNejk1iN
	EejsJLMm59wdpQ8txlZnKbGX6YYu73g==
X-Received: from iocou8-n2.prod.google.com ([2002:a05:6602:c308:20b0:9e3:4b87:936d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:13c7:b0:4d6:90f3:74a3 with SMTP id 5614622812f47-57f93efe462mr65848b6e.46.1796751650357;
 Tue, 08 Dec 2026 09:40:50 -0800 (PST)
Date: Tue,  8 Dec 2026 17:40:49 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208174049.1624612-1-zhenwenliang@google.com>
Subject: [PATCH v2] fs: order the i_readcount increment before the
 break_lease() check
From: Zhenwen Liang <zhenwenliang@google.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Mateusz Guzik <mjguzik@gmail.com>, linux-kernel@vger.kernel.org, 
	Alexander Aring <alex.aring@gmail.com>
Content-Type: text/plain; charset="UTF-8"

A read-only open increments i_readcount and then calls break_lease(),
which returns before its smp_mb() when the inode has no lock context;
that check is an acquire load, which orders only later accesses, not the
earlier increment. So on weakly ordered CPUs a racing
generic_add_lease() can miss the new reader while the opener misses the
new context: a write lease is granted although a read-only open is in
progress. The lease side is already ordered by its smp_mb().

The window is narrow: the first lease or lock on the inode, a read-only
open on a built-in filesystem, and no barrier from LSM or fanotify hooks
(not audited). Add smp_mb__after_atomic() after the increment.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in the common case")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
v2: add comments in generic_add_lease() on the barrier pairing and on
why writers need no barrier, as suggested by Mateusz Guzik.
v1: https://lore.kernel.org/r/20261205132700.3482493-1-zhenwenliang@google.com/

Reproduced on Linux 7.0.0-1018-gcp (Google Axion, Neoverse-V2, 4 CPUs) with
a userspace test on tmpfs: F_SETLEASE(F_WRLCK) succeeded while an O_RDONLY
fd stayed open, 277 times in 1,581,000 attempts. Not tested with the fix
applied (the test machine cannot boot a patched kernel).

 fs/locks.c | 3 +++
 fs/open.c  | 2 ++
 2 files changed, 5 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7f..9a32eec 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1977,6 +1977,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	 *
 	 * We also add a barrier here to ensure that the insertion of the lock
 	 * precedes these checks.
+	 * Pairs with smp_mb__after_atomic() in do_dentry_open() for readers.
+	 * Writers need no barrier there: atomic_inc_unless_negative() in
+	 * get_write_access() is fully ordered on success.
 	 */
 	smp_mb();
 	error = lease->fl_lmops->lm_open_conflict(filp, arg);
diff --git a/fs/open.c b/fs/open.c
index bb484b0..f3a7596 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -957,6 +957,8 @@ static int do_dentry_open(struct file *f,
 
 	if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) == FMODE_READ) {
 		i_readcount_inc(inode);
+		/* Order before break_lease(); pairs with generic_add_lease() */
+		smp_mb__after_atomic();
 	} else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode)) {
 		error = file_get_write_access(f);
 		if (unlikely(error))
