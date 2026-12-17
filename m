Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526810;
	b=oRnvwP2rM6vbZeFHIfh23F5qksdkJ7HwcXoG8GZAkl9txiTMv6cv6Ea1Sk6/d673CqDY
	 otU/yBUtWrr3XQ3tOcnC/I+CO6opu2otZa1K/XeOXNjKdjeOtFzW681MJtBGWcIpy+E6Z
	 IQSsO/cKUVfRvBB8wgPZ4esrRqLjEwzm+6IlvyBikBHwKnfvzFDfooD7gxehjYR/Cmxn1
	 fV7DiH84I6hKeCM+271nn90xsApSIspCBu577WfNbwTQQbuFDGj+nSNugwQZSet7rXZr4
	 riSdeCYYITROWSz4z7THstLo8vdOQnEviOsbpf87hKN70lcAjeequPywIcugbbG1fdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
	b=s8ArvpcXa1oDAobXjH6TNuyaa+ELijT8cLo5JXUN+bT+WiWwSH9CmB6dSKX9abviu+qZ
	 dnLvTdQMPQrYreegMitVptVZyqzO9yCHGn/kU2W8pUW2H9v000RhiRBuRakEwEnc/kpmU
	 joCqIDBhpObZPCCvuZbytHxEZO2UuQ04qxP007Gc/EfVyU4/DMi5HnBh22d8WyAnZbSVr
	 M8cNIkv83+5PtPWttMco2tJ7DSa1rCMfmfPsFxAlErqJvg9p173mCb8ObIE9uRJonRYDn
	 Ftg8iGUlxSgi/Cp/FydHNWRnDHpBBn3zS+zInHza5lsHVJQTH71NXQk1lkzYZ5xhS7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZVSM1nUW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E283F60A2606
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E283F60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZVSM1nUW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so8201045e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526808; x=1798131608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=ZVSM1nUWpyTh02nUupA3jAPGOdNwOWVmB774R6pIXjglJHWWvv8OziAFCi+n+llz6d
         JfxXSUEXfa1e03KMOKvL7fcLBK22Bo4cUwj3Bhl8a6h1QsnCMV22FaNdSD/QMXENdZih
         7rRMZgMFPhIbCqhsgARgX+zd/r4RO6NnBkIL17WNmZIFtGNddzelDxrwbJ32EGYx4zcx
         olU95cFBysTGinS4q0A6AtEvH5cfPFdONXOCPwBRL8sz5x4/5W/p0lIv4ZB9RucOzO76
         SZzH2bd/jsJrKEFCFqGu/+jkG7Or3YIetyxV4/sosbUI6sdlQsmiI6vworuTQLaaSqw6
         Vxfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526808; x=1798131608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFcPPQk1CQhAZ+0IFymQn9P9vy+KJVpL25XBVYhgKoA=;
        b=Muuykc8cP7kwbb1SOR5xFReD7jgr6KOwaCcmVB+hRAMnTsIqF/eOBojSyMTMT0DWYn
         pT+yut5sNYkF606lHnUzLCLyoZo4bDyHpNhPfnm6Ts4mx1lSLpZuF8iUfmXT2GaIlYpC
         BqS4iF+LiCediBJQWTEmdzx7b7I03EoOCCCwI6VHmVlZ3BIZimgCQx0YGpuZIOT4Ve11
         HUCbebArQ+uXrpLCyhrpDFN6gs3B07JmPPHhMsM1/No/nHojYFbcfP46q23vSBC7eOM4
         gexYyUuwzZPWnG/aWbpGcMNpT8F+/5Kp3w2/nxeEkF0jk+sy7xHBwwA9VJWgGDf0KS1O
         hBFg==
X-Forwarded-Encrypted: i=1; AL+hErGYmiPHTo1H9FyKovgHhDxiul9glnFnjESaUmdaeqe1RzzP9rpVFIDknt/x7Xg8xCNgjlckaA7WP2Tm4x8=@vger.kernel.org
X-Gm-Message-State: AB4q+uESew0ACweCo6XBE8fUPMxDI74rs6lk5/m8RvBz3zBipS8O3JxN
	1xKQbKaQjFD5+zkVxhhgdxBoiYcGSZ/hIpKIThFgdB/x+rmOxAcW9St2pLy1PJ+eLsk=
X-Gm-Gg: AZFdTZdhkQbgjEo1ju5u2fnI9q8K5SXTMUaFm8Grwk8PTSL7addNg/uWKSyi5vH0A2p
	CAyLnn3zDqLoev3vWB7E3oEZiW+7nFgnT9g7fLaeUSrBxvRV2870WUGcPW8F5WF5ykvpZ1xXHbb
	k7wfX2xd93t1GtyR4AUbgG/9L4VBUkaq7ouIxvozKTdzTxAyIk0tt/LoHv7fNjZIBYYGVXaeeww
	iTly9SHm7P4OPWbe9CqMzqEcDha9TM2VGW88XR9jBvkhMG3uH0VlMQwZF/H5UPekGrOyiGICkFQ
	tuenwUN2jBYRmHvR5ynQjlpegIEQZMCwd8pFna255XTzEFI/TR0At1nq6rVwvcIIJBB4+OZ13bV
	MJnyU00SMRPM8nWZnGwehSjFGT7GsPnaI5Y/YfnPlH8hSHazSXJecHHsvKCgFDM9hVqYYLAbIHW
	IMNOolWBzmw68Rq31yrrFnNIwYhH0mHFLm4kvC1TalNNb5Sqs6FMtYvyEYZHMHrXhBEr2omJOTE
	NzvYafl2QDzO7apZtHtTIJl8rZl75ieKarK0d4ugLk/IR2ZJaHRLm3lZWezYr3nigOfucUY6Z8s
	L6m+NQCAx43O9UTn+UumtoeentPNCgJK+ZM+D4bJmaaBiQFpcb0/5jgvEEW3C3aG9L24u3cCee2
	KCkaUXccPJCVbVxV0ih1VTBW4AnAOTGiPjZVs
X-Received: by 2002:a05:600c:3b8c:b0:4bd:9417:dc50 with SMTP id 5b1f17b1804b1-4bd9e0b49f5mr41350565e9.15.1797526806943;
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:06 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 04/43] ceph: don't link the unsafe target of an unregistered request
Date: Thu, 17 Dec 2026 17:59:16 +0100
Message-ID: <20261217165956.2732454-5-max.kellermann@ionos.com>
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

