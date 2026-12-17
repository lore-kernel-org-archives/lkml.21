Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526830;
	b=jxJ0On82XgXZbWpYe30PDIyfZYpaL7J526IN3UW+oIMi1z2NSYZuwEXRWpWfy8Y1YPWC
	 0JZ4No++DlYVBKSe2afUmUxH163qpLZlElULe4JSOC6BGOTW2O0osOLGghhzxnsSbPBfI
	 KCwMn+bQHj9DQyf+cnWMnPUAU2K/TQOM3sopQaO2hPfofFopnb/NR3l2f+vgUnzPwmJd+
	 g9q9t646FCAhAc13lM4/dMeOFtAXZI5vBgZI8+SxlFL66fprQkj/snoHtvTxZBd8Ta1KP
	 wlAiU6hrVbj6QR6p1HU780poHUj5TAt+JkM3M4BsY/HO1YSH2s9JUaJHQHClj3OWHmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
	b=rxu5UGp61T1HR2joGPx3IlnEbXEiDcEZKS0pAYqfpuxkKxPBu/JpMAsjuMcbaqFPM8JD
	 bFQq4BrAMTiUR3HqmbRghLpyjAiKyGTKr7g1IGTfD1fYbJK7Kf9mDonwkZgg+9F7hoTXJ
	 H5ZGMUNK7ZQs9evjASCqavuCjE4iDetYEqEaCJK+WPOG0ZDCFoM8BmydchlZDvlX3W4Kh
	 CyUJrtOyC3wbDdtZL8Kxaj1jr3uCm0y3B7wngsYnUFEzwf1ShT+n/AQjfM9NrdAHI8MTa
	 WDQ11mtxj0o0j7tlcRDsxKe8N+wyJIlyFoS7P0yLkgCr24Uf5BveagQfqndosBBv86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DIkbY2JJ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FBE606EDDC
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FBE606EDDC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DIkbY2JJ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso622237f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526829; x=1798131629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
        b=DIkbY2JJlKQp7DsdJ6sGIiaefI5AC9B971KR70Bo7j0WC0sgw+1atED/Y9CH2rSb4n
         j2bPCbFq1enRLqXAd1yTNi/kueU4y7e9apnuCPRf0w2hANIK7Bj7gbbymskZ48BFvq98
         c3SxDVzOwlWc8iPRser7X6WJ1o+KYg7luhB323sNzPnl314Crn6fEPWrwokzwqGGoGrv
         JSb4MfPKOcYGRAiYP5kg46CMJPCA6od1+qNzMPzEg3ae3m7Avo4VVM5IZQSHNysZTSyL
         WR8+n4rjj+rCMyZ1wvus4JyktzZ7SwXrIngQ+FAh0K50Y8J1si2Q1M2bieOAyQqHTytC
         Vvfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526829; x=1798131629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnZu1pzFpe7wPc9fHHhXrF3AP9CnOGLqKMSaVXbYRHk=;
        b=KHJCdK8ANoJdXEyFHKqp7Sa2SWDwr2ML0PntUwM/hRXuQS7rmYVIhwegig/9ZirjeL
         mRSJcqzvasfmisJZBuC3taOM8j8b21ZtT1N26AIP2zM+Qg2yn8w2zXCPTCKX1okt6E3A
         NLRL2y1tJHgiTsX+YGKM1trlY7LSbnGsEg9NJ6AA8C/SH4ozPuUA3hcuOZU36Ogv5tdJ
         f6bAfTSEj5+y+s80ztAi3xEbIOWq5Z9Ff++L6ljXPr22lXnK/o6c4Hf2s2ZuU5+gIJdG
         1PUnYYYaF57je06Hi27bvbIQYwb8xDuPVWeS/t4aYJ0vKhYdxbZnsdP6xy+TQmbey/kL
         nilA==
X-Forwarded-Encrypted: i=1; AL+hErGB0tAW8nP9GoDcm0ZW6WyXxZwLjLdKCo1NfH/JMlMk0nw9n8ZLxCSm30Gx7XJ/sOUIaL3m6uwxv+ydCQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHo1WoAAQiLw6HJWlX8EKUhJdroiE4J7mXvJ+A6sREFhI6npM/P
	/BZFbdCAKml+4DKNlm/su1n81WkM0TlOCL7fM+cfnIPFP23e+OjXtI2GOeWsmYK719w=
X-Gm-Gg: AZFdTZfLMWEoot+E0ngOwe9Ae5IkGyFlqpMTQxkCRh6Ypv/H5wNFH13HR/Rf7PQeent
	T1OlqfD+JMpAcFJI65eYtl/5/RcBfcA6Bn/YGIWuRdQzcBZDCprxHPTf6Nabh30sfinqROU8RHJ
	fhXBnomy7kirJO6NIWFl2ZAZPtO+bk1KFEG6jtkzEGhKuviPR6hMMDH4UVlxa5hR3dJA2zP9+Pg
	2UMAKnSaGfWgYeiszPgBbe7Dtrh8Htx4+1DYGOafHCTh0IlLBCTqwz3LAZ9tHQFi8I7LmUoWUvZ
	pgX6A1n3e3V6duqK1lmxPH6WrA8yVqN86fAMdv392FefLAuOu3AJt24w1nkQcSns7rSNe3EH2hO
	VMEBIFEeSDzN7vFnHTeawSYmMifuqBZwEHpmpI29V+2AoKcciAyWYwaK3ufskRYETpt7dmiRRpJ
	VOJNyP0gMGuzeb6lSByeZk1RiWB2eT7qB8suh1I2tAILzitBNTfuBQ6IAhFEWSnmAmQTUpVVwth
	TLQRqw9+OUFMPoNvYIPEdmkZhJ1Pm0b3kmb7+EtBFYMs2IUtusGnDK3HjZCSW29WwGxLKuF7JHC
	lEYfHSyyyjbMfOwZIFmIe0Tnp6L7gPBx6m72jfwp5CJ5lL/rOvYDdxPuCqwigUi2EHOKAVChYy+
	T7bAn1kK6v9clblS/VPBsSpuueAt9hfzHLhIgI08NF9o7GQyLJ5M=
X-Received: by 2002:a5d:64c3:0:b0:4ea:3377:7c98 with SMTP id ffacd0b85a97d-4ec1de5cb07mr4829483f8f.31.1797526828938;
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:28 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 30/43] ceph: don't kick cap flushes of a failed async create
Date: Thu, 17 Dec 2026 17:59:42 +0100
Message-ID: <20261217165956.2732454-31-max.kellermann@ionos.com>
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

When an async create fails, ceph_async_create_cb() passes
req->r_session to wake_async_create_waiters(), which kicks the cap
flushes of the new inode through it.  But the request may have no
session: handle_forward() puts it, and __do_request() may fail the
request before it gets a new one, e.g. because the client is fenced.

The inode was just shut down, which removed its caps, so there is
nothing to kick: pass no session in this case.

Fixes: 4d9513cf6d20 ("ceph: wake waiters after failed async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 6fcbe8e35774..f90253b46c9e 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -608,7 +608,8 @@ static void wake_async_create_waiters(struct inode *inode,
 				      &ci->i_ceph_flags))
 			check_cap = true;
 	}
-	ceph_kick_flushing_inode_caps(session, ci);
+	if (session)
+		ceph_kick_flushing_inode_caps(session, ci);
 	spin_unlock(&ci->i_ceph_lock);
 
 	if (check_cap)
@@ -659,7 +660,8 @@ static void ceph_async_create_cb(struct ceph_mds_client *mdsc,
 		if (dinode) {
 			mapping_set_error(dinode->i_mapping, result);
 			ceph_inode_shutdown(dinode);
-			wake_async_create_waiters(dinode, req->r_session);
+			/* no caps left to flush */
+			wake_async_create_waiters(dinode, NULL);
 		}
 	}
 
-- 
2.53.0

