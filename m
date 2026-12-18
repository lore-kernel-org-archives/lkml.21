Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596741;
	b=A9bfLbpFbJwBkCx6afzQ5QIuJTpBCmTL0ErJu2Q6ytlLyh+Tqf6YGphwfbOeLEd3woLZ
	 ErC1fKyll3gNKWRX8zcDgCW4ezD8R9QN8vSGHPtTPZrZU8dLU2Rqs1QGI+0V5qrUfLn5f
	 PXXxv4FcD8bd5M2Y37TbgUxszlcC2aiJ4oRnIpswUJ9RkoHfTKXN7UvPfE/axS+TkL/7B
	 CSb62Jo7d5t1w6v0VFuiLPTBzjLRxyT4nbPv8dbGH6u7S1wD+zQyQcO4HPTjisfqo1pff
	 oCRFDbZSLEFH+kWKxScen9ofVxSUd8qrxMYu6jld+r8DdkO+n5+o33lp6+0OKnS7pLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
	b=vmrEMkzJM49LjYHSsVnmjvaY1Y+tBCCYPpZs0m7jn1Xm0r3r6n4xr9795kbGS8Ifgx/x
	 hlZ22VoI+MVmJtqnGhhJXhzRztQCKMYokj4+AmIswHVW/0K7Wn+1usGupOpMkYday8ZRq
	 Eeql5kukA6pm6I+q0cGCznF9u68jBAUnfCG9csb898RZkNX8HPOOUabFG+N7Gl1xhNbHH
	 f7MEN8UENbRX7InVV7EUA+dO1IsZ/Ikg38njLvL+rrqO1AnyoTjirJckv3ma9NmRlTx7X
	 PA4vbr+TwbaIyx8tee/J+CLzMIaSbnHDAk1GW7bekAxdx35BW7VFNA4AapvtfgxtHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=caWepACy;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5741860A3814
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5741860A3814
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=caWepACy
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso12402655e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596740; x=1798201540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
        b=caWepACyrbhTbSeuV5Au5c1rzBR2itVUjS1M52N4+JUyNabWcYOM9XROEeVXTraYVY
         gaCeRVMJMb9LsNoXMW69UhT5tqcGm52cYp5kaY50U5eR6L+L6l4EoRxy63HN1WM+wCTa
         SzgFkEeV6xnV9okWSMoUL/CBdnIwlThdciVLdH9gFjiZpIjqPuEowTv4mHfj2iU2W5zW
         srw6ktrQ2McpmyzfFQMG4VGuQ+U5Zvy9Vez7AjU0EFKi6MS9sQ7hL9g8HgjfjTuqi7uT
         tKUzIv5Xo1DKFvOc6ZbKL1tPtJHFaIEk1ceAJ+LHTishZJyBXLcRiAxXbgrLCOZ8DpO+
         9zXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596740; x=1798201540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=olK92hnH2ptxLuLUNdFe6u4mRMu9eyd1PubVdJf/HAY=;
        b=Sv03qme1MDee9fBRKT++NVxjixGq0cXynJUwkWL2b9D6Pyg6BXzk8CEYTlB2v/1i23
         Fwdcz6i9exr0bT6dm2NZBm2TRUUJWOXzKaPYKtXRtwOxbTgvvuFbnwOM9vHg5wYp1c5Q
         2WmIa40+x+W5hQFKoVLwQqzFCjluP5lNhOZnrvFRXrEyqb5/2ZhBkOFqZ+rP0MT3R+qD
         J0Vk2IT/p8neqg+XSmWBAjOjzHQUhG5BWFpDJDN6vSQP5hOJWiEy8sDXGd+GREIoi8n2
         71uGYhA7c6ipm4tJMUwHRDKOvtXial/OYdjIKHIVpcmu4q80vsGHQfbtWd1U7pJeAkZP
         L8kw==
X-Forwarded-Encrypted: i=1; AL+hErFcEkHxVboSxjdlUqrDpB2brvqYM2a4vqNxQxUuO2meAHoKUT4EpGJ2U4xcFnY6qR6VkKOCcnpncDs3o9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSZ8rkh6wtAugj4LyzDj7Mly2N5uYmggz59cOeclWWS9jvG/1V
	fkahlSl+XzfWTUvVs+SecflOaf87ASf/Zu14AgY1C/0XWBUFPlmqMjIdWee2NpwTcQg=
X-Gm-Gg: AZFdTZd8K7nhgc3WE2PSqNVzU2ZDMYRQw+VLt9vwXQaKA3vklNi9G54mRMXt1rWAwBt
	oVSuePWAGIl5HrpDW/p+1uE1OcCWqBZbdPDk8wloWHMyTYouTeBpexFw59DDCdCT84edFkeXAjE
	6WrUKj8tZ3tgoHdqonsD8jCC1wt5CAG9NsiisDxygaV9SEkcjKN0PHPRpGk7Es6lc38cQ0GGA8r
	46auiCrYvrfY8tMm72sIHgipfN4YaznTP+P8q7r7by2fVQTnJLvgx/5Pu+TOZi+gggWuZiI8MB8
	klQ8P1n4IHwEfDBR/lO4E24Zdhcq/bTGrgh/oslPZ8cvjMkzZSrx3aVLPmwPTtc66T8U0clzxeq
	bD9uh4LUMFwIBpiPORofGe2E8ZYhYFvNRjTxKLmguZEuKF9B9yRivYaP8+Fqk/AvFYOvJSyrrTN
	95M6XlyfJd+L37rFT4hAPORlEHIJdCNavYSzE9UgUnJ+pLTvhMbwjdJcoaun53M7mucYTdUWmbn
	svW5/13QOK6IqFCoiBhwhhqwTS7IlhQc6lDagm4XaJjGsBV+gT5uWCc6T1aRKMBdqLPuUfqqzMA
	/uGDa4dQCor9FqSdGUKOgEKjgwiXF1IxRvEqvsluab2T8tVzoBO7GiFUt35Jf1WdVcOrOxCzNXa
	9rbVY4MQgXfUEwQHQSWOWyfEsd+AtWHNtCvgWLapAe2MLJUC1qp8=
X-Received: by 2002:a05:600c:1d24:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bd9e0efd9dmr93196365e9.7.1797596739837;
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 09/51] ceph: fail the new inode if an async create cannot be submitted
Date: Fri, 18 Dec 2026 13:24:43 +0100
Message-ID: <20261218122526.3429257-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
wait for it forever, and the final iput() warns about I_NEW.

Fail it with iget_failed() instead.  On -EJUKEBOX, the inode is
discarded while still hashed, after its delegated inode number has
been returned, so a concurrent asynchronous create may pick up that
number and get the unfilled inode.  Fail it before returning the
number.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index d01ea72e959e..7f2e2f9e6722 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -950,15 +950,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				/* before its number may be reused */
+				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
 				ceph_mdsc_put_request(req);
-				discard_new_inode(new_inode);
 				ceph_release_acl_sec_ctx(&as_ctx);
 				memset(&as_ctx, 0, sizeof(as_ctx));
 				new_inode = NULL;
 				try_async = false;
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
+			} else {
+				iget_failed(new_inode);
+				new_inode = NULL;
 			}
 			ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 			goto out_req;
-- 
2.53.0

