Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839565;
	b=fNVJ10s10mXx78jRpj3sVqPpGcocHkqtCEHiJUtTwSC1b+KWpNuIiLV5UKkSC0XbnGso
	 abnXwsPs63At1zJsBkzWdwPDKNKirxHWwP31UxAlUh3d2BjEXp0AOcL7xYueKSooUyYMW
	 adSkiYVp2za8n0GN3siuLxHMipWPdzZ8s4yTW3nEg1XkazKcy1uVYJJvT9kRHQS720Ilp
	 mtAI5+H78w8U4NhdsRPI0I6Fs7Dm0ABX1Vo90IUtjnXVndEpFj7krvr5xf8OJJgPVoguR
	 Opn07Zjd9ZM9GVaqsHdFR5tvcEo5yxqE0fXWi3NlA1w3U1XOyBBDMitcZnSvC11ShtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
	b=17QQx/FOzchWaHy/1dNENmdmQtwoFyfkKXZLGJNoEoDcFYDrYY4kRXxYDRv97Rxu3GgN
	 d+RpGGMd9hMSR/JA0HtlRutqtf58dxmUTy0NFkmq7wmABPmGfJBXeBmERXN/MziUy9jIQ
	 O1sT7Nb5vGt25vQ8FWCrOCWkSRoy5JwMOPJbLMcsJoTVrHFA1K2BNiKBFQqpndm+HGcj7
	 MPefzex0Ap2PbTGeGs3co/2NHKUKlbUpfNS+ocR+H1ntMSz15uOnWJoKgoGkcznvCvlL9
	 teReFsIfQ8EYVMauJRKJak8anM/gkoZ1RuLbwEC3+jKBlp2P+hfyAgAcIOkAdvL+Rcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=egQSZVQq;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D4C606D351
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D4C606D351
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=egQSZVQq
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso608352f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839564; x=1798444364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
        b=egQSZVQqhMM3nlSC0PvGslyS+mwtOr6NnLOVKGfhIT99qxVw/Umfqz7w4eDDQIGpow
         b4Q12qjilep410NPDR3Zv01SRJXSgC3c8HfGS4sUophF7QOGCa9pTvZJH6Fy46DqRitp
         JH5NGc9KmSJIypvUE3/yaTp/jW5L2b2v53OjFEAtoZ4MEA5cqL/OcBQSG8wdff/8uOjL
         HEP9eCsBnxy44Cxdf/p8ngDFncD5gEHvhU/ZgpZfWOzRqTmMkApY1VZCRcqxXMtZlioi
         9XeQpFPhrTHV8P50DFNidiFKcJ5VloQ3DXw5dLJNQniUlSGCSlxGNMvqG5E9xFIDj0xF
         iWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839564; x=1798444364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEyUbm9il/X1X21lIb9jqj5qUcLeMs+cb7uzFJfaQi4=;
        b=FEqbL5U4Dd6PI20KNx16wKukmAtfXPsimhJRHl/5xTgFJgiT9k3t63Xy5TyL6H9XDT
         DesWB1XWD0dKNUNQpA2fITyYi8DgSEvZ9mC7qODjT/P/prheDPTBnbuOGnU58dBe+9oM
         Zj2x4PXKyZIxXm6/IWmCcjLDT9HvmGDNZk7PRLb1UqC/cErhN1h2v8/J4/En3toN9gcz
         1WRBA9xjocjDJsWWz8il2zlbJ8m8YDKAScNqgJL2DWIh1Xo4i8UFpVyhg64IwDXxvk1e
         4C1CkuVvId8fPZVAbq9G/CeK7Q8ZSPp+x8X7EBjcauYkNwgfaBqzgIu+5MeupKXUx9t9
         f+HA==
X-Forwarded-Encrypted: i=1; AL+hErFg3j5wrFiT0kCU5inkorzcpEuJSyjrFgs8+ag+FQgr56Dbi8kd00QtsGJBpmVlvh7xtfx/WWph/uxrrL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uENXyC/7Mar34hL3TvzAEnBOc4PmPoNXZs32uP6aV7XnYOus3Lu
	nDh98itwtAMD6l+HqgCXtnV+q/ckFlluhPuu8Z4sTBQxQuwROoC7KrHwQkr01I87Jkk=
X-Gm-Gg: AZFdTZfb4VwoOrslVoKqYHm6cS9CgiqgTpOgQVHCiBGJ5gpYNTfmSmV5+ZDQIP0NApI
	/kSFSdgAtfYbwOS83F70lpl+wF6ImRrlL2zFzfDInfRLKOEicqQBDGenRCLBApV7mdYbHt1jETF
	nwSSOPON30ZDo/sjBAPsQVaSCLRGfkHB5s+FGVYc9w3e47roaJPHGhftduWNtKVeXtxqr05dpIq
	dfnw5QRF6ZOUukFGQILZHZy35E7fIQKiaJnM3HKUCbWuWx17vfiLYCeUC3AhBaY1aoFlfETOoJ/
	1wUDZeq3Sk7EJVMM721zVCDHvHdpqgYQEfG37iWVVi8E+LVHLvG+eKkR6F9IgyhPWzKPieJ/XAs
	gDCJHw7v4xUVshV1ogfHAekUVh2zjMfKTt7eOKjA13kAWu8DPUBHTnBnBC2MW8TLFTDMkjYwNkU
	WuDfUN1Um8xrLUyMJvrxgYwu0U/h9ufXkTvjSIEj9xbFDnD4CwPVZO/wt/2/6KV8s0XfoiVyq5v
	QhSWIG1vvR/6snk/GkiYpr9n8HSoG+uM9qZ66RFsk+wt7+XLQMc5nyuAks2XVvwyPoZju6JEuVl
	+ORGoOiyncJWHXJ4cqSr9VLbxOuK0NbfDxfviXpp6jlvGn0QNMENqaezLrgIlW9gUx6vq5Bm6q6
	Ys3gYnDhJktQmT9zmPedobVEz+pmjZ5zju0bkdjh5+aGHJzw3nHo=
X-Received: by 2002:a05:6000:2405:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4ef959564e3mr6638947f8f.32.1797839563592;
        Sun, 20 Dec 2026 23:52:43 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:43 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 25/64] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Mon, 21 Dec 2026 08:51:30 +0100
Message-ID: <20261221075220.308494-26-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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
index bc88dcd9bede..f4af7d1218ef 100644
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

