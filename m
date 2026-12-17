Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526833;
	b=fCdfx/qhjr8As/peLGwq33Hql5jIOAMBwO7WGGAnLoX5wkI53owJxGRLvJJIgK9cZs9L
	 xZn+tJs1rXzDWM7hCpvhsJi+8npRC68KsvrPRjbYfEP06pCQ7rkMhimL9Fm4Eybd9zG9U
	 par5tfhG0KZK71icrOXDLIspkEr42IaHL68GJ+BT88HdXs9CyXfRQO+iScG7drcUVSpL4
	 VA139waGo9ApzOyTC3/RuW0QTrTcb98kIVXAcoPR8uYOEyBmqVGwfQk7qTR7RGIbCPqII
	 xk9Ug01zNyy7qRjMEqB3Rd1qtg9wRlONdWparj/IfdwGI0UjR7SJnaXrXjEsjAIyGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
	b=Yd4S01dtAkJLnqUeZQ0v4Rs7gwGEx/EV+wayjWUWRtJNfOHIc1J6P94Q3FfIfWSbOKZs
	 nJMSUl3Vnc9RSJbzgtyBEr4vEAJJeA0Oc3exb0nzeLuAbLE7HV01KsKlpVO6THEQc6/Ct
	 QrG23LRubqmHp8aWzaa9LwdlTrVDoWmStOIRpmEth29E4PHhG54sQTRAegRls8FmG+MPB
	 q+JDRuYMIP0W51s0K23QZBJ/hvswZwaetlEflCkG1MCxIiIBg5d1S4biZuH5WIHYNbiZQ
	 Jg24knVcH34wlt4HJ1uNJVCXuSdGtTCB/ccY9S61OrNHMh6K/ILE8BtWESk2CLG0sCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KDh+xew5;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324E06070545
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324E06070545
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=KDh+xew5
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec72108a00so538497f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526832; x=1798131632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
        b=KDh+xew5jPx8EfQdOuoOplvLvfIxsvrBEeV+ubCeA5UjqTdxTn6cyaYKbI9X748NBP
         wx6sP0i1M605QXf9mqhoj3LdNXQnaymfi0g2MfQyo3D5S/23j1ztfazI0HwVMMD8kWNl
         24kQtZ95sol/tUnhOkgnDazPZrzEjvxSHG+qy5xTeqQhqcf55C06bTZqYcvxCKaAxg+h
         nz9xNFi7XOdpQ5+U0r4hZN/izNyMrzMxrKCuF4dCdIp+UEPYyh0DV93aTZgWH1RXJ62i
         JkcTZWleHdD1DiBkrYYL5HAGF9JbPVv2Kgz/M7d28Zd7S5fCFdAJqqUQ2m4qSm2hmoVP
         PuOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526832; x=1798131632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m8Cos+2U4SP+9ErJIYY+DkBEHjWWuw+QuTwFwfsCwaU=;
        b=ZfzyYvTmOEFNl0ZffR0m3W23M7bBOx/RfR83JNVtbQQA/Sl3i9pnmfs9pcHmDUMjm6
         CL3CvR9MjoXNDO3iFRgAP8iqP4pr83xPax2zfTABbnxOyNPlbe4bIi2jUvVqsW1jlLfU
         wx9tCFosGbINOUNZIm4eQydY52rRaTOjrDJTzecCi/QMeKzwnUrh9eXKUPYK60qmOb30
         ljM++bNlyWEh69aoQ84EnwKFP/cZVx23GCaRfgngqX0sTXpXwkbt5u/wLbK7PBStImS3
         Qdf+h0E+Wdd1aC3ezB2H9LFkOMQ7cC+fCHQ4wiSjT5nC/gTfw6GQP9w1KIuJF0yQFBls
         QvMw==
X-Forwarded-Encrypted: i=1; AL+hErG7/7RMxCDhIsrh9S4T30dsAGhFMYybBdmSAS6MoiclkZ8R81OKW8D1IomzPK3sXZ5ARuPzR4zI5/RqvcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvrmo4QEj09vhoTzpjLQTsZUnX/t3ALV/TpMFOt1r/PzS67AOE
	+QAvceJCzIGfF6rfV6WZIxS+6CoQE9LwchjLNW7yL530B33PBRHyVsDHH4ZHF870BHc=
X-Gm-Gg: AZFdTZeST/ctzUYOcQpSHrsgG3M3U33cNHfiT2h4lYeYzx/ZPK10uqRNJNrbykQu8uY
	4a8hTzkqSPlKoq1aIIGFJ7RPkHZbUuTFeYKqLhlS0U84SZU3+khF50eYLgEq2VWtoe60FbACG7u
	Xp49Qm6JUlvDh7kX8Hbm5bHHz+JyoGt64+MWue9Cz0YD2+j2ieu0J8nYm2dL1dL4PVDqeMaaaVv
	XXPm0t3shEKbnC0zrvubK/STNeQqKYHKJsH+/iq21XhTNVUxg8LakcDKYsf70LkzhIYK2gY7cRS
	FS7tQ/cHX7Nbr4BsJn3lg4eTWu3dHJws0JkHJO35TZqr7xteH0B1zcWtYhnWdDQeLRYA7MUPqrP
	BffYzhzMGhU+1T4sYnWRLVw88Whct/UVxCYDQIRdzYeFiXkbvUTD1Suce8JqJMRL0lSu4/BGBpt
	yUIW52L+a3SZ8yYNrCgtg4ExPYBeOq3XHHc3jf8ZZgc73n5oiZlPyJosG6RTt2rb4jIOU/bJrEd
	lhThBQiitTuGq38scGQ2NPyYTZwkY34Qv3qiceJKyoJ9SEdQfXUOm0U9sV2Hua/ODKmfJkGuf60
	l/8Hq4bqV7weHWVPti4IakT6QuSK8iBRWvOOIUgaCKDpQUYfeO+jkEq1R2NrZTqhKqgQ/MyOnJ7
	0/BI6BI8DW6B4RTdB7t9Ej2mvdbSLpYJKeN5Gn1kkiIl2huSY9xI=
X-Received: by 2002:a05:6000:24c8:b0:4ad:2699:74ec with SMTP id ffacd0b85a97d-4ec1d6a6415mr5456656f8f.39.1797526831587;
        Thu, 17 Dec 2026 09:00:31 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 34/43] ceph: don't reconnect sessions when the client is fenced
Date: Thu, 17 Dec 2026 17:59:46 +0100
Message-ID: <20261217165956.2732454-35-max.kellermann@ionos.com>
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

check_new_map() reconnects the sessions of restarting MDS ranks even
if the client is fenced (CEPH_MOUNT_FENCE_IO): it has been blocklisted,
and ceph_mdsc_close_sessions() is tearing the sessions down.

Don't start a reconnect if the client is fenced, and abort it if the
client got fenced before the connection is reopened.  If that happens
afterwards, the teardown closes the connection when it unregisters the
session.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 3af299939841..8e2b8859597f 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -5475,10 +5475,11 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 
 	/* s_mutex -> mdsc->mutex matches cleanup_session_requests() order. */
 	mutex_lock(&mdsc->mutex);
-	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session) {
+	if (mds >= mdsc->max_sessions || mdsc->sessions[mds] != session ||
+	    READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO) {
 		mutex_unlock(&mdsc->mutex);
 		pr_info_client(cl,
-			       "mds%d skipping reconnect, session unregistered\n",
+			       "mds%d skipping reconnect, session unregistered or client fenced\n",
 			       mds);
 		mutex_unlock(&session->s_mutex);
 		ceph_msg_put(reply);
@@ -5519,7 +5520,8 @@ static int send_mds_reconnect(struct ceph_mds_client *mdsc,
 	mutex_lock(&mdsc->mutex);
 	if (mdsc->sessions[mds] != session ||
 	    session->s_state != CEPH_MDS_SESSION_RECONNECTING ||
-	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds)) {
+	    !ceph_mdsmap_get_addr(mdsc->mdsmap, mds) ||
+	    READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_FENCE_IO) {
 		/* not if it was closed meanwhile */
 		if (session->s_state == CEPH_MDS_SESSION_RECONNECTING)
 			session->s_state = old_state;
-- 
2.53.0

