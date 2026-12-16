Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383055;
	b=nl8sm/9JiyCJborzdQG/EP1+TctDisJfjAa+FSVKYq/xSQinRqih+dqaHajcvGb62ADA
	 EKNwq40bjizPJiXSTLREyb49UIuLcA7LFrz3eWbjeHJbafHZzM+ovC52e4hVyLpmFxvih
	 EgoIZSTa3dlM5yd2u83yWXVZ6bsyNdGbCC+XVMOIfdZEnF9RkMFspHPpSIrVj5tHsg9hD
	 tRaSQdPeMswsQCiWX5czo1hcydLog2GClp9e6s21pCE12MXq7D2wZSky0kaXrN5xNgxkw
	 zMBJh5xpzxejNBhpGqcY51KmKdWRTZmNatsZl+AS6fiSfDEDtvvbkMBR1CcPLURB2BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=CycBGfYM6Lhy7Xm8NvHX3P3+vfNsXc9WQhmBEmF5NQ8=;
	b=z/x4Ys7r4LCKfaDCjRL+I1Mus06V2PYUS7n6sF/ypEuGdda4L9cMiiC/IGeV8onYtL19
	 +Hd3iToJKRs36grPQA1sWS5ZKXd3QOvek75bFbwEYTbNWlz5GL4RiSYiFzuVam4L1iK6G
	 /kJYpqyyGr0xBhIt/boratHAsz29fRA2UuaWm+Lb8cQ8amYqdOZjBsagbFlsG1CmPTUsU
	 xor9bBMTj3eBYvK88e8+QJQQJ7LRgZbRQ2a6dq9NVzSBi8Dof8/pDyhRq4zGCp8BZRC5A
	 +9LH+ZMZ9paDdBT24qXbrWRfBDzXXe9oSnnlrPqDlYc5IUJQJd3tDhKFN/9VfblbtnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="N9PlId/n";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EF7606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EF7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N9PlId/n
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71dfd94c078so1203761eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797383054; x=1797987854; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CycBGfYM6Lhy7Xm8NvHX3P3+vfNsXc9WQhmBEmF5NQ8=;
        b=N9PlId/n5qSziaEf15yg+gzqK1AqIsu+qP2g7UYAvlaHRGD5xvX54ugeevl+zRZY6b
         3ReDvwf0BWn4/HaqPTaBdo9u5UjY2cVb6EXec+5KLy1NYOYyZB9zlMt1KNjUJCmqe0lQ
         EEIkiFAsIYdNzdb7t1EJQ27MsUOlfuST8av3ugokzqystQOuw/Bzd/au44RB2fxWquqM
         5uxI31EjlI66KFysz6Xq263e7oEMlsBMQCMrNJ0ajBPYkKsnbpSPVmt5XiIXB3SWeKtg
         0cB3J+XE7+ERmjcFHmWY/vUqegnP7MbNkQkmGSE2G9yweqeOaTMBdMmDOo5fgKr+zvYQ
         /25A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383054; x=1797987854;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CycBGfYM6Lhy7Xm8NvHX3P3+vfNsXc9WQhmBEmF5NQ8=;
        b=Q8mojmLyKIXwJVCnTml4AkPnasLbEcyx/k82Ab/U46WnRsAIFuorHu3J+5gY2jLOJr
         kR9RxO3IRFY1QCMx1S0xdXDHNz+im3c9DhlO9YZLD/LbtfRVsK1hTKAYfUJpKOsjBYqH
         tm9P3TsKBUSi4ep76ICoYMsPDRR17NjfwZdswbSlCp+0gAv0N1vunziOitF8w8frT2to
         96fOT3B0eX1cwMmuPBYPtFn5YhKIOJMZymE2eIsgICq89G6FcVtaDuzvQvNdtYvRt/00
         f5TmMoRB5yzybpmkSHSeJAkzBXI3FSOl39LE04SaeNi4wd+YQM0BtCfxB4bLcyY9Msiv
         AlfQ==
X-Forwarded-Encrypted: i=1; AL+hErHFu14jvwB0GSx0SOL+HFyBXr9G+i2e9P2zQb/+ABO7hgDE11bZ/jBrafITlhVBd3/OLvBFxzlChguPQf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1tqKPVsoFfZ2IKuLsoYiTyPhrhwdKjyakbsHPWEwuAQIvxej9
	EkR6EqyztZIDH3VJxm1BMR++Ivj5WWMH3cYMr9UmZkuNbycd36BB1NqhIOi5zbqE8EyR4Quc4dG
	UvPEADF49ZYm3eQ==
X-Received: from iohd2-n1.prod.google.com ([2002:a05:6602:86c2:10b0:9c7:7732:c3c1])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:99b:b0:71b:436b:6f91 with SMTP id 006d021491bc7-71ff0432ae4mr558677eaf.40.1797383053896;
 Tue, 15 Dec 2026 17:04:13 -0800 (PST)
Date: Wed, 16 Dec 2026 01:04:11 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216010411.1220204-1-skhawaja@google.com>
Subject: [PATCH] liveupdate: Serialize the number of files using an FLB
From: Samiullah Khawaja <skhawaja@google.com>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>
Cc: David Matlack <dmatlack@google.com>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

The outgoing FLB refcount tracks both the number of preserved files that
depend on the FLB and the references taken with
liveupdate_flb_get_outgoing(). luo_flb_serialize() writes this refcount
as the file count for the next kernel, where it is dropped once per
finished file.

If a caller holds a liveupdate_flb_get_outgoing() reference when the FLBs
are serialized, the serialized count is higher than the number of files.
In the next kernel the count doesn't drop to zero after the last file is
finished, so the FLB finish callback never runs and the incoming FLB
object, its KHO memory and its module reference are leaked.

Track the FLB refcount and the number of preserved files separately. Only
the number of preserved files is passed to the next kernel. The refcount
is specific to the current kernel and is not serialized.

Fixes: 36882f339239 ("liveupdate: Reference count outgoing FLB data")
Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 include/linux/liveupdate.h  |  7 ++++++-
 kernel/liveupdate/luo_flb.c | 26 ++++++++++++++++++--------
 2 files changed, 24 insertions(+), 9 deletions(-)

diff --git a/include/linux/liveupdate.h b/include/linux/liveupdate.h
index f01e9ab68d99..b26b0a7a0d51 100644
--- a/include/linux/liveupdate.h
+++ b/include/linux/liveupdate.h
@@ -169,9 +169,13 @@ struct liveupdate_flb_ops {
 
 /*
  * struct luo_flb_private_state - Private FLB state structures.
- * @count:     The number of preserved files currently depending on this FLB.
+ * @count:     The number of preserved files currently depending on this FLB,
+ *             plus the references taken with liveupdate_flb_get_incoming() or
+ *             liveupdate_flb_get_outgoing().
  *             This is used to trigger the preserve/unpreserve/finish ops on the
  *             first/last file.
+ * @files:     The number of preserved files depending on this FLB. This is the
+ *             count passed to the next kernel.
  * @data:      The opaque u64 handle returned by .preserve() or passed to
  *             .retrieve().
  * @obj:       The live kernel object returned by .preserve() or .retrieve().
@@ -184,6 +188,7 @@ struct liveupdate_flb_ops {
  */
 struct luo_flb_private_state {
 	refcount_t count;
+	atomic_long_t files;
 	u64 data;
 	void *obj;
 	struct mutex lock;
diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
index cd715a7c1d99..4c497493aba7 100644
--- a/kernel/liveupdate/luo_flb.c
+++ b/kernel/liveupdate/luo_flb.c
@@ -128,6 +128,7 @@ static int luo_flb_file_preserve_one(struct liveupdate_flb *flb)
 		} else {
 			refcount_inc(&private->outgoing.count);
 		}
+		atomic_long_inc(&private->outgoing.files);
 	}
 
 	return 0;
@@ -155,6 +156,14 @@ void liveupdate_flb_put_outgoing(struct liveupdate_flb *flb)
 	}
 }
 
+static void luo_flb_file_unpreserve_one(struct liveupdate_flb *flb)
+{
+	struct luo_flb_private *private = luo_flb_get_private(flb);
+
+	atomic_long_dec(&private->outgoing.files);
+	liveupdate_flb_put_outgoing(flb);
+}
+
 static int luo_flb_retrieve_one(struct liveupdate_flb *flb)
 {
 	struct luo_flb_private *private = luo_flb_get_private(flb);
@@ -268,7 +277,7 @@ int luo_flb_file_preserve(struct liveupdate_file_handler *fh)
 
 exit_err:
 	list_for_each_entry_continue_reverse(iter, flb_list, list)
-		liveupdate_flb_put_outgoing(iter->flb);
+		luo_flb_file_unpreserve_one(iter->flb);
 	up_read(&luo_register_rwlock);
 
 	return err;
@@ -293,7 +302,7 @@ void luo_flb_file_unpreserve(struct liveupdate_file_handler *fh)
 
 	guard(rwsem_read)(&luo_register_rwlock);
 	list_for_each_entry_reverse(iter, flb_list, list)
-		liveupdate_flb_put_outgoing(iter->flb);
+		luo_flb_file_unpreserve_one(iter->flb);
 }
 
 /**
@@ -593,12 +602,13 @@ void __init luo_flb_setup_incoming(u64 flbs_pa)
  *
  * This function is called from the reboot path. It iterates through all
  * registered File-Lifecycle-Bound (FLB) objects. For each FLB that has been
- * preserved (i.e., its reference count is greater than zero), it writes its
+ * preserved (i.e., at least one preserved file depends on it), it writes its
  * metadata into the memory region designated for Kexec Handover.
  *
  * The serialized data includes the FLB's compatibility string, its opaque
- * data handle, and the final reference count. This allows the new kernel to
- * find the appropriate handler and reconstruct the FLB's state.
+ * data handle, and the number of preserved files depending on it. This allows
+ * the new kernel to find the appropriate handler and reconstruct the FLB's
+ * state.
  *
  * Context: Called from liveupdate_reboot() just before kho_finalize().
  */
@@ -611,13 +621,13 @@ void luo_flb_serialize(void)
 	guard(rwsem_read)(&luo_register_rwlock);
 	list_private_for_each_entry(gflb, &luo_flb_global.list, private.list) {
 		struct luo_flb_private *private = luo_flb_get_private(gflb);
-		long count = refcount_read(&private->outgoing.count);
+		long files = atomic_long_read(&private->outgoing.files);
 
-		if (count > 0) {
+		if (files > 0) {
 			strscpy(fh->ser[i].name, gflb->compatible,
 				sizeof(fh->ser[i].name));
 			fh->ser[i].data = private->outgoing.data;
-			fh->ser[i].count = count;
+			fh->ser[i].count = files;
 			i++;
 		}
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

