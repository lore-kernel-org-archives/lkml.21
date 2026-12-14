Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236491;
	b=SBWNuuS8UC2Y06OPa90jiKgUGlly1xdsBMOtS+6U7j1VXLkOmVLr+hvns9A+P46XUxho
	 5JgsgjIzsmznamGnor21L0/jucOBvdvc3Nx4OqR7eT+lp+T52dDb/5Hakl1igo+4YILPM
	 7ccLkYmWWAtKadFDaMZFaOyK+ijFr9kio16LOGvM/OzKf5ERYkuKVAgBe40lOBb3apz+6
	 hQprcc8ikG7aB0iu/wp32O3uKmoR2SvKwwJJ6LksVyeqce31+lPRgMu560PgZWI6eAtDq
	 7CBi1h2G6xhIWu/9OP+qO56lgFxl/YmWL4dhPK0/gLRWBDwVAMOxmC1FcvSSw1JnJcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
	b=Zw0nnFQgWBED3BvhkmjOCPSeF+GYG0LNxdNowbn8rkZfifqVxZU1mqIjzWuUuzNwNjZM
	 o+wkEnYi44aUM0q8k1NFxrfkkbdjHPc2aaqYn/bixD/PFM4XFTACOELAJoJSCKzyhQpEI
	 C0bXNkEaXGaV0vO9vRhK1LAQXRsAt4EvJF8RLcY7MrVVX6qtx7yroEQx/IKlpGB7lDD0U
	 3GfVQqWvoIW/b2pKrkRHXfDnwz7PivgI0Di2j9f0kaiS4sAMmAGpaxp0GsTHqBaO9jEm3
	 1zSqRkGDfjKZqyw3u4rnt2Jo5UkuuqBun8gaL3Hz1yc8pVnFW9iwp3LlD7WSzQVpoGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p3CqOkz/";
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AE2606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AE2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3CqOkz/
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so1320410c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236490; x=1797841290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
        b=p3CqOkz/AOPeqHn97DVbcafrGyJPAJcm5ObBiwfEBc0+axsBWe+Fboh9oykwNNXkha
         L6w3CK/KnafTv1V9+Bw+GqTf/lhzQ4OEOrYfIE4wCL/phqO19Xghxu3jOQoGAVhI6Vmm
         3+BmSQqNoa/rzQxVRUjxBSCkHD1yEtUsIqsPWyyLcWpDhJNsWLg9NGVxqLATl4ow8Ivr
         8osa/+FxV+NEjYbxbviExKzdjPRJv1KGp8lfe98RfnyZs7slXXKSwwCEpBvYYWv85b3u
         tFiSlZfN44szLR7kENATMlhm0+LeIuDtZwY9EPP3jlX77zkjI9DqghszzeEvVqRpbhdY
         lPyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236490; x=1797841290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j71uP0PI1Wcu8uqaR9oDxwOy8SqVnTBBj9la0Pc/vOE=;
        b=ktxtQeLcaykyTV0rUu+rd7V+hX5F/Z6RSbc25NiKBiE4y5QwClHsCyBGkOGoMOrXuE
         B5C7MAqiTlM3z8d1lELEw4oqv7m1jhSXH9h9m6T3xhfHdTz6vKLI9d3VteyniuSlrPg4
         EoPPOux+N/+8b3rjT78oMNnHrzQ6vZCUG1ogO2v4MroC8BeVJTDkIY5qrFdsY2I4bzEu
         3SelHOXAt9loyqoS2kCNS5vGtjoYnNHMjVW0tjGmOQoEpHDAZRhsuEmuq8/KMWKZLGB/
         X4ripQy9G0COL5dBIUzb8biAwe79tBvm42oMLPmwr3aXqhJy/4ITqJD2SAPlQ8N1ORbD
         f6HQ==
X-Forwarded-Encrypted: i=1; AL+hErFr2wK1BZL/jYmUhLw2MbAKJWXkrD6+OiTMLpF+WjslYNrRYzbLSXXgnV1XPYmqcxGuncqVXw/gpVER8Rc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qPLJVSqy0Q3DhF7LjXj9tSpaoBrfwDwBNc0Ji6Ws5dg6SnFdH
	9pjqhOpY8afDJSjYqkL5AglqgjSBK+u8YeErlQE30EVaFwoHt+nMdFsW
X-Gm-Gg: AZFdTZcXab0vS95punTJfRFqPBmHyiKlcQsFwS+rSwTBBSfoEM/vx7BnNKfQ3f1JXFI
	Qv1QQ4IqdCMMSNFiAMloRV2GybskrU32dR3HcqFQI4MYIvhM3mRJU4h4+i/Z9AzNotbSWIfM6gf
	J4CyOTHeRGbp1qHZv4kyTMvoliPsw4USqmOMI53HKeUu2J2e+eC7B9KqCKZIJ1s0R7T8wurFec0
	gykWUP8qPRlgDhcDkXvcCmm6VvWllW37uZG/j3mAq8wZJaKgA5feB1lcogsldhIDQe+Roh1lTeo
	iEWntOX5gedtDQXqn0H3uf6CuuZrEXjgLFeJdC6PqiWthRms+QTrwdlzOrgEvRXvRS4cZjOgRho
	MV6ewzYapCieD/xBdsGCyPifNf+OZpIKIdbM8XWuwZ0VWSLVsEwsTtjueKKa/7Ix8/Pl/ksuZWe
	ZDzwZChFuezu6OQqsUkcIueKCChgyoTjJ/CaY0fRM/gdnAvZZwHsn0Q6VZYlLw33oAJvaPui4m+
	ZrcSsz34KzwqYlj0e0cdwYqQ+9qs9BPGGub5h0wNm8dxOJWrwhyPPR6z4gMEeH17SvOMVIQDdwd
	Gmp6QACTobRxkSB3DfzsyqMBD5ebBmNGQds4VJNNyQ==
X-Received: by 2002:a05:701b:4586:10b0:1b6:137f:e2d3 with SMTP id a92af1059eb24-1b6252f7d13mr4008762c88.41.1797236488354;
        Mon, 14 Dec 2026 00:21:28 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm20385037c88.10.2026.12.14.00.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:21:27 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] SUNRPC: fix out-of-bounds write in rpc_sysfs_xprt_dstaddr_show()
Date: Mon, 14 Dec 2026 16:21:21 +0800
Message-ID: <20261214082121.2819813-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

rpc_sysfs_xprt_dstaddr_store() keeps whatever is written to the dstaddr
file of a transport as its display address. It only stops at the first
newline, so up to PAGE_SIZE bytes are kept, whether or not rpc_pton()
can parse them. rpc_sysfs_xprt_dstaddr_show() then prints the string
with sprintf() into the PAGE_SIZE sysfs buffer. After a write of 4096
bytes, a read of the file writes the string, a newline and the
terminating NUL, two bytes past the end of the buffer:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0x74e/0x12a0
  Write of size 1 at addr ffff88810b50d000 by task dstaddr_test-st/303
  Call Trace:
   ...
   sprintf+0xcc/0x100
   rpc_sysfs_xprt_dstaddr_show+0x7a/0xe0
   kobj_attr_show+0x50/0x80
   sysfs_kf_seq_show+0x217/0x3f0
   seq_read_iter+0x508/0x12d0
   kernfs_fop_read_iter+0x407/0x570
   vfs_read+0x8dc/0xd00
   ...
  The buggy address belongs to the object at ffff88810b50c000
   which belongs to the cache kmalloc-cg-4k of size 4096

Use sysfs_emit(), which does not write past the end of the page.

The string is also read without rcu_read_lock(), although the store
side replaces it with rcu_assign_pointer() and frees the old one with
call_rcu(). Read it under the RCU read lock, which rpc_peeraddr2str()
also requires from its callers, so that a concurrent write cannot free
it while it is printed. Load the pointer with rcu_dereference_raw(),
as the store side does, since address_strings[] is not marked __rcu.

Fixes: 587bc7255d26 ("sunrpc: add dst_attr attributes to the sysfs xprt directory")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on mainline 09a36f3815fa in a QEMU x86_64 guest with KASAN,
lockdep and PROVE_RCU, with an NFSv4 mount left pending against a TCP
listener that never answers, so that its transport stays in sysfs:
- Before: writing 4096 bytes to dstaddr and reading it back gives the
  KASAN report above and the "OOB write or bad count" warning from
  sysfs_kf_seq_show().
- After: the read returns the first 4095 bytes and nothing is reported.
  Writing and reading back "127.0.0.1" works as before.
- 20 seconds of concurrent writes (a valid address and a 4000 byte
  string, alternately) and reads: no report. I did not reproduce the
  use-after-free on the unpatched kernel; that part comes from reading
  the code.

Limiting what the store side accepts would also avoid the overflow, but
would change which writes succeed. This patch leaves the store side
unchanged.

 net/sunrpc/sysfs.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sunrpc/sysfs.c b/net/sunrpc/sysfs.c
index e638b92b7ad1..36cfcc8ad72f 100644
--- a/net/sunrpc/sysfs.c
+++ b/net/sunrpc/sysfs.c
@@ -147,13 +147,17 @@ static ssize_t rpc_sysfs_xprt_dstaddr_show(struct kobject *kobj,
 					   char *buf)
 {
 	struct rpc_xprt *xprt = rpc_sysfs_xprt_kobj_get_xprt(kobj);
+	const char *addr;
 	ssize_t ret;
 
 	if (!xprt) {
 		ret = sprintf(buf, "<closed>\n");
 		goto out;
 	}
-	ret = sprintf(buf, "%s\n", xprt->address_strings[RPC_DISPLAY_ADDR]);
+	rcu_read_lock();
+	addr = rcu_dereference_raw(xprt->address_strings[RPC_DISPLAY_ADDR]);
+	ret = sysfs_emit(buf, "%s\n", addr);
+	rcu_read_unlock();
 	xprt_put(xprt);
 out:
 	return ret;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.43.0

