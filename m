Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243689;
	b=xVVkNs+twRvbpT5vHbjpK6B1VBrWnKMZiqL28wjOO2MrBq0qQyy/c2/sVQR3AtGyrjzu
	 NCjzzB+vDam7+VpCnvqly9T0r522DsXKrBpesbhBtaJfNJSNiRh0zaiJjSsfmjbTHViKC
	 7xzqzjE876w4ouJXFDGL6cs6McR8RlTIrkM6WiygpxAibdYqulRZ9DL7hoyo519eQne6s
	 9u71ZdLpIyq/Vn5O/+g7ZNbR/9zdgvbv2wMNt9gITj6BBGRSfYJWOuUsGdTntNE/gJ6lH
	 9V1jnBqKgPs2ylMbZCD0crWR3Fb2kBHpGcrECujgJW2GtOdDFUd8UXQ03HxwEr308Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
	b=Q1FQDnx2Y/d4jwvZfHUfNyI+ldyiFgZJKvZDRmXUJyfm8CBWYwymT2vFBc3WwoQjsnDC
	 xmDq6A643J0lhELp8RPtyNKM0SV8BhIFNZ80xnuib+iUTJgqS4ne431uZhcwIMirhcuAP
	 r5PFKEQFQVAr/qjyorT4ka9a4tKAFTRP//Ai5JsBgr0l6iGtbo2mowjHDkKq/3IlOICxK
	 Rt6Khv7RXH9xgrt9AEHuxlnJO+ydAbgJPXmoKhKCt5jF3fS90/Siy3mfVnu9/0Jm9xzLq
	 rcCF0zL5J8/bXkyLTdLzii6bVoxtzuSe9eTMlAcA+dpOA6tIwgBTQz1p3zUqEjo5Ddg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbERgMbK;
	arc=none smtp.remote-ip=74.125.229.138
Received: from mail-dl2-f10.google.com (mail-dl2-f10.google.com [74.125.229.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDA3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BDA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbERgMbK
Received: by mail-dl2-f10.google.com with SMTP id a92af1059eb24-1b56273f6d0so963273c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243687; x=1798848487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
        b=sbERgMbKETW428qR0EcVlPnWPtY0IUkET3BEE5J8ITqeHFMNUUXqTfn9lHMX8WYkwj
         oYBPczbd1NQlyrCiQPgqbNpMotnLGSxOLHX+sZTHBEJCL9NoB60lt0VnMsH7POLamaZB
         5F42LLEoLgKAfdjlUY4m7O6yaZcvNOB4afXL9N5McG/Z5SHHhO7vtSRIBoOK0EBsr0ft
         G96K9atvPNp0x7EF3Y6xF6D/286toM9+b24gI3bsOH+CankiQufUCxQq2D1tdQsUbUTS
         O3eD59kLQbBNpA54z8PspXIJU75OhIZoXQs9c2ZVmG6tSIz1Nyt9YlmOL6B5qsWGUQlP
         uhfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243687; x=1798848487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3gwZq5KHtokE9i4dQmHFY3V7LwX79n1aE9umiuzmLo=;
        b=XBxnJIyzm8pRzDRQQyb/ZLr8tTh2XzyzbR2L93+yBUu1UylAjZGAf2Tcw03iJJ6KFj
         t7ekEYECbW1NN+F7t2lsqPaywk5xgq//ZB2yTy0SnMqaTEdFvNtxfsy7hRrhI+sGp76z
         Zpby4As6AzpjsFgFVD/XORz2BkI5vGoN26kQibKhb+Sc18n7JkQf1M187j9PgzRqXafo
         2iI211aj4R1F5UmIE1q7g7IR2pvV/HiIHswh189uRnJt3x9/ePZsh/DsomSWjPqIcK34
         Okk5jr2pOLbVFu5A1K96qHo2Srv901Yy775hEvw5uIWHzzv+k8rYQkYIWcRCYYH2mUYi
         1cSQ==
X-Forwarded-Encrypted: i=1; AL+hErEmCNxhYMOsnxs/Y+/J0CPJNmhkEYDi0U7F8PqrXU6C5hNF6NPI5z+IpDyuuSPcKsXq2ZYyXK7lWQ6rijs=@vger.kernel.org
X-Gm-Message-State: AB4q+uELCBkowjjXULo9TIs4LDgHikvyK3PhjB+ynETC74ejt25WC0QP
	rcQGVXPlSGokXDuJ8NRD++r//3LHxf/3xAn6XlCAdxyNzh/GO24OfntM
X-Gm-Gg: AZFdTZeH4/8eNn31ZV30RLNCux+l9WboDBxRSTYQ+t6ScKvGjT7tKOf9BjDEr25T84x
	HxOrlj8ahmy7migVs011gntBqBzvpxMUHVeTEFkgh7gDJU+VQoiSLtdK1CPIq/Up01o6KxJjtbN
	NhmtKfaNjyk8pDD1lYQVS4rxRc1dWe6mtU5kDiYfLMWSlO7XSo18NT20nh7Tv4txUNEY1voX0RK
	CgaPSTl74+apv8JvzXSqwimz9p/n6gQyEuQ0GJ2AhJy6ikWg+G+tbUA/2eY8nofebljEA+MA9U9
	yVEVRmJgwLhUVPdLtu6li5/P2Ile6tjmuUFsoWkg8TWeK91jVKO4S3fnkN922AmyV55rojzM+lc
	9OvSJTfzofdrLqrsqXmwuValz7M4CGbkUi6xVrnBi+ZtrZesimnmPT55wa1fNkCrPFlGHDiLXdE
	089eEfduzs4Cjq6RPefDClMhf2jqJbYDJaayTVsYAe8wcOn0DKYkRn2U+6e6SCC0poQ77g8bRGI
	qF1KrsfhTk7UORzmkf/CZ5MgNjLvRL/sEv2XZ0fUCQQd3RZNFDeeqei/vCVwXHXimL1ee4DEGPG
	3h3J4Zm4pG/1xnAwOSPPRtQ6psS0Bp5g7q5oG4Es/s3LGxjI3RlTxuBbcXy5Ak1/qooelhHODjP
	oUCZdX2t86f6TNj5bKSyXJJbmTtsUUF2s+gisDPiNHmBSXy89pk/dr4pYm7MZtCYfBuAV40jAcU
	+foEB87fwwaE+oqW1g5ZQ=
X-Received: by 2002:a05:7300:2d07:b0:38d:1577:6877 with SMTP id 5a478bee46e88-38d15778dfamr11847833eec.12.1798243687437;
        Fri, 25 Dec 2026 16:08:07 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm28231361eec.28.2026.12.25.16.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:08:07 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>
Cc: Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH] tee: qcomtee: user: reject a response to a release request
Date: Sat, 26 Dec 2026 00:07:50 +0000
Message-ID: <20261226000750.58504-1-dennylin0707@gmail.com>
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

To fix this, return -EINVAL for a release request and leave it in the
queue, so that the supplicant can still receive it.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 drivers/tee/qcomtee/user_obj.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/tee/qcomtee/user_obj.c b/drivers/tee/qcomtee/user_obj.c
index ff424fc364b5..e5efd8a6afb6 100644
--- a/drivers/tee/qcomtee/user_obj.c
+++ b/drivers/tee/qcomtee/user_obj.c
@@ -671,6 +671,11 @@ int qcomtee_user_object_submit(struct tee_context *ctx,
 	/* See comments for reqs_lock in qcomtee_user_object_select(). */
 	guard(mutex)(&ctxdata->reqs_lock);
 
+	/* RELEASE does not require any response. */
+	ureq = idr_find(&ctxdata->reqs_idr, req_id);
+	if (ureq && ureq->op == QCOMTEE_MSG_OBJECT_OP_RELEASE)
+		return -EINVAL;
+
 	ureq = ureq_dequeue(ctxdata, req_id);
 	if (!ureq)
 		return -EINVAL;
-- 
2.43.0

