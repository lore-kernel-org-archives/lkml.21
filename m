Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839581;
	b=pYaVDc2n+RY+cR4/A2AJ0knq+B4yZ/NFiZsrhHTjnQf4WTmmsN7XUjDNzed0jyYp3ZGZ
	 hbeiWlUEUjD9zuFcmthyVb/zz1zoQx+ZRmHMtvkmR4HQN0hyx7CJ4uBwLNs1nHTlsw3y3
	 l0HvxqTWRqS8DWXvBRgeVPqV2JwXLRUIAs+I9YR5aA55vKZ1xdSlMTI44Dlx+O63dbIJg
	 e+3+//RCDn57vnqjcMxRpaLHJFbEkEoialZ7NGqiZJLB7PG1ktrz4KWFM3fZcjrisSC/k
	 IbGgyHVq7BOlFPuNp5wYw7n3G9kKojUmaQRgzyJWXTz7CMH5W3ZJHENBTtoICxb0i4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
	b=tOktU965u4ShSmn+dJDX8+NDMx0jFmfHMdVWkXapd7gEbwol3JIC6uqYrqgn8H8y3BEZ
	 8plUZL5Dad/OiAUEZv93CsjYwbrOZLacYC9NOuqhTezIldO3l3mzXYbQXDAztRKRCC6sW
	 Uek0ZXwCYcMQN0UZRlf7729dxufl6WnApYqI6tLi0OVoJDZHsm1QJHtOgIXDKSD3DTCH4
	 6aKD7ksds5rNgJzwN/opNDJkLir112eUO5qeosVjenzqYvbefe3pfqZCd0S8GhcTZJa++
	 C3QIxAIPnRZFNWtA6VjHvXdyqFWbkm7cOt9ZLEiVYsEqfDF+Zu3HuYZdRO7lOf9oCTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GHPcq29h;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A910A6072732
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A910A6072732
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=GHPcq29h
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso61932f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839579; x=1798444379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
        b=GHPcq29hl7cMfZJ/URTGzWs1m/RJRuntPij9C69CSN/3QzmfSn59LzRVg4efD2OlzP
         KQk1yIPcHoZJ6iH8rfMZf+pmrFwk1DZfNsdV692L7C6ivZg5yv4pPlaqEXja8hYdBhN3
         H6k8srgvuvzju3o05HkmjjNQwenv16ayiW6FCJdH4Gq6W36/ykz195zL0XbXjWRURpDC
         ZWD4mik83ALycRdEXqnmten+Kwc0h3py1fnUsNorcJXTil+bUwbC43Jye+DaTbKiCoXB
         YUEZcC9T4/iI9fifQ60fWher7aESk1evbX7h19Ypcns+/dDrdYbHiHnuRf7poO0flfQY
         SCsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839579; x=1798444379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pOCvq6IfdpeQeAxgAXVnUXaeAE4pCilHtAyIbgNh+IQ=;
        b=tOWlTHNvPn6DAUiP6Wjfm9W2pULfaKo/3z7G4GFXyMKPynRltYnG3EQI70+/OFo7uu
         fuPWgW9wrS9U/EK7Xx6xXaAHnYk49g3kKRbZYJV9g0+News+wTV/kFBYTIhah5zIYeB7
         iTloMAeoq0VIVY+V9JBBSYPgcf3pyD8MCJT39h604bTXerrRmqZWbjmeYkscVuG2CiVB
         yQSmCrJbGOsCybmLKRt1D+f+pjvh+ttVd+Ny8/x4fdSUXAmgZkMRt/PqrpCl7CGnfzC0
         DC2u/d8kr1nMTiI+sqgXC7dw1yhW5vHRypjFG740T+riO9fUjBE+mVWsNFwH6RPEVmDA
         yd/w==
X-Forwarded-Encrypted: i=1; AL+hErHHN98fXUeAk7KInImBkyhz5Y7lf9iDxMFW8cO4oZLIw4ixBMHdVNYQfNm+yC0FCZPTqbkXSBy9PhjQX8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJUUbT6IJqpZUIlAZGS+mm64x6ccOuo4mdknhf6JjUZWw937io
	wd8/yb98sM5FztFj/2AEg5jLG2W4E7fqleETOifguKZ9CgMM2x/N0PuZH00mUhRu+a8=
X-Gm-Gg: AZFdTZdlj/rcUfIjGUYdjFU7Cdg9189reUgpJX79np2QGRSDTKj/b2deaY+AezT16GY
	s2RSOlwq7lk30wMlC1LSaUms0WcGwAZjc5Z1Bk6Y8/g8zYq6uhKhWbxbisS9on4bJLaSpugO8ga
	w4AMIyOgQEDKN7jrnYbJ+PYuuRaLv3fMR16d1mg1Q9Rm2ov/Jmo7bCg0vG1Z17t6INKjJsYlKcr
	qnuC+SRUXsZHyOESXv2BahMVTWIFm9A2rN7Lm1Cf32LfnOR0L9Ay/pwlDfEhU8OM33XBUrFt26n
	Gu4xBtCS+nrmCdM+fhc8tW0DBCWlgq3cgS3RU0m+CYT8UQm4emA3Q5sP/QjatJK0ByScaNKWpAT
	SccRVK7W/ESokGygo3a1/0XFOlAVJypFaIOUTOBGZnZQRgrqfqtRf5pd+JfnzfNzebH2rzI+Fsz
	Szpck0h4+iFrRnUrxKuRMFPqE9xid4v97bEtnDa7TUNEHwJh3F1RnGeGpBkJNEj0m0kKY6bIWgI
	HUUSyOHSf5zsAgnedSMFhHJmYQYDoiIzNI2UvKjyoSfjNiwOX2dzMXhKuZw6effWPyWo9stg2C6
	DdP3TcSFfIax+ZoDQ9PjZ8WjA5sPAKPqcT+6YQZUUyrUz3ssAypklWUv0F2+726+p46teHY+Dh4
	rII3aw78jlp/bK5sQq6kY/VJGTGZ/PgUJp034tTC/lkCqgCfOFA==
X-Received: by 2002:a05:6000:290b:b0:4ef:df90:e877 with SMTP id ffacd0b85a97d-4efdf90e9d2mr1919500f8f.26.1797839578889;
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:58 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 47/64] ceph: fail async unlinks that get -EJUKEBOX after the submission
Date: Mon, 21 Dec 2026 08:51:52 +0100
Message-ID: <20261221075220.308494-48-max.kellermann@ionos.com>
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

ceph_async_unlink_cb() skips a request that completed with -EJUKEBOX,
as ceph_unlink() resubmits it synchronously.  But __do_request() also
fails an async request with -EJUKEBOX if it is forwarded or kicked to
an MDS that is not active or whose session is not open.  Then nobody
resubmits it: ceph_unlink() has already returned success and deleted
the dentry, but the MDS may never unlink the file, and no error is
recorded.

Skip the request only if it was never sent, and fail the unlink with
-EIO otherwise.

Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index d7cf21623d8b..9b36b67fedd8 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -1297,8 +1297,13 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
 
 	synchronize_rcu();
 
-	if (result == -EJUKEBOX)
-		goto out;
+	if (result == -EJUKEBOX) {
+		/* never sent: ceph_unlink() resubmits it */
+		if (!req->r_request)
+			goto out;
+		/* the MDS changed after the submission, nobody resubmits */
+		result = -EIO;
+	}
 
 	/* If op failed, mark everyone involved for errors */
 	if (result) {
-- 
2.53.0

