Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596758;
	b=4NbWZZbqMbxX8oys/kdwkfKbWNPY+ZAeIIALDyCmcZmAruve33LwB/rsHFHWs8UuOiah
	 9rjoi/DXSJQBNTv+u/HrhbRhXaN5CGAappxZnz9VqF5JMDkWYYcMPDusRKfQpH1XPpsqj
	 gsxhzo/QrgCJMn/7lK43bhTpQllRAmglF7rVs16R5R8p7/0ESy7oiRxg9nLi4ZGHaERdK
	 AlvbsgG4Pb8psjvsfuRNC4V7CA/OFFWO0QMYssPx7Lt7TNJeH6oqcaZabaLNSChd6AlcX
	 0i8MZOhn0ToCa1+Ibas89sLaQS9kC+bh52z0m9m0VoODseUv5iop2/RNXQ4Wf4AxxWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
	b=maXNC5Y/q+8VGxH0H/DT0n09PxT4zxnJY/+Mpf7qj+STndzrqH0ImrfBvMAeWoNXGXX6
	 n+3V+NgWv1Ip1XYWSMdzfbhOGq/L3Eo/oK4l742+3PwNDoMjrctSlCJLsSsCs3jAsSZAP
	 l4zITfb/3KMYI5oZzzKfHKadu93MduF/cbbcx22qXby/9ivmjXiBKLD2pbcER5OZQHSNW
	 hOZwpcM4KdrC3uvSDgrIcq3Zpj1i/+f6j0ndu7ioE3Z7AxfM2I9UszUimfZ7VJX+K8OMF
	 KLDREJxKnf20wudsuz1vwq1ctIKADizXYnJu90cI4DPHdKo8Sqe6EdTSYDlrgCO2XHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YaYps5D0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31202606EF0E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31202606EF0E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YaYps5D0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so18775915e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596756; x=1798201556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
        b=YaYps5D0lLEmSs35rOsaxOejfeTstKdxp03fExnYF11zaLrIwQIfFKLynB31+edx0Y
         43p2KORzplsgXW9dh+XV6M5/pUNN7RkDUX+Som6CnDTErohgE5is8KUj3CcS3+aaXryz
         J7hMdZm7/NyiNGB/tXIPSTibFKYrmRzrXLz9Yc7ZQBWQ840GVTBeCdaVY2znNX5uCRbB
         20TejAiZNY9XtotdVsid+B4uQVNFwEQrScIesKNzIiPQ+iNNAY7Qd2ubvzyaR/Z4VCyH
         ghbL+tmayAv89yNBP9mKV5RDTLZjsXE0tGIOny0OaoUpmKr9k8uWahNgFKa8bVJ1dsfI
         WVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596756; x=1798201556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pwIcOg9HEWkCPrV9j7SMHHjp9q9FnmryOAixRL/YGXo=;
        b=sm8ljQof9VfK38kw/LCCQ+SPyQD3X6W8rucqwk6mynJp5Icrj3ats9eazReknxsrHf
         r1u6URPfO5jeTLUIn9muAkh5IIiUOgOnpCOJOVv1bWB1gim8c88vA/E3WDtkskBoFo08
         mWFTO5ooEAFzQQ6HFdV1zPdfyLVZPijkAk3g2xgpX+x4PINoxuycNbmjqyDw1uOLfSOl
         +WfXsUpk7iYZyFUUqxsfGPQhqBGTGyEVSVUVAfpyXRpSL4DkaSbEzAURaa1QgueFyQqD
         yAZkkF0/KxEQSk0Ob6xvG8u4nAYbysvm4npscCJj4bAsD2AIAZ/WIYOmslKWgzMwvEIs
         E+rw==
X-Forwarded-Encrypted: i=1; AL+hErHxFQEf94DamKxqw18f8PkRIeTiUE1/lRTqCpVC5GyA9TpyFiZsLT1Bdf+AiW8mIAD4hzBrL4Nmzbnvb1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt2IfoyqNVl/lG+Uoh2Dq4h3klVB+DIu7C0rqYhR+hS97/trkC
	Gam3WyZES/VoKUSDoxHK4Ncc90tv2quj0ZjwOxNV7/PydyizvfNRTike3z+6ZFVG33k=
X-Gm-Gg: AZFdTZe8vR2ViAApe+B5f6wVbX07md/ChJ34pBVhWrDTF1g07SY2rTCl82FVqk9OIZS
	CB4dihTmdHPErbIrFsNzzk4aHLUks5RpIo4s0T5uO4UOIR1nlxeEgoiRrRtrckyUc1oe9PDj9P1
	nHwlc9kgMr5MpusBNBYSutVWnDECr9pXabp9LsMVsscNhlj4JJxuNCMMvSXW87QDb+FNnZ3TB5w
	+DsaOHTu63QLRmEm/aUGYi6cdhwXZoaxLEnPz9FE4RF2OgXzX0oLBNfmpZaAlX/F1rgdzoSe1WZ
	JZlDWtASoTdswK66yzGv6IernM9K3nSOxEpy8NfCthDNt3+wsXoezmpRm2MPL3YNQL4PXSzJ2Mg
	APgH/BG5bPGIZjZKIQh+s3f/SOil0RJZVJKQSKI/h6ZA8MNefitqlU4+NWLUnDVYzJxfB904XiU
	Cj1PKIZdwE0tJHV+VVkG4xNSDEBuEeC1kII021xR77MT2NxIruN9/2Ine9anb1IF813R282zRJa
	eUFTo50fVq53YypxtTsn3304iv05m51si/xJdynBfRAWKqUsf9rIfWOOuFWYXuLY/mCHDnRmhbI
	NNOIri3x2oPZuvRYTJnL333TO/0X7fjyX8z3GWUqhFnvSW+E+QFafzKHHdKzjKgfpE2lXzwxyAW
	kA1Cec+xxxb4UyUdOphR5HZN0Z64v0boD+L3bKwg/ZYBLkgMJIqU2
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr73178345e9.25.1797596755704;
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 31/51] ceph: take a reference to the session of an async create
Date: Fri, 18 Dec 2026 13:25:05 +0100
Message-ID: <20261218122526.3429257-32-max.kellermann@ionos.com>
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

ceph_finish_async_create() passes req->r_session to ceph_fill_inode()
without holding mdsc->mutex.  If the request is forwarded meanwhile,
handle_forward() puts that session and __do_request() replaces it, so
the new cap may be added to NULL or to a session that is gone.

Take a reference to the session under mdsc->mutex.  If the request has
none, it failed already; fail the creation then.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 4212d625ef7b..f98350741059 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -687,6 +687,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_string *pool_ns;
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
+	struct ceph_mds_session *session;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -744,10 +745,22 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		iinfo.pool_ns_data = pool_ns->str;
 	}
 
-	down_read(&mdsc->snap_rwsem);
-	ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, req->r_session,
-			      req->r_fmode, NULL);
-	up_read(&mdsc->snap_rwsem);
+	/* handle_forward() may replace it */
+	mutex_lock(&mdsc->mutex);
+	session = req->r_session;
+	if (session)
+		ceph_get_mds_session(session);
+	mutex_unlock(&mdsc->mutex);
+
+	if (!session) {
+		/* the request failed meanwhile */
+		ret = -EIO;
+	} else {
+		down_read(&mdsc->snap_rwsem);
+		ret = ceph_fill_inode(inode, NULL, &iinfo, NULL, session,
+				      req->r_fmode, NULL);
+		up_read(&mdsc->snap_rwsem);
+	}
 	if (ret) {
 		doutc(cl, "failed to fill inode: %d\n", ret);
 		ceph_dir_clear_complete(dir);
@@ -783,6 +796,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 
 	/* forwarded meanwhile? */
 	ceph_mdsc_resend_async_create(mdsc, req);
+	ceph_put_mds_session(session);
 
 	if (!ret)
 		ret = finish_open(file, dentry, ceph_open);
-- 
2.53.0

