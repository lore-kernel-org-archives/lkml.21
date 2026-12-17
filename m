Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526808;
	b=wxZMDB4MguPqFsU5YeDWOTDzQOHAanUhh2y4M8qZmiERx93KBedgeavMkvcLct2478nU
	 OP6M1D295BopVCbSbHFTOnrl9eOAYpVxF3kB3CYLv0IIVLYdGhiRTFJx86PPMMI0onh0p
	 Krymdjy1OYMyvrBMWi9ZJEmutAwyE2NPmVOw5ND5Nw2058GFMDkhsIeZBhRKZVxVNUVm0
	 yY9pf6TgQOMmdJ9RBiYo1RTwE/tzXsMKjoO4lZwPLJ7xUA7mVwVTqB1Ca98NHnQFvzg++
	 wES2uH5vVgO5kNUUjjabbMTOOVF06bUsgTdsYFDxZmEIJGhbm/wMh0VR577ylToV7yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
	b=A3jUK+24Q2blsm+2H0fVdZSx46YZN3Y3FakHFs14EIg6+nPHEoSttrdjEptDb3anMaVg
	 3CrYdAZ/bXDDIzQySsRmfAuIVj6WpXkZq6rWcKYHMoFpzdoKCB5MNI8bj8b8NJ08g+eBh
	 fTp1vZx9zqPa+owciLJBzC5YunfCs5w20FC58nrss1T1ZWNwavn4wno9y/2ZRN+PysLUR
	 CO+KZqWIfRRGKKhK+FP+lS9I6j5WSYxVSN0s9dTPkrSZVd1vGBJv9sYecoZRa96dMuRzH
	 QhvvBnKuyO5oyeyKFtx+6jlesanbt1yvLai8tepBnBe3vvTd0S8/PQf1QbyFYpKo0eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EpeqUmch;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B10606A6AD
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B10606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EpeqUmch
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9702795e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526806; x=1798131606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=EpeqUmch7Ro+74j6SpyAb5UZvHB8w5sw4T29mKKdqUq/vHXVgMr20v1WKtBTYK3uO2
         Qs6AtA6VIuOJOXgXZ226DYiObUQBsfS8K/jGr9HarHOVXXlnSfgppfvrP19B+wJr5j4g
         7fFLmKWSr63g1GYGDVGasfdOzbd8vaYuWBI3IgOBcTyNb9BDPJAxXxEC5LCRMNYRpCPN
         UsFLYbRq4GHbwOU6+MbqynXH+Ot8XPPSAzCAjFT9kDg/DO9RSSPhohZAobPZ0uGV+P2B
         5JMpFYDMUiFg0VZ9AN/5cAO0GLgIsqsoL+irxT+j31GoLkfI+qAXOskMY6xaQLcO9AkH
         KDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526806; x=1798131606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=736XVVPlqjn0BmKyAz/mrwHOFHcW7dhKqlHNZvTPYRs=;
        b=mbxO8pQ0sVv+zem1dLpcqONMkcD+LjfcsC6zaHndtGSxUZBWl08o7AcA1X0T9smst8
         GHiyhqubHJMJ0/vWSTDq+jHEz0RmaqtUQYBwgd17mlNfhk3nTYg9vLAvjGZbWKcAb695
         Vf2yFv2U4xDjV/ZnM6QJQbHmN/Unneeg5TB+gkNO8UhtoF24jLe6OLr+TV1wxwrKNrnU
         g9gvuLfLBCqDYr68RSizE1EpqFKmaiLMLrBm4ENUF3hnjuphCn0DexZosbH3MKPKYass
         xKoYCm7v90UvdbWg/vVV58Tu7DedKwBCbH4fwGhNFj+G1JVYiBAYHZ8zD1tdJlgeU7Zr
         GTcQ==
X-Forwarded-Encrypted: i=1; AL+hErGWbZIpOvVUpRD8V+AhnPxCUxIs/KFq9HmVHTz03RDkEQ67WFytc2g4Ha/XHcA5RbhStaisQZykl69qMbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKRCsAkdkWV1qLnRXf/u5yCqprnoMhIf10bJbDsGhpu8bvqYuU
	7QvuZJxGb5jIQOEUy1YX13zTYC68mhi+fklLT+XxDcP1XccSnL+ge2g8Nt8/89HhDRw=
X-Gm-Gg: AZFdTZfK8lr3eQKJFj8bGlayg/r+vQP/yuF5Cqg0xkpt7T7VwrcvkqcvgrUDkmi7HA3
	uf8bPZGewE6G8SDOyqNKFJ4ikXiRyyjJlPwo8Xwo6ZwwtZlu/D8BqWN+SuInWTXSo0j5I2RTg5X
	xRRn+xcdYQeN/PY/sxFib8PT2kw/AMjTrqHYIb0FTALjLW4rb8JYKhcQkgy7v0nL3oxhjhxdmbk
	bnEVjc1wIUXoQJU/lazboEZ686XcQDJKsIIWli3VFG2E+R2GdzUQaKzky8XpCT0nfvPalK7u262
	mJ3FWbMtSLWYGBHTS/KYY2GETBcQMMypnV+PAYyetINLnlG+4JLkgDuHrqV4DqFAcwzmHUaePcd
	SlP12dkSEP6a4lJ72GSx3tppouo9/cBSP1xUox6eHmQe85tLlG3DQIMV5PXYsp77smLc/u5H+gF
	Lb2qD3AQxfubnO6z+IJgP1omUQKW3/iLSX5AxeJfYLfXUtfWE7onuP8/UV+k3ui5ZVsqiY9cBj8
	SYJcuEDYyug82tDfGd/Mp9U8AC7qKBtOw8GrBV4siD/GbAKR7U9htSwdDbbb5lEa2dbT7VSv0fo
	1YogxznNpNf07qLppZXgg6P7Jna7Q7UwoDj2CpbD3Yi+V8G7iOUylgxi7ZxdBE+QG0CyS0Q3m92
	CaPa+FhOKujJYVV/hooEEu/3eJ8+PnQwuk8Vo+MmXjSRVcZQyxgw=
X-Received: by 2002:a05:600c:554e:b0:4bd:a1a5:c632 with SMTP id 5b1f17b1804b1-4bda1a5c6abmr24234845e9.8.1797526806244;
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 03/43] ceph: don't take the root inode away from the mount request
Date: Thu, 17 Dec 2026 17:59:15 +0100
Message-ID: <20261217165956.2732454-4-max.kellermann@ionos.com>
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

open_root_dentry() takes the root inode from the GETATTR request by
clearing req->r_target_inode.  If the MDS sent an unsafe reply, the
request is still registered and linked on the inode's i_unsafe_iops.
When it is unregistered later, __unregister_request() finds
r_target_inode NULL and skips the unlink, leaving the request on the
list after it is freed.

Take a new reference instead.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/super.c b/fs/ceph/super.c
index 1d6400b5fb30..d6fd7a241491 100644
--- a/fs/ceph/super.c
+++ b/fs/ceph/super.c
@@ -1157,7 +1157,10 @@ static struct dentry *open_root_dentry(struct ceph_fs_client *fsc,
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
 	if (err == 0) {
 		struct inode *inode = req->r_target_inode;
-		req->r_target_inode = NULL;
+
+		/* still linked on its i_unsafe_iops after an unsafe reply */
+		if (inode)
+			ihold(inode);
 		doutc(cl, "success\n");
 		root = d_make_root(inode);
 		if (!root) {
-- 
2.53.0

