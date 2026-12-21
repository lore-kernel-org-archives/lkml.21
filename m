Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839556;
	b=vo82lN9aul+yojEEdl4Poc6myowtvYy+Cq064pg0cgsv1T/DU8aZj22cGQm3OZcasDCS
	 UCx2dsAgl+TuvScMX5CLMAciXhnQMZCDdEGPd9j46IwjqIPHrfq/0DDTNNlBviSIqPcOu
	 WuLc10eWp8lTY8xi6eEMpd/z8Xk1g1IfdI9baxiapVOxK/CeV0Vye9iVWmTRqQkZWEMu0
	 UGhJnZ5VTJBjqVnSCVY0qmChsu9nCauUWz6zoq3NvLbxt8LPRSMaJ4lQaapRRawiNMO8f
	 m2zS4RZKnycbPalEBFU0/duLqPlnAK8Pq7iWmmUQQQZe17RLnX3aloVMTEUs10J0kcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
	b=F4fObQ7TnztFva3ZsIO1T8a+IKurmRbnxUs0wrvtUKdzjEh/qwxVb0UHgm8Z0dkieIyx
	 dBUPDFo3Ja/krCA9Ip0cnNFlyoBCL/OatfMHkG4W5EVDodoQfA3xJda1uQVR7a1JBXiIO
	 aVdacS1NA0QJ+aNBh+GLrpBDT8gTtXy9j3FoUeZR9wU4qPdEZavJSkEBikV/+sS9uN/SF
	 XWK4xDGwxV5K1a3KHiB5iVJv7hB9TAzKDqb/MgZ9gUeUmBPPQAHgzOH/OX9BUoKLcn0+A
	 arG0zozTCyh7U5Sh7c85RPykAxf4me18PS6h2eDX14IImauclXD/hjlqOo9GMJBy7Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RSo3UL2N;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC5A60A3827
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC5A60A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RSo3UL2N
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso61645f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839554; x=1798444354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
        b=RSo3UL2NrI1zscmeikdyt5YNWn7ZKNmr/KqnIfKG1oCyDQOSFIht6ua5mLGQJLSuZM
         +L17vzlJQisv8PHeKj5UuKpnjt+KIRPtErr+fGiARnSIcqa8t78WEUhJFYghGUORZZMy
         bH3tjYBymkdp0mFOUmiIufK59rEBvmVhCJ1V1HoquVrQRGnoZQqSYjcDZoo6r9FYwy4k
         5Kzd2miZg5vr0PyU5Hmy/Dx6LtLGs0SbPvSBfXoeo5lCxDbnmk/Wwcu7DYkkq5v2BbRI
         JhG+L9TzL/lfh+TES7pKPengG+28YYKbb1eDC8LClu31txWRSyXZIkNbOvSsWa3BFU6R
         W4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839554; x=1798444354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
        b=L+zXjobaIdPUK6ptrWml2ILppcyjoUKX93nvPJ6GoMsJvWm1w5ZcS2h5MhnYGOFJo/
         0F8J+zU9bXs+/pb811hwJNunf8Y56//0FkfTfkpZWOnWskDefSTKyKIWK4ipuPAJkOO1
         /jqBdA5rEc3ghALhhgoK4Uhs+pod5mN0z3YSliNLlgkdHYLNMDAfSPKey4Q2ZIPlxB5o
         JuyEQ+ZJJgOBGkiSVTtKDG+Zdq5jjirf7vwv45xm+QIPhPTPbHCSfcMNmD5dD8c7w3LH
         4vwVJYaly/pTw1rRouhActCEINQPlgIcEouWBDQEr11nnVaygw+yZQ+D+c0tZABiTAN1
         cb4A==
X-Forwarded-Encrypted: i=1; AL+hErHFqJ3KZpZReHKiN4vdcRWqiqDFEiH/vRjwvD6jIVdp6BbH7XoXqqPJz76gIzgAsLploz1xNKGx+YIPIdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUbRL62hNKu0W4rlpz4EhUv5drJqy/foMr+fmg/gvle+FMLWvW
	usttBXlnpgsKRJYrevxFhKJiMel3OOpNLM3tOkLjcdkd+RCBBwEAYLW3GsF7IfAWrt8=
X-Gm-Gg: AZFdTZeFT18GNGlFHmXZ4GABvcsArjJPSArCM2zpFM2mQgzkt3m6L6SSNLFJSZFZ2Kk
	XKERpaih/CgQw0kZNFMExvpg1ezLYNnQ0hLClrr9kUxLW8KyK5/5Vj6+wW0hDTnhumsIc5FK4Mf
	4iZrDqKi2voVrlzjEUMpWzw2S7V8pkxLtoIAauzv1RF8ob8rUssXra3UB1fY/QQCC0mJWavh3Oy
	NQSnxVvlnBmJBzefpw6VXmp/1yVp/X5sqBwrf5woArmRPo3mPglSo6NHBLr6afItiGZkUfuSsVk
	jpwYtr+Grz7sP4LIpwsfWgem3SkJt8L4QKvAWv0hA+yx0qe45DKIeFfIZF3l6fbDHCd5Capk6Np
	29V7swSCDjIEz6zQxT4ypAT0cvY9W/yGSimqyKsx1UufeKhHt5U8wsZ5X19s/+75jDxKbHQxIbF
	DCopBsSsOR5+kFFQ0qPlrtENTZ+HMhpFLrVF3TlDY6lweVPBOX89RSXUBDmdOCc0Hu20DO/92VV
	+uN2vCF73Q0LJ6ClIWiDeP3svw08WI04NqfKXIBAILMdv7oPbi9BBM1rfATpX3fYqCQxqqIuyoj
	G0/HiOnC5Dwj+5+ygGsWjGpTBsf1LpkkDl0wpHaJH1ENmO6Dittf0lsFS6uH7KSGn1sW3B8EoQc
	cw41FyDASmjrABeFugEpW+iMD6YhtsjtdFyKsCbZF8PNPLY4NSA==
X-Received: by 2002:a5d:5d11:0:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4eee13230f4mr10165062f8f.17.1797839553696;
        Sun, 20 Dec 2026 23:52:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 11/64] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Mon, 21 Dec 2026 08:51:16 +0100
Message-ID: <20261221075220.308494-12-max.kellermann@ionos.com>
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

If r_parent became stale, create_request_message() replaces it by
looking up the base inode of the encoded path with ceph_get_inode(),
while holding mdsc->mutex.  The inode number is not pinned, so
ceph_get_inode() may create a new inode, which is returned I_NEW and
never unlocked; releasing the request later does the final iput() of
an I_NEW inode.  Or it waits for an I_NEW inode that another thread is
instantiating, which may need mdsc->mutex to finish.

Take a reference on the current parent inode of r_dentry instead, if
it is the base of the path.  It is instantiated, and igrab() under RCU
fails if it is being evicted.

Fixes: 15f519e9f883 ("ceph: fix race condition validating r_parent before applying state")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 883aa807c08e..d9c1544c498a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3316,8 +3316,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
 	if (!parent_locked && req->r_parent && path_info1.vino.ino &&
 	    ceph_ino(req->r_parent) != path_info1.vino.ino) {
 		struct inode *old_parent = req->r_parent;
-		struct inode *correct_dir = ceph_get_inode(mdsc->fsc->sb, path_info1.vino, NULL);
-		if (!IS_ERR(correct_dir)) {
+		struct inode *correct_dir = NULL;
+
+		/* no ceph_get_inode(), it may wait for I_NEW or create one */
+		rcu_read_lock();
+		if (req->r_dentry)
+			correct_dir = d_inode_rcu(READ_ONCE(req->r_dentry->d_parent));
+		if (correct_dir && ceph_ino_compare(correct_dir, &path_info1.vino))
+			correct_dir = igrab(correct_dir);
+		else
+			correct_dir = NULL;
+		rcu_read_unlock();
+		if (correct_dir) {
 			WARN_ONCE(1, "ceph: r_parent mismatch (had %llx wanted %llx) - updating\n",
 			          ceph_ino(old_parent), path_info1.vino.ino);
 			/*
-- 
2.53.0

