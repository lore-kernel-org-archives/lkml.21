Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729438;
	b=1Crxkh3jIx61s3M+XuHggX1zBUy/grVdn/2Rm06jxwjS/CZKaDE9cHkdiB1rF+t/aLVp
	 6ptklWCoDxt7Ul68gzSx2xqAmIWa1hv9ew2uFGzqd9xgiXTMp/khvjVguwmIN1rsUrOL4
	 8RmGPo+xhUyquBxxn6UmQRPOv6xiT/yF0ALekOQHHytMwIBPHLLDTQOx4tGDgZl9fObPN
	 e3BjORyLUxxxyKYLKMngMKXDrNmHiSTUvarzlX/1jVVtA/V03B5268pgzxnQATdZwI+Fi
	 rUDA7HNlxd55jS7KGcJ6KUtdFzGRSsXPVxf6bzVylrB4Zr7TwTyIMru9/Qd1zgMZd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729438;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fZKgBh5hhooDqrGE0yG1ItfF3QZdjXiTNiAcwgMfaog=;
	b=hKCYqp+R2q46iU5WffgOCsW2R0RU0tqfNXuEI8d5suEEo195kbs+Y6s3f7MZW64d6ojf
	 nsU9unFMPslahPkco0jUXzYIlArEslxF4UHt1NETOjjdSlEx3fbGSJyG0Vy9r25OpWO34
	 qt/L3/Xw8e4gTaXcVhYuAJ/RyMVDyr2vxCZNooE1dQWqe4RIJ1gu2DqnhATpSokQw2uyO
	 oF2Xax9/OPXLPZcZbiisONcdJ1f93O5qbbLoFzaZxV5cJmiGPJU4ky+fEuhwUauoBMAC0
	 lemj1c9f60Li3Pr5+iYgYN35mGBvx8HJzJVBTF1D8UC0eVOgIRasZP+sYUs4kRMsRBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q3opMHrl;
	arc=none smtp.remote-ip=95.215.58.217
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F301606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F301606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Q3opMHrl
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0KAWJcPBIYgtZSd4zAKugGqEhXgVJ4L3X3bSrxtwOQc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796729435; v=1; x=1797334235;
 b=Q3opMHrlR0Qkb5IFB/2vOh1thowyt9EXX2wHljqC2hDeE+MT8q1mAJHsHKlOXFE1dFxtZhxU
 XVIo1Kmi98xueCTzrg/DezqHFprhRZ51aOtGjuy8g2iRfm3M9fGqarBGpLvtodkj9jRv8KxHHEw
 ELIkzOsT3rT9ahLDDBV/+iQo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cc8ab39278534964;
	Tue, 08 Dec 2026 11:30:33 +0000
X-Mizu-Trace-ID: cc8ab39278534964
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Waiman Long <longman@redhat.com>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Ridong Chen <ridong.chen@linux.dev>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guopeng Zhang <zhangguopeng@kylinos.cn>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH v8 09/14] cpuset: use partition_disable() for local partition disablement
Date: Tue,  8 Dec 2026 19:29:23 +0800
Message-Id: <20261208112928.753766-10-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208112928.753766-1-ridong.chen@linux.dev>
References: <20261208112928.753766-1-ridong.chen@linux.dev>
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

From: Ridong Chen <chenridong@xiaomi.com>

Replace the partcmd_disable handling of update_parent_effective_cpumask()
with partition_disable(), the same as for remote partition disablement.
partition_disable() gives the CPUs of a valid partition back to its
parent and propagates the change of the parent's effective_cpus to
the tasks and the other children of the parent.

An invalid partition has already given back its CPUs, so
update_prstate() only calls partition_disable() for a valid partition
and keeps setting the state of an invalid one itself.

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Reviewed-by: Guopeng Zhang <zhangguopeng@kylinos.cn>
---
 kernel/cgroup/cpuset.c | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 294642f7a4e0..dbc8bfe5646b 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -2181,18 +2181,7 @@ static int update_parent_effective_cpumask(struct cpuset *cs, int cmd,
 		nocpu = tasks_nocpu_error(parent, cs, tmp->delmask);
 	}
 
-	if (cmd == partcmd_disable) {
-		/*
-		 * May need to add cpus back to parent's effective_cpus
-		 * (and maybe removed from subpartitions_cpus/isolated_cpus)
-		 * for valid partition root.
-		 */
-		if (is_partition_valid(cs)) {
-			cpumask_copy(tmp->addmask, cs->effective_xcpus);
-			adding = true;
-		}
-		new_prs = PRS_MEMBER;
-	} else if (newmask) {
+	if (newmask) {
 		/*
 		 * Empty cpumask is not allowed
 		 */
@@ -3213,13 +3202,9 @@ static int update_prstate(struct cpuset *cs, int new_prs)
 	}
 
 	if (disable_partition) {
-		if (is_remote_partition(cs))
+		if (is_partition_valid(cs))
 			partition_disable(cs, err ? -new_prs : new_prs, err,
 					  &tmpmask);
-		else
-			update_parent_effective_cpumask(cs, partcmd_disable,
-							NULL, &tmpmask);
-
 		/*
 		 * Invalidation of child partitions will be done in
 		 * update_cpumasks_hier() below.
-- 
2.34.1

