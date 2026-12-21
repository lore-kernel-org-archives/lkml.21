Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839551;
	b=2lzwbFien5XiRKUqjqGAwhzd3rlgraSmVAUozm2gva1emcdpQZI0v4ZtGQp0cEupGAVo
	 69CKMsTrtcUuw0SAEfTHCYsSKcd7cCjSlE/IyKV6A8qT8Ad784S0I/AIdLLdwMNBr3kjn
	 PhSGodJrr7tZErePxq8nodvK5wCIZoz/CzWELe2FXA9Wo2/aH9OEfR2zGIym1gn1BiG6E
	 xmjEhS4kKwIsgIdtykFhJKsdlem4oGWPrqC1aKwi8QybsxcidWbGnPqmWdcY9jktg293u
	 9OmC6TvyOPMY5oKgSPah/uNp3jkJ3/nA1uZqcgnr3X8jmYCsZTH7/TVQ5f3rSvsn2+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
	b=DYVj483jbNETFK69DVQL0KDLrdHoipJUzZh3MevFZSOERlNQahcSnvuVnMudzzbYXBce
	 TthfMj8a8Cm2KTLvIrZGsyiYIqJKc/G7pLfkXdf6QNoEhLmKoABmdiNgFhpJGtNTu5ned
	 pjbczY/J5y+OXYtLtu2tNs3HeYqENi+q4Rfp2EP1tsI5YR47B3h4zPT0/g/lvXPNmsV04
	 KI2HURjuChQw/1O9E5cEpo6DK4Vmg1ZcZDBLgvi5CMUqxzv4iyd3bhRTfiygQnGSRLia9
	 bFnUmN+Kz7M3fbUbMVb0s1VD/oHWXW4IXpVmvolYRCe4lqszfpOTtOz7Su3sbKcfwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="ezehnE/d";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870E060A260D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870E060A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ezehnE/d
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso452788f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839550; x=1798444350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
        b=ezehnE/dtr3Dh7W1F5qeunp1ZQomEN9JV3PnMgwzpFSqRnqMghY3y5RHOBjqN3CDj2
         P6CQvBnwgLNZFe/3qYBHEJFLqP4QfxAooCbsIDwt9HzXATTuVazNbJcWP5FmiAIG7sjW
         oFBDbZiw8EyVO/xTz5aqLDWb1HclYvNvld6PBnzrSnaafDjcJKBs+NNlZURnaqpCq4Tp
         oKdD7vZXmeVksmJCkYbf5zEjTUbdQrBx2tzyuFVYV26eifn0c+rIeLQuGwVoD70KVkfz
         VRs34wJgR/Gn42ZrMGGyBl1nJO9sw/+srGjcFYafFS//xj6Oqn/4vXJJ1ca8lba9h1w/
         O+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839550; x=1798444350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qL7CGWgs97xNA+gCDDk9EhbcomY/bSygdbJf0zmx0ZM=;
        b=T2ApxDfXEJlGof+dtvRDcsG9kvlYNp2jf+LzwM7Wm4VxlXVzXnMCZPF16Z7vWP5YMy
         /8MnpRIQtPjEKpH7k0+t8/bEt8l+sAYy32LQKxlhQ/EISusXMngb2ByYiwKrTQKRQLH+
         ghOSpQpLB4GwlWW9gx9XwZ4Wds0UgmYYBptY4kLiFvpkBdEZIfSdtDztSyeQcWA3LjOX
         t/xE9yO+R+TEa1141m/0Ev3vwCur+5k75VEKks852i3kEbkGtM3rvivon2mfBlenjIr1
         h3x8EZzUzXcM00WkxROsNWJF+zQF/hJrMoiSba03hzVW/uUATMq4YV+9Sbnn96hpnLDV
         EbHQ==
X-Forwarded-Encrypted: i=1; AL+hErECJssKAxlzsKpyD+kfaep+om8x7aCjso4uiFOwiPSnkuYA9pKgZEaMBDyRfWS+4QW54Chp0/nnsMxUQ0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa2hQpArG9F0foM+nfleaQn3kZJGlctyd/iN/e1IcYq8TcIe9u
	ArqCtTEgrC81OkhXJOOuiNi5rEAsms2ILRdgRuSbSe32Mudn8aFH/dddV41cqzHPyX4=
X-Gm-Gg: AZFdTZdqT4OYNUBw/fh1UFnNRDsYlETylZulJQ4wVTlnC9DNkSESCuxdeYMw6PWoYQJ
	pOPz7TnDKdB78mQ6jACu8dPEg0Tz22pDZX9KTaFDfFcRE8WCFiSBiAYIcLoK3YLdLmC4fp5tFcZ
	Dz3iLzNc8vTXMmgpzHmVf93lKhe3mW+E7MznjzlfO/pDL69gIIaDzLRF+UBybGecNZ0yzzJHb7j
	y0W8kYiemkP79nxMnidXp/VyztW9s1RKtzWqAG3yufFUmfeGIuiEP20E8+CjtVoBM19Rhnh3KtL
	fwM9C5s2lsMqCYIfxgpHrIEEsJaO7yCzS4CRKevuEsRpEDfVqaHL+gKQvxoQHAb/dXvxXkMbBv6
	1YnqGMGo3VKSsHuGOK+rnmuAfgbqkUsY+YcgsLaa5+HE8M6jb6y5gLywvSopY0hjXFiVB9b19sJ
	bJuKc79bTxxBwjj9QB1l5tIz0u6q2HXw0z6bqq8rLzRmJ2gqizRXtRepO+uNOt5XdBbSsMUgdk4
	QR2nz1mqww5TWuSMy/2XchPnx/xSnEpS+sKncx/wTPyU6hNPZ5si7CwOS1DntW9T2VxhMEMbD+v
	UOTJvxUyTHJZGFX2BGbKFfKOqAjU+nJE6CwGLk022mzqSfxdwzoW/5/Q3AUWls97weq0l21SvR9
	JAYcVJ6KI8a6e97vbdF/iPijxTKKGpVYXvUjyrLzG4Opwhagt88vQkF3mOJL4LLZiFXP1Btc=
X-Received: by 2002:a05:6000:2508:b0:4ee:e587:88b4 with SMTP id ffacd0b85a97d-4eee58788f0mr9928360f8f.26.1797839550066;
        Sun, 20 Dec 2026 23:52:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:29 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 06/64] ceph: drop the pins of a request only if it took them
Date: Mon, 21 Dec 2026 08:51:11 +0100
Message-ID: <20261221075220.308494-7-max.kellermann@ionos.com>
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

ceph_mdsc_submit_request() takes CEPH_CAP_PIN references to r_inode,
r_parent and r_old_dentry_dir, but ceph_mdsc_release_request() drops
them even if the request was never submitted, as when ceph_atomic_open(),
ceph_symlink() or __ceph_setattr() fail before the submission.  That
leaves i_pin_ref of these inodes off by one.

Remember that the request took the references, and drop them only
then.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 16 ++++++++++++----
 fs/ceph/mds_client.h |  1 +
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 0ec37d065be4..883aa807c08e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1234,6 +1234,8 @@ void ceph_mdsc_release_request(struct kref *kref)
 	struct ceph_mds_request *req = container_of(kref,
 						    struct ceph_mds_request,
 						    r_kref);
+	bool pinned = test_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
+
 	ceph_mdsc_release_dir_caps_async(req);
 	destroy_reply_info(&req->r_reply_info);
 	if (req->r_request)
@@ -1241,11 +1243,15 @@ void ceph_mdsc_release_request(struct kref *kref)
 	if (req->r_reply)
 		ceph_msg_put(req->r_reply);
 	if (req->r_inode) {
-		ceph_put_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_inode),
+					  CEPH_CAP_PIN);
 		iput(req->r_inode);
 	}
 	if (req->r_parent) {
-		ceph_put_cap_refs(ceph_inode(req->r_parent), CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_parent),
+					  CEPH_CAP_PIN);
 		iput(req->r_parent);
 	}
 	iput(req->r_target_inode);
@@ -1261,8 +1267,9 @@ void ceph_mdsc_release_request(struct kref *kref)
 		 * changed between the dir mutex being dropped and
 		 * this request being freed.
 		 */
-		ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
-				  CEPH_CAP_PIN);
+		if (pinned)
+			ceph_put_cap_refs(ceph_inode(req->r_old_dentry_dir),
+					  CEPH_CAP_PIN);
 		iput(req->r_old_dentry_dir);
 	}
 	kfree(req->r_path1);
@@ -4002,6 +4009,7 @@ int ceph_mdsc_submit_request(struct ceph_mds_client *mdsc, struct inode *dir,
 	}
 
 	/* take CAP_PIN refs for r_inode, r_parent, r_old_dentry */
+	set_bit(CEPH_MDS_R_PINNED, &req->r_req_flags);
 	if (req->r_inode)
 		ceph_get_cap_refs(ceph_inode(req->r_inode), CEPH_CAP_PIN);
 	if (req->r_parent) {
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index ff9ba09f3b59..030238d3e62e 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -361,6 +361,7 @@ struct ceph_mds_request {
 #define CEPH_MDS_R_ASYNC		(8) /* async request */
 #define CEPH_MDS_R_FSCRYPT_FILE		(9) /* must marshal fscrypt_file field */
 #define CEPH_MDS_R_LOOKUP_HANDOFF	(10) /* r_dentry in-lookup, owned by the reply */
+#define CEPH_MDS_R_PINNED		(11) /* took CEPH_CAP_PIN refs */
 	unsigned long	r_req_flags;
 
 	struct mutex r_fill_mutex;
-- 
2.53.0

