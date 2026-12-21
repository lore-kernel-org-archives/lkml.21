Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839572;
	b=suDJjeY2+t22ve/LnUv50uQkBpNLIxmVkNurZ8ibIayl+dD235T8VNFBtM6r+iekAuln
	 rFiuF3XgIZ+l7W9tyy3GRzVeMxKGgQhU/HTjWduxntkFHACRL7q4Vc88m77+/xGTNggQr
	 rv3Q55Nb5+L7wPGNyWTkRAQ+EcDNhr/4PrRazsRWxpjy4uWpRC9MRKQyYWSPLrhGhfUqh
	 J3UFpRfI/I7kgEhcLZDhnLzwEeCoLOXqBVmeZfmYTa99MhSHhcM66qChq0Jmo66Al1EA2
	 AXB3A6ffuww16TKWRWGWIWOOCHVFDQg/xuDq2UQ/rigIjf5dH9Qsqf4d8WRuFx3o5DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
	b=ehJPj2YaVrZjUcTeln+D7Zwj3kIxYJHVArjJ8lQhgVEpLKFCne3ctMHqhjifYLTdlMgO
	 Hs/NGLCszLnwzZv9VO/9RH5gDnZqOqY0hOx9+QOs4TseCKx9F2a5uq3KmmkEqMc8iuLy/
	 uhZvjIEAMjHLyTLzzswjrYt7R/8hwz1pr6jexBFlg79mFEUcrOJrUTXrLvCM+gae6ddhb
	 fpb90PMBMb/2PAmBjO2PJFmn7xfXxwqQ2RCpVF6Vg+F5D890+3E+RCLMdFr7oEsgThNeo
	 VRoW3usEFPtDqPK0p6zwjmRa0b5hWHHILxw/SmP2WgWYS3wGjUcO8Opq7reRV3zSldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=T6vutNnF;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E661606F8B1
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E661606F8B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=T6vutNnF
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so28693565e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839570; x=1798444370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
        b=T6vutNnFNKWFonxXXpdZQ+CUJEXfU/pj9mEQ82pc4TYJUtKIUMJ+uizUcErA6K6qE6
         rCl4hSqb8nmxcRwldDud5o6DyHtmZne2g65FQn3aqWyddGZiAquHEAA7E8OqEINrJafK
         VlWz9ya+O9SwTkssc92A9cDB7zVUEUCfWHCjE4JSB8R16FdyFNaZZjT3b7dUEHRd0qlP
         CB0tkzA0USiupMKmnWk/u7XjAp7Zw8UWVnTP4qH7ctOHCWhX8NdMMhD5QqFt7K5iBNxz
         ez5tR59wNJieM84bY0tEBvtXIObQuLZRLv7cCzDMMWjLxaCRLPS90SBZ91cu7SehG5IV
         rklg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839570; x=1798444370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YXQPWQ2UY8XMYFfB8qQp+T1Wy4PN5MRhsgzmeEPERMA=;
        b=N+8Z2yjp9O2xxXAYG8xYHsr7MPqX1w+Syl25GuPYx8DpjaSLXiaP1KO8DOsfzJqw7d
         snAIcPIFTljFy+BQuhpw4wuOQL4x/SYmutN7E+3kN9G3N9D3rPPrpEZTGRjwAUzXCzdv
         xP6CgJUrQdKnwbc7n83zNl4H+FySr2CkvRmtiHSUkB33ocv29KPAXq5nuGeg5z0aByGQ
         cyCHdCaOtVb27+y1D+4akeV3cieHzMqpndi2QLyLJMnTLUs/S6+eurX8U7cl5cK0cJSo
         mdNZqRPljoKXsCGV+SYNMx8OZ8ZmoVQCbcUK16wpiuGu/HYSpEfkznnwL3wqs9GT0rgT
         K87Q==
X-Forwarded-Encrypted: i=1; AL+hErH8jNILYA7psKSuZbve5rWRU1+uPYpHPhsxYQ3fMuPt/l8qRJHjwwAViGpXHzzi0wx8YBqZHjoopaNf7Wo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhQ6IBq8qhzOdZVZ9QlAsfDsh5h2EVdbTgJXaLfpwVDS8GHrFu
	WaWj5eZ7u3pjhvPi7UFUL/gkLf2YhdvofXoyqGaQmb31aiu8Veqv4As8hZplBGR3IMoLK8ohpuG
	Jcn8Psw4=
X-Gm-Gg: AZFdTZfup3HI59hDP1CXd6ZXFQ2CXcuN/9YDvKAmGoiU0vpz+3xk29pQaCC/o9/Bck4
	ThB0srHm0+1MpCuprfMHukbzYGysPj1AbMyUf2fXOscaUG1sc+kNQH+3W419EKwuakTh7eFLXvX
	+6b7APk/91r5EWrdx1+QvGmuIcjYjHbsJrim77a6O25AWGe9YN87SYLJU4fre8LejnatRK/Szp/
	oJtNACrO73qWxFr2LUTAgK6Hr7uYC/43iZMzU+mGA9kFHcCixuxNUUjIYyfT6leYXMmghfSvSmv
	Ap7q1oQf7ky+I/z93IXdF/g0PFjI38h9xavZ4F7SN6ktp2HaB0T6QjTQZD7KZFgepY6+UxWglOp
	t4PX2PbJXGi0cZtRZQEdHeUduSMfyR/rv7Mw8bpLTkdDK3TiI+f26Uw4GZXkoqsDUOvjsZWKmIR
	JzU0kGvdqCx8d67/apsij1bwdkUN0RlLd4XY8X3uOkQ/xqKd+30bMQGWW9J5RY88R3ci+ymfh3y
	UCzA8+FIqiVMkd/Aaq56S4zmBblV2WDRJ5vXPP/o1PTjdXsXhEgtLpGQfozWxlxymSa41gbnAqK
	tGZuH1voW6FC9oQgLrmeJHUeyfd0Wx9jRvsn2X275srsi0rDGekGSL6eK4A8nL4ejw3urdaHP/g
	pjvHIPXZ19FWXesMQtnjJtPhBROfc6yNRrJEr6DT3i4YgBLs9nw==
X-Received: by 2002:a05:600d:6506:10b0:4bd:a1f2:6145 with SMTP id 5b1f17b1804b1-4bdb253d2a6mr67274545e9.10.1797839570585;
        Sun, 20 Dec 2026 23:52:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:50 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap can't be exported
Date: Mon, 21 Dec 2026 08:51:40 +0100
Message-ID: <20261221075220.308494-36-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

If handle_cap_export() can't move the auth cap to the target (no
target, or its session can't be opened or was rejected), it removes
the cap anyway.  Dirty caps, cap flushes and capsnaps stay behind
with nothing to flush them: ceph_remove_cap() warns, the flushes are
never acked and their waiters hang, and the session teardown may hit
BUG_ON(!list_empty(&session->s_cap_flushing)).

Shut the inode down instead and report -EIO, also if only snapshot
state is lost.  Do it in the i_ceph_lock section that finds the cap,
so a concurrent IMPORT's auth cap isn't purged, and under s_mutex,
which ceph_kick_flushing_caps() holds to walk s_cap_flushing.

If allocating the target session or the placeholder cap fails and
dirty state would be lost, retry up to five times, 100 ms apart,
looking for a cap from the target again each time.  Don't warn if the
target rank is gone.

Fixes: 11df2dfb610d ("ceph: add imported caps when handling cap export message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/caps.c | 62 +++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index c25461042b3e..a367215bb8e0 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -11,6 +11,7 @@
 #include <linux/iversion.h>
 #include <linux/filelock.h>
 #include <linux/jiffies.h>
+#include <linux/delay.h>
 
 #include "super.h"
 #include "mds_client.h"
@@ -4484,6 +4485,21 @@ static bool handle_cap_trunc(struct inode *inode,
 	return queue_trunc;
 }
 
+/*
+ * Whether removing @cap, which can't be exported, would leave dirty
+ * state behind that nothing can flush.
+ */
+static bool __ceph_cap_strands_dirty(struct ceph_inode_info *ci,
+				     struct ceph_cap *cap)
+{
+	return cap == ci->i_auth_cap &&
+	       (ci->i_dirty_caps || !list_empty(&ci->i_cap_flush_list) ||
+		!list_empty(&ci->i_cap_snaps));
+}
+
+/* allocations for an EXPORT, before failing it for good */
+#define CEPH_EXPORT_ALLOC_TRIES 5
+
 /*
  * Handle EXPORT from MDS.  Cap is being migrated _from_ this mds to a
  * different one.  If we are the most recent migration we've seen (as
@@ -4506,6 +4522,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	int target, issued;
 	int mds = session->s_mds;
 	bool replaced;
+	bool shutdown = false, invalidate = false;
+	int iputs = 0, alloc_tries = 0;
 
 	if (ph) {
 		t_cap_id = le64_to_cpu(ph->cap_id);
@@ -4526,10 +4544,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	if (!cap || cap->cap_id != le64_to_cpu(ex->cap_id))
 		goto out_unlock;
 
-	if (target < 0) {
-		ceph_remove_cap(mdsc, cap, ci, false);
-		goto out_unlock;
-	}
+	if (target < 0)
+		goto lost;
 
 	/*
 	 * now we know we haven't received the cap import message yet
@@ -4566,7 +4582,7 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		}
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
-	} else if (tsession) {
+	} else if (tsession && new_cap) {
 		/* add placeholder for the export target */
 		int flag = (cap == ci->i_auth_cap) ? CEPH_CAP_FLAG_AUTH : 0;
 		tcap = new_cap;
@@ -4586,11 +4602,24 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 
 		ceph_remove_cap(mdsc, cap, ci, false);
 		goto out_unlock;
+	} else if (alloc_tries == CEPH_EXPORT_ALLOC_TRIES ||
+		   (alloc_tries && !__ceph_cap_strands_dirty(ci, cap))) {
+		/* retry only to save dirty state */
+		goto lost;
 	}
 
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
 	mutex_unlock(&session->s_mutex);
+	if (tsession) {
+		/* allocating the placeholder failed */
+		mutex_unlock(&tsession->s_mutex);
+		ceph_put_mds_session(tsession);
+		tsession = NULL;
+		goto alloc_failed;
+	}
+	if (alloc_tries)
+		msleep(100);
 
 open_target:
 	/* open target session */
@@ -4618,14 +4647,23 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 		new_cap = ceph_get_cap(mdsc, NULL);
 	} else if (ceph_sessions_torn_down(mdsc->fsc)) {
 		return;
+	} else if (PTR_ERR(tsession) == -ENOMEM) {
+		tsession = NULL;
+		goto alloc_failed;
 	} else {
-		WARN_ON(1);
+		/* e.g. the rank is gone */
 		tsession = NULL;
 		target = -1;
 		mutex_lock(&session->s_mutex);
 	}
 	goto retry;
 
+alloc_failed:
+	alloc_tries++;
+	/* a reply from the target may have added a cap meanwhile */
+	mutex_lock(&session->s_mutex);
+	goto retry;
+
 refused:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
@@ -4646,6 +4684,16 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	mutex_lock(&session->s_mutex);
 	goto retry;
 
+lost:
+	/* nothing can flush its dirty state any more */
+	if (__ceph_cap_strands_dirty(ci, cap)) {
+		mapping_set_error(inode->i_mapping, -EIO);
+		iputs = __ceph_inode_shutdown(inode, &invalidate);
+		shutdown = true;
+	} else {
+		ceph_remove_cap(mdsc, cap, ci, false);
+	}
+
 out_unlock:
 	spin_unlock(&ci->i_ceph_lock);
 	up_read(&mdsc->snap_rwsem);
@@ -4656,6 +4704,8 @@ static void handle_cap_export(struct inode *inode, struct ceph_mds_caps *ex,
 	}
 	if (new_cap)
 		ceph_put_cap(mdsc, new_cap);
+	if (shutdown)
+		ceph_inode_shutdown_finish(inode, iputs, invalidate);
 }
 
 /*
-- 
2.53.0

