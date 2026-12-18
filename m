Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596738;
	b=fT8s5O4BqNVHdKqOjUMP/faiG2zpgj8PM2GBeXanN+F8uaMsrIQzxLCLuTJsqahsI5Nl
	 yeqnsOYbO+FrigNuKigj4PuYxX9rjBSQpSKwtOri+rm02q20+HQzchNKFJ8EiWZcOCaFH
	 EBBN2unzFo3IwNanCVxyWxrpjo/i3nZjCSUwmLj2CHcrD3+K9xRn6SsOXWVfabAmbVdZZ
	 Nqzz9jtUoXOLVdb0YOJE/cEV2tHLeNTv7rKU8+wY7z8sChXLNokl0vHNW5gK+xhCnjS0R
	 hXH4AcHemC26keC0RS3pTmT4VtmVoWdNX4D8JcMBBjUW1kbkzlMFZUpwVBLQ0HOOJXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
	b=tg5r8vcd8qRXMcRP5ROxcqhqgOBZIdQBCUq7+Nnoh3cWOA5wTcrgXCmKau75sK5mB4vC
	 rb5SmrmR8gccvVtljf212ToDBrCmSlyUNerrv3f/8wlPbf+/4NQvkpRUlqZrgAG4sTOxc
	 PfkHqV0t7fYCAngedFvwOpwdfqim4VJujUfWOcY3ToL7guwpYY69i0fjvnKC5ykcsMCSn
	 +S5uOsZTAj+33L0lpx0bm+ntvpZtz82Ewrj9JWa2C2t7FK2izJCS9QnGUPwEz/y2Vd4k8
	 VpFNqZJ7+8NGpv3GWQl7wJpnnDPX2I3WI4dKCL7wjLgLyeDPaTA6OWFRNdYwIpIcG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R8AbIiZt;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6826606A6AD
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6826606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=R8AbIiZt
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd84544573so14571755e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596736; x=1798201536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=R8AbIiZtTUI8OeyjNd2zKIxrqaopBrDfokzYcV+s29Uon5s2ef5vzOREuzMx+A/fQf
         7VYMrCmnUS9eKU/dIKTWqGLcJDZ8wgLfgIMSOhHxbW4u29IhTukwNgsXS7OG1QOG2Lwi
         eJw/HUgaQ+Y42fflkVcM49RKwhBdKx/6puPPz5oX2IWx/h4bwj/9+VY7HdNXAaAbxheZ
         IQ09ZEV8a14W2Ipr2WahOJUGuFPECoHivE82+dDPCwn7aQIMFxPumyKdW0pkfD4s5uRO
         EsWNBXzMG7a5MZOlfgrUIBaNP/Fks0UlTkjP/bJO6fq7RWFTvtBA9EY4ExYjN7AMGh2u
         43ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596736; x=1798201536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=oayeFo53skWDFCyJdqaMDDWLcFpKnd1cHinZGUlQxClqEQAgRFpEVgmvFCeXmSuBgB
         z8TmHv+5wXrCdPenLQ5da9S7RXlaTHmJLnvvK3Bl09BQnXu/XqYyZYfUB8iGze/2Z2ar
         e25uulEnHPcFZ34xTviCOdU8MXQj8IuE5eEqtwx6jnGQtYfRywwjIEFAiggV2OVpkrrZ
         h01RbHhDczSNh2ZZ/qL6QE/aqraHRgt11NxuSDPYwmZcTAie3hcsZGAnWV6TyYaJqJ36
         PKG90ex5MsHAuKRc8uyNX7P5gBCYwQSahNOng5ifxEiJhCi70xAA2UPI1on4ui34JQ+Q
         p22g==
X-Forwarded-Encrypted: i=1; AL+hErHIfcDOVTuEjyDjLAh0vfiIiCT0yKGHoAfmGAEAJPRMnqVhMc3j3bUxhkVjpYVpxeWusJCpKvuR+sCIE8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNmq5IcffL5TP0oQEPZCpBIqOkceYLWN/9YE7HXwWV2tfjDIXH
	NLlqFFOiEL9PSlt/ZxP5Tp+BqefDOOnNqdYrevw7JZgh4mIUK+XM+JZ3wAX3Cj7BbiI=
X-Gm-Gg: AZFdTZdEMXVX+JfP6XCYRd9o0w9iGxuALiFg/BH3IyCkMOIMWayv+HLjHYaVdXvHWeb
	iLUYPp1u5uMt6zRxcFobVlexk9OoSc7bRF/4deV9jFhJsDkDDhh4wwJMwL+WtYHNuoHz2INaFlo
	bD8ISV6+yj++n/TQip67D+hWx6zm9+5NE/Dq6bmnOUQupy2uVz0cHVP3Kp7h4YUZe+o5Y0pBQ7/
	2BCSUl9L7xO2h6mjK6EcfxooCMVahygaKJKrl8yZKhXszk3dvVKtqOxOerS2cU285MArB0UYucS
	r9uJf+OdXz7fzWqfjJ590HVcRATDGtXeXBUCKzIP9mlkGtfIoVxZbuFJH1TzkWKS0bx3JQq/lzw
	eifRMKVtMQFQa4QdhYr2kc62ZGXDhIpRDl2BgbOUHQr6OxlABhbfUykpIpp1ZVmh7h5t9ZmnK5/
	mfEscpad2yiHPoPwwzvnXBsue/STTDB4grXvDSTWfGlaLpFUHf/3jxyfH/alUF5Ctl3Ro0337iJ
	bDSRcMruccUMqy6NzBnTODE/LkBvkoE7YSdXsVDNogNdhVx0o9UGdGgT5qg/TwAJ7n0LyUaEbvy
	U9Lq7qfr+MdMAHovq4sAqs1Gdp4BVbWtH5UY/BoxbP+WCW3kTgh4j7ijNx0O7XDUWAGRN2PavMH
	3rnvWpyICHilsltLTblNLtPWBIG/NmNxbt5aZxDCONjsSJ5l3ZSI=
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr88423705e9.9.1797596736269;
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 04/51] ceph: don't link the unsafe target of an unregistered request
Date: Fri, 18 Dec 2026 13:24:38 +0100
Message-ID: <20261218122526.3429257-5-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to the session's
s_unsafe list under mdsc->mutex, but links it to the target inode's
i_unsafe_iops only after filling the trace.  If the request is
unregistered in between, __unregister_request() has nothing to unlink
yet, and the request stays on i_unsafe_iops after it is freed.

Session cleanup can unregister an unsafe request after handle_reply()
has added it to s_unsafe but before it acquires s_mutex to fill the
trace.  This can happen during forced unmount or when an MDS rank is
removed, and a later patch also cleans up unsafe requests from
ceph_mdsc_close_sessions().

Check that the request is still on the session's unsafe list under
mdsc->mutex before linking it to the target inode.  With that, the
target item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() check whether it is linked instead of looking
at r_target_inode, which handle_reply() may be clearing meanwhile,
e.g. when wait_requests() unregisters requests after an unmount
timeout.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 63cfdc9a9846..49df651408d8 100644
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

