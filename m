Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839553;
	b=YfqEkaSuW2iqkrJdJdOmiRsaEeEAVFoYHF7GdMo0L441fPfcDQ0etIeZYHe04z/g+hHX
	 yrPfGeES8RLJnVj7eo3poYOpG5narpOhsHpCQVY90XsXM+J8OExZ80YJwb3eLnm/JkEJC
	 G8G/DM83wsDBBX8wHKpee4iaQ/Y43LNqPU6Iv1wGVFsS9K9E/jZCLT9YFwc2ZcX9cY/n0
	 ihSiyNAruL+Co+eMA1CAaehD2HhE9j2cUVryQjP+p4X59Hmj19rnJBR/5PlN0S9eTsML9
	 sfH8DJY6XFmNlIYHU7DFBaN0RQf6L/j2xc631ajGPCpRJWUNaMAW0snLxe4KV8r8+yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
	b=LSEvjzPTv6Sr3i2Z55xHnQosNDWrXcQYkM0PKytQMwAIw5cvhDcX4Nigd/6305rdhLA2
	 Jb08HSB/0yEF7q6GspQ4i3Hav8Ef3OdYxkvci07j8oDW8ONGz8G2BPNYcMXlvF8FFCtST
	 D6OTiKbMFEYlQ7NSnNR5r5f3TxDQLdsA3l+UgkVKgjO+Kxzh3FbVvGbKRntT9Bn19UyCR
	 kJQt2SzSGEI0AghMXMbyBBopTTB6n3XnegAXmhSC5Re7cKiHa6Mm53g5Gfr8li6DDTljH
	 a2dTTpCg9rJ9nQgmX2Vc8/S3QuMuz0xY1GDA1iswKC3cTRflkV/HHKll036D0ngnXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UEKBUt3+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB43A606A6A0
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB43A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UEKBUt3+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so1760071f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839551; x=1798444351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
        b=UEKBUt3+AZXyCj4Em3U/KwxIwbCuSHCcbYhqDrObxOlkA4m2B7V0i7epofR3kkFX3A
         xEwB4c3OT2U7m6ye7ceXMrPPukHMVIexUh0EHwtOZqBbSAueegAe25E97zNtq4zMqyIc
         BnUgQNqXsuyqo0Rxddv0j2ybIHYiSv1B1PaZJ1/yV+LiFWm9FAiyFAXoMVxCmBGSFX7k
         X+cUNrqYaDsxvRZmVYwP64V6hBTsV1mO/op0GUqJQF0CyDOgi1c4ALItjbf7TvCWZWZX
         WZazQNOR2NKBJXtjWiC0/21mgLGvVhSszaLTBwOlCHqdTB0sDjAb7dRALaxnlX5eEdBb
         XI1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839551; x=1798444351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
        b=O56KsrIPwo03+vNV3ivNfcH5E4CK2SKI8Y4EUY1wKfU2yivGkC0icVg4sWcxyCS8hz
         BojWkvf0UtmDTYSHcXVwBbtwdoU4klaAk39igDGvsydZ/Pf/CUTqK1TbqzTNqXT7XyYR
         bq5xh+rn4KHykAfCuIYRh01unEeZR5EvFgO/IzwOPJyIdiydpSSUkLFsUVj5MFuBg7W/
         H3yQcKJU0/L/vjlN/XQZlb7PRIl4JzRw8IsIokxfRTEKRFx8TmYcan9NvTQRuy2+xJ8c
         sCpQbQsN/0qkF7X60r6b7wwUqx8+Ut8qxYo2wXWg9k+AaLjxx7GtUG1y/zQV5JZ40VSC
         ZPuw==
X-Forwarded-Encrypted: i=1; AL+hErE1Iwmw8Z/7SgnGYitl4DfiU5cS+dNh1f/UKF9CragRJyOp/A57mRWHLBeAk7NzjtlIOPwogmBc0I+8N/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH7afxs4gtDdARPtl+QKuNg3nFg7uR7ELdNOf4W2pfYnV72evA
	gvyW2YP1AAnOhQOr8aUJ5l7wmkF52VIkl0XdWhHE/ppoKqBMBoD70dr7nIWKgSaH8h0=
X-Gm-Gg: AZFdTZfHro8wuqrmJzp21GoL28ANDexN0OYf7XyFB/lpP/Ok2YxTMUcWFZgOONhYcaz
	Hoity3ffRxWNDCGkusKsAc1Wesg0cRFC+hMBd1M8z/clURSax5Y2aCaiKaMnpxtASxZklSpLk6A
	dpxOmuOX+e2EaImJeyduUUCl/FRA5p2UgLUCyTzz7E1iHjTcBwub+kSwGhN++th2zBlVuGBgEBU
	2THZ4RzWbjbBi/ez1NkUDZuVb5m/e3eSngMTMrYwjE+ZODW4pMEAbzKKx6sEEoAIaiYEut5grxk
	frku3GH1uvZWZhZ6w0frdkcA6Tt98sQwBZrVIt6DoINftGbHZp29Q+fu06gkKnAD6tNiGTQJfbs
	wj5Fqu7NSqUZQn+v3YN6u5Ksh0GSbEEWZHo+ftevF0uvY4WmBXJrxfKQnN9tkbstpUZJNfw4d6o
	oT6ral/GLbRwr+GVmUG+N6lfPzw7yjOkCJ06T3MhDzEFFzmqcTFod2BxIaGcY1locspCVPDEjiY
	cDT+1/9qEA4/MHRzCLN87NaNR/eHCPuQ/KrLWomsUilN3VwWb28WKsw3FoQj/MrPbNEUSzbRcja
	xN3SxoxspZrq52YYlhe9gi260Puy+XMwWcDD87N//MC3jhOa+3ATeMT9Vh7rSoANstTJx5Mar/e
	ArdpnaTZj+s5CKFZbFSleoPX9ehcHIQW3TX+JbjspByG/HVMdhw==
X-Received: by 2002:a05:6000:5ca:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4ee52caea75mr14091232f8f.19.1797839551421;
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 08/64] ceph: don't take over an existing inode for an async create
Date: Mon, 21 Dec 2026 08:51:13 +0100
Message-ID: <20261221075220.308494-9-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an async create under the
delegated inode number before submitting the request.  If the number
is already in use, e.g. because the MDS delegated it twice,
ceph_get_inode() returns the existing inode and only a warning is
printed; ceph_finish_async_create() then fills it as if it were new,
and the error paths discard it like a new inode.

Fall back to a synchronous create instead, without returning the
number to the pool.  As the number comes from the MDS, print a
rate-limited message instead of the warning, like
ceph_parse_deleg_inos() does.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- print a rate-limited message instead of WARN_ON_ONCE()
- fall back to a synchronous create instead of failing it
---
 fs/ceph/file.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 3eccf3b03ce1..700e7e26795c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -930,7 +930,20 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto out_req;
 			}
-			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
+			/* the number is in use?  Create synchronously. */
+			if (!(inode_state_read_once(new_inode) & I_NEW)) {
+				pr_warn_ratelimited_client(cl,
+					"delegated inode 0x%llx is in use\n",
+					req->r_deleg_ino);
+				iput(new_inode);
+				ceph_mdsc_put_request(req);
+				ceph_release_acl_sec_ctx(&as_ctx);
+				memset(&as_ctx, 0, sizeof(as_ctx));
+				new_inode = NULL;
+				try_async = false;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
+				goto retry;
+			}
 
 			spin_lock(&dentry->d_lock);
 			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-- 
2.53.0

