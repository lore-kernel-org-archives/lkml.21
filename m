Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596763;
	b=INRZk2joTQ85AN5q2HiFR6VM06t/Hesvv3w9Z+fkyNYOAIxK1SLTdoa2L5J7IvqjNP/1
	 DbEzpNOoMAIj1rWuvgw5YHO0aEiRmYkOOlYyUC4CroAJKM6V8xHF3TZcMIoFAegM53sa7
	 TDkBXDIVfHVWjaJIog6NNg75TrMnF1cSO3aJN9bH05Zzlx5pmWYi9evc/CKY0q2tme9IY
	 yLjXQjGydeUS6slb3GNHvIE5bB5om7y9UEnaHvQbdMGyMEMcz2g2PfGPw1umxiTyBWnW3
	 P5uD4Yb0OWgkxGNLeJY8CH9XNGUyllK1+hLGbjFF+uIIrFayWNG7MLZ6HJGybJIX8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
	b=cRjaJMARuGZdOuVGqBHTu15LJJdcn7CGKdH74JN8a5v5YdO6ifVyeDUkRkIOhLxuTPU7
	 3LrLSwTba0yisf5qQ/Ws71ryY9ZYcB0mU5Z1zF7eKsE8+teQGWiGHaZB0fVgwqtlMGDcX
	 K/TIHPxiAqSylnWPThTNtjgGvLBztKV8KLtmWKykxFqN5dhyJMRVoJocPOqQn2tNGolT7
	 2nuyZfMpQA/EW62Qy5fPxjrMPx2RAxrNaZ8ofc06OQZSRHYxM8/vsbpYvPzJFndYlNTEY
	 toVldaUBEebn0sm9HHdvEVWupu0NnIh2kz58aVlocHJDnMVtcezxRTuWATK4oXu2k3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=L+OMiiBy;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A5F606AF57
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A5F606AF57
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=L+OMiiBy
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so16290765e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596762; x=1798201562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
        b=L+OMiiByTlKH3ZtmZNNu+L/QTiAELXVIDas34fAeDgInqMRMMcfLm/nsyxf71tThYK
         sOAgEOU0ydFRlKXjz5an5XTLuXCwGBvb3f7PA825zz9FuQbw7H8aFbEfw2d0iQBfHwQ9
         wNlx/iMwnQVo3uqR+JJ/Q5po9pZ+hFJ/br8dJEDh7naOjVMMgBHB1sIx4f3NJ1bcH8Hj
         USy749EZbRcwtFHlo6rOqZPfYZk4Lf77mhe8DKr4QIB2ZyK8ptT5nurwkaVA8YgEanjy
         ZOgFqaYiXUrk69tG4qHjqvpHV/Z2EAAbxQDomPlDQX1mk/5p8Ezb7bjQs9YxDOzyX5Wm
         bhDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596762; x=1798201562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ghQ3ay+LWmhZYCO6+FmP0Tm20lgdyqJ6cdPqq7dVD1k=;
        b=miZ0Uje6Eh3HcrWkj7jhu1p9HEspihp7U5QLsxzqo2v9nslVeG3R2QGkGvJKO0N+EZ
         AE0qNu/3UsU6ISpF0rh9a4+KRZF7/uz9RNTwQZVfzQdvPuFVgKc0zD/X/zHHoff4Ctli
         isIct0/laK7zLgPhukYDL8mvzVL93sAkA1Iv2uJawB6pT1TFNjCte3KZhSxuWZsp2cJB
         Q33vscKsw5x9T8VzClNy3pbhJQr/F2fJCLqpGux9sMByMrEHr70yqOnk5H8SaOVF29ZA
         kTNYYZX21SbqF9UA83m/uA/nJCAARqYTnPGg1OeF4CIDbkSOG9h1Po7+FmwSRbko/bJU
         Yztg==
X-Forwarded-Encrypted: i=1; AL+hErE7Wu3X674x7oltaus6xxEbIUcMj6sge6821e79INg1eA7Z+bFi5+6r3UQEPABIg+7nqkVk3PBCyLTgu88=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhSDCu+ZqG/PydNY7ytCAInPph1esXRvFHfEpLRWKdF94d/o3a
	kqGRliGToECQn4BE3nz36l4IklSJe9BECCoxPpRUJfJJchdONnGPFuPzRyTeQhLqpFI=
X-Gm-Gg: AZFdTZdybVkM1W03U51xKyN31uZDuDThm3a3t4kF0qbJY/bUsVJBlt/g0mUTDRUh6rC
	tdwVi0jfF1HE7NP2YCnZvW7FYNOU4RKorHEaxSTMLDzDN4nzLJ/tmWN+pquBALhw5+3Z8peweKa
	QxmK1B+G7l2Vq9CKglvUFMBR5priMB1qRPip5mIzbQeyAEgdrhKUIxRlMaz6iJdqLz1KxU5Cfp6
	nLYLXEi72t/Z22PBFRDbvVnPVA6kuVavy3T/IRPRz/YdTmRXrOw0nUAsSz5xZK5v+ye/A4WTw0f
	fDZf2LD+KLc6MBhzeddBBvVrUtcejmdCDk9vJYoFpMw8AUjZFAfXAOPHJQJLasxUdqjx9Mt/JxJ
	TvNN5y+t+m0O39PLDh7S03UUhn57X9gxcdyy+4jIGLv05+r36iv/+oLzP54cVM0UvFHlhWaGM0D
	rsr6DLfvft3HAcEgY4G6mz/SMNaf30REkD1MfQdqxxr8cEuPqOS+ulHuRKVho7uDCi7QwX2vnCx
	KCg/5u45Gq0epnO7L7izj7/IFxpZ+dxcA8vDuamzUsq8O8FBzybtDPwtCGiwnBrIOQHBpaKtXEv
	oXRFZ2nHYyt8Y5x6p/gbt0B0kdOHyuRgGD99c3TZRshwuGfVU/twPH2ajUepudCH2x0wLrl7JSw
	WDYRjGoPI4IiGf43AessMJLBatSKzqSVncpvtiATdh1RM/Ie7dfo=
X-Received: by 2002:a05:600c:4f0b:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bd9e0b4076mr99766745e9.11.1797596761633;
        Fri, 18 Dec 2026 04:26:01 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:26:01 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 40/51] ceph: don't wait for closing sessions when the client is fenced
Date: Fri, 18 Dec 2026 13:25:14 +0100
Message-ID: <20261218122526.3429257-41-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index c49e5bec33a9..e1a606fca949 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7098,11 +7098,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
-- 
2.53.0

