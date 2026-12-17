Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526818;
	b=tzepK4pB2GtEixF6HwL4ztc5y3yYKLGL6dnpVT0BNpz83YJKu8A0M7ZVlMezPZqgzqYm
	 V/8xBwG2MIGOhuwK7fSslerxaZkOddjuFIitk3PbiN5U7Tdp6WwXinRWxuSA9u/IigQIP
	 c81ShE+FOZBd2AiAKUYrrqjJDEeJ6y5TNm7vNFJxpTKgJKSzwry/veZPYUQUV4R7+xlsh
	 y+iLFZT+/y0MlQgfQdvy+ES2Go2ml5GIzfhFkfBW1Po5PXs08lBzZu7J8/9T09n8cSQkJ
	 eb1gqb1z09TC4MqzDhfqh3KZo09So8qvTS8/R0iQupch2QCiRhhiNyaDo3jnu71Kvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
	b=zpFFj/syQGSklV+YMWfJYsJ1zaX9EAq76YBh0SCneGGUy6s7+g4ok84fHx7NjT1eQAdS
	 wRCg6HQ+23dkjGX1yAyBtnma45adTxyhtMZDxIdN8AAELyNwuMrsoamcMizRo27cGXf7M
	 kT5LdfjFFobvYCWBvwTA3UgsX87APhIbeprDD2ty/0h0sSKhk/8hbQ7IK6yiTuUqrjxA3
	 sw+XaLq+mRt+dsgtaMZYreaWymbioqxTLnVcx23YJgms52lxVKf0hMx+Z84PfdNbnSi3v
	 DJTKpcbYA/j2ntDKFQqc4qCK836ittXVv/1eEPrRuudzkOmmebIbElXUCv7FQeWcOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="GRjpte9/";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7712606CE69
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7712606CE69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GRjpte9/
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso578861f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526816; x=1798131616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=GRjpte9/K6SvvGtJk070ITWQcEOLPkaaPtmMUkRT4Gwcl75fHfsrS3eyl1C/qDyvwC
         mU4gjaqxH06Uzs/U4N/RxZFEuBuyLGELDuwrHerrgKVJ7Ael8o/H2jr8Xw+Fd9RaQwUH
         8GYzWdOUa1pAYHy9UhBg1jTdBTFl/Ly+4YKJMno4c3WYgQ5tDpfjLY4X1HKB0ToiPnax
         AQiaMOMUjBILn0b+sG2bD+IbhfgMd8VY+sG0MYjYArrY9G3+ajQVVgdHscGSE7Fb5THK
         OldftliD8kx0aQd8Xo+B22vtSo8AEgQ4q9SyTyes0ZyYQ0F9Af1wce5OnqhXyB9i6hY4
         g58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526816; x=1798131616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=wcurs47c7j74vUwg2WC22Izc+eCcMf+aaiibXM4zHmLG31JLqLUuJrs9I+KMur9eDm
         8wd59dzkmceZkGHs32vntFwk8xNdsa3Eo3mIbyOhPP9zo4C0oOc/4AO0zqKM3eSWKuIg
         kNU2nuvVASWsodFt8E9eoRi++7+MhwWrltzv5BjvG9ccsVh0rg3kTniRAJxDNfFyuNnU
         1X9Qbklbg/LG2HJJ21LJ/605kdOrWcfXzcm6kvohdQMn4nUyBR1iUyi9gBhwxgcN2ORJ
         SJ10OiBgQZzke+8oIVVMxdxHwOAD3DkASGh+7D2iGA6sgPkkYw3GzvZApMz4GGnP3DLm
         GrXw==
X-Forwarded-Encrypted: i=1; AL+hErEIWDjnT8mBIMQO+0S5iAeUky5uAyAe1zeJNIV/QGa6RljuXiTvm5uWIK1O49Yc6h3ZmRTjhFjYXZMrN1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6cBzRUhkyHygEZ9yi/uOvGFULUCtlr/nRF6/F9W+pFxk/cWjg
	hFu8XkM5Z0Yp+FPyiRKuhayPej1MiwFmHuTNFWUvnF30q4MEjKMsUaIvXtHBd/wx9zc=
X-Gm-Gg: AZFdTZdAoqtdIUBxu63TLjinwbzP6j/xX0FQwY7vpfz77v6oc6+B98PvXwIvs2EINP5
	ugA8xpQjQelAVQr7WsfZkQuLxO1k1X1IB7sQFPV9FPxf82uOe/514no4COmjJDMUYXCsJs4mLPT
	eUNYnXYZz8z66wzAjd6pg8VZsGwesbYSqMCh3ldCRqA2SfBE70DozkuVt4SFncbZTUAJt/O4LDm
	JR0KsWTo7Xsf2r788ghWwZdeX3cpxtSnX3ARNksmvhXo1bVzeK3WzCcRUbR7Nrh99UA5K7Hk6jF
	p1Sw+v4DSU1Gl8vFPffT2D1CwaLCcKG+oB7oB2t+YgO68FeewyXcGlruP/fJR77Vq5Y/fa8eTDW
	RfOh0dii/17TVVhvoXARBAlzhIN9Q0BirFZcT1AZepEUuoilo05PP3K7ffe53+Okbuozj/+deHY
	Q6eOZB5H7l+qlacPrkuwdubkrPeXA7DSfZJQgRkeolaUcLtVmClE5EcTcNJNp6D3KZjTWtdgSW3
	PJYWK2ZS5ChLZYOElt7AEB7b87Fv9KA6Ii4e9SzYnqUO+Jr8Z42HooOPKjHEby4hdKxaeGrzv4J
	d3KxnYLi3nJGNKWT0Odr6B2UKfbkVBXmsfQ4nN+YgDD1gwpTMcbtExL00w8t3XJLj2nUsgtb160
	cT/vO/Pb5RTU5QdfSz4iNJzDz/R+H4ga7tFpr7prBpdBL2WCLqzs=
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr5454073f8f.39.1797526816335;
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 16/43] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Thu, 17 Dec 2026 17:59:28 +0100
Message-ID: <20261217165956.2732454-17-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..7e32e35092e9 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0

