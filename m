Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632741;
	b=A0miSIYIAA2NQ7VY4ahaIcVRYkJVJGsqJWALyVEajDNGRW3whamRiRqi9+P76FScItwU
	 L9MWb2GgDwzL1hALwoO7sO1L8cClWNxUHKxjTkHanY3rgN6/Lj1PT0zfB2k5RqGZWlg3g
	 khDzwLWr47YE+tlbYwfwX6CBpCNd4bMq9R538APgx70HVGKWrLS2VApyE9+euiOY8Kde2
	 SV4uvf2eUCB2Wqwz8539/vc31Nv/pf8LFNGLEQRWeE3LPDeilteRcvBUqEK/e0VpALToQ
	 bz+2Ky4It09Bo1nRTkUG0DAdn5CrNi+QfYbznZikGofve42IUj6mENY1MgYn6o87x8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MSPgRDdFyDcmj2FqaDSYYuHEfU27lZ5pEK3yqrPIy5I=;
	b=VgKOslDgeRcsLXIdL+w0hAerofj/czaf7diEas4wL8yUegSdLJaIVuAMWi3vDgLgPJ8Z
	 knKy2hEeVT6dyZpHF1EI8UrGtWoQCWsUhkJlkHx4rucV/OKQFXfhaTybxm8eUtLKxmfAX
	 UWXxUwvldlBPzZ3C7O9di1B2uBRTqVZ542O5iZOp3pNtymVeVh2JfH8HfEOnpmWtY7Pud
	 3A75yihS55oSYu/24K0Rs2gCuCFyV7hlePXG6t57OOrp9MZq77dbFY7eDjEopFnp75VGn
	 BAEm+cGNCf03HuNTrGOxtEdb/7YW0GXut0b+fgOHUt02Ilqp/Qb7xsMr31Zz+B3ayhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUkOuD7z;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFCB606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFCB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUkOuD7z
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3bc1dd7bf43so1058373a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 04:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632741; x=1799237541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MSPgRDdFyDcmj2FqaDSYYuHEfU27lZ5pEK3yqrPIy5I=;
        b=cUkOuD7z/RpMZQxMo1qOxX14LSbnFNH26Jb/cddk0PsEtdt0s6iQDow1LZlo6taN3e
         FqyZ8v3RG7ZFMVQVbtd4mCJWWwdJqt0PCmGEMCpyiehNytcFAeOb3jjpszUQbP3dpSXf
         3Q7umeWKVKXQMtVqwMqIuN5VjwEnRgUw2EJIIdIngf7k9lL1LRbSkXDVs112ssMN5p9V
         9dE0W/uM+pyGyvyEF3RSFDGIx9yUxMYi8IFxNkCc8Ct2ye3rime6H4cjsr/hfUdiWLbb
         Ok2YjlBZuNZ+Gm/bLmd6eOZbwfz/KdkRpE3TEWpXZJ3Ig14Uv6ClLcPU09utxa2iAoJk
         K5QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632741; x=1799237541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MSPgRDdFyDcmj2FqaDSYYuHEfU27lZ5pEK3yqrPIy5I=;
        b=UL3DZkVtN6sw/yVa0AYyZeErVgeiCE3HCSgVi9SPaXETNsT0TZngIhx5o4oGFowdwo
         VAHD6lDrP8S+f1rpeuegg9bsIQqldeMNJLz7qarnMbKoAUhVgTpwHD7g8eFRhwI7Fv/L
         ub8CeC/ig6nNmtFM8qxcHmeuoZhSlWKrHOr/CrXpM+xsjAJOQvN83Js6s2pQUUc4iZXG
         wrxxWPjHiXUOWVDN03WF0kfdqo7bnsw7SYIMXLBQPpfCbo2+7CpHKvfL3HVIeDduEUwC
         TUwzRJ/Gcy5ofOg15OYn9ZEA4S0Vi6jjbd0dUKC84SlkrMHShOmZyxSuUxGLuwc6uNMn
         4/Zw==
X-Forwarded-Encrypted: i=1; AL+hErEut9D8uGMDezWwr+rd4OwTWgIfNXzAmIfYM2af07J+Y67d6FcbdSuc27wrq3wJCO//7MOh6MjqrRZMfIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPuABo+OQSgXwM7zcSQNjyOGU+wFA2fKSv2RQNDd4qFfYfYXe5
	ztCuYoT4DAz8yCNGs8pftctIm026iGM224k2QcuvXs7BQlaLux3H56hL
X-Gm-Gg: AZFdTZeOxHcqOmDXhTHLVXHJNmR/gakhlmvkUdqrsTB0pzhzgVy+VJg0ry09zosfF/W
	rBjD4n8mCHh8XHlwfIFh7uTEs4ze5n8wyYPhks8S7NSzoth95+ajLGCpAdUlMStWEhQmzmDh9rx
	NmgINtWW8Sl2ZKQ9WFDpp6nVp5vSI3ucVFbZqRpBIG+ZI3MBtlOkH7Q8s54YkBZ/dpbtb81NniD
	sqqssud0AxpWKVu/zzWQ6HXVm6yYc6AdsPL0VqIrhEk7XCayO+IqH3T3LfkgD9zTqG3lPxL+9z4
	jEp+Nbq4d7hi+P8JID0zNy/iOW6q51ii1MK3BIui1YqZQzB+5fJrO04ThXqPuD2WXTTG3TIhnws
	kDERXq10ezSk9o4nt20wQzuGScR4ppXFhgdliopT9/PTCvCnQcqom0NjB+L8q+mymbxTDLVDW/3
	gzM6XHflCFj09KvTuw3lk5MHsJGde8r7eAucicv5/yzPS+FNm5dqPGYE7bmIHMzhar6Ncc83095
	4hAwUaiKMuBBL+jo1v3yLzIoSHxmLAThLH+eZmQ8rsbfZJIXvWzrfES1Hgvejavk7/3po5iq7Yi
	i+Spp1MqFb/aZpIplTUwGoOhVAHSI9WLfiQ3NYKgNBopfdQUtsd9VWWMD+8vJ3H4g0LhjzFCi9K
	Ajm+dCiWlCxnCD108U7FPN9+hB0UbfPi5LLIjeHX0w158rzfEzF1GLZEH2poyKOPmG9ZeWIXeOz
	TqbMGi+tuBhZZlXWB5wwSwvd+3G4g8BMpKOspSfMW/E+RveNNkTTrneJQI/ZxAhREB
X-Received: by 2002:a17:90b:3a43:b0:3b3:c675:d923 with SMTP id 98e67ed59e1d1-3bbbb455566mr20812384a91.28.1798632740451;
        Wed, 30 Dec 2026 04:12:20 -0800 (PST)
Received: from localhost.localdomain (111-242-155-113.dynamic-ip.hinet.net. [111.242.155.113])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm54636383a91.13.2026.12.30.04.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:12:20 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v2] tee: qcomtee: user: reject a response to a release request
Date: Wed, 30 Dec 2026 12:11:48 +0000
Message-ID: <20261230121148.79656-1-dennylin0707@gmail.com>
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

qcomtee_user_object_release() queues a request to tell the supplicant that
an object has been released. No one waits for the response, so the
completion in this request is never initialized. However,
qcomtee_user_object_submit() only looks up the request by its ID and then
calls complete() on it. A supplicant that answers a release request with
TEE_IOC_SUPPL_SEND while it is still queued makes complete() use the
uninitialized completion, which crashes the kernel.

To fix this, only accept a response to a request in the
QCOMTEE_REQ_PROCESSING state, and dequeue a release request in
qcomtee_user_object_select() before dropping reqs_lock, so that
qcomtee_user_object_submit() never sees it in that state. A request that is
still queued now stays in the queue when the supplicant answers it, so that
the supplicant can still receive it.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Suggested-by: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- Check for QCOMTEE_REQ_PROCESSING in qcomtee_user_object_submit()
  instead of the release operation, and dequeue a release request before
  dropping reqs_lock in qcomtee_user_object_select() (Amirreza)
- Link to v1: https://lore.kernel.org/r/20261226000750.58504-1-dennylin0707@gmail.com

 drivers/tee/qcomtee/user_obj.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
index ff424fc364b5..9d5f338b3b45 100644
--- a/drivers/tee/qcomtee/user_obj.c
+++ b/drivers/tee/qcomtee/user_obj.c
@@ -619,8 +619,16 @@ int qcomtee_user_object_select(struct tee_context *ctx,
 			ret = qcomtee_cb_params_from_args(params, ureq->args,
 							  num_params, uaddr,
 							  size, ctx);
-			if (ret >= 0)
-				goto done_request;
+			if (ret >= 0) {
+				/* No one is waiting for the response. */
+				if (data->op == QCOMTEE_MSG_OBJECT_OP_RELEASE) {
+					ureq_dequeue(ctxdata, data->id);
+					kfree(ureq);
+				}
+
+				data->np = ret;
+				return 0;
+			}
 
 			/* Something is wrong with the request: */
 			ureq_dequeue(ctxdata, data->id);
@@ -637,18 +645,6 @@ int qcomtee_user_object_select(struct tee_context *ctx,
 		if (wait_for_completion_interruptible(&ctxdata->req_c))
 			return -ERESTARTSYS;
 	}
-
-done_request:
-	/* No one is waiting for the response. */
-	if (data->op == QCOMTEE_MSG_OBJECT_OP_RELEASE) {
-		scoped_guard(mutex, &ctxdata->reqs_lock)
-			ureq_dequeue(ctxdata, data->id);
-		kfree(ureq);
-	}
-
-	data->np = ret;
-
-	return 0;
 }
 
 /**
@@ -671,6 +667,10 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
 	/* See comments for reqs_lock in qcomtee_user_object_select(). */
 	guard(mutex)(&ctxdata->reqs_lock);
 
+	ureq = idr_find(&ctxdata->reqs_idr, req_id);
+	if (!ureq || ureq->state != QCOMTEE_REQ_PROCESSING)
+		return -EINVAL;
+
 	ureq = ureq_dequeue(ctxdata, req_id);
 	if (!ureq)
 		return -EINVAL;
-- 
2.43.0

