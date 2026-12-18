Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596736;
	b=vCdL6vl6UuGJjED4bWMQmJIjv1mZZXo3HJT2S7QON05OQiDf9bVci/LTZ8PO8UEv/9H7
	 vL5qXWQYAKDpDXOLmhW73IEFqlmLt7oGiXjmIcopriRZR4jwWz7xJzmDI05qrUvS6KfEn
	 0YntDX+LW/7m4cjSfVytQhTz1StVqr8LNmvHuSZSF6LKCC/7K/DSIHJMrpDTEy1Ugmeft
	 wi0GcVwMXuKgQzXUFWPJ/yRF4mj2EK2m8cMk2aMa0cHmUgvbVBonTPZOSb/EjKMAQlsBS
	 fHooDa55eTdjX+WAU1YsFi342HBkGMXb2R+imM415QFa2fACG0aNP87UEcjM1DtbzFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
	b=UUb/OST8xQ0aTqjKrD7U+v1RupJDfQ5Ity0fQ9Bz/xrOw6CYkDlm0g91ZUQLKcaaVZAY
	 GsJpDmuYnfwd8ZSpNm7ZCaen6dUEzEVvSbZHVOWattDCe/UenSnZKVFvVFHOf9TKNlMAN
	 qVlBXWKACbvOA86e0WqhRU5ilp3u4Le1pKlVWbj97wLM7HLipd2M0DhCp7b9VUv0n/u2t
	 R1hxnWgFMxAgRejUV1hbIufy2aDmN1ZC4MZ6uzEeh0BcWmj4RiE06lAsL6Raj/sWbMF19
	 qDFwJo0lwY7cA4XpH0Co6DqQUZRIrnUAhgaYUCCvHm7dBwFgS7MaU+JMy9GD05GdDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hkUlZKAx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76310606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76310606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=hkUlZKAx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5957065e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596735; x=1798201535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=hkUlZKAxkEDFRxz1qQ1U5oX9hbzTNUM+zSvmlXYWwqIsOfq2JiS4HLgsE3+xcL8O+o
         LEOyPA5yPXGzKnE6z3ibBmobLoK1gJnylRSUBXuwsYA+qDKl2z0f+jriXDFpfenjpq+9
         +poDBax5dx6aIb9DOaBg9Y3YYXibun6qLx59zvSyQsXBNAMgLjC4NhHPagSeFv7V5SDC
         8ncHqLoCxK9b7TcJurL+eEAZXyn/cEF/Ce85OVUC4i9j6NFzzA2cMTuVw19OYuYU+4JF
         yJuHpjdLizlSyyWQD8lYbCVSpXz/CfjXusWsECbysJAAvwUypRB5F/nYY89fPRuJvb46
         vDvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596735; x=1798201535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMnf8N5gyug4Jk19inX5mIh7AT0qarNEPJUAtPtmgYc=;
        b=Wd/NqdxRoIzyZVEdTEppQxHZxwK8VjbDlyWdY0l04Z0lr//0VqKLvnqD324pRGHdjq
         ynHN8AMfq6KrH5Oe2RMoxTsAUCFmXrqvVM3jfmexLmuQtYkxKqC9GYqnuGzX7WixW3f/
         mIrqMzBRlYAZHStOJu5YRXBoO27Lep8KKxoxDNNJGFQyAq/NkFWlXyZI4QsWtjoe6USg
         +pYL+TEp+DNdBwShPZAFDzu8mPE523oI43E10dQnf1jaA/2Lb6zWeaKCulUOAQP6KjXw
         uh44BxSXHCzlDAqcXd/4yylJelc/gYWy6hSdzCUyGw1LDABD53tvWWgsALCtKvr+rzWX
         1ibg==
X-Forwarded-Encrypted: i=1; AL+hErFTQzSgzhkjghGmslmLDxIGKZQ0bgK+4iau7zgbU/5OG4vlDGlcxzhkCijsYYyz3079CEiYIuyOEsBZqOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQ9+GBTxhqHYySrETtz52WiQqWIoHWd2xv84QWN3ZxMQW9chaZ
	DhWNN3/Cz09K3bWkobmD4RE9k/WnqNgpooHfBP13EKAC8JB3Zl0WHSRbF+led/lPrW0=
X-Gm-Gg: AZFdTZfy8leQtmwncHFADFKhgIAu+elyoAVjGmioCWbkA8I2R5f1VBpyEcmKsbFOati
	EW3Io4ws4U7R304EwpJ+Di52zwddlBVUiMOsjzeOaZXXglOWwrHilvzZ03dHiMyr4AmC6YLTT2t
	R37jHIGeextueuf4otuyGt/mZMLM0IATKH9O6o461dGgZiy3MaYlqC+ULMxTZKBDH6fGCVOZy/S
	XflJRHLjT9p+E+Isp6bByOwiABMib4wAU36iEM59TuSk8vjhAxT1Z46plKw8e7DNzTdqFjOwMvz
	4RRb8HRpg/tarAPj15v0bH8whhPFWafDMJjRw2WtsuTbCNEvuTqUl5t1VfvgOQmo4C1E7aq+I7d
	SDku3Odu+j59FKGOKVV5ZxxYB4+DixNnGowA+kPleymG61m+edpXJ6g7ua2degpeU1xlojuDwad
	uLKRoJFDsWErk5QEGvCEFX4I2KbZenTsK4+uKE1oXOBkEOVnozfHpckz7l/GtXrjxPuDUVbgMlX
	Hg6duezNPz6npnecw/N+a6wBxLXBfMx8i93GSbQZx5dMcZZ9BBLl+gbdPO6s9h9ezvN85TUNfWe
	m9eLqLq0RrTZ6nPK793O/Nm/Boe+ONfdOEU3ygbZ8LCuJ9X98Mje68Ths1E0xxHvTFNDORB+a+g
	itHAPwiw7WQ/Jjx4YJfesYjKlT6DaLUWR5hD4fk9jA+TY68Ypaes=
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr93799885e9.6.1797596734894;
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:34 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 02/51] ceph: don't unregister a closed session twice
Date: Fri, 18 Dec 2026 13:24:36 +0100
Message-ID: <20261218122526.3429257-3-max.kellermann@ionos.com>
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

mds_dispatch() checks that the session is registered before calling
handle_session(), but drops mdsc->mutex in between.  If
ceph_mdsc_close_sessions() tears the session down meanwhile, a CLOSE
reply unregisters it a second time and triggers the BUG_ON() in
__unregister_session().

Check the registration again under mdsc->mutex, and drop the CLOSE
reply if the session is gone: handling it would reset and kick the
requests of its MDS rank, which may belong to a new session by then.

Fixes: 2600d2dd5085 ("ceph: drop messages on unregistered mds sessions; cleanup")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 1e704151c675..63cfdc9a9846 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4689,6 +4689,11 @@ static void handle_session(struct ceph_mds_session *session,
 			ceph_metric_bind_session(mdsc, session);
 	}
 	if (op == CEPH_SESSION_CLOSE) {
+		/* ceph_mdsc_close_sessions() may have torn it down */
+		if (__verify_registered_session(mdsc, session) < 0) {
+			mutex_unlock(&mdsc->mutex);
+			return;
+		}
 		ceph_get_mds_session(session);
 		__unregister_session(mdsc, session);
 	}
-- 
2.53.0

