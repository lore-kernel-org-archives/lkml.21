Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526831;
	b=rvZjZqC2u7T6MA7y70cVaSY5LenPW/POHfnMPA+W6p9QgLhEs29XBmX/oehfzSMDQwOy
	 JVixoKVbaV6AR+mDEG8q6AW/Wzvq0qScxblXkJOWfCPhwSsd5AABDSvqyI8061vm/nvgQ
	 dV+K1PiX5PwsWRdO5YR15tjLk+E71ep9/LsUGAzhmORl4mx6NYdHvH0rW9xrOPbFUrxBp
	 U+0QzzXOVYKg3C+ffyhneNwM8SwIBddc/x2Ry+7I/juft9YiVVaME3Prv9P8XqDKhg78D
	 7wcCBv1UE3fPO7jieypj3Fj2XhG4mZXHDcW6eNou7H69/dMA/vOjDPQ1bE0oYYvoszw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
	b=kpsKT3SKJ3Aft4nWyoEFAqjnQN410U1zEKPTmkxyqTBfC85P05feIjicSiAOzwcQVRCi
	 m/ItxyXOBUlVsQfEcvftLObX4qlXiHJfl2ZljyN4nX/gChkbIILFt3BWN6EggJtMS1Mor
	 AyHN4B4TuUj+pb56jQ4TXCNIt0Ms2JjO0MrjDVBdvqkAv1pDH/jcLRH/lI1CynPU1HcFX
	 hnA/AyDcHSE9Vrwo37PBlxDvLGUSbdi9pmLLdHWYnDxOzGLcppOQet5G0UuuFN2Zuvkck
	 PZAlqnyqfCvrjmhrMwiNdhZ4YQMCoBXf5ipIaiofJi0pI5s6ySr52wp5e7awDrLWxdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LStKRFgx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7CB606EDD9
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7CB606EDD9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=LStKRFgx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso747766f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
        b=LStKRFgx4Bweft2xmIFmgn/eXpYDRCSWFqH1kREDU4L/7YOSg0wmxQHuJXeCzvRBcU
         AawRtcevCCwEMizuyNpn9IZenRwxY0jl3v6CGOG9F1sB1vyrZ0wSUmFmU1yeA+ADKXn3
         lzd8jrq9xH8ln2+IgkEIoZMC3R6a7mv/vJ9qHdffx2ZyqnCqNFgSoQ+J76m1MovaazMr
         D/Fgs0HGwLqHkEIIaNnaJ392YXbn4B/rKncByIwut1OAxxz1TF0oQ0eisRpmDqVEOE6s
         SjxnFiqFjv1sqxojfOpHKPiCT60/lF1wYD4w0RyIIptLxIdy4yaA3hTKJodzXoJdLowW
         Qysw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBe2VskchFUMjAwEee2nOeiyS6B6ygbbTipuUqGAKQM=;
        b=w6FE2u2badBycGAnxwTf8hHLaU7HY1On6R4WWnhgGLNezeEz6XldDQ4kJ23THJvUdX
         0UoXwGTuFHZ1LolZbfwjo1oKARnBZjLHXi8adoa3/tlwb00gEo/laqXtLfCwJ+IiwILr
         b5z8z0vHBTx7d3QTnwY+QbaYkiJQwlbZo86RCI09zsgNsfYAK/EXPOqm7JJgKoWvOxTo
         zVnI80q2tCSPX3iwDnG+5PQq5jGyApyQge8tXIKLLjgIyoL8jO7/IionrgpELtO6vTpK
         jn9GqXzY+PCjJDEIaFsNM3RGF5mRON6GIJcdR1Q9o4n4SWkWG4Safb+LHr0vXNSbXr1F
         0Ygg==
X-Forwarded-Encrypted: i=1; AL+hErE3YI0g/lu9hoNzi1raUD7270mHdLtcPt7xpOfVwo0gP4xfdhJ2eijbydwwfXeAHRSzFOtDUNSHSSy9uUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvBhNWBZ0nx9wELWIKKTpGfRq1yDZPiYg/+IHSeQM/tBYt1x16
	CXxI/4fGxUkfikAQ8PLwXGo9h5owgihTCjg+VdOYV8uKTQNnqpHmAq2iviLxe0Q7cfY=
X-Gm-Gg: AZFdTZfzchu1vl4lSfRE1Uy0SmAkS7F0n/bCMYYM3+gBlD7zSKqS4DAgfYDdhz3IbtP
	aPDuuZyZSuo+XX3iqs6Fo1eEV4VkvwOAPChXtWyyhYaybMwODIX9jom4dvmU8NEP9eYfQgtTdT4
	qzytW5ywhdPOo+9WxcEQnQl+EBPZRdSTL6mJaMamp8c4vqFZcPrAJpoAoKXh4myt4KOg2gU4pom
	raHYRf7fiHaLAtG5UiB0+zAWMtwl7VNiYOIqAEcyzJhJOSqAWZp4PgGT69mcty7m388qQnoPl5s
	Dvrj1uIiu3dCvSvVEz0y4Zy1nZlXGNFk8WZ5IFH08jiKFk19esppAUgrBNOIZXnQv5x+L86bBHU
	ddD3usDxn/C8jLlxNMIOrfkxqX3oEnTZ6YKjf7oPnFkzJR4ZPLRzokLhBuiy90PZand5wbHWOZH
	Dj0cUGqlcbEP8opHgEGGEbOWd2g4Kiswb0qFurCqlgElMOT0FCxzKWDLoakQUR1zAe00/JAxlsw
	fpsIBKdhjSwPzoBeNSvMnCXB30WF0vxzJHisowAOwC1uZGkSeYHRWH0koTuIsJhdMPxvTMOo31v
	Lg+m7GCOCrhhEO+8/zGiTuSFT9GjadPYKejccwje55m4xGcai1fDHwRe3d34VgT1+bXfnu4v7Mb
	NLzNXbu1hKTzEH2G7XtQDPTCn3R/attLH9XhLV4N+wE9Zo7ARbEi61oHEPQ==
X-Received: by 2002:a05:6000:4552:b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4ec1af38045mr3711807f8f.8.1797526828306;
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:27 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 29/43] ceph: fail async creates that get -EJUKEBOX after the submission
Date: Thu, 17 Dec 2026 17:59:41 +0100
Message-ID: <20261217165956.2732454-30-max.kellermann@ionos.com>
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
index 4bc546c72f0a..6fcbe8e35774 100644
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
 
@@ -994,8 +993,9 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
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

