Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526827;
	b=0Wvb68hYTDn4kd7hZ3TbxkXegrTUvVy9SS/3pSjclDN6zmMyXiIaWs7Jd3pourWBWU8u
	 BpX115GzyziQgcXi4j/fWDuNpBJCFAl+65FWOfXaDK8cYxYcODy+8CBR5lzo1vPHqLMNo
	 Wsa9KbWV+tt7412VolBsvlu5tIAYxI4wvqr3LE4BvXXC1fU/RT4+jiBeie6mmVeMemJ4L
	 cBdpAu5CCAx06RIra5PL73TOyJUqXKrxujtBC75OAZ2t3IvHvEYCGlPj1aCM/NnrMCxKT
	 Zus3I/VorTMrk543jLQQGFuO+E8ITlCs1sDvFr/qD3SDkGZDFoRm3XKNVYksICDVqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
	b=33DzFtcilFg1om1ExIIpPTK2bXj1wegP68Sl9xO2WCkc88kRorP32gPCRvH5AVAb0UsW
	 Lqu+4oTbmtR1Lhoo+s64/vyRXvc7+yP8ZRCUQjjMcHpdeYKi2QjE+5JAhckHg4soQIdai
	 pu7i8zhI3Cz7HRcrrRo5qKX4MhSrt6ercr9eDVh8mWU+5Mq1kTKgiRV4GMjSIo4dHxSeq
	 fVOO7Fcc4ECF1DLrtMkbR2qLbr8iyOlK5dsJaQ1H0In1CwgcR3mr8o2veHaMe9U4STlWe
	 tR1d++qKoGWHGxuRZvEPCFzz+pDb6fJVvkFheyhML0Sf3qo9EPySkLFEzQaly8D11Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=W5Pf9OwD;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CFC606CC69
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CFC606CC69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=W5Pf9OwD
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so563065f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526825; x=1798131625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
        b=W5Pf9OwDNlyJxw5VMXpQIqbgMHkaR3Lb0Q2v2MGDyrmDE81ujVKamPaa9aqcicWGpV
         S0b0rQ6ijsuRUC3Kc3bqOQmTvZSd8+vnSfJhE+y6G+zasMuU7v7lRhk8HrZBmH/2VgIr
         iZLHBEUgA1DjlJniANhdby8/c+dy+ytYfVsEEb566biRu/m6yES+YurIz2zG3wLeql+l
         q/wE0rW9SQNjBszIx4PP4hIiNjNw8VVX+YmLubPcMR33imVOeP/lQn6o8p+AKd5ajkUm
         aTt8s1XJ1DQYI/IAiwl37ET7Fa0V3Ca0XxUnvCWWEOPVZQUu3NB4SFLbOF3H+b9u2gUI
         k7Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526825; x=1798131625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOyy52AisgdtFaLZJJE9+N8Mf+p86vSFCFC4GRls2bk=;
        b=U4rwRB0WkRsiLH2WiDUu90StoL1eCP+EOyT7LyrunkiPAnqBU3xPhNSoKHLXYHVorU
         QuIXJCALuNEVYRMI/kgrafQb4Ppx4okT4sCVLzPrPDeQgkMJqHmdt+Z60oTkNyXhiS/3
         11e8UvUIB0cSVBCkEsWdprEhwbxcEisEPdd5QICUWh/8Lq3VxxCQ7EKliGVQwibG+7IJ
         yo3n2zXIyUDul00Tdqgi55KWmk8jIAwSC5ljZVmgyufy/3TkHduyrZrRv/kppfuEOWV5
         hzViMpdV63IH2UEZ2F+7q+9375p7UhNWIhPUMt2dUM5j3+B64Lr/39bV9e1PUx5iw/Fz
         OM5Q==
X-Forwarded-Encrypted: i=1; AL+hErHGrbVrfcoww4cH5YifMmqCqu5qy6e398YWDYjtkF0zNwYwkDES4UuiITFjCMfFuhFDzAfCL+LESnEf3l8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnk08NmM35/fK12V/hHOngJxnHkPa/sS5ti33m2kSC46qtrY65
	8fUudJf9Xc+22fsRQuqZc4spBCt1JBH6JTYBeEVKwFVDQtjI5yzei44IyxRVkfK01RQ=
X-Gm-Gg: AZFdTZfdkexj2QgrRziOYjAH67isPRn8akeWJvKR0YorGl0HZR+Afa41F0n+WDjjlo9
	41CqoDrkoMPYRtCUgBLMVLXBMcKnK0md1lkYDY/5c29JTmUF4k/qmuZe60hqAXNNQX7fpavmzQa
	iBWVniTulxA8ttbAIhzzO+gBs3bICJheqVTDUsUN7nBAAjLI64AYwg/utDp8hXFPWCCK44ZExCR
	e5sWqfJQSK+2NxNNgC/lyT+4v7ndWR5BS/E3KmLve+65NclGWXTr4Kg7Bly0O/CqPKTcBwowE0K
	ngzyzL0jjvQbs+ySSn7xEdf4RmdikSX6dLJOacxhCV9yXzkcsvmILC9/ZEelxCphApG+wtnDLv+
	4SXPSijzvIf5g7IQLTKw3hDERoVrvj8m8f+/u3ZUqQqlYvtTa/31n8sJzSN7pYM9AXT2N42R6lW
	OXoogwCgO0+UF6qKlUFOJ8AvA1Q1xygmMk9Bx59LbGWaJ1L5mJZAsJoMUKxi7SamQhQtDtyzMy6
	WCOgEzgGcYurrzczmO2DNov3L7FWPWs+0C/rM3nQLkkib46/M0pMcLT6MG2OCpV9LLBqp+W7jph
	CEKYlbrLwxtFPQQRMEMdNgANbzEpzffLUmQJ0t7FD/sfRBydQR47wpmrXZaGMP/OSE7s7/0tMWy
	NEcyzmObv6S3Hs2yxei5UnCZ7LMzwVbQk3USYfuKoRWclXvkrBqZIIPV9OUhNs/YpdNFRoK1Z
X-Received: by 2002:a5d:64c9:0:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4ec1e6125acmr4411359f8f.15.1797526825187;
        Thu, 17 Dec 2026 09:00:25 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:24 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 25/43] ceph: take a reference to the session of an async create
Date: Thu, 17 Dec 2026 17:59:37 +0100
Message-ID: <20261217165956.2732454-26-max.kellermann@ionos.com>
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
index 8823f256da93..f81995ed622d 100644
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

