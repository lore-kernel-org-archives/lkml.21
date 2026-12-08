Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761479;
	b=ZJyU/EEVxh2e52+1J332TxilelK7DycM0SABDIFM2xiT+724452JmXvmwbbPHyz5Nd7w
	 KJooWcuYMbtLIyOZbN6NqGaBJtZjgXVVz30jIxHgvt/8iHPxp5nL8Xw6fj7zQOI+NrX30
	 mfdVh5O2Lnw6tfW9ctJaJlMWLWX8E7xXMmV/DxmOL/HFWizoRnAdFHVODx3e3y9PTwZdw
	 tK7Oae5GEbMimJXGOlAgiDC3eSxBjWtaUwXPKtbAtlm+VVT8UvJYDymsO6OHdr3lsNc5u
	 VjieGP3aavOe3k/4/abzBF9wSiKQlAWuoG34Rj5KhnJCiUHpfMpNKa9XvdN8kWYGEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761479;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=SGFJmDjxbn59RjP7+Xv4oxeDS9O75ZkF8dXBqdr4GO8=;
	b=ErZor8P+wKJUFHZSZ6kVySOYL2e1I0aqFi88uJrTn12DAI2bpxDjzd6lgoIb22vjKw+S
	 1+WRGeBeQv7ouo51UWYRkDH6WVOV6YENLW/hAWFyWxY13Ve17dJPzi9qSfPto1IOh2NNQ
	 J+kNObYJT+asN+rA0PnqeSj1Yzt74wmiOobiIj5UHHGUN1PzunJuYPdzEXHzj/05HJ18a
	 TITpmGQWyQmoQYO5XX3RPobWYR595+o39NheXxrtC3/EUOlYBDK7EMiGV6mOghOrI8QLR
	 1La5o/C29RqtoJUvl73qGThBXg7biJ+i7xeI0QwintrVlUzJo2bRZqv0NLwZS9Mj03A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=jXGm+SzJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i8Geg7z1;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C17606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C17606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=jXGm+SzJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i8Geg7z1
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id E50E8EC1444
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 15:24:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm1; t=1796761472;
	 x=1796847872; bh=SGFJmDjxbn59RjP7+Xv4oxeDS9O75ZkF8dXBqdr4GO8=; b=
	jXGm+SzJT482t9I9i7fEJUgVN51bhgMaJ001Mj+tn89dWKXQ91p4erCVnbNGBGga
	ODoZi+/iHNnHcdhFfc/YV2WG6wG11A7WnpB7GUs55K3aXEiB9cahSAPxB4p4liVj
	eP2b33n0u8jpwNt9ir4k3+IJOy1GH9HrpDqiLhe8h293qvyfcFqA2lmzhw/AVbW8
	BhjK+FmUK1jRkMBjOqFSO4RmdAiRftTJLGNCzNrluo5DoWkbiw/Fw1RT1N5ahbRl
	uvgpP63IiOMXk0XgBwre2HvXgsYfUWfiInVp4zzgGfYbS1QivIB5xYp5h7vxLmdk
	T4sQ7WH+rsRiWT0mYQa6ow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796761472; x=1796847872; bh=S
	GFJmDjxbn59RjP7+Xv4oxeDS9O75ZkF8dXBqdr4GO8=; b=i8Geg7z11gEp/wF+5
	okq4zBOIj/ffEZ/zzZdCTYVQMhPepVKKwXyeA8926XVopLV4j1IaiKVaPWQ7IVEz
	WqAnC4F/ExXUvYX6P9KtC1BlfCG5yvcZgCjCxLt2kWsdQz0NntoUtZuxqiLOM0B3
	TQ6ppJX7/zNJdRhlWOS2ZqjetHjz2+B3VTkGcT+7i3c7k3zSjKwIg72q7J9sVydK
	HVUAKCX6z+sveR4gLFkuUg2jluNDuJS6Iphkgtis8AccZGiwn4tkUE093M+nkI5f
	Eg87Z4HtHKNmH0rqDWGwi94DQOpJw4bVT7clWNn+bGgcrsYQ33ZvenZ2yHKflhps
	qMRqg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761472; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:YSCx7F7sLiNojm/DMfKVSxcxHe+FyRPB89nU9saTPR0523o
	BsvoS+EZHM/TkZ9Ka1rhQ0iTBhlEHso9Rc/1mzC7Mz24I0dDxrULbNGHywt0eV2Q
	dS8LU5oXiCaHXtIqlpLh+Q1+275wY2Clwy2rzPAFzQRYmI7K6+++DdVZrMTmLEWC
	V7PRBao6cj5xJvvNxUyImz3QOJ7fv26oJd8j2nqwny6XUI+BVxNEvRT+eLYNcLli
	4pTufoWGrG9GhryB9ZzDCo2i5SvUCzA5IK6YpQJrEQE7yNDQzyArHERAuV3rLVhm
	XCuLfPOcDYk+9aOiAc8560tXf2bIIufmDE+FXVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:lddAyJRY/2iRAT0SydnDejm91VBxNR+iSPQS+UpxVY4=:cOCe/7zSBSa3jlTyHMcEXwGoSbComrzMTRp3gu9FvAk=;
X-ME-Sender: <xms:gGcYa6cpn8b4MJjLXYfNTNpHk_kviiAPi1CMoZfhpYL7k4-c1Hvltg>
    <xme:gGcYa7LaxG9fpkyqmsb3BZvTzZx1tfTfhGTH6SeaG5BlFonAkiUJ2t9PArKVqlJiS
    hu4cJBi28dOjeO1-Loj-XeMidfPTGuowWllTL52tR2Im-Wixg>
X-ME-Received: <xmr:gGcYaxJ1h-fLv5SvoPduFXRjYsOuRVCChLOoPPv_cq7UsTwskGwiu2hAWRc7-FlOtlxcP7rnCCA5ztdhti2_UCNZqXpBNIk>
X-ME-Proxy-Cause: dmFkZTFvc/Z0x8u9ehYEr2yHWXdbuDvHgRuq1VV0VwkkPPRu5113Xe6KiIy0bPpHBaoHCB
    bhJmqSU0i3IK9Yk++ETgAVvi2Wx6V9SvXMaNmjCyHuG3A/RUnFepqCxRn98SAa97HnUZt5
    tXuRLs5kl5IRIFB9sdi+w98V5K+0MgABA1zsMERmgJq7Zyd+WGc0O8bw/GO50dMWQXP6qk
    evl8yMkD/qY13JcBvRE7CJOM6V7WVo9K2JMeKZk1xVzBoXZch/q9+YTxvDRR2PrJzU2Rgl
    MxdaOoe2gq0m2TruMXJIfqxe80vxPif8VWAyPYrP4EZAjfLXXcpeNvY/hHo+qPxaEJN3DY
    y+9KYU+fBb2kGhSSnm4lUJSOPUFJH1zVA9tqV6vVMLLM9agzmVd4jfu+Js0ZQ4vIqcbPQl
    PKz0/DHTbN9uQX1/v+414oqb/SToqvsafIijbJdjVe3WrwQF8HoRQTyq+c4KTvNA5zt20n
    Dh1OW1TBdorBEazP1AZt72FBY7T2i6pyDpMNlPtYhZ8uv8av7hxol1qaMozRAxKpr+pOjT
    MphyUAouW6MBUjb1e5TIAxcdh5MS3/akX2oEVjH87rcrrz6r0k+IPWDoghT6gmd20aVHT0
    NV3f1BNgKSt5uEv3h9pDQMq6sv7zDlaDkoDDzNhkMd+XDAzi/FrfkemhefIQ
X-ME-Proxy: <xmx:gGcYa9GF6DgEoqQwk3RLMsbblf2gYrQ88cZ405w3aJ2CfLAw9Hz34A>
    <xmx:gGcYa2m1C18Wl9F40I4cjPzN3iUWubiOl70qIEJHNxMCraRYEN5NMg>
    <xmx:gGcYa6KAbwkr7n7wNx9C581T1M1DcQMTqfn7dQL77a1Xt3G3xPGfzQ>
    <xmx:gGcYa3ZaYlLeJUl_o9UUQoBJy1dSE0qpZifTuxLCiO7jmU8xnYuS-A>
    <xmx:gGcYa4Prvaj_KTrTVSwhmS0mvIxPnYu6ykB7g4NcBdpA8bjoUM-xocPx>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:32 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] procfs: drop parent lock for d_alloc_parallel() in iterate_shared()
Date: Wed,  9 Dec 2026 07:23:10 +1100
Message-ID: <20261208202401.4038405-8-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261208202401.4038405-1-neilb@ownmail.net>
References: <20261208202401.4038405-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

When procfs finds a name during iterate_shared() that isn't in the
dcache it *must* add it so that it can have a stable inode number to
report (inodes are only accessible via the dcache in procfs).

It uses d_alloc_parallel().  A planned change to locking will make it
unsafe to call d_alloc_parallel() while holding the directory lock.

Other filesystems which prime the dcache in iterate_shared() use
d_alloc_trylock() which is safe but can fail if it races with ->lookup.
As procfs cannot handle failure we need something different.

procfs doesn't *need* the parent to be locked.  There are no shared data
structures accessed that don't have their own locking.  So it is safe to
drop and re-take the parent lock.

So if it is not in the dcache, unlock the parent and use
lookup_noperm_unlocked() to find child dentry with a call to ->lookup.

By doing this, procfs effectively delegates locking decisions to
lookup_noperm_unlocked(), which will be changed when the planned locking
changes happen.

A consequence of this is that when a child isn't in the dcache, more
work is done.  ->lookup has to parse the name and find the details -
details which proc_fill_cache or proc_sys_fill_cache already have.
This should be a modest cost, and after the locking changes are made we
could restore the current behaviour if needed.

Other code that drops and retakes the lock in iterate_shared() needs to
be careful to check S_DEAD which could be set while the lock is
dropped.  This is not needed in procfs as the flag is never set.

Note that in the case of an error from lookup_noperm_unlocked(),
proc_fill_cache() will return the name with inaccurate ino/type details
while proc_sys_fill_cache will above the readdir.  This is a
pre-existing difference of long standing which I have chosen to leave
as-is.  I doubt it is of any consequence.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/proc/base.c        | 28 +++++++++-------------------
 fs/proc/proc_sysctl.c | 38 ++++++++++++--------------------------
 2 files changed, 21 insertions(+), 45 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..5cf9e73cc6c8 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2107,28 +2107,18 @@ bool proc_fill_cache(struct file *file, struct dir_context *ctx,
 	ino_t ino = 1;
 
 	child = try_lookup_noperm(&qname, dir);
+	if (!child) {
+		inode_unlock_shared(dir->d_inode);
+		child = lookup_noperm_unlocked(&qname, dir);
+		inode_lock_shared(dir->d_inode);
+	}
 	if (IS_ERR(child))
 		goto end_instantiate;
-
-	if (!child) {
-		child = d_alloc_parallel(dir, &qname);
-		if (IS_ERR(child))
-			goto end_instantiate;
-		if (d_in_lookup(child)) {
-			struct dentry *res;
-			res = instantiate(child, task, ptr);
-			d_lookup_done(child);
-			if (unlikely(res)) {
-				dput(child);
-				child = res;
-				if (IS_ERR(child))
-					goto end_instantiate;
-			}
-		}
+	if (d_really_is_positive(child)) {
+		inode = d_inode(child);
+		ino = inode->i_ino;
+		type = inode->i_mode >> 12;
 	}
-	inode = d_inode(child);
-	ino = inode->i_ino;
-	type = inode->i_mode >> 12;
 	dput(child);
 end_instantiate:
 	return dir_emit(ctx, name, len, ino, type);
diff --git a/fs/proc/proc_sysctl.c b/fs/proc/proc_sysctl.c
index eeebf813668e..688d5895864a 100644
--- a/fs/proc/proc_sysctl.c
+++ b/fs/proc/proc_sysctl.c
@@ -689,34 +689,20 @@ static bool proc_sys_fill_cache(struct file *file,
 	ino_t ino = 0;
 	unsigned type = DT_UNKNOWN;
 
-	qname.name = table->procname;
-	qname.len  = strlen(table->procname);
-	qname.hash = full_name_hash(dir, qname.name, qname.len);
-
-	child = d_lookup(dir, &qname);
+	qname = QSTR(table->procname);
+	child = try_lookup_noperm(&qname, dir);
 	if (!child) {
-		child = d_alloc_parallel(dir, &qname);
-		if (IS_ERR(child))
-			return false;
-		if (d_in_lookup(child)) {
-			struct dentry *res;
-			inode = proc_sys_make_inode(dir->d_sb, head, table);
-			res = d_splice_alias_ops(inode, child,
-						 &proc_sys_dentry_operations);
-			d_lookup_done(child);
-			if (unlikely(res)) {
-				dput(child);
-
-				if (IS_ERR(res))
-					return false;
-
-				child = res;
-			}
-		}
+		inode_unlock_shared(dir->d_inode);
+		child = lookup_noperm_unlocked(&qname, dir);
+		inode_lock_shared(dir->d_inode);
+	}
+	if (IS_ERR(child))
+		return false;
+	if (d_really_is_positive(child)) {
+		inode = d_inode(child);
+		ino  = inode->i_ino;
+		type = inode->i_mode >> 12;
 	}
-	inode = d_inode(child);
-	ino  = inode->i_ino;
-	type = inode->i_mode >> 12;
 	dput(child);
 	return dir_emit(ctx, qname.name, qname.len, ino, type);
 }
-- 
2.50.0.107.gf914562f5916.dirty

