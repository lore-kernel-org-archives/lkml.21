Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861008;
	b=GnjrY0xnUnifTicnWXjUUmfpIRIez2ZdMim2Sa/6zbXcxM8JE5V5p0B1w82s5Ic5kMjf
	 CzNZKCTv7STKg/YmLcTwMqG3Y3MYT6TuqhnoINqHz5/GB98wXj7i1VKTlwBPqqtiVs28d
	 WRH7KYI12SCb/w04P2rAZBLTlACQACf1NdcNuL9/X2CCC5Evu2EOwHht6Trgx62NgnE5I
	 VS2o8wUKv6Hud55/SrNiS10W6fDTBAzqYzQPbqzSMz7/sl252icW6XNMb8GGOzzc/VVxm
	 SLpK1iL7ls/WTR11v85FoWfe866V36dUWvObZuWl1xIHGEZoIApdSKNvfypYTS2k4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
	b=L+3L8hG1ef/TLZMlF5gPo9getacn6fVCV3QERy6AnU15Lzj/UFas44evAUEyA4Q5QcPo
	 88wXYt0UHVKEErfy/++zNJQ7OpSwFn6XkY2oC873/mKBROP08Ycj9xsU002nB2tCmpnHz
	 Xj5P/zrzDs3jQL3EcT4YDiLFUJO7pMXllJpTXiSwWAlT8FtyKiEzeOG+aWGm06l6zwAAs
	 S70RSBMTivISe7WHAa9QG65cZMJY7ib3LktkvZtUuqWMmFElKV/cOPxN4whkPbeLSGABc
	 O6qg+SbadNCC3U1ixX5L92T/MqiVhhU634LwuLAFlkjRSFJ+eEnSNVMBeM7qTb21cLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="Hn/lpw7l";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB26606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB26606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Hn/lpw7l
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so30582025e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797861006; x=1798465806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
        b=Hn/lpw7l/yTx6H25O8j1uX4V3ukrnsQFrvJq/cvCtM0oeWkydhJBpiRiqRatbNVGy5
         kClhILVz6zrQfwu9J2+ZUa3EdRNDUTzDMa56GqeSSe0fKwEPzJeAhZ5HDrDC0kap3LN8
         sZv9SdZuY1sJckPOLIUUzPsyxbkeDIIQh2PMMR4ZzaOThYPpylh4beUFKvrBNybInwc5
         O+cg92BM6O5dLzPTNiy/+yL/CTutOaadSOehi4ilcP8jIXiF6XpAOZMPE1hQriUBpfim
         cjpVpT8j7eMpyGn9K7wfEs5Iz91TvUD6a3/AAQv/QDnuH+8tfB0rqM1IG1hDDMMfz7TJ
         fFFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861006; x=1798465806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5DloLg/HFrqQbZP6SOdAoKgrWCTf//cKZUbsXYcRsU=;
        b=plQu5HJci2d8GQeC0c8YniSuuy2/ehdwvwLnYILiVenAgtabMkQXH/tUasFV2Py4Hj
         z7zJvGFYdpqbN3CZ0F5N8hnQ4H1mMQVB/KFdOA1rTxrK5mJkCL0CPrfAZL9IUayVky55
         I46UiTAbU/8wCwiuz+9zGKpaySSsg/YESZqBTUPU0LD4OjGAX41GHYDuQnwa769wkhGF
         4wjZoKLSTTfOY7o1MECeUSnkKnJ4xu0MF/lOz8aDyu44SCd3aSKX+byA4blUnTyNtVES
         sc328n56cAyWoYISY+2fjgXocI8Cv/tOXWgHrbcv95AZmkYQ0bEnpdHPPynAguI1ull7
         OiGA==
X-Forwarded-Encrypted: i=1; AL+hErGSW07xr5nJqvJwKaYZKdbIzKQg+KRFFdsE7HcZg2wx0Sg9po404GXokSP8QmskGSCMu1Xl9oNEj3+eVdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlUu725yd8E7AiiTk1Zese43L8Ez6KCyenzC8tmUfi9YbiGYrU
	N+kF2/vnD5iT1FyQTKmj12URn+OSMVBibMkx1Y5TMitgZLWtZC9ghC11y3HCBCjVrCs=
X-Gm-Gg: AZFdTZdnj73rHmL/4zKR3wZsheWI6NE3XPqcPRra1kgH/xJUlqhNFwDDX1p3Ub+Mg/w
	+T4FbS3IoofzQnh4BzllIp52TbCGHeu/SfCDd0kMZx2bZR4SqO0cvxVY8U2PYVAmWb2qp6Hxlo5
	XGW6qRyItIRm8aBJ5O3+0KFWUmOORv9JWaz4B+6buW9IFdbsLb48Tco7ehqqRUPoCjrdnGLnnds
	flY8sIxDx6S4ER7/5SG0vLsWewfsCTZ7u5bwsvTr3/wdDtG8I/TKxyIEqi/5LakjIzbLOHoM6B5
	ISWDieNe5Mq201YC/DcCw3YyU0bZ4FsEMsqSexKu7xKLPgEyDLsoJPV3QRNyZMzskxpVP9CB8ae
	JWEA17MN+FdxPxB/kqHFJM+lK3IQ9+UBz3AoAxEm+jWibJgIV29KkNcNyh3DVey0TiObLi3BZyJ
	CrNt7pA3vHS3ptyZNSWY+vrCdAf8igfyiNsJxFOEl+3U4IsU7ZjxpWJBTN6S3AhkNJk8PGGJFnO
	nQfFXeLmz2/4fLXBnEB0q6fszX/wbQBrrM97JlIXAvcgLTA1bkbkxBKlwn8eTf4J8DYxPpCXtSw
	UlLk7P1ZikFSkQLMsyZab8QeH73j5U3YL9xvGMt+dnEUO42UxnWDlHpftUn+D6iSqQS0XqhO3x0
	GZjT9bzMUnSA+Y4ztZfOIB4n7CpER9YvMnWv2tF/13HUlJaaaduM=
X-Received: by 2002:a05:600c:198a:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdbca20643mr78365545e9.30.1797861006034;
        Mon, 21 Dec 2026 05:50:06 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm117271755e9.2.2026.12.21.05.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:50:05 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ceph: clamp the MDS result in ceph_async_unlink_cb()
Date: Mon, 21 Dec 2026 14:49:57 +0100
Message-ID: <20261221134958.810317-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221134958.810317-1-max.kellermann@ionos.com>
References: <20261221134958.810317-1-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() passes the server-controlled head->result to
mapping_set_error() without a range check; values outside the errno
range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
like ceph_mdsc_wait_request() does.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..860c98e46bc7 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1268,8 +1268,7 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(dentry->d_sb);
 	struct ceph_client *cl = fsc->client;
 	struct ceph_dentry_info *di = ceph_dentry(dentry);
-	int result = req->r_err ? req->r_err :
-			le32_to_cpu(req->r_reply_info.head->result);
+	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
 
 	if (!test_bit(CEPH_DENTRY_ASYNC_UNLINK_BIT, &di->flags))
 		pr_warn_client(cl,
-- 
2.53.0

