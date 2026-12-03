Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316329;
	b=07hG6cn/UvadU43n6WbrTbNN9rNJ6kAKc02jUm9QHb/XesC+OITKKj7l7zFmMnKGG0dr
	 gOf74+p3inaWKbqxUMUetc7IrfF3DzA19lNP2eHd5ecqmGt+AqIOKtAAETWT8TBkiL0jA
	 +asYz9eRjypLkMXDdPZV8991kq2oA6fUy3WKfPsuR9+vj6kwyydjFabOHb+tFsDJ/a7Lj
	 1QmVeGbbA0poqrTYSh+NvOynA4uM2CAx4z+gKrvhzmErPokBSfSpbNxKn+AYZgfXgCXqs
	 eu1b7LFqz/k8rQUI3kv7j1S6TmmMU3pa5YtGsoxI3u4MlyGeeKDpQ9zLCS037zPVHwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316329;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FImlbgw5nkVOwaF1zF5bH7pm1qS237fBiGwVSCtwpDs=;
	b=dOfwJdCXf7hkq0H91sfFEqvnQmeEdJycc+d5bz2ocs1jy42hMPNPr20MlLkQSb5Ke8mY
	 EE2zzEAl5gypIC7XO4RcVNV3hg+bSZuJ23rwZURlzgId7rQ+z2h/NeBHfop1MvhcXNVNS
	 sg/n2J7rzibw4t1jr/vK2w3nLKwCgLZ/9EpmtQE92gBvJk9iTFfsTV8N2FtqQjpIQFgHs
	 99TftatMRo/MsCq0Vn1X1GqFEjANilxYN6VwVnrJolgWM5IZ4AUb9pFU317f5D/Aj3Lao
	 8fh7mUgZgUVaVq51OdN8ALXEr30Rvfv4LHzl5WTvJzO5aY1zjLPM3Upac14oIbYQqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eaqqWWEl;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=hqU+7ond;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ACA606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63ACA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eaqqWWEl;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=hqU+7ond
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316321;
	bh=LEpq5TZGOGf8oSULO8Xtba6BZKbMbUUnVTLnJdI29WY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=eaqqWWElEKN4HhaWUDU0MYuG35eatMTkqpWlkc9P6L971SPjDKQXox9o2EC7WiEYk
	 eZ3cTagjWqrMx0h1QeZsB5ZOWUSEkS8c5aSpf48E6aVgTPpMFFlhDzC4ZgW3bNFqix
	 PeCG0uKGsscrWQcgwclJQUjr/cceTTSuK3eVDQM8oM1q5pGIlnXey5lq6F+2OJMZhT
	 SEJ/CVWo+twbOTLUQQOSb8oloI54QXMNMGzAFdOm+rWkylSVPKGM6lTDQXe1i0qMhn
	 3BfaBs0/3hBL4CiFQ5TqE/b04Tbix2t+K9qpLvGVfM9pg0DwrCB86wzXvRE5Rmwp6D
	 FDLPzIcAHbGgw==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id YvHz0EC-RZKtLBgDied9yg
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:45:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316321; bh=LEpq5TZGOGf8oSULO8Xtba6BZKbMbUUnVTLnJdI29WY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=hqU+7ondwUYGX21t16sZuOSTElJtM9XF3tnAoetZsZNy2B2Om1L4CCicuVGC9+EEV
	 G9SAz0k4Rww5nNi2jJvx0HFy+/KbdbgI22385r/DKeYHraQUcz/yyTBtQHNS3ofmK0
	 YwIb76EQEwryNp/3eUj6BeLuZJWYP0zLrhwNkLGvOyMox0bkpB0UZHbG2cCTmrIl63
	 A+DvCDTXvklHSbaUAGAb5cuDDqTQs0HcaoMSezyU0+0zqhlVIkegUHqFjQydaWDJSd
	 bxUDCevnXk8VpFblbX96JXPWnZUmFT5tz3RfOko413huNQQJqwlzfPrwnfV7Fa90/P
	 Q1tzyVG6qrAWw==
X-Session-ID: GmE0UpAaSMSWMBzA7xyHYA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZY/KoMlFqJZ+HmwKovq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id GmE0UpAaSMSWMBzA7xyHYA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:45:21 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] cgroup/cpuset: reject local partitions that overlap remote CPUs
Date: Fri,  4 Dec 2026 01:45:20 +0900
Message-ID: <179611520879.292090.13931935686523381061@skku.edu>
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

An invalid local partition can have a remote descendant whose CPUs come
from the top cpuset.  When the local partition is made valid again,
update_parent_effective_cpumask() derives its CPUs from the parent's
effective_xcpus.  That mask includes CPUs assigned to remote partitions,
unlike the parent's effective_cpus mask.

The code warns when the active CPUs are not available from the parent,
but then continues and marks the local partition valid.  This lets the
local partition and its remote descendant own the same CPU:

  WARNING: kernel/cgroup/cpuset.c:2057 at update_parent_effective_cpumask
  RIP: update_parent_effective_cpumask (kernel/cgroup/cpuset.c:2057)
  Call Trace:
   cpuset_write_resmask (kernel/cgroup/cpuset.c:2622)
   cgroup_file_write (kernel/cgroup/cgroup.c:4426)
   kernfs_fop_write_iter (fs/kernfs/file.c:345)
   vfs_write (fs/read_write.c:575)

The same condition is possible when a member cpuset containing a remote
partition is enabled as a local partition.  Reject both operations with
PERR_NOCPUS instead of installing overlapping partition ownership.

Fixes: 181c8e091aae ("cgroup/cpuset: Introduce remote partition")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer creates a cgroup2
local partition and a remote descendant, invalidates the local
partition, lets the remote partition take its CPU, and then attempts to
recover the local partition through cpuset.cpus.exclusive.  Without the
patch both partitions become owners of the CPU and the kernel warns.
With the patch recovery remains invalid with PERR_NOCPUS and no warning
occurs.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
against the cgroup for-next tree at 7e16ab5a117a.

 kernel/cgroup/cpuset.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 3e0ed61f3a88..236bb8f47bc1 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2016,7 +2016,8 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		 * Warn if it is not the case.
 		 */
 		cpumask_and(tmp->new_cpus, tmp->delmask, cpu_active_mask);
-		WARN_ON_ONCE(!cpumask_subset(tmp->new_cpus, parent->effective_cpus));
+		if (!cpumask_subset(tmp->new_cpus, parent->effective_cpus))
+			return PERR_NOCPUS;
 		deleting = true;
 	} else if (cmd == partcmd_disable) {
 		/*
@@ -2082,7 +2083,11 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		 */
 		if (deleting) {
 			cpumask_and(tmp->new_cpus, tmp->delmask, cpu_active_mask);
-			WARN_ON_ONCE(!cpumask_subset(tmp->new_cpus, parent->effective_cpus));
+			if (!cpumask_subset(tmp->new_cpus,
+					    parent->effective_cpus)) {
+				part_error = PERR_NOCPUS;
+				deleting = false;
+			}
 		}
 	} else {
 		/*
-- 
2.43.0

