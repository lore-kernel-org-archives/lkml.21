Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839550;
	b=hNishuP8CAZk/Q5HkVM8EyuzUDoBvNolYNzLsCakgGvFQ1thZJ4DXbqHe9fNZRvcR5hu
	 eDMAt1F4KHfdm1dXZcFkiENv8MDCjY1VUY0gS6SEYy23HXUk7c+d7DgqF6lSDXLzdT1n3
	 1sZAlIw/3k2CG0PRkihMzUos1VFcDOEcSqfSEc0wwPxjGRXITmdy8rzV72p6s7xkS1Y8H
	 Lc3tLZaYZQ0Fx0yTZ0J+z4IY0VYcfMCeYpKKjOU20x2njpMkAW75hROcFlMjjZNezXWwy
	 i77bUY3FvjCFAw3nw6UNm/gUnNm74RN7AdlwHhVMi0vuhu79vYRpkab9ytAfUf6eL5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
	b=wHunXotdddi3OAUWv7OkfFJIFtrn6YJS2bajUTZ1gYT5z6qdvlaCg96EM2u8qmbwHcLG
	 II4XgW6DKen5oaiiAVj/VdlYF+iOn/SITZG1f/keApTK8tVuByKuZ80GiwvopbgdAMufg
	 w/BuPH02IF6KMB7iZDUVeK1FFLzpmfejs7TK4JLEH02rVjVbE1CuP9xVHHxN2iljC7Xr4
	 XZviqJdc0aggtlOZCFWe19qHfeJlZKHf7nlWBbEeKjB9ZjBtwhZ9CR+wwb/O4oPoxURQo
	 FmOfVsHN/o+xuINXYbQenXueKC2wA8UmbXGMtshZh65mtmxR2RGvgR3j5Ev2F4NOsRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dctXDaxG;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C4CC606A6A9
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C4CC606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dctXDaxG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so26952995e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839548; x=1798444348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
        b=dctXDaxGflycHK7XAhUMnTKInGurr75cUpR2UKO8G2ZFb+9ITa2TW8GMLljnXn1Emu
         29fLowlppV45pXOBEXXbsMfYkcB7Vtg38DhMDGMnZJpWJCz6s5jorGijetZfOyNOPxHK
         WyU3gOGXMrjwzjgOuRUpcZ+/JACc5aLa63ecLuBk8KIfjvrTfSwzJSoGA5JRd+Clzjg8
         3vL8KZDjIo4/GAWnR/mxaZFKHCLXsbQiE0eMZMCf1NtcsojEYJJDiaZRfiiGc5xpGLtQ
         6Nru5SbcP3IpiicKgBNu6FIbamzycpA+hAbUinIQhIlz5SwDTXkCbQiqoXxxt4PRVw4Q
         +PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839548; x=1798444348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkYN8JkAXUwb9bOslhDW/rJMqTRimch29DgpsLq+xpU=;
        b=vigbCJ/fSeuwgwa7l6MANFT53qxpG+CTYf4oB5SV2zqVe+8HmUwdeGJRyKF+pLn6V2
         ZGITxQmeQZWTDE+/oksacgTyYgnkiqifDa9+K4aNB0pXUrLGGl3dzBSR6DGgInH28+bU
         OxYeqSNvRD/n9XFB5wpWFH3lQL0ZkO4rbg8cbPePvfUTtZi/mYWXaIwBJD+BQ699euY5
         z4OreJMAyhRsdi8evhurquxqIP8az/TBhgyqpXVb3hObv5k5PLnelPr5pCld7K30wVBo
         ulYl7x5YcSBq7+wOsWbuEkiL3Lhwfw8KlQDecYbmClkSze804baogBm421XU9Af9X15g
         qlAQ==
X-Forwarded-Encrypted: i=1; AL+hErHU7BfXJFQsr8P3iu2HQeCdNleLgvQFifVYp0Hgtj182hFkaSmNqrmXbWU5CW9SNaSsGb8VJGAG7XFG/fI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/ERexW0GG2Hgjorr3nmzWxW9RFU/sIOnA9Vkp8vStgJhblbTr
	9FGku8F36W1Vo6im2q4EtKraMav301uzO0R0X+Rc89F4cxG0NPfgn8GAmeZsoeeYY8w=
X-Gm-Gg: AZFdTZcZm80XcJiSlXcLVti3nKlABoPFWExp8jpeoFcT7vW+7BG0U4dzPEYKyCiRnzY
	5DbEHqZqAFnSQBeyhkaZC3KTO5aoJjxd5tdhB9y5EVfjw031/IAhsjOiCXYeRD0drmcVsNWKWw7
	idixt4JHz/snBhaxu8MhhfHUXIxhFcyNct8+Vr2uAqFxKAlHpW9yPW1yYu3vhymt53LZQm+r1xu
	4p7W7GFm6mnAZMnuYFZ00wGNMM8FLfdwCvaPkEoquXNvR262gEz6K3pnK7eEN43coEeT5HjTJ/2
	jnouaCxHxxxGP0+NIUb7OSTqNXPxD5pbV3igvp0YhFeMedL7l8V0OfrR8NEHLvvMO5BzvBhC8gY
	aANB4odYXzXJbDqvknZBL8NxTMY53mLzuv+gZwvYxXyGnsbwna8WTaUou3B/mQ9wvX0ks8HumtM
	OoYP7TCrhmI6iI0KxcRq9L3ibqP3xIhWfOL1oCfUJYjzjpb66jdMwW/Pmic9iDvrvfGgOJd7hPn
	NCDmlmlddGeduFaNQUDGG1M6zeppCvFwpMPIE/WYlxYnLml0WShmo9eg76NyTY+eehLy+obTZKa
	ScQxG03nHC1I2ka43pNlfrc17+woja4C6gRasXjR78yF5CqK/pMvzQp/FvygC2cv4FqteXH/RMy
	qHuPrf+kTnGzvC8hQCyeJd4Y2cnNlccnlRKjLSmco+GE6zPfdBw==
X-Received: by 2002:a05:600c:4ece:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdb25331a4mr108431705e9.6.1797839548644;
        Sun, 20 Dec 2026 23:52:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:28 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 04/64] ceph: don't link the unsafe target of an unregistered request
Date: Mon, 21 Dec 2026 08:51:09 +0100
Message-ID: <20261221075220.308494-5-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to s_unsafe under
mdsc->mutex, but links it to the target's i_unsafe_iops only after
filling the trace.  If session cleanup (forced unmount, removed MDS
rank) or wait_requests() unregisters it in between, it stays on
i_unsafe_iops after it is freed.

Link it only if it is still on s_unsafe, under mdsc->mutex.  Then the
item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() test it instead of r_target_inode, which
handle_reply() may clear concurrently.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 6f9c555ef229..bcce96444cf5 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1376,8 +1376,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4376,10 +4375,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			struct ceph_inode_info *ci =
 				ceph_inode(req->r_target_inode);
-			spin_lock(&ci->i_unsafe_lock);
-			list_add_tail(&req->r_unsafe_target_item,
-				      &ci->i_unsafe_iops);
-			spin_unlock(&ci->i_unsafe_lock);
+
+			/* not if it was unregistered meanwhile */
+			mutex_lock(&mdsc->mutex);
+			if (!list_empty(&req->r_unsafe_item)) {
+				spin_lock(&ci->i_unsafe_lock);
+				list_add_tail(&req->r_unsafe_target_item,
+					      &ci->i_unsafe_iops);
+				spin_unlock(&ci->i_unsafe_lock);
+			}
+			mutex_unlock(&mdsc->mutex);
 		}
 
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
-- 
2.53.0

