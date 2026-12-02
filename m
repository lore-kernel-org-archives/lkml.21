Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187067;
	b=ERogLdUZuhguUnBZKg5UDw1gAl04zqTy3zYIf0/+RY/avVG0uDe6o0Xk2oBlXXg/bp0B
	 IpsDfGAOmXp1ayn6tJo0XmI3E5HGvU3h2pVkjwZCHqBKKbofEMeXd/kZ3ItkJ+HbcAU+j
	 K/vCQrxqrUC+eYxeXzolfdGeLr6wOBa0p/QYzH89IHWHUUY8n/C7hek3UIa0LI0g20xkx
	 3sIlTvLmv2iIlWaiUSF1tNbUIR1ZHZZGK9choMpxOcAk2fRphiYKU66zd8hay2nt/M5du
	 d+Df8nu96Tb8PyZFe7BXKP3hjbt0kwqylYh8npSIFlz+OGCiRNyvcILtVYpEPpRK3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187067;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Orig-IP:
	 X-Proofpoint-Spam-Details;
	bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2EqMDbpob4=;
	b=l/KceIHurGLFDT5BTgksbNyShxWSSeXpZtTlZazMHbZIW9QV0Ih11pSxOMkf1MrG3pAI
	 yGqvFCYFVLSX9VKcx5DwPqdrSpuPsEkiDWju6vPK20WmyjJ8p/2NfzJKYhzMbTpOzbLE0
	 7iBlnVoURX73sisgNMi86IoDS4Sw/RLVwzHXn5U82V3tAW8SvWltDyo++fNH/Rql0xVjn
	 1hMv4ZhjLT54KIkRfmCQ8h2zkJnTKnFaiD2j2tYRn55ZxaItOwH3J+IwPxZHmWrvd6bKG
	 vP5NpWNfrLiUmenq2VXc0as2xUK6Ae7SxPI7iTyYxKrrSnnM7knttzsVLyLfA8F9ILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nyu.edu;
	spf=pass smtp.mailfrom=nyu.edu;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=gleF0SlO;
	dkim=pass header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b="si/PXFzp";
	arc=none smtp.remote-ip=67.231.153.242
Received: from mx0b-00256a01.pphosted.com (mx0b-00256a01.pphosted.com [67.231.153.242])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C339B606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C339B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nyu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nyu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=20180315 header.b=gleF0SlO;
	dkim=pass (2048-bit key, unprotected) header.d=nyu.edu header.i=@nyu.edu header.a=rsa-sha256 header.s=nyu-googleapps1 header.b=si/PXFzp
Received: from pps.filterd (m0355791.ppops.net [127.0.0.1])
	by mx0b-00256a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NZ1rp439126
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 23:51:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nyu.edu; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=20180315; bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2Eq
	MDbpob4=; b=gleF0SlO3Qmq85+soPJO5Xz8ciSJrZ4EKvRkoJj07/hGxJJhk84x
	L+CZ+n/vKWkEZf77sNn6+91e7iSM9f+xHvbdsiWx0YPHyzYkpfk6enZv4AxjOii1
	9iLu+2Tz85HeIZl4kZUswmAI0xZuB9FPfxnpsYK1a1EuvqsljMVeAKCNqMB85mjE
	IjXOhGtlRVLrWG6bNsXHR3J5mzIC3pVK92i9FvnHJT3smmiiWdmGVrO+J1XFfe9f
	T4Jty5oKvKGheP8Uzu6t8gytLS7A+jtcBsvobA2hY7GLHx70NXc0VogACHrQbDik
	7Bw2xQ4BmW4BjU0bU0VNIohHJ3/KNzzfog==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0b-00256a01.pphosted.com (PPS) with ESMTPS id 4ja81q3gjk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:51:00 -0500 (EST)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cc3c32e15so150917551cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nyu.edu; s=nyu-googleapps1; t=1796187060; x=1796791860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2EqMDbpob4=;
        b=si/PXFzpSzEz91eKxWV5lQ5D5HDf7/fLsR+jhZu1frCGmiZx7aNzZcxeIDPEKi3YxP
         vAKtsss3a1Mb/n56t8FQ3Fte6mXXP+3bhcj6h0j17rwzhy8tO2yb0o61e2TqbF83N/Q1
         sjNPOdagtyb96n7t3MshYJSReD5rZVFBxC7Ul4FQ39LIc5XxuCOGi5zvbB2bVM4I2xF4
         j1AEcHMzyJMdJoQ9s23+gURzTFd+wkmHgeUIuB9R0pklaZJzUcgUCoBBVGTHb5FMJLIx
         fy9nOjnSHP9I7BC/N+oGy2IAaFObBTTf6WjSI3iPnowhhV5OZtKr9YSMYTpVuxU2D4Hv
         TnFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187060; x=1796791860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rCxsVb4LZ+bAGmLZk5t3iTGvn1Qr3wfS2EqMDbpob4=;
        b=yTUhv3uLXI/HV66l+MTNRJ1FiS09Mv5uGNXlmtRLfydxW4TkIexVzcl/fNP4bo4qrp
         L3KsTc1LM6SkBwh91u8UOs2FHDD+g/gbz6Mr8F0L/xDzYGk7tyLt0mv/jGg/XvcO4L83
         DR1GfO2exr7mpGa2ayhedBS5GdhOEwvgbiH72OSN22AQbIwWQ0DKDrLunsI6sAJzgSzi
         HAowT446y7B8cEoJgcBqd8AT38vEzyJOJju6OjAJ1HMVNWobuAVC5hxMq5StjFcF6NAh
         EdN0lecydcQzGYzXkSz4g6zqA36uo2cZyHA4BOkucGdXrpY/WoBDB54l7DfkAJZgbYIc
         jW9w==
X-Forwarded-Encrypted: i=1; AL+hErH/hJsu31ZhpY+ixYVrm2ZDQdErCnnkhTDZL/s2aTSIwmwMGpdvhgo2f3bLxT9gmF15hckgMdl+gMOFcHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HdcXBhWDhmIGxSHjcGeWDiU0tew9WuetVbsBZam8MUUWAesqG
	KR+Us4qP2gwxI2nU+CbRKknqQMVGJTIlq1FnD5OkCnhrlCJSiSKwreEOZ7c0XSdtrm0d2ID4mzB
	jbVyKRLerZ0xLbuhkZOmWSltT7P1xT/elnCUfpETweWBRBvs/y0ubdq8pXreVgcE=
X-Gm-Gg: AZFdTZcGXeODSEM3T3nZLngDBrQBx2rVKjUwDbiUIKW+IDLRcgBJJVAJuEBDOFZFVH+
	nat4mNrRvZPWzTCvyMK2H7dgW6SOe4nlo2YbwpxlV30tQhsC8RFp+9hjDTu9kdlZbh3COftS584
	Z6zlVhzytfD6sGUZgx9w//D/8iqdIG8AbdfQsD0hNfYYYfnligfjlRtsDYLNpci2Pzj4GYrmiIs
	FmQAKWuUJjlixseaG1GC3OLDYi2vM8hMnzAVLH5D1586qKoR1Zo8pK8A+wCmIKodsD/bz+//eH9
	FsopsH4c/NeyDCAQI5Mgt8nqiFODKUq08JFGcCS+UC+1z5iYABW/uNldAeMd2cs72HBCPVBbVjU
	sWyL9trE+X0U3sSyg2Yt2W21VBH7BZi9A1P1pKryNXgJzOnXVfVcmsAcOwar+n6BRdMMbBz7cub
	rodQL8gV8bVQ==
X-Received: by 2002:a05:620a:17aa:b0:93f:232f:658c with SMTP id af79cd13be357-949bab69207mr7651599785a.71.1796187059997;
        Tue, 01 Dec 2026 20:50:59 -0800 (PST)
X-Received: by 2002:a05:620a:17aa:b0:93f:232f:658c with SMTP id af79cd13be357-949bab69207mr7651597985a.71.1796187059436;
        Tue, 01 Dec 2026 20:50:59 -0800 (PST)
Received: from jerrythepro.nyu.edu (216-165-95-171.natpool.nyu.edu. [216.165.95.171])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0189dbcesm1945973685a.13.2026.12.01.20.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:50:59 -0800 (PST)
From: Kaho Jiang <kj2864@nyu.edu>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
        Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, co+408fcc361565713f@bugs.sh,
        Kaho Jiang <kj2864@nyu.edu>
Subject: [PATCH v5 1/2] ceph: Use unsigned types for snapshot split counts
Date: Tue,  1 Dec 2026 23:50:40 -0500
Message-ID: <20261202045041.130195-1-kj2864@nyu.edu>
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
X-Proofpoint-ORIG-GUID: XK6Y_l8MPvo-wfH_8UTPVvgJtfL6yKIY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfXygMYLLiT5Rag
 Y7/Tn0R7YYF3+QUZShs8NWlXeaJrqJc3gs5KbwjYpmgn6lj5xcxVt/aDx8uo9/3GVBDETxdhr3c
 tlyulfS4q/kKkXaphd3u3WHLxPRroMdgFsxJv0aHtWo9yIEJjrk5sXeLwONVDczBHetrrOObNsu
 iFJba2Gueh0NfzVe02aEfULHUG6m95mx64rLw+FBx2M4gcutkoozX6xoYG2AVMPWh89e1SomGo9
 ZfVsIAya1jemSA6OIUpmVEsIYsnxV+uNyViIrVwdqBI5IaGGQbfCefk0h2MePD7N4erVzfhWyEE
 eFHq6Yw40zkAjLDqVhk+zOVk5GP3CzOHlPojyjqjbD7xVxzxGve9rpeRtMpW5xkalqSDs6g+N+P
 Syk6I6tO8R8q5dPjOdBNCFKRREZleh8XU3WGrw1fnJpdvemXUJdFdbhFt+Ibs/J++kfokHh9MQQ
 MlQKsjRoHmWi7OXBcfQ==
X-Proofpoint-GUID: XK6Y_l8MPvo-wfH_8UTPVvgJtfL6yKIY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxOCBTYWx0ZWRfX8v4A1gseWPiH
 dK6iS1x+5cMv2aCV/wbEqDZ6mvyW5MHADoaKN+mE4uWt7I2Uqnqc5FwayjHy4KxoOvqEbtFEbPk
 MKShzDQ4qXcCFOC3JJx4rolHDEB3RxI=
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b0fa3b4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=KedNMhGAb3LEZ+tc39L0GQ==:17
 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=S0S_EcBMpFAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Se5WoFf3ZZRiLcel0nel:22 a=R6YzIN_bpWbBo3jmtC1i:22
 a=VwQbUJbxAAAA:8 a=09FrV-9A3yaSbjUTAGAA:9 a=dawVfQjAaf238kedN5IG:22
X-Orig-IP: 209.85.160.198
X-Proofpoint-Spam-Details: rule=outbound_bp_notspam policy=outbound_bp score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020018

ceph_handle_snap() stores the unsigned 32-bit split counts from the
message header in signed integers. Values with the high bit set become
negative and, on 64-bit systems, cause the subsequent pointer arithmetic
to move backwards before the message buffer.

BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace (fs/ceph/snap.c:815)
Read of size 8 at addr ffff888024f45478 by task kworker/1:3/2220
CPU: 1 UID: 0 PID: 2220 Comm: kworker/1:3 Not tainted 7.4.0-rc2-g7475ea8b5861 #1 PREEMPT(full)
Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: ceph-msgr ceph_con_workfn
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
 print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
 ceph_update_snap_trace (fs/ceph/snap.c:815)
 ceph_handle_snap (fs/ceph/snap.c:1057)
 __pfx_ceph_update_snap_trace (./include/linux/list.h:172)
 down_write (kernel/locking/rwsem.c:1350 kernel/locking/rwsem.c:1356 kernel/locking/rwsem.c:1632)
 __pfx_down_write (kernel/locking/rwsem.c:602)
 ceph_handle_snap (fs/ceph/snap.c:1158)
 mds_dispatch (fs/ceph/mds_client.c:7298)
 find_held_lock (kernel/locking/lockdep.c:5401)
 ceph_con_process_message (net/ceph/messenger.c:1413)
 ceph_con_process_message (net/ceph/messenger.c:1424)
 ceph_con_in_msg_alloc (net/ceph/messenger.c:2094)
 ceph_con_v1_try_read (net/ceph/messenger_v1.c:1434)
 ceph_con_workfn (net/ceph/messenger.c:1576)
 process_one_work (kernel/workqueue.c:3495)
 worker_thread (kernel/workqueue.c:3578 kernel/workqueue.c:3659)
 kthread (kernel/kthread.c:436)
 ret_from_fork (arch/x86/kernel/process.c:158)
 ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
 </TASK>
Kernel Offset: disabled

Use u32 for both counts and validate both split arrays against the
remaining message buffer before advancing the decode pointer. Use
size_mul() to detect multiplication overflow on 32-bit systems, and
ceph_decode_skip_n() for checked skips in the non-split branch.

Fixes: 963b61eb041e ("ceph: snapshot management")
Cc: stable@vger.kernel.org
Reported-by: co+408fcc361565713f@bugs.sh
Assisted-by: LLM
Signed-off-by: Kaho Jiang <kj2864@nyu.edu>
---
 fs/ceph/snap.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 54c022d1fd68..3a1b3beaacf5 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1039,7 +1039,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	void *p = msg->front.iov_base;
 	void *e = p + msg->front.iov_len;
 	struct ceph_mds_snap_head *h;
-	int num_split_inos, num_split_realms;
+	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
 	int i;
 	int locked_rwsem = 0;
@@ -1076,8 +1076,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * child.
 		 */
 		split_inos = p;
+		ceph_decode_need(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
 		p += sizeof(u64) * num_split_inos;
 		split_realms = p;
+		ceph_decode_need(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
 		p += sizeof(u64) * num_split_realms;
 		ceph_decode_need(&p, e, sizeof(*ri), bad);
 		/* we will peek at realm info here, but will _not_
@@ -1156,8 +1158,8 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * positioned at the start of realm info, as expected by
 		 * ceph_update_snap_trace().
 		 */
-		p += sizeof(u64) * num_split_inos;
-		p += sizeof(u64) * num_split_realms;
+		ceph_decode_skip_n(&p, e, size_mul(num_split_inos, sizeof(u64)), bad);
+		ceph_decode_skip_n(&p, e, size_mul(num_split_realms, sizeof(u64)), bad);
 	}
 
 	/*
-- 
2.43.0

