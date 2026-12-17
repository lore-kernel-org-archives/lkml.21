Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526811;
	b=1ERgdbOV2A5S87ZKg6Y4PO/3DwwCtCHhV5LrusiWRlaINgrvvjLz4s60YsWdDlsgS04h
	 kz0PvLQxxwWO5/lgjlXAerYAsyDYSVbtRlOlak6sNLeUXBjVISboGb5LxSAugDsZjXBy0
	 7tM6/uunj4tkUHw3Yi1EPtgBvQ6EDX1RY3lezR3OZLQi3RL5jfG8/BTLmiVpFl3rzaIzi
	 Ilqe8pdJHxNQQ1lS5DZ/einG/P25XpBz91y6mffyWffuAvly5KuCYAo8rxFNMtx2jovQI
	 Lycm2kudxdGKvBbh4iz2iyLAcjaiPM9zoMWPkFELfuW0Mls/C/Y5+3F553xQh3FSWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
	b=cy8Xd9Mxtc2wMYrD5hEK2+8mBLDlK6NufGTZ8QDt7qG81q8bhZCx9//8Rko+tHxnUHCT
	 dwJ0U7mqctEiOgLBq3ADpTHYuL2mH9qspcfF8Wc/gDgVgflSLgNiYiPZjFC5HZxl550sj
	 iUtOCEXK9SvL7rTAoTSNts9d442WhuOC3S/llz6n6X69quD3Q3d7fa4IXj2FshTZcf3od
	 ii+zDp0l0BmCU+qIvpU0x87f/ETLxklmG+5lkuICGa0xASPNzIUAQNYlueqqx2EhyznPV
	 34TOswzx8Rube3fwCQCKcD7HJaGauKTBVsxkGiHk1jetY+ppdnxzBEdcz/0upprpVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZtWPMC79;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6655760A2626
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6655760A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZtWPMC79
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so680968f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526810; x=1798131610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=ZtWPMC79FmYFR8ZV/ULHce/vsRwz10vom7wnvfkqSENqunYOg/s4LERpxmMji9G0Q0
         F1+p4ltHhd8f+2O1ipkZG8e4fUXTh0iyQBMRyBECxgl0qT9G8l60qz4nVpLd9iLD3KjR
         AbFyXCP45xzmSvqIFKyrBu3b6oGcy7CK/kWIiHfmy6gKJHLXnL59q3N9aLXoBBB7SNJ0
         JWshkOM6xMWRKoRPAPliZD5h+W0zYVReDNxT/bNXrPZV0z3U1kqG7Vx5Hazszp51od0k
         ZN/beYwnvAUL/cBktnm/xGJKBKbrTvpiSnwvrIc8FH2PlZfKtWP7J2b9AthyvtliTVKD
         Ec0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526810; x=1798131610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZH9seQYh9jA3SFZds90KdssuGlRtZ99IhsHb46xurE=;
        b=k2B/Anc6GjRaPcdq//f8/Ox2RvivEYha0iUNGNGW0ivbbTWk/wIOiLBeWqnWF/0OKO
         ZZ3XSUpt+xjhvO8laSL0Se7HTxHyaQkMRdXRhyYvrkIN2Mgi9yJnxhp8kjnexZYS3u5z
         OAy5j199331GJRuoA4tnidTn3wB+gQqdGNarZYPGBqj5dKww0HGZunLhYpNx0bizzGMr
         iNrsoEu3otb9zZBEkyfz3g1WOl6IQrPdEHSbfTCERgGpCWLMSeFdtb3GalCTwaY648KE
         FriOluSLkFE2b2rLoEA8k5cQ6WgQQ2ZK7ElN6kCVOxWWKEiI4szIwnAMJfePjh2G0Vc2
         jNrw==
X-Forwarded-Encrypted: i=1; AL+hErGVPvuX4s6VGoJT50HKnonDQU1A8mGi2S71WTcnjMZYiT9KXg0YB9CqJ1L+VSB6qSIBljUWxil0rgGCOfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjMJbx+3gBWAdeDepqMCGQf0qs9Y+eZl12mDEgYe2uTCP9jtWh
	wOVRg8LFjniXHf/Vpjj7QfwF6lBVQM6Cn3Tl3bHjmOGlWAYvQfdUgLP4hg921Gf9OUY=
X-Gm-Gg: AZFdTZeR2XPvgdxPhoIQ07I6TXXFLq3V/2ASJmmkON+JL5odvY3Ad6jscqWLz5Zh+f9
	t2xxWGyuAgOHmHKfr3MGRDoimNT7ADzGRCdRDKV3oqUtMbE79Y9YhCDMAOjC3LNyMJDrPcIm0kw
	UO2b84xpDN+g7yTZG9G2TAtXEXE0EyHuTXg+Ltji1ViKYOwiTH4NjnSSngxXvaa1BHmfan1Jgx4
	eE0xc2D5EXno1/Df/Ie6ObBjJ6JGuKmvw/JtjENyS5TLBHYMDA7RLbEbL3gXGku2Bt83CS/Fmtv
	Xde44O1o2Zkb3Ol4RtgmxDGBqZEsuVKkiOHTwLEM+UsqYpEIHiHD/SHxbOs2rqKUZiflRIh+uv8
	2Yqn6sg6lBpxy1sYaOFzfpvz1y1la5U0RUKFAzUicKRyq2Mny9siiIZ+u0pko9yssKMlhZhQzBO
	tHe7OyMDd0Mjb1rw2rjuH2O3zvUe1BJ1Id4e6n/6THVJr6i6RAvlv2zag84NLwlmEL5n9wW4kIh
	nioS+hPvwNw0RQIbRdx3gULjX0BE8b4Bm+Ew+CR+KallxvpY6/tLqcCKSvlZu4bZwo3PVbtFOwu
	veYExvy5fmN3aAOq44SIMUKsgrHr21kTAEzOC7adogFwAKksXwdV4RF0Y8x4ZmLcwhkAO42gKp4
	IubcQP3B3jf1b07y6zDUfmnPtx/XBrdC8JT4B2Hp/rnMTcI1kDZGRgSOfVHdhI3YZI5dTzE08
X-Received: by 2002:a5d:584e:0:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4ec2001b14dmr4749897f8f.35.1797526809610;
        Thu, 17 Dec 2026 09:00:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 07/43] ceph: fail the new inode if an async create cannot be submitted
Date: Thu, 17 Dec 2026 17:59:19 +0100
Message-ID: <20261217165956.2732454-8-max.kellermann@ionos.com>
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

