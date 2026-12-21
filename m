Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839573;
	b=wYVPDceXFIw8/SY8wibqxOQbD8FFuEXH/olyz0RZVyQ5gofqvLTqI+0Zc0E9KyuWMlIU
	 elAlo4x8PmyuyYHMYLHUWfn14h/GlLRKcHNapGjHIioZI1NEbkfUmz0wFx8J6joZ4M4GT
	 rd4og6LDrjvi5GHJnlNIJq4KmJTF9ErKGxgaRfnLb/b75iX1+/Qk4HjYvpj3je6QNSpuK
	 y9uRnYEEe06diElR8WxjWndxo3c/lEWu7j+5VEpQMYq1POBzOlZcw0l3t20oT6BNdJ/6+
	 sLMse3WJPmD4MNNPGOPHQ4v5d9PRh3uacwUt9G/4lIBs3cGyFApX1LNBGSW1dzWEOng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
	b=ce32piue/BuIxplvPp5u9lgwRGfeExSq3efH5Si03UIjpyOER/vOUS6WQeiqW3fwnp3h
	 fec+D3Krzw5QWQPekC6wtRHGrWRLA8Fv350kU3iPoXvQ966mat1jdK1PZKuIDBqoQFqPA
	 +YvOvfcpl+LYWI9IVlotM4TPoPyt+PM2IpllbXp4XnP+VNbZEzJB1Q8YJBpRU29wxk2S3
	 Q15Gowfn9K+mm+MHyTGA9oxutkxpjYSB4q3xDS3Y0iwd7x7hA8v/XT7b2TA/SpVX+kKv6
	 xBzDug0beoEkoDLhSwd/sbNjtkdJDNF0xNgP/34i+NnvyOHXAa65nRQnyz43wsIXJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ve1f9GGY;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D126F60704C2
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D126F60704C2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Ve1f9GGY
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2262085f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839571; x=1798444371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
        b=Ve1f9GGYjO0nuw39HE5kSzyfLrfVr5LxcY+7lOYdwz5V6kbNdZSVy6HRyXmyTy7EcX
         7aClBgAcmaDOxymPHkzfmqBBMnE4HyEg5J2epK4fUHPrg/fPGhlYrmKytC1KOQPfFeqc
         hl/21gELI5lkOuJ63bYgJo0QdCuV+D5rWKWG+e5z6b8Ie98Pqmwy8RJWSf+wypih2Bp6
         fe2qo9nS7pZ5fDLYivScHH5k44TxTFSC4m7kbMTJvvvskJDU1kaoLjFUFZrifwxcTkhK
         Gp356X6vXoayxpgBEhEOqtswTUSZ9nx4gyrmhGLR8SNdUezGKirBhx5K3KbDZ3j7/wXB
         rnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839571; x=1798444371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OgvuZSUzQlVlZC1WyAcwT6PTfe9X0oYMsfmh3st96vE=;
        b=svs0xLM1ney7Pkw3/goJMCQ5DuBT1ndJie2S6nUQfi04zHiPJNil7ybURCvso6pe9Y
         2xUTeP5hBa8/BBqwMkQXVVeNWItiEFf9LSQdDQih2zpUOCdERTJ4GVhHtFxIjQ3qQnZW
         DGVxBbhWk0Y8WCkaGltUrvUDGYQhCZ1xj0vPWnlxjE37zEm7WXPLdwucjKvxXb1uvkZI
         lhsWP/RfsgZ5b37MIGRAMOb3RVAAocR5GFSgKKSapYjhsIGUdzry2teAZWPqDjbNmbUA
         jbjNcS60UVMvj3+1fxoycdhrhdj0eSR2efVQmiPCCmzRKNvH41FqoBh9+jIKfIH3sevc
         xfbg==
X-Forwarded-Encrypted: i=1; AL+hErFrqcuY/ZB1hL+cWDG2N9vRSfgYM/MDOvj7o0YSMLPQ41e2NPEiJbLFzd6zjL165DeX6MBWRsX+HO1Nxjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWPU83PjFo4x2v2oe50NG7ja2m+/fDfOUdeMN8huxESnaclB/t
	yShb50O1QOCNGEMCuZmRzCrJTy5yz9ouJoie35/JhyGq+krGcA3HkcekLsxsq5gXDPU=
X-Gm-Gg: AZFdTZeD1tHZ1WvbP8KayV0A9FQzZ4MLRmuu8Ki1SyyKgLyCNp3eBuurNKhPrJQ+MRr
	x1uNyMtmcUoE5qIoFzOVlaYG99/BWQmcZ/p6dYgUL/ZCNSxfMqtooogr/v0Pj8186G5bS1k5ZJC
	sA/vSe23oSI5PkyOYeGcohkxH1l+mkc2KZ0EuTaA9qTNYjpAzHVZ7zkmUABz1Ofp5O1hbS3ckJt
	mZMdU1A0Dshwsb0GRK+0+wLbmSfXHYFFa8PknGkgDiY5Q+WCbKLDVT8TdFYEyOidFpzI4mkQzPl
	1fem98KeyTPpm21m5axEt6/+o8RycVQ+HB8bKqGE6VUTO8Ui96yv0Hfgto0WqwNcIKVvWk+7Q1q
	VTkXcvAO0mJb/97ZV4WPpM86mGUNVctJuGK28olnr34iVUWzOsvm1QKIQsThk8Dc1K31DWV0QiR
	T3T5LZFFPstX4l45p5nkvIAUnAXka794G+Gqs0FvsigH01tZ3BuRbIhFbcMbkEwpN39rzDDCe5k
	1Knb2mny4MAxFfmbwrSkmEsw7KqagiP724NQs37eZm1N7n90d5OeqvKb6tGLtrPUyRYMGGP+ge4
	tmSK6Uo5NZhMB+bgT+WSd9Ti+Aq9pkh27tOcUA1iOfmN3nHEo6yY1QQU3HHQgStwkKHNNltSFAG
	KreQlG3ET+h0Df8UT7txtfSfdq0lshLJvxf65oo5JrQPDpS+X6qA=
X-Received: by 2002:a05:6000:460f:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4eff30f31acmr133727f8f.26.1797839571255;
        Sun, 20 Dec 2026 23:52:51 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.50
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
Subject: [PATCH v6 36/64] ceph: mark a session hung only if it is still open
Date: Mon, 21 Dec 2026 08:51:41 +0100
Message-ID: <20261221075220.308494-37-max.kellermann@ionos.com>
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

check_session_state() marks an OPEN session HUNG once its TTL has
expired.  It runs under mdsc->mutex or with no lock at all (metrics
worker), while teardowns such as a forced unmount or a CLOSE from the
MDS change the state under s_mutex only.  If a teardown runs after
check_session_state() has read OPEN, the torn-down session becomes
HUNG: __do_request() sends requests to it again and may move the cap
of a forwarded async create to it.

Change the state with cmpxchg(), only if it is still OPEN.

Fixes: 2f2dc053404f ("ceph: MDS client")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index dedfe575486d..8aeab0d2550b 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -6492,10 +6492,11 @@ bool check_session_state(struct ceph_mds_session *s)
 
 	switch (s->s_state) {
 	case CEPH_MDS_SESSION_OPEN:
-		if (s->s_ttl && time_after(jiffies, s->s_ttl)) {
-			s->s_state = CEPH_MDS_SESSION_HUNG;
+		/* not after a teardown changed it meanwhile */
+		if (s->s_ttl && time_after(jiffies, s->s_ttl) &&
+		    cmpxchg(&s->s_state, CEPH_MDS_SESSION_OPEN,
+			    CEPH_MDS_SESSION_HUNG) == CEPH_MDS_SESSION_OPEN)
 			pr_info_client(cl, "mds%d hung\n", s->s_mds);
-		}
 		break;
 	case CEPH_MDS_SESSION_CLOSING:
 	case CEPH_MDS_SESSION_NEW:
-- 
2.53.0

