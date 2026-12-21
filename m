Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861009;
	b=u51edPbC+Ky4l2gOIbp2R1aQPuzvRcwDZUbcu6qau+KpwLcBfp+AFVpttNwETcQQ7zOO
	 v2VhQgjY8fH22psjc7PqEuA67dUVl1etlDiVlPz3jX3o0I5gbNsHc4t0Pi9u/dUYvnmBw
	 Kcr6+ccBHl39xlXtOajqxQu/psR3AhpiMIFOrrXFreZAcx24Mh6EBLM1rLIo1QK1J0QkR
	 LiQ4lVP0Yz40B7eAbAn6/UU8wm0xg52UajsTJ+MMxN3jJN2NEltEMnwJEy/6fF+U1Goda
	 bx0Vw7K42IbYg+zKO1eIi/Mft6Wv6slcFivWp25VZHCH4eRTFjUhRhzkAcC09p9bMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
	b=PhTdxbC+HehP0dFu+SAuVHUSsoE34gvTLKJgMqzf8E2r5THXDp88bDZIJ3DrEJ2sxuOC
	 nXKaKDpX7SEu4B8kzr1u5eP4/Avgfvw7LQLxONiEMGPGApMnKtmQ1LAh0DMYMDwSW4DNh
	 z7VPiEMaAGdh3JgaJzo3LrM2p/QNXXqjuo1qfM1vkoUyNu0pLAW35yIQfOrDVTJJE3ukQ
	 bTWj4m48pPdF/5dj4FCUUeGsdGcFciWwsXusha8D76dy2fb+KY6fRoJhZuZSSjVArQcaJ
	 diC+v9rqnPN5S6a7vYEssFfhdVLvFmzKVeQDBeUesPToAhDFkydMMEPcjY0VXu9sBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wcy9KjF8;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6897F606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6897F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Wcy9KjF8
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1906115e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861007; x=1798465807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
        b=Wcy9KjF8OCOqVmZwu03IrPZrDbmgAR+ZtrZC1akeOnD53F4vCIHx+zBe9V4entRlDE
         0C9GYr27W2PxyHhMR09MIMXy4fq41JeCLsh1ITAhPyxdogkAdhPYQyefjOcWuVpSrPTq
         subqP+0ojFavXf0rSUSnV+7dD5qkvG0Gw1n9vCCxfG4fH04Mmlk8e0WeEJF+VztGhzbV
         o8SheqQxayQEX1WHpEPd2sI0G2TwmzqeVNj3uKR287l28VmmEUMEwirqANau4991xCSc
         NhPhh5CyEJjORBbgySA+BkTweS2MJuS7GDvgbA56dyYmU0Tb1cB/HGBjMezLCr8K2hBN
         nZVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861007; x=1798465807;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fM/bTp/be7HVt56c88Xt8IrbGC/4F+Fwqp+mMDzncPQ=;
        b=AHxYAiBQ1CB1UtCdWyiMnhAGk48hTvZ/RzPZwzWeFoFw1XzywFGHaykl0O0ObuVk5M
         uiYOxo+FDKRt4GXfR97GuZTurruRw3NlzE5IKqaZrSvRbHJfgRDQEpfKg7o2fv19bdcA
         +OgNLzPlsr4/fyc+ozLwOKuTsoMm5Q+KwRSiQYLArByOe8lrq3k0yTjiu9i4TaCq3jEC
         GSmIB8M9+MAEchEC+CWxOQrHX6AJRsEXdjvH3H/cBdNbnAtnyOwU9WFhjqlb9D/bMZcn
         pSqKcbaXVzWKRRuU+8vBr27dg/fDJbdiQxymloEvs8J2/C1XKOtu+NnHRxbPNYqZQ1QU
         ZlKg==
X-Forwarded-Encrypted: i=1; AL+hErEeORrHVPqOgbyVnDqyOT63zpoCFDBs7sT7oz1XmdQ+oFBaIMdhAiKFn0lsu5kCBchxAjwadoyeCZym4+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkiJFVTUTcR+Z8pCFGQZvyq4KioU2n7b0T69/zfufI1i1KwlJS
	rZHaHznnPMr1bPzsJFMQbCU6RcToA2C/a1MI/IypFB51Y0Fa7DULrarbuYeGLODhtci6g35jWYC
	tFzSobMM=
X-Gm-Gg: AZFdTZczxMYQK9GQzTp1EUNi4JTl9c/vevRQ5dXfIpFii/+MmU4crdZ9om/5UxUVVVj
	DlCyD6cRpnWbbM2GFedFwK4Qjg4uQ4S4AT0THdXJQ7Pe7gX4wM/XjNlpqrLil10qZqChcrYhYof
	/XLZS41E+csQr0gVhDP/qHie71YwS3dKr4mTKhj6nGmYXURCf7yPv6Jylrt+HYpPU51tPgX/3gU
	oLQuLqtrCJYJXx7UjEqILshQacTbSAIQNwXhr04GfzG1WzL2AyQ3J9+RmeELhZobwfqVN/RW19+
	9jqacoJ3nIlON2jgAWWHLoWNdXWaCwztguA8woUJb0wyB4DhiR3MqUQptEMDyuqw7wuCCrAUl3G
	kQWb/d+arOIz4CicrTHLbc1pvzafHr0RakCc4pcmbRskRtatys2JijFYiOUA9uRK4oBWU+csEhB
	RScUFWFW1TzEI5FLfpKGwSaBZUtow+y32dxaRgnkSMBF8uNwjwG/yxNSC1MP5FGtlVQQG+lT+50
	hwAM6O+7+NVDs+SQ2W0qbJuHwYeUtPGTYxKl151848/ldGlmJgbJt0SKGu5H6vxZO4muFA7xz+U
	XtksseGYk11dJ0YggzMs4IZ58sHZMRDGNK6zTvNxwGUbTroJBrMlcQkaP15v3v9WrHQNClkLjoK
	PFBnpRNP+ch/y9PGQrsEOE0vNuCrHuspPl1GurUcomKJ/zEswCocrlHH93gTDl6Xjk/c7gUcWXA
	==
X-Received: by 2002:a05:600c:8594:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcce28f5emr655665e9.8.1797861006788;
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ceph: clamp the MDS result in ceph_async_create_cb()
Date: Mon, 21 Dec 2026 14:49:58 +0100
Message-ID: <20261221134958.810317-4-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

ceph_async_create_cb() passes the server-controlled head->result to
mapping_set_error() without a range check; values outside the errno
range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
like ceph_mdsc_wait_request() does.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..5aa7ea0e693c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -622,8 +622,7 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 	struct dentry *dentry = req->r_dentry;
 	struct inode *dinode = d_inode(dentry);
 	struct inode *tinode = req->r_target_inode;
-	int result = req->r_err ? req->r_err :
-			le32_to_cpu(req->r_reply_info.head->result);
+	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
 
 	WARN_ON_ONCE(dinode && tinode && dinode != tinode);
 
-- 
2.53.0

