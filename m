Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859197;
	b=l6xqlRPTTVRRcwD7jje1FS5yWJT0Zz4Azzy8eMqg5EkDUng8Uf8HbRTMVdr7RfnUQO7m
	 xUwuuipz++2f0Og0CE4GgQfu9OgZmhh3MP6E5nPRXi0CAgObPXIpHYNOL904DX0L8yQgK
	 /ZlYY8PIPZstMNiC27pKozamp9Ze2l+rSkX1LRuBxT+eUhRUC5vuP5cthXitQMSj1K81I
	 GsOIlnJYD1gRnh0Fq3DbRDCJ2LSfJEeNPMbQ/T9U/T26z431HqlDqhxjic5eCU8hY6r7e
	 W06e9d32ZoBryuL0y9bsPSHBXDO0E0lLhWK2LpmxdIfF5MuVyJ+p/fBLGW29HMrS4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tlCOMeqMWQoZFhOPdA/k/MkcISgQgww2pdn1zG/4Rrk=;
	b=PH3ibqz+mxQ+NaanyiEr62N0Uo6KCmGp32raqiEC+QIaEHRjMmJ8eEPLFkSTokEkwQiY
	 vCIzQnjaRSmRD9bjqRijjApseA6k1rlKmT+ZTR7igQvqlITT/qPZfUMqEv/xGy3iS2Fw9
	 ihi9tMXNYGgA7THISpNu/NkbWF5J+ayayWgWUoAZp2iCwj/l8sWoBZzgMQXkHgBmg/zPW
	 qAtto2f2eh594vMpsWLK2oNRbLaWqaoWLQvrT5Nfb19jj7jkVx2cRIRZrtBd5Vuzzbz4f
	 XRvIWc5k+qkVtRJ8Ltr3nJB+SR/lEcxqbblzDDbc1/uF7Mlp8PHsoYXMeIu7pwQjueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MRbQiOKa;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D090B606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D090B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MRbQiOKa
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso42082725e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797859195; x=1798463995; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tlCOMeqMWQoZFhOPdA/k/MkcISgQgww2pdn1zG/4Rrk=;
        b=MRbQiOKablqgL5mKqaX8jaJ2C1tmDSgbkiA4f6ZWHEy1tAlE3tygy26Hw9nhXIoiba
         LidxTd8qa+ubI+mrjYbWL3DSUzt3zBLQzJ6p02qkMqGn2OC6qbJ88k4Ho/VjB3vfyXR3
         BEPg3Usj5TJp3TE4C9otjvssF7/gQffVoWshKzhobkcvg8MIrcXiLOGIaCM5c4/+SNdn
         HLhcAKMdkuKvh1eelYYxdWVmwH2uWArLyPsrcQ4n3hjz8f3DN5CnLUBka/K10hS86oNd
         V3Auh+o7pQzn0hcIxCDIVpI1YmFlCVD0BTx677k1HNcB5UR/g05B+KoXe+UA1NCFY+yH
         BXBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859195; x=1798463995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tlCOMeqMWQoZFhOPdA/k/MkcISgQgww2pdn1zG/4Rrk=;
        b=J8HltDZ1/eiKdQlrrd3iZpD6MSwhey78f1WpSofJNeTwZCok0s2FuEKTlWjRk+nVz/
         cj5JN0Yf8d51DVNnqeDpUP1QHL5hzTbC59cYpmu5sQ/bafTtnEZ01ugRePjgTQidFhYZ
         XmNb/3RIwCThgEy+Wj6K3Ru2pgpE1//jUC4AGCTwDkoAdLS59mNwsnLibsXnQj76UdgF
         imWF+Duqsze9zBmfvNBmdar9Nr1KhqCnlV6jESRAcQASkIUXJsqQ95HnIB7ZAf8JNM87
         Lq0fA/yjZn1n6K0Mn3GFZ3iQKkQx9NB4b5LXow7Do4sTyFx+yelikLQR/kYnYElYzc2B
         euBg==
X-Forwarded-Encrypted: i=1; AL+hErE35oEJW52aexRMkmcrngCc8WTO+/jMHEDn3mKLjg+sp6cIG/ICy5fSvW4GkUaK4ArpPmG03KlDIOba1/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh1WcTL93Em/WovADKdnyHg7EHlEzhpjW9FL4LQf9svDxzdZOL
	zty/HzKxnvcuxOHIqobERMAIbyhA8SsPe2c/S3tzCQf10FYRrjbqqH05sXNdAuE/16w8EM4DNF8
	XVHwQlIw=
X-Gm-Gg: AZFdTZeQq6K/xwDVPOmWXWUEAmlWYX48V+PITqlboL0Hv1Yhv+QjfyV7u5HMNPTRL10
	EdGC3o4bbqFXL5r5+qkt5FVBMjvNQwGtXmZufhP0NTxuRwWiHCQsMN/IFwcHIPQNHyDvyLNDLbz
	g7cchKOSwql4/boi6q4EmA4tulkhfw3mtmO6gUJoIcA9OT/x4CslhXQFK8RvCAUXOmkb76pM5Uf
	ybFe7oeFVS8U7VumOCVukHVZSHFu0hf5s+8mtbWf2QMf8OlyeOr/CAALXbJgO3gmFW8iBp3CiDI
	eZ2cfH3QjVxHfyuC+fJymYG9EvEy3fyQQg8JE5JKonGud/Eju2Y3aEqKOtDAykO9e1FPOgr2JNR
	AjoJ1eyqj2CA61p0aA/9rrqDTnHc3F7Lp8xUgHy92taOhQqa0MGvdn36OOy/1X9tD4OzwPEH7iC
	s13Q2pcnNVVrGxYGZxGHpt6HqPRHyUzh9+NXof25EyOZ7HqvVzrDtJjRMtkjxEok9Z68eOm64je
	JXO2YSm6LHUhFLJAJJmsKiFNd2kf9zKEm6MUYtGYGlImmKJYeghx1fXqS5vVPmSWUDnN4k3TSmu
	7cIjUEj/qRl9q+nTrNuSra1ckeWga6N25WvGssCBIIaXF8LjHKrHzl0StNeZBAdpCSQXgCZ97LS
	wztBP0iGyuSMr8A+yi5v9JxH8KC1EilwyWBzmq8C9nmfPJymSmLY=
X-Received: by 2002:a05:600c:8b66:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdb256b11fmr113653185e9.10.1797859195213;
        Mon, 21 Dec 2026 05:19:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm203804935e9.9.2026.12.21.05.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:54 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v2 3/4] ceph: support RWF_DONTCACHE
Date: Mon, 21 Dec 2026 14:19:49 +0100
Message-ID: <20261221131950.787808-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221131950.787808-1-max.kellermann@ionos.com>
References: <20261221131950.787808-1-max.kellermann@ionos.com>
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

Similar to commit 902893e39076 ("NFS: Enable use of the RWF_DONTCACHE
flag on the NFS client").

Set FOP_DONTCACHE on ceph_file_fops so the VFS accepts RWF_DONTCACHE
for files on Ceph.  netfs_write_begin() gets dropbehind folios for
such writes now, and so does ceph_write_begin_noread(), which gets the
folio of a lazy I/O write itself, with write_begin_get_folio().

Unlike NFS, Ceph does not need to defer drop-behind until after a
separate COMMIT step.  Ceph's buffered writeback completes when the
OSD write completes, so writepages_finish() drops the folios.

Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
Link to v1: https://lore.kernel.org/ceph-devel/20260401053109.1861724-1-max.kellermann@ionos.com/

v2:
- move the netfs_write_begin() change to a separate patch
- new patch: drop the folios after unlocking them in
  writepages_finish(); folio_end_writeback() never dropped them, as
  the folio was still locked
- use write_begin_get_folio() in ceph_write_begin_noread(), too
---
 fs/ceph/addr.c | 11 +++++------
 fs/ceph/file.c |  1 +
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/addr.c b/fs/ceph/addr.c
index 28463872375b..987f8e6f0999 100644
--- a/fs/ceph/addr.c
+++ b/fs/ceph/addr.c
@@ -2409,7 +2409,7 @@ static int ceph_netfs_check_write_begin(struct file *file, uoff_t pos, unsigned
  * Returns 1 with *@foliop locked, 0 if the folio has to be read as
  * usual, or an error.
  */
-static int ceph_write_begin_noread(struct file *file,
+static int ceph_write_begin_noread(const struct kiocb *iocb, struct file *file,
 				   struct address_space *mapping, loff_t pos,
 				   unsigned int len, struct folio **foliop,
 				   struct ceph_dirty_range **drp)
@@ -2427,9 +2427,8 @@ static int ceph_write_begin_noread(struct file *file,
 			return 0;
 	}
 	for (;;) {
-		folio = __filemap_get_folio(mapping, pos >> PAGE_SHIFT,
-					    FGP_WRITEBEGIN,
-					    mapping_gfp_mask(mapping));
+		folio = write_begin_get_folio(iocb, mapping, pos >> PAGE_SHIFT,
+					      len);
 		if (IS_ERR(folio))
 			return PTR_ERR(folio);
 		offset = offset_in_folio(folio, pos);
@@ -2500,8 +2499,8 @@ static int ceph_write_begin(const struct kiocb *iocb,
 
 		r = 0;
 		if (lazy)
-			r = ceph_write_begin_noread(file, mapping, pos, len,
-						    foliop, &dr);
+			r = ceph_write_begin_noread(iocb, file, mapping, pos,
+						    len, foliop, &dr);
 		if (!r)
 			r = netfs_write_begin(iocb, &ci->netfs, file,
 					      inode->i_mapping, pos, len,
diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index b3e6da844762..cf7fc4e9d954 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -3364,4 +3364,5 @@ const struct file_operations ceph_file_fops = {
 	.compat_ioctl = compat_ptr_ioctl,
 	.fallocate	= ceph_fallocate,
 	.copy_file_range = ceph_copy_file_range,
+	.fop_flags = FOP_DONTCACHE,
 };
-- 
2.53.0

