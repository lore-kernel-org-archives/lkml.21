Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839574;
	b=zEVy1A84+xNh3fN8uwOsK4kko9HogARzRGpo3QiHcLt5zk1wW47BUKTPblnk1YKqTEux
	 qSrvSwp2dgjnY0CoaJu+heI+XOI4aYmfP1Ac6G4Xr5d5QLT86rtjZLsVyD7pk6283JJEQ
	 SURJ1roy2IZMhPgbt2RJoxnM9RAe7UAROHNfL+N9ac0dLVUBc+OjCikIQAVY1zUCYFbTL
	 aCs3HgZmb5XOeB2PqeXR3D4XZuBB4Sc51iwxG1jEVT+1MzQTo8jUNEt3leCj21v1sFTLn
	 wH8BoKVep/qm0o9qU5sSdks/9J4I7ic7R9c/ralFdO1YeXWNJY0h8aGGFD/1F6hUB0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
	b=GUkkhMnwG6dzGYWvei732UQUO/ZFLnwtCR8PV7yFSST3PJyvS2HF3fkbscl9lkS7+BiS
	 7ZaCzWt9i0Jz3liMEVIIzTJ1NhzxQj5BFCobwhdicWWxFhN2mISPFNz5Y+SoYsf3f9tHf
	 S3HPX5sob582A2/AChoyqCbv2THYuvMSWPYmzvvSxMkEa9qb+qGEJT1j9QEl8gvfl6Qt5
	 zeakHcYp+SbWxMq76mIpGzOQeMtcy/T4/0SlkHK0Aqmww3UeIbIl/oa1ROUO8YYO2gUnK
	 9y9hI8VRz4Y/adayKActUmeX0d+aPEBGQAPpIrH+B7sb1X2SBHQaqTmgbfdh9GUjQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OxMJaRyo;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E3160704E7
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E3160704E7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=OxMJaRyo
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso2259268f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839572; x=1798444372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
        b=OxMJaRyojrpM547CE4C8EAdBVrCBtjva57DH3k/ggFDxhVM5vpgPtSGDULYUIawyAI
         rA7eBMhkI+RxQgS9W9Lv92olGnQEISoFxy9AZZU5eeVX2jAKl5vr/xacxx/lAwUT86oR
         /Q76TvAvXdn880BthW2POKJlqT1GntWVzb83GabQY13Xw1PG7XOQ1NZEFJFN0jDxg84N
         TdH56XSZxvvSkAGmvEtMiLxHbTboK9VZwI+deJIDpskG0v0047Jr9Mui+vte/MnvNPkx
         M5C//BQxmSDUwSRCj+qRKGzENsWUlEQbkd9Xqqyr+d7h+aBVjYYT091QVTozsFjOsz3a
         DjRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839572; x=1798444372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1qVtOjI50CiH7zWVAcySRW2UsQQYxFXuJZTb2m4OVw=;
        b=d2wGsIV1trR1vNEkVhLXuicgHZ1weIaaO9ySvoesFVvyAW7CLWvaaBvSMJ+XiIJI2g
         EwJ7LVbPPo8KAvjl/bXBXAWRpNp3nwe/8xzygBcST4EZDdUXrcL6dM9uurO/BZ4WCuTZ
         U+0wpU0QfuXSGHvhUR6SslyOsjn+DxeNanQGvxgdtrBV0aK1jHkZWh8zaXXhUrN+/OGw
         fC3m5HRq/OrV+A1tlRQrZFMcRHu9dYmP0iEkzEuOCwYLiwz0gzIQycFqQ3FqRsQZxSUS
         KR9lhUV0ImWh66Fr0kLMo7zM+69HXjKuBLSgORNDWelBBwzRSBDWc4KJusO8ELOfWL9s
         +JIA==
X-Forwarded-Encrypted: i=1; AL+hErHlvM77nq3WLF9UJCdEySnaY/X+1OlklULtfclgCETQswTt52NHDdkBKUBpN4KuCQoXZM1bzBSwqxuMqCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxVpPHfnn1pEHpq4xsh97qU7Hfm2WRUDRaSZmy8nFM9suGhjD4
	6ybPNHDAAPtHRqPYiVoknaetscLObnbl6wpFxmPzmqwMuE6uziZKUHUjea0u+VYrP+s=
X-Gm-Gg: AZFdTZcDltqNDYvA8eX7f6iGoPTbv0//Zlzv+BynI/EfL3j0pUnCJ3FdbnEdSoI2axC
	8PF9V8QZfoVd7ahPHEec1ZbAyl787XINqd1E2KQk1PcLhMlpN2J7bB2UK74l43m7kpw8NYTp6ao
	UNwFd/siGa7DZT1elpaiAxRMaGJjsJC5fEv1rOPzIjBB6zF59OY7F2mEx64AmQ5XlcDO0J+1rRf
	SBCoO/bCd19nYrvWWW8V6pSJVEOoChaheSxTruGOiKNBHU1qCEziKsFBDlv6KJ5xAXyzXnuG9R/
	piPelfKOL7wxiw48hJjNb7WjLIp5cjydT5c7vLLMs8yKvoeYlGL9GEUBf96XsZ034lzGpK9FglS
	Odki9DgOs1toMGHXFxOie+Ll03tx1xvstchpFQRVdPRrEjz+TY9aaxLwVK/MIy6uu8vl7cMR2MV
	98VYXvm5tf+BQku+LShXqr3Q12znyaf9DW2UJQ3kod93bP4Osz25GkyIcAQ68h0ayAgGaykzYbQ
	MMrlI4ocSazEjX17IQiNfLCgpIrvek26MXPi5tNwqp2bpzK00p1kJzSOV4pdGXZh7ApH+aa0KhE
	wPeqdK5orCnDLaVTPPFCRn1K5LkBCVHDpJ+DrodvS9TlVM0RqrQeJbqV+02VW3f1XftQvA8zkA8
	qWfOX+SNUzn6V0lWvQf45+ofFzWVk72gUlreNVoQ+uUI3ahjCn6U=
X-Received: by 2002:a05:6000:2dc3:b0:4ef:b417:8a9e with SMTP id ffacd0b85a97d-4efb4179d72mr4903282f8f.22.1797839571927;
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 37/64] ceph: move the auth cap of a forwarded async create in a helper
Date: Mon, 21 Dec 2026 08:51:42 +0100
Message-ID: <20261221075220.308494-38-max.kellermann@ionos.com>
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

Preparation for the next patch, which must cope with a missing auth
cap here; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 8aeab0d2550b..208ddb043a18 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3769,6 +3769,46 @@ static int __send_request(struct ceph_mds_session *session,
 	return err;
 }
 
+/*
+ * Move the auth cap of an async created inode to the session its
+ * create request was forwarded to.
+ */
+static void move_async_create_auth_cap(struct inode *inode,
+				       struct ceph_mds_session *session)
+{
+	struct ceph_client *cl = session->s_mdsc->fsc->client;
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	int mds = session->s_mds;
+	struct ceph_cap *cap;
+
+	lockdep_assert_held(&session->s_mdsc->mutex);
+
+	spin_lock(&ci->i_ceph_lock);
+	cap = ci->i_auth_cap;
+	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	    mds != cap->mds) {
+		doutc(cl, "session changed for auth cap %d -> %d\n",
+		      cap->session->s_mds, session->s_mds);
+
+		/* Remove the auth cap from old session */
+		spin_lock(&cap->session->s_cap_lock);
+		cap->session->s_nr_caps--;
+		list_del_init(&cap->session_caps);
+		spin_unlock(&cap->session->s_cap_lock);
+
+		/* Add the auth cap to the new session */
+		cap->mds = mds;
+		cap->session = session;
+		spin_lock(&session->s_cap_lock);
+		session->s_nr_caps++;
+		list_add_tail(&cap->session_caps, &session->s_caps);
+		spin_unlock(&session->s_cap_lock);
+
+		change_auth_cap_ses(ci, session);
+	}
+	spin_unlock(&ci->i_ceph_lock);
+}
+
 /*
  * send request, or put it on the appropriate wait list.
  */
@@ -3921,8 +3961,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3942,32 +3980,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
 			}
 		}
 
-		ci = ceph_inode(d_inode(req->r_dentry));
-
-		spin_lock(&ci->i_ceph_lock);
-		cap = ci->i_auth_cap;
-		if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
-		    mds != cap->mds) {
-			doutc(cl, "session changed for auth cap %d -> %d\n",
-			      cap->session->s_mds, session->s_mds);
-
-			/* Remove the auth cap from old session */
-			spin_lock(&cap->session->s_cap_lock);
-			cap->session->s_nr_caps--;
-			list_del_init(&cap->session_caps);
-			spin_unlock(&cap->session->s_cap_lock);
-
-			/* Add the auth cap to the new session */
-			cap->mds = mds;
-			cap->session = session;
-			spin_lock(&session->s_cap_lock);
-			session->s_nr_caps++;
-			list_add_tail(&cap->session_caps, &session->s_caps);
-			spin_unlock(&session->s_cap_lock);
-
-			change_auth_cap_ses(ci, session);
-		}
-		spin_unlock(&ci->i_ceph_lock);
+		move_async_create_auth_cap(d_inode(req->r_dentry), session);
 	}
 
 	err = __send_request(session, req, false);
-- 
2.53.0

