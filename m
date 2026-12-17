Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526810;
	b=4ujnWXlScGTY4kOJtVJMABdTF/bKlSD+j8pUn8HxOMEaiwvjNo0B+OyxEY5chek0uz7r
	 IRT7c6GOzUVcC8XCBqCHSI6xerGOtS910uuep88LOC5k54GLfQ67RqDBQTT/IPARL9twk
	 YiqePvdYb30VGO44aq3/CaAQGzuJSdCjWMStXObrT6i4/QIN9Lgm3qaLsH3tGodBpgFC9
	 GwVuftqXXSmx4aK6nk8UBALBgct+0IY3fplqMlznK4QOi9RuABqVXpw083saMVBMu6/6z
	 WymaUn4o8c+oiYAvjrWo6vfeUtof/hp68fd/XE6K+rra6gLuMJoOnDjz2yW1mBlU51Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
	b=rwGE2ld7mVAn9vWt2PY7qvW7jeIm9GoMo3qufE7og2x98fBk+HwQccWb35Gr8uFwjyM8
	 k3nAoAvhZUlC+KqdLFSBLngtScGKTOQrcZOFJ77HqkC0r3JuMO2/T60St5+quBftOBh//
	 dmTtubiZL6y6QPgRnKLX4W5b94ktFtYaQZn+MOHPoIF1UQp4RXA4eC5fMzOwROf4IVd1E
	 7xtvU7C/W4jdHDy56E6WUpGN10MVmUUuOioUqaEGf9RmPoMLoY2tGRBp9mBq0Nw0vRN/9
	 c5hYRals9tT76e+nrPV5Xo/gaFyyjIlbG4T/wRo8uPVWN4MPVhyIUD2HVTMb6F4VvPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="V/9iE2ro";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11466606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11466606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=V/9iE2ro
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso495616f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526808; x=1798131608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=V/9iE2roDC9wsHhVa8cgRVNEYxJkEsS5sdS0qKiNQdbjec06zrcTLqLANMKIgEfWHL
         7SRtZ9ATnLiLrnoHNIULRIPScHwqYk77JkG3EJVw8SPQiWj6TWVw2otRap/5De95uoKn
         XlsI61PJwROvPtW9j+DB1KoV6uPhZd7W5WnOi5qlSQ2fdBLFmVE7g1zFyWsp4N+JmueN
         CY4ViMHdWT36d9BLRkaHvR5ivuKkZxOH8e0gD96wjTf+6W30qK2TdRAWcDk1NkPXHUy0
         Tsw/yMbUxBVRB2fgdIMX6Y4Tw7od+lrt1mue0J8tv+LbM0zGn5PyQpv5JbAxQvXKN0Nb
         B2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526808; x=1798131608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7xlbB4YNAulOIpLClWHvwzRMFIH7EsVjNn4Lt8Nuuo=;
        b=FXr+jC4CdoiI3slwcp8q49/1323hDbizG6WVOJ3avUtRyErrQRPbdRMiP6DNGUSMVv
         THPVVSrxnWe+AzKRF95bAZt/9GBsKkoXwz5uw6slMISLce5emXpuKNWD+0gYZTQhnGwA
         zc7NO5RdocIiQLfpju4qmP6fNXjVaKjA+toDiKo3X6k3lE5EWAYwsfXJuAmhyedpUpP8
         K3FmKtwxm+5/u4ojkgVaiH/35WUR3+3u3vA294zHW/8iEIn+A27RFuLKOYgErCOIjQlH
         8BzDqaXZzn7otX4MO7HBelR3GVL6ygGWrvg1NWzzswudu/q71aByv39GhG3NWlCva1Gt
         UNvQ==
X-Forwarded-Encrypted: i=1; AL+hErEdwvEe7wXTJs+EjdZUtNpd+5OBtwTtqaocD51C4R/kjLtQy8o2mYkmIXMqcgT2Q0jiYUC2b1pMJ3H6A9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1KXYOvxWlL7Qnjz3qNYDiXyohHijmQRhy7NydP9YQkxx3tO5x
	ZlLf9QO/3bNLiDLjIqp7sbfDO+HY3J3a7WJC6lG9swOm88WUeSfb6xTuoILDzTOwyoA=
X-Gm-Gg: AZFdTZcCQJqo/dj8PbJW2TGKqSk5OUp6e/IgzNlxw2t5urFxNRG+0srhQDtcyXDYxAz
	4aaE08lomaVtIyF6p9fxartS2yJ/EbHcvSR7ZCn+sNvGq4ufEuyB5cLXIwos3khkZcfKeZ97hWc
	71RCUbxUmMScvufjruRUxCpEMrL5sjsLXbvtbLV8WqNfnpQGQSlDkYzPOToqtzcloeNh8mZ1Mhp
	8bWhIRrTAU+S2WMFIgGC98V3et57+VJrtg50GrE2erJbn51rLHe2o5/d5Ux7TqWzgeunMQ+i2Ha
	7y9kpDsxpChwAsKeGGJiWHSg94kWdl0P4/Gubn7+V/LVub+KqhAyyQZ9LBJh51yDd+fFk0uvBJ8
	aIjlnJnK7YTdJY0OcIm61LR+PP4iA0CD+5kHGFqUK+ffxKrPqDt4Ixn22RyQhOAPd5qFS0e7A+7
	LnwZillISsXaEjwNk9tklB65YUxFEP69sZ+l7TaJ9/xW7QZ2KP+VBlQOojxSbXnk7vd9llsut4V
	/Vv6/tCIYozNuC8JL2QAbCAXjCpTOyJtTfwZCrakfxDR7J2Q481zFpgBjHUzlq0py5G9ZNhoXPt
	ei1Ikyt98n/wKK3rOc9+5TsuE2fdam9jfoF7RGe+GHYB+RUYi7/uOmQNl5fpXL1uINmp1h5zLJd
	kna0DU2FPX4MzONcjD9CnUjYoo7XRCJSk1s/LxXlfukA/gbwuY7dVReDl6g==
X-Received: by 2002:a05:6000:1788:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ec1eec4c6fmr5067574f8f.57.1797526808147;
        Thu, 17 Dec 2026 09:00:08 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:07 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 05/43] ceph: wake unmount when the last request is unregistered
Date: Thu, 17 Dec 2026 17:59:17 +0100
Message-ID: <20261217165956.2732454-6-max.kellermann@ionos.com>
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

wait_requests() waits for safe_umount_waiters while requests are
outstanding during unmount, but only handle_reply() completes it, when
a safe reply unregisters the last request.  Requests unregistered in
other ways, e.g. the unsafe requests of a closed session or requests
that fail when they are kicked, empty the request tree without waking
unmount, which then waits for mount_timeout, or forever with
mount_timeout=0.

Complete safe_umount_waiters in __unregister_request() instead.

Fixes: 1c841a96b5f3 ("ceph: cleanup unsafe requests when reconnecting is denied")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 49df651408d8..5fe29c2b42dc 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1370,6 +1370,10 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 
 	erase_request(&mdsc->request_tree, req);
 
+	/* last request during umount? */
+	if (mdsc->stopping && RB_EMPTY_ROOT(&mdsc->request_tree))
+		complete_all(&mdsc->safe_umount_waiters);
+
 	if (req->r_unsafe_dir) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_unsafe_dir);
 		spin_lock(&ci->i_unsafe_lock);
@@ -4235,10 +4239,6 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		set_bit(CEPH_MDS_R_GOT_SAFE, &req->r_req_flags);
 		__unregister_request(mdsc, req);
 
-		/* last request during umount? */
-		if (mdsc->stopping && !__get_oldest_req(mdsc))
-			complete_all(&mdsc->safe_umount_waiters);
-
 		if (test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			/*
 			 * We already handled the unsafe response, now do the
-- 
2.53.0

