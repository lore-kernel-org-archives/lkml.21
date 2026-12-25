Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208585;
	b=hvTCNPfNaWLbtjPzfDXtx6T+TUoEJDoTZl4yUPj+AWwESyFDDG5J6GtQ2kSP4tuh+LAe
	 k2Mi+uT+L8+KqMiR4KpH+NZiiz1+iaIZNMiWXWfM5FM5L3nopIcxkKkpRXEw2/HXdXRNf
	 kCLx++LpJZJ9P2rMbBW8yFsYdL8GcnQpeuSm8NjxNdiSr5tU4izXAj5wmDTDPUKodq+MF
	 k2QVjmOhlrOv1/u7SXDwJ9C6ljhf36JIf2B7UikN7mtP9gazZP9ZkbHol4W/DMTolJ97I
	 cHd77jljQA0l0ZL623cZget5TjUvWdVzT7Kv8AxH0OeTqr4Aj6dzYobgpakUBI7ConA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4PUZbcNtcOGVQ3+kApO4f52C2pyrvrirGX23xwQ3DOY=;
	b=Ije5Bs18sP1TsBsEa8MBhT1v/qjW5kQtor0naP8S3JKPrKFQ78dPQK+Rr0PVmtjVuies
	 omwxNxHeTBCrFY7GaYvOK2KUVyFV4SgGXuW1VqqXa9bMysk25UpkawOmyRk5PZlN3CY5a
	 DYcIROHdeLxvUr4kbD30QVfk+A+5EMjj8AZh1z/soaNk8b07Vk/0KVlnRznxXAOSv1xwu
	 cVuOxhBk+vbTMjUzU6OAIvObOq5GbvwVg6msmzxsKCJF/Ta67vb2r87epKp99tstP+3gx
	 CZXd+LQegxRhi5IakBXjUUC4OGm5fK8oVvzL9Jwr7jFC8BStSzO4Nmqr6h7teekJ8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpSh36Z4;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F5F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F5F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RpSh36Z4
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1cfa04e6ffbso182761c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798208584; x=1798813384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4PUZbcNtcOGVQ3+kApO4f52C2pyrvrirGX23xwQ3DOY=;
        b=RpSh36Z4Mn7jqf1Q7cF0xbF3YPFdS2ARNFn/x6BTNVvWvzt7WB4+c+07kgI/2lAKqJ
         yNYsGmmBgL4Yly8pMhmmvCh57v2nk1XJRQ1ilviXF/S5NedXPAYWMXym0rru0+eAXBYn
         PprdLHbJ83TRrtRK9SoxzMjnIVdeNAvgZUDXamjr7lrNtWcWrcFWY+c1hc3KKWIBLbTg
         Uwa8AJvWBF+VxOxvmFpyXXS5IRiu1ExgopOKCD2l+Ck2kPkQAPIrTR5mZxw3V7dic8YA
         65okx43scU3O3flG/0eODjOtSJQOZEaDCkTpcvkJvFVtlkqkXkhH7KiM4gswviUaUUY8
         xG0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208584; x=1798813384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PUZbcNtcOGVQ3+kApO4f52C2pyrvrirGX23xwQ3DOY=;
        b=a+PVtuwrCyZ9Ry4sczLrRUKWbgmIYY5r1RGWyS1/wzX7oDdJrsc3lZ8A6u3W+Ya65y
         1e0GbJXTIjOUc5qN5MY8s/0s+Jfx9ZAtsh+LhvNuh4sn/JmDOJ2//5dvusN3Nox+YhJL
         6g76v3SM9Xf5Ip3X50Mi3rf+5WmrZBYlQOST3j29qxYIFeeXAlZg8FK3cZ8o0xaQMxdD
         WJBLMsxXz6CJ67Qg7oUH7NToOa7N5xv2/XKaoVS/drDV2Rb2ENONejvovu8i4CuHK2BQ
         Ez664LuumV1PNM1WeNC5Q2XYW2XR0VWndTc1NlJwmoWocGqdasKf9FVpaUNQxAHAHPt+
         jX7g==
X-Forwarded-Encrypted: i=1; AL+hErGN6yOt6Ivhx2Up2N2aDWf88EJQOKkjtYWM91VZjpwcP9g82Pjowpq8kLghConuBsHfT+eMXbZxboTMffk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVsqFrh51LpLW6+bBfJFCVLE7tbUdE0Ndlk1Gb5+TQnh7/uA4L
	BUFnsJFThATeQi1aRWtX60S1EYwmvjoESYRJPazjt7l8jfNH5NWacOr0z8U9E55F7HiMVZcNPtU
	=
X-Gm-Gg: AZFdTZc5F+yqQiPb6FM2sR9yhzs6guBK73cKDZZlFbG6vGPMhlfw7rotSR486ZlrgXZ
	7WcPXnpxioOTv8wlchXu465RGTSDQFg/Yfm8puqN27tayayTn6Slg9EQA2MayJmn8q65VHLy1qP
	i70IIOx383H57yaLRP8T4qJvHTS6cgHSOaZA5ycUy/rcfdJXU7mQO+cXFQxw8J91SOvpQFy+n5G
	9MZCtPrcrSMrgFMDcNhZwfF9VWIu5N69tcu5VXelCMw/0eYSi9mzsytzldzDeDvSgdpoJXQr+V2
	Btb8aUFx2tpLIao7i08BT8pgFUy2TZ8esBgML9p6rekJyVcSrefAoWO4cJC215i9GZfE7EkzHQi
	bInfyj6F/Ktr70XK3lXMSoI7jz3WJu04/mHlHINBcP8cxl9XIKibX4EtFj+9BYrf4nCEIaWSpZM
	9Z9KKaYvPss3npA91dQ5xvBij8G5jJ4R9kRMC8DQnfN625FHtUzIA+CdNxwA0YIVpkfE/3DZ90y
	2GkOEzuvrD0Rq9e5Uh1CRPKsLT2GeLalGIIYjT/cVaHaIs53pfZZAtjWqy19Nz9csFf1uE9U41O
	sPwMBHeY3hbq/4oCx/afFw6UoaNbj5mnBnwyd2DpEiuKzii/aGGVTJemaN6gdQ==
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id 5a478bee46e88-38d08e2207fmr12304313eec.26.1798208584379;
        Fri, 25 Dec 2026 06:23:04 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm15475779eec.27.2026.12.25.06.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:23:03 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ceph: fix NULL pointer dereference in param_set_metrics()
Date: Fri, 25 Dec 2026 22:22:58 +0800
Message-ID: <20261225142258.3718783-1-flashhhhha@gmail.com>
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

create_fs_client() adds the new client to ceph_fsc_list, but fsc->mdsc
stays NULL until ceph_mdsc_init() is done.  If 0 is written to the
disable_send_metrics module parameter in between, param_set_metrics()
walks the list and uses the NULL mdsc of the client being mounted:

  BUG: KASAN: null-ptr-deref in queue_delayed_work_on+0xd3/0x160
  Write of size 8 at addr 0000000000000c28 by task metrics_race/300
  Call Trace:
   queue_delayed_work_on+0xd3/0x160
   param_set_metrics+0x14e/0x1e0
   param_attr_store+0x199/0x300
   module_attr_store+0x58/0x80
   sysfs_kf_write+0xf2/0x150
   kernfs_fop_write_iter+0x3a7/0x570
   vfs_write+0x6be/0x11d0
   ...

The oops leaves ceph_fsc_lock locked, so later ceph mounts spin on it.

Add the client to the list only after ceph_mdsc_init() has succeeded.
Taking ceph_fsc_lock there also makes sure that param_set_metrics()
sees the initialized delayed work.  No wakeup is lost, because sending
metrics needs an MDS session, and opening one schedules the work.

destroy_fs_client() still calls list_del() when ceph_mdsc_init() fails,
so initialize metric_wakeup in create_fs_client() to keep that valid
for a client that was never added.

Fixes: 18f473b384a6 ("ceph: periodically send perf metrics to MDSes")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on ceph-client testing 8b09d6b21963 in x86_64 QEMU guests with
KASAN.  There was no Ceph cluster, so every mount fails after its
timeout, and sending metrics to an MDS was not tested.

 - 8 threads mounting and 4 threads writing 0 to disable_send_metrics:
   the oops above within seconds without the patch, no report in two
   35-second runs with it (548 mounts);
 - writing 1, starting a mount and writing 0 while it waits for the
   monitor: the metrics work of that client still gets scheduled;
 - with ceph_mdsc_init() made to fail with -ENOMEM: mount returns the
   error and no report.

 fs/ceph/super.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..31b3a6375e18 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -934,9 +934,7 @@ static struct ceph_fs_client *create_fs_client(struct ceph_mount_options *fsopt,
 	hash_init(fsc->async_unlink_conflict);
 	spin_lock_init(&fsc->async_unlink_conflict_lock);
 
-	spin_lock(&ceph_fsc_lock);
-	list_add_tail(&fsc->metric_wakeup, &ceph_fsc_list);
-	spin_unlock(&ceph_fsc_lock);
+	INIT_LIST_HEAD(&fsc->metric_wakeup);
 
 	return fsc;
 
@@ -1402,6 +1400,11 @@ static int ceph_get_tree(struct fs_context *fc)
 	if (err < 0)
 		goto out;
 
+	/* param_set_metrics() uses fsc->mdsc of every client on the list */
+	spin_lock(&ceph_fsc_lock);
+	list_add_tail(&fsc->metric_wakeup, &ceph_fsc_list);
+	spin_unlock(&ceph_fsc_lock);
+
 	if (ceph_test_opt(fsc->client, NOSHARE))
 		compare_super = NULL;
 

base-commit: 8b09d6b219638e86a0f1a01e6035f742eb3c7a25
-- 
2.43.0

