Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=C7A8N1Wz/x9/eYcx50Rg4noHUpJpBqJRfzaaNGuZKG4BfOqi0ctgV5CJ3NEYQhU1OAIX
	 uEnGCSfqjZ0s3veVKgkXx+YZrTETo56Sq/h1ZbJeSCRP/9lWJBwJb7ZIJ59CwRi6l6/bI
	 P+QflFh9ETE/WD7tU3zT9vGUHQNEF3J/F1dMr0+pvUuY1wwnVcF484rk61Zz4A9OyePME
	 ihnBZldWB6wgXOO6feE+0aWer3sHg+fqlqBel5WP81GHwki2qVAyzzAuyr7ESPnO7jVtv
	 XhTTqISWerjTCBTrhiZzKQ2OrkEGAzRBl1NNJfyTTcjFuGGqXKwNw5alKcwkjESK1nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
	b=QSzhzSKEBETFUMv8hNGYuETYq6H1roiUzZPwMfkBJTpn4FnVRZApdUZNoga4JnACA6h2
	 GmAtAEv4vTQokeXOFra78DuFE9UToxC+wvJRdhhaqJ47Fy5pLAvQnXO7XgwfE9nhuymtX
	 WlTSj0K+r7STo6n0zX4XpwXlThEr0JW1crfZE9xr850jZNZC3FIuEvYOJqFnhUrLbzZVm
	 HZ3gJZ0SVSGigJcHDSpZVOBeVAavuwkvEcbxz3RL/WVdhEuvik0WCuTIK0tSxOXloAO88
	 CcQmS/IV3uQnlRjmdA3WZ4LJnAPUDJ5l2glJ3L5HiQ5YBnDPw2/EKEtuYK91efO4B9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cI1QvTGQ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DA360A2602
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60DA360A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=cI1QvTGQ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd84544573so17106545e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441158; x=1798045958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=cI1QvTGQOl6CROkhemXBoKZV8uhR89V0enNkMOsJTAjGxtejmJflo9FGTXPa6UGy35
         qrp0WqvXaApTXN9PTzy1/o1nlhvZIm/nn9vfTipQO5S/dJ1W86JFR82FevIXoINCTxSl
         Uzct4/ML2LE+lrOoYh61yl86i3NGBhE7Q2aUBAvDYspbPB0oGCl2CP8Yt/Q4YSia7tf1
         36YYOLZpdj5kii07qibAdwc/0iRRKb4e7zEHdw8R9b83Gd2snNbcjX6Qmv4wwjsgpxFH
         llqrX5sOcm8p6bp0HlAXWPmgem0OwddmdvbNR9HMywRgS2Sg5Veitin2s5f2WumZQJBZ
         P4pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441158; x=1798045958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=Fo0CHox3wVyvtZl293Qjgu5hBIRi9Gy/taNP6BBUJhZqA3IwzKi50j064M4aGEdhZu
         h1CBddB5I/SrEt7QZxs+W+r2SSKglJwjg/rBKyMWLz76DncByWxnJWmO3exNmdE7xFwj
         6bItn5KQeCC7N8g+r9SezigvRwSTqwkF3zdLTP+QsC4iYlhWa2iWfcCLgmaAliorG/as
         GjG8RwL006MtfkZCL+93QNUpOsoeUem5karOeAVcjQdmrZki/ox1W+uHbRDkoeRFYqjS
         iThP/PQRvKpGvajKLz0oRqBLCEbigF9UTa4ZJqqkylRzbm16oFWQdARhSZwqpwWlbL7x
         2ezA==
X-Forwarded-Encrypted: i=1; AL+hErEr0rNs6RRmD1d252HLGeXved7/e5pO+D+YWginxwl2os2c3K/09K0vko2i0VewtpKJtK3mqHFnDk7hlQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiIUBj9qfysBp/hbSg4n/Qy9dJiIDHtnko9hfJ8wI9J0PUkTM5
	OnO3JJcmpHXHZUgxPKMPxF2Q09SULukQ0EuW66MfGNBaOYc25+rQjXJ4g6HWxzD9jE8=
X-Gm-Gg: AZFdTZf9W1SpSrozgstqqTpDJ07ZCWNjf/1blnoD133ve4zg+LigC1UJRt091wI/ugp
	58EohW4kqemtzxbTM4MLLAoLqebArmzJxXh9OZX2t3FKTX700IyYTz8N53q5fqqcNoEknZPiYum
	XB/1IehfR8mY97lmNFI7o2Qlm+l8pBcNGt7AM5BS8b7pUCZZGYRUJoSk32xeABs5immg/zt6oYS
	8VMrws/BlZB4WO1qNOJXX9QAQQNg9v7+eVshzVxxlnSmpCGqoUmYptkNnlx/0KJunggBGC2VgOv
	lE/DL9dUGlqaYetafZ6vghpsQv69NgCN80q9a3jOHps43/FmoY7bMFM8Cs5tZj/zuOzk4nDC/sb
	vRpPaaAtvI1Yw6I5Zr6YF+qxxstA9PMempFiZRD3YHP+K08KX/ieG88jhHmnQFVKxow+vby1K6s
	ujUJtnqra9dx3z+CAG2ZVAi6a6v9LxiWdTV96llJjCR4JEtUPMzOu07KEPBz+Of+cJwQQbOEXBu
	So14USd8BL7+p257IYHShPf56HgCkV8CCbXKY+7Jg7VSRKscr7+/3FeP/hQmfSrCRKtKZrKWIwQ
	9FHbbrOokeNWc1YJdCF71SbcWVm86sFuG6+hRowjlNlx6eWlvqzvokgroqI2G0eEcv+wvJt3Ckd
	nbdqPQQgwvY6byrHvWMZxd1VLejgH8zyiVdrG+duEEuoCf+tWlxtKtfaLCFmg6VECY+rMiag=
X-Received: by 2002:a05:600c:4687:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bd92e62863mr60880975e9.34.1797441157785;
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:37 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 05/16] ceph: fail the new inode if an async create cannot be submitted
Date: Wed, 16 Dec 2026 18:12:13 +0100
Message-ID: <20261216171224.1546604-6-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an asynchronous create before
submitting the request.  If ceph_mdsc_submit_request() fails with an
error other than -EJUKEBOX, e.g. -EIO because the client is fenced,
the inode is released with iput() while it is still I_NEW: lookups
wait for it forever, and the final iput() warns about I_NEW.

Fail it with iget_failed() instead.  On -EJUKEBOX, the inode is
discarded while still hashed, after its delegated inode number has
been returned, so a concurrent asynchronous create may pick up that
number and get the unfilled inode.  Fail it before returning the
number.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 058f53e24967..941cb3717de0 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -943,15 +943,19 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 							       &as_ctx, &lo);
 				new_inode = NULL;
 			} else if (err == -EJUKEBOX) {
+				/* before its number may be reused */
+				iget_failed(new_inode);
 				restore_deleg_ino(dir, req->r_deleg_ino);
 				ceph_mdsc_put_request(req);
-				discard_new_inode(new_inode);
 				ceph_release_acl_sec_ctx(&as_ctx);
 				memset(&as_ctx, 0, sizeof(as_ctx));
 				new_inode = NULL;
 				try_async = false;
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto retry;
+			} else {
+				iget_failed(new_inode);
+				new_inode = NULL;
 			}
 			ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 			goto out_req;
-- 
2.53.0

