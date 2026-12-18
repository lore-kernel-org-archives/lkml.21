Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596740;
	b=SWSy8gEWexMPezFOA3PxOT96qkRXVTWFqfZtry9YB0I770AiTgylg41p2Zh80Ylw+NQ+
	 UxAgiuvHp6fYq+ACz3jXBOyCt4ejPEt8JAY0bpML62yJyMp6NKakHELR7FYdL/0UqRBHU
	 AbwB3iG5HB6n98NxizP6LUqEbEOq+meUsg33RRVIKB79B5jwgBMhG74ac1ZflzlBLD4AI
	 CfyXJ5Xwrr21a6KKNDub2rV8ffXaxzQkt59PGNbBBJLTwSDnF3qne4B1JXAr5FVuO6HBb
	 ilRTERa/KWVnphZApiQtbAFGKPy5Up19Jvwo9a9hXY/QKzLrlFVv588I23tLQ8qUz1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
	b=agfI/B63rGA02/mYb6FHwmvNcP/4wozlMxSXh9wHzucNkQdTK7tWslFHdYmC01t79cpn
	 aT6rkesHa8S5+aStPX2TTEadYrG2Dm2lY1o77rDzxxHo5SjfLrddvZkXDgNXd7JM1rALI
	 aINSETuChu0AFDIInEUNqZx8fmBbXrdconPw/ZAsrGZM5yzv7XqJHIWzUUt5hUcnQ/p3b
	 49pSNxRt4JRPMEFWzo7ZJT3QZ/y1UiZHhiYjxHpoaSzHJvVhe1FCB+G53WuTakQWMi02f
	 TZ8kTi3C2OS+b9IIwhPodE0sU3PZYdxZoW7NA+1XWZbm0ma9wDn+nm+Ej3FjgJVAjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FE31jGr4;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E153C60A2624
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E153C60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=FE31jGr4
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14553565e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596738; x=1798201538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
        b=FE31jGr4lqv1Gfnhr+igjBirQD0zapEuPPWG6tkEDVB7W2sAh+qwtWQA7nHIDIyahA
         7gRwyGP5QczqSXoNzvEmolHJx5buy4smM4Zae8q0lSG7hloT92WNZ2ubsEL4mbrW5zsx
         Adu8x5tuNqxY6ZqXxWmnA2Oktle/4GYAxMQcyQp2tImipWvnXloyh8gojcInMMBf4Cf+
         mhNHGSEmH/OFPKDvhwp+5l+YCZD4MZjvfu2UmAz8CpeBW5b/ZPfq6VaR9IfF5/OtaV8W
         MwF37QIXgT/L+Bkn0qY7WIkktQOchllg7gxnszrSMD6clsUk5qdB/cqmYB7r+t1zjoC5
         XN2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596738; x=1798201538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmM50vX7V2B1yzvjzicWiyP/ZGmaojis/lESikrJ09Q=;
        b=lEw4g9hdhuU6lvXuCuG017rKp3Ca+Ac+SJc6Vr0iaTALOd6MSmlr45jJyxhbXmvv9W
         liPuFQeJHrAYxfImhLVTO0vy79ZsFbUjziM0GTKCw/fMGImrsKSFdwh3J8AC3AG6UJzi
         M7V93N/iMuIohQ6LSUf2zzNtKUmqagLDCKtiirfAU+bj9ttT18HhKHeoXuLmrC0DY8rO
         KCi7OL4Eu5U/GDg9G66tsgJaM9E6cYEIBTkIR/AxnJiuufI41K+qwJ8nQFa72wfOvuhK
         m6l70zxg8wUfxpVanyIB/aC1W2/vBamsHVulJRJU0H46o9qD3rsR/XFqnnt/Ahr27kfQ
         ks8g==
X-Forwarded-Encrypted: i=1; AL+hErGTrHmxVZGB+zeZ57WPKC2YnolXpJ5E2G09ZYOVXBkWjY1j2Upqo5+VrXoJ0MtUTp57b8pKOTE6XqQfEwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHC6XbjvRRpd3EcujxfErRVBlFPT/DLCOG+A6iBHRsgN9Iv7CYj
	3YvmGjlbih/p1mSG3XCdx6/cNr1UtkwGWizjDuG5JvOhAjXx8ZlJRGXwED4rymJNzu8=
X-Gm-Gg: AZFdTZc9/IgKHvC/rRQVIQSKFcp5KSFlNT0U9HLfA8oZnvkSHqBx0QFroGmgECF8Cqg
	5jGGjNhwUq88g1id7ny8dVXI0wQLjMY/+IRdg0IlhsmVuYVU7DGaJ0U7/1zXmVvUkjKg839lhjs
	tXsTfrYSsfbg9OseN2RrWTXPV5abufZgrPs1LWys/st9NoDvzMsVxiTthNXQCc0CcC+Xcs/sEdA
	vTYQGs+ENc0SZMG5ETzVktfHhVBrOfWdXYgB7KY+dgbXz6Q/RYWvPrqYG/sOPLxMZ2T6Y5PjSmH
	A2Y37rrt2DqIqP9K00Ogu5Otaps1DyvixxM/EwDnC9I4GckCnixM0k8UZl7vm9sutXF5WoLm8cr
	nhbY0odkG2Bj7q2MfZQd3ev15J8Kg2NcT4nTGSMTLOFsEQEcon4SV+wHvcGSzqGS60wA/HT4s9w
	A5IPJxCq7O0OGv0vLfF44x/GLHwsHWWUIFLW5d8Ou/jscrndrvOG64bObEKctlcGVC5UWViUFXm
	4OzZ2TIvR5YY/F+ITg+ErCIbEIW3shlcL8QVtV3NoVjk1LFNjJpFiF2Gn6xJM7JNXFN8kyk568R
	O76lGoeecWLSTzDCHEMQl1M7bCacm/dRkwyzA/vohgSO3ElGuo3UcjpN3ymWowHQntpD9zcKljJ
	c2zLeCG8sl7uaABFapBvx04WMKjRotFW+l/50PHwbftrcXMoX+I4=
X-Received: by 2002:a05:600d:1c:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bd9e0c085cmr73162665e9.25.1797596738423;
        Fri, 18 Dec 2026 04:25:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 07/51] ceph: don't take over an existing inode for an async create
Date: Fri, 18 Dec 2026 13:24:41 +0100
Message-ID: <20261218122526.3429257-8-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create under
the delegated inode number before submitting the request.  If that
number is already in use, e.g. because the MDS delegated it twice,
ceph_get_inode() returns the existing inode and only a warning is
printed: ceph_finish_async_create() fills that inode as if it were new,
and the error paths discard it like a new inode.

Fail the create instead, and don't return the number to the pool of
delegated inode numbers.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..c60e4d8a1908 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -929,7 +929,14 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				new_inode = NULL;
 				goto out_req;
 			}
-			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
+			/* the number is in use? */
+			if (WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW))) {
+				iput(new_inode);
+				new_inode = NULL;
+				err = -EIO;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
+				goto out_req;
+			}
 
 			spin_lock(&dentry->d_lock);
 			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-- 
2.53.0

