Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596760;
	b=KYqsq/01nvnpfsmsp1vq4N5mznmGBrIt6y2r6YhyANpyr/BUCNPIKoT9fkD9Hh6Wf8dp
	 gQPYrZTB79gHwIiQdZ+J49AD0HI1ilNMWrjpXWQXSYsXJoiN+AlGxTw8PrCXdPU1qWXmR
	 qg6kpcaexDp+UjyqDjLMPgqesarDOu8h/x5w2wVql0mHI20y5kGjx4QLXoD2RJYGpk966
	 mqOp38KcF766F5LGsj/wDr5d+6gX5FRYEwZVJGtXcA3H85Sz81hWDjIDEu62BjhlILRo5
	 qbSMWBd4yqGrvQhkRSzfNhOLs6lnEqzgHI8UhO8Eu+LTHeHmKU7gc6AWpjpSFjWdebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
	b=vvGfYWsx9MTqVLD88FVcNpZJBClsjZee8Lvztmzu4H6oz+NI0o826CMQOt/1Rpszo9dv
	 jp94L0Rwqy0skIWFvFpLKdv6Q5h53a7ILuLDuZkeKZQ2SBYZkX5fxXFDf25v+y8GhvH83
	 6y4uhR/dgJCbvmL+ddbYWKVjrd2X3UxvDdCkS1S/UAobJUnK/Co+I+RXATlBOgVnK1zas
	 T2kU5ZwfQihQh/aNEy3yQ66MkG5o815c122C36sSFXoZBwMJS9adab/uT9XN9BfZ8wyLH
	 iJpiq/DiZoDl89xwIgGZlsqITVIHDdipdoPNmwHThnLAq0aFUbA2MdKCnHQS65/1tNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dGDn5kbC;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E73606FABC
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E73606FABC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dGDn5kbC
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so11317865e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596758; x=1798201558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
        b=dGDn5kbCzBoABN6fFDRopEZrFiWi2enLYUbbs48MOOSMj/2lHk4sgukMDGPlwGw8BG
         OtOOGLY6gdWg9Jl0RPD/o+xcIuTz9s+Q6kJeuTJYARAY7OzE52Sqb/Brc9OEp53YFKgf
         K+VIgn/ZDWlAKpm+4rfVUpeVpdpFTtwUwvPpCddCNRAn+HR7ACFluihnFJeb7kxJxwDF
         ShbG904Y0UAz16jgRionC5IsUgy8SEYkb8GpOZ0Jkln+2gl7FWZaZc9tnohKZjpYOKko
         XH1ynMb4GcS+XLBkaGBqMxxFBokedf5EIBHRl1oube9nmEFAFnaiCBN75ZSzp+2UMbNF
         c24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596758; x=1798201558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5B9aNLRxbASuH1RDbMndetg5gEPhz8t7SGfmCqqecA=;
        b=2l1Ojk0Hk6zvfMztS15P7Tfu+bJvzp6tVSC7tf6C/RyK9ZJKkc1bkcZVzlJF2jcCu5
         RYCXs6/JZJotqAicDIU30TfQn4ammTq3JU04kNe9xHwlnGW4yzqvp5ORpfwQL7YT784Y
         XF6Lg4fI2fEKAFqfifep1KjUy9SiXdnl3dFNzUJ1K8S/bRym29cpoVc3zIaUpL2icFct
         eB7c2/DdqfFPao+Lq1TJ9Qff+9rg5/CxBHRIR+Dk8xnfPG//2ihIkWO/xtNBopjWXUQx
         cDWbU6KQX3Qb2BJB0J1/NEaTJncQuyFNcH0X86j2fbHB3iuThwhzzSe69p77Gio/RUQr
         gVFA==
X-Forwarded-Encrypted: i=1; AL+hErFGX3XK948En0O8uKL83JR15KOlA0xpSo0UitmUQs+A18z7KNeXqlYl/0O1tZSfapcTTbB25/IVO8uXw8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeh3Rk8HSUi5yNGs5HI3Wz74BPE3RdX+uT1yn259vPkpTHuSCC
	VMYlLOaYkUz0RhbT/a5LT8yG+fqPeO5qYd2zuiusWj0fu4Mka5l94EiIP2teZGkC4zc=
X-Gm-Gg: AZFdTZe+rmEEHFhR7RC9Y84czf2Qn3CeQKR6hL+StT8QDHWOk0rZ/gu6eWaHtvwx59R
	VbpNnoPyLX/PG1DEBHfkFr5ztXn4p+xB/e2quleIJd0+CVNxiKgcd7tfc4ATJv7mRIJ9PqWppYa
	SY46u8vZG+Gynx7ActMDbMXJmtD6dtMV6Wnfkf20t0+dHE4o1Pqxfq1JMM1L+aURjMQWdMj6EHh
	t700uD0+0SrlNlcEhV2BafV1JIqkjJXFnhasOioutO6c+o69MMpMo0yOX1gUvEnt71pjJIWrAbm
	Zj9SNispeh6CRvf0Ur3kQab42YLd7amBG2pOxk43nmX9Zl1ZRVXxoWmp9VoyZfaqoHDrduuyKWm
	c4QuPY/AYXYzq/UGUtZKi8J55V3L05OfT6vzVqrfwVDcJ+a1PNB93qnqAxDMGDRa/GQ96oDUymm
	iqQIfXfny0p7IeLvfyeUaZD+R5AeTVw83pnXuPoQHZ3o7/oGTXUinbTExMC2kzHHL4ycSHPVjyM
	9bPiTKJJRK7NExpJh6eS8QsRUyUNwMpmhvQShc10EY7CeUTJMFFpFEQmYM3fpdvNXyr3J4pG2BI
	xbMjGpArVMiw8aiq7q3/30m5M1l3dlGJng7fXJWSPFvzOC5QSmK/ijtmXrCWw9NfhdSW81iL/lv
	Nd7G+H/HFJeySwVwuNTvgSND4OVJY7hhXGgdiPHiaw7CU4ZBWGR6VAXfb/1d3qfrVk8ky9eBs
X-Received: by 2002:a05:600c:4f46:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd9e069d07mr83675725e9.3.1797596758318;
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 35/51] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Fri, 18 Dec 2026 13:25:09 +0100
Message-ID: <20261218122526.3429257-36-max.kellermann@ionos.com>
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

ceph_async_create_cb() skips a request that completed with -EJUKEBOX,
as ceph_atomic_open() resubmits it synchronously.  But __do_request()
also fails an async request with -EJUKEBOX if it is forwarded or
kicked to an MDS that is not active or whose session is not open.
Then nobody resubmits it, and the inode published by
ceph_finish_async_create() keeps CEPH_I_ASYNC_CREATE.

If the submission fails with -EJUKEBOX, release the directory caps in
ceph_atomic_open() instead of running the callback, and fail the
create in the callback otherwise.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index ea973eb80e61..06a1383ba16b 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -637,9 +637,9 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	dinode = d_inode(dentry);
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-	/* MDS changed -- caller must resubmit */
+	/* the MDS changed after the submission, nobody resubmits */
 	if (result == -EJUKEBOX)
-		goto out;
+		result = -EIO;
 
 	mapping_set_error(req->r_parent->i_mapping, result);
 
@@ -677,7 +677,6 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		pr_warn_client(cl, "no req->r_target_inode for 0x%llx\n",
 			       req->r_deleg_ino);
 	}
-out:
 	ceph_mdsc_release_dir_caps(req);
 }
 
@@ -1001,8 +1000,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
-				if (ceph_async_create_published(req))
-					ceph_async_create_cb(mdsc, req);
+				/* resubmitted synchronously below */
+				ceph_async_create_published(req);
+				ceph_mdsc_release_dir_caps(req);
 				/* before its number may be reused */
 				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
-- 
2.53.0

