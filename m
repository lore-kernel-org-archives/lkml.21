Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839558;
	b=tgZqv2WINGUhVmR7EAXkfZsPSTbqb7qN1m0czMm2GN2p5k49fbojsA1m3tc2HuWvScys
	 9kccawC63n/0DQfypavDVQOb9m+r8TsOATY49Jap9q4olrPs6jEe1M5QPo2C+FTJrYOEd
	 BC/+oUgi0XnnaxAVjbCWaI0N43BgepFx/JRlAlIP2vC7NEXNj/SkwyVV9yNOIG4bvxiHd
	 S5NmkLOMsTDH8hF7DISNc1wSY2gY2Net7g7x/Bd1gE5gfJ5TFxjDmcFQSMIMzzAHccxJs
	 l3t8xJNtH0US1s32DFpjlyzz+g9tb0MDKr/z66vNLMDX0PlS+9pEuVjOhqQgCneXYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
	b=sboj4EbzveHBII+NZRQ0JXBn9NdI6vG/7o3Fp+el9FWCrpO+mwCjmssUPjGLhMm700uS
	 JjiK/Rhg8M+tOAxDMyAB7ioJ3f7OG6I0jXfTeRXyZ7BLbH6WzksehzCS1ZBKf3DyhG3O5
	 qnkInvVY+tS7rBtGQgqQpIzeFmQiUz1ODme/oLrgw1AGI+/vo5uEFinc5uHg7DfWV062J
	 LmApGslKnfnG6BgPw/MD7Tlb/kPaLujeCvyw7tuYYYQmRjych/Gp9FAANKTIoTB7il4UM
	 J129S4RSQvGiLfXAdmQS5wWt3Kmzo0X4Gs8UTtBEdLDg0jeBILWKgosPEtm+mCyRVZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gxjvv8Gl;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF9C60A6F75
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF9C60A6F75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gxjvv8Gl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so30734345e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839556; x=1798444356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
        b=gxjvv8GlcwJ6xgPn3CQ1cZ1nludMOrGgHQow7cwjeKg7fbL8OHrIefnIv5qsXNrc2z
         xcnnNsFMwXHlkf5h9MVgA60eT03KQKb59il6l0aFpx8fxMGpa+LjlfVkZP41WaS4NYcn
         APKP/FAZyMTWircELP5OEwAdek1ziz91o8Q1ku9U2u+Un5yCa2f3iSXDRbPL34Dy5vEx
         Gn83HeB3GGFOdA2Erd0xnOueV+/t0zGOac00Z/obaGHD/mkOpTTn/IVyqziYcpFtXSEo
         cFuekaOSeslDYjv69VhJcEY5W34QIiGlqt7P1gIuaeXfqjPNLsmLzfIoDTHGVw3lOCgC
         tl0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839556; x=1798444356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AIujpEJNxRdorNKXNisiuLFsHQibnx3OZVnW1gogg8Y=;
        b=EKNVFPZr5RmiMqlhdZGsGAHrrJ3CiUERj+9LYJenySA+5OOENg/TGjHbpdmHvlLKPt
         xE7FRRcft5P7Kc006FXXPiVnc5XSC8SdEqCwCVP2YxY/Oo2GHDeLLCkH3eHoufJcAy8v
         DkvW8n8Me3epXHBu+jokDtXiMKkyTQ01WL62YEPYCEVojCUIDCj52sIziHHA8Bs0LoYH
         4zik8KXTNpYGDVRWKCfqPsSlgO/A6FQqxT88DY7ekCQdPi6jCziQqPRSJHuPU9iYfmW8
         SWz5rKyGo4YikaeP08n/3/cbzvT7LFj46a1Qg4rkFXYP+OBV0IYye3beRiARX9JSpBwy
         DGiA==
X-Forwarded-Encrypted: i=1; AL+hErHmYIQca0y4tfbL1OVjK6plpAQjgSx3zPHUkfqkXsGIUgrps9AZECy3sN91HuXV27JT9pHt4MgL3TE1zI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0SOxm6gDJfGFj0IBFIJ9U/n6YFi99ekd8f14m2nPJWXduWebO
	OqyCBLACMX+jndpx3CaHsgPaAgLhZznCC9LMoiurMMlOWGqBlHhINfo229v1+0hvbQg=
X-Gm-Gg: AZFdTZfYqt06wcG0Wl0f9TSgLtIZj4IiLeFHkVvNzJYrz75y2KH26zstyX0N1J73wD7
	b/YERvdR7yex2n6bftauAAgQFXAUiOtl2EBuskYdE0GRGHbBATC5Sl7b7CVtYQee0eezV5B+XaM
	eIuelTej6JGdjDJhsBgrwH7XuADNKFKiGtg8SPcKdKBBbOFwYrbJFm5GhJ03vaxmaVgcNuhjsRh
	hD2/dgvSlIdJ+J9hTEmcZU5le5zqqpyUh4/O0CPujg10T06Cg5U8FCojAD7ze28fDOh2IYZr5XE
	up9V52+tZ/81oULjdh1Vo0MKrqRqXIsSBvsSqnMdkAXxLa9Jsdd5250mmNRXaXc7Glv1thFfV0C
	SkWIVlysQzfHXunPSm7ojEdzcAU5iSKQWezmH8Y7QkNIEQ0kQmCh5s7phTSxDcsqGSfiaxvK8ql
	H048RqIxTxoITcVtCYwxty42um2Z8fjupjpPhnyfGL+6x68pouwt9gtE8GydES/+4og+f0pSEqD
	0JO+GzSDmwUuhg18feQztzKiUDVQEWPcuzzdTZq6yXNnS3rwHJMVfNvgZy9CiI6aGRg253Mrpu3
	hLHwsWEsKBCualYLjzhVQtG9wK7U5swVrsf0WNpI0arzUDONK/Swk8aERBn2qm6qO7J5p2UPl8i
	ulhl7UJOMwdJk/ZmuBnZDLpfQqu2ZrH6UACEIKFsbYTXFDfAmbg==
X-Received: by 2002:a05:600c:198c:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdb2568cd6mr109355255e9.22.1797839556495;
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:36 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 15/64] ceph: continue a readdir with the name the MDS sent
Date: Mon, 21 Dec 2026 08:51:20 +0100
Message-ID: <20261221075220.308494-16-max.kellermann@ionos.com>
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

ceph_readdir() continues a listing after the last name of the previous
reply, which note_last_dentry() saves as decrypted, and
ceph_encode_encrypted_dname() encrypts again.  The result differs from
the name the MDS sent if the encryption key was added or removed in
between, or, for a long snapshot name, if the inode it names was not
available (e.g. still I_NEW) when the reply was decrypted but is now.
The MDS can't find the name then, and the listing starts over.

Save the name of the last entry of a reply as the MDS sent it, before
it is decrypted in place, and send it back unchanged.  A name that
__dcache_readdir() saves from the dcache is still encrypted before it
is sent, unless it is a no-key name, which is encrypted already.

Fixes: af9ffa6df7e3 ("ceph: add support to readdir for encrypted names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/dir.c        | 27 +++++++++++++++++++--------
 fs/ceph/mds_client.c | 11 +++++++++++
 fs/ceph/mds_client.h |  3 +++
 fs/ceph/super.h      |  1 +
 4 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
index 232e9089543a..d7cf21623d8b 100644
--- a/fs/ceph/dir.c
+++ b/fs/ceph/dir.c
@@ -112,7 +112,7 @@ static int fpos_cmp(loff_t l, loff_t r)
 static int note_last_dentry(struct ceph_fs_client *fsc,
 			    struct ceph_dir_file_info *dfi,
 			    const char *name,
-		            int len, unsigned next_offset)
+			    int len, unsigned int next_offset, bool wire)
 {
 	char *buf = kmalloc(len+1, GFP_KERNEL);
 	if (!buf)
@@ -121,6 +121,7 @@ static int note_last_dentry(struct ceph_fs_client *fsc,
 	dfi->last_name = buf;
 	memcpy(dfi->last_name, name, len);
 	dfi->last_name[len] = 0;
+	dfi->last_name_wire = wire;
 	dfi->next_offset = next_offset;
 	doutc(fsc->client, "'%s'\n", dfi->last_name);
 	return 0;
@@ -287,11 +288,16 @@ static int __dcache_readdir(struct file *file,  struct dir_context *ctx,
 out:
 	ceph_readdir_cache_release(&cache_ctl);
 	if (last) {
+		bool nokey;
 		int ret;
 		di = ceph_dentry(last);
+		/* a no-key name is encrypted already */
+		spin_lock(&last->d_lock);
+		nokey = last->d_flags & DCACHE_NOKEY_NAME;
+		spin_unlock(&last->d_lock);
 		ret = note_last_dentry(fsc, dfi, last->d_name.name,
 				       last->d_name.len,
-				       fpos_off(di->offset) + 1);
+				       fpos_off(di->offset) + 1, nokey);
 		if (ret < 0)
 			err = ret;
 		dput(last);
@@ -436,10 +442,14 @@ static int ceph_readdir(struct file *file, struct dir_context *ctx)
 			}
 			memcpy(req->r_path2, dfi->last_name, len);
 
-			err = ceph_encode_encrypted_dname(inode, req->r_path2, len);
-			if (err < 0) {
-				ceph_mdsc_put_request(req);
-				return err;
+			/* a decrypted name from the dcache? */
+			if (!dfi->last_name_wire) {
+				err = ceph_encode_encrypted_dname(inode,
+						req->r_path2, len);
+				if (err < 0) {
+					ceph_mdsc_put_request(req);
+					return err;
+				}
 			}
 		} else if (is_hash_order(ctx->pos)) {
 			req->r_args.readdir.offset_hash =
@@ -515,8 +525,9 @@ static int ceph_readdir(struct file *file, struct dir_context *ctx)
 					rinfo->dir_entries + (rinfo->dir_nr-1);
 			unsigned next_offset = req->r_reply_info.dir_end ?
 					2 : (fpos_off(rde->offset) + 1);
-			err = note_last_dentry(fsc, dfi, rde->name,
-					       rde->name_len, next_offset);
+			err = note_last_dentry(fsc, dfi, rinfo->dir_last_name,
+					       rinfo->dir_last_name_len,
+					       next_offset, true);
 			if (err) {
 				ceph_mdsc_put_request(dfi->last_readdir);
 				dfi->last_readdir = NULL;
diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index d9c1544c498a..489cdc3d1ad6 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -539,6 +539,16 @@ static int parse_reply_info_readdir(void **p, void *end,
 		*p += _name_len;
 		doutc(cl, "parsed dir dname '%.*s'\n", _name_len, _name);
 
+		/* before it is decrypted in place */
+		if (i == info->dir_nr - 1) {
+			info->dir_last_name = kmemdup(_name, _name_len, GFP_NOFS);
+			if (!info->dir_last_name) {
+				err = -ENOMEM;
+				goto out_bad;
+			}
+			info->dir_last_name_len = _name_len;
+		}
+
 		if (info->hash_order)
 			rde->raw_hash = ceph_str_hash(ci->i_dir_layout.dl_dir_hash,
 						      _name, _name_len);
@@ -945,6 +955,7 @@ static void destroy_reply_info(struct ceph_mds_reply_info_parsed *info)
 	if (!info->dir_entries)
 		return;
 
+	kfree(info->dir_last_name);
 	for (i = 0; i < info->dir_nr; i++) {
 		struct ceph_mds_reply_dir_entry *rde = info->dir_entries + i;
 
diff --git a/fs/ceph/mds_client.h b/fs/ceph/mds_client.h
index 030238d3e62e..4a59f11e3806 100644
--- a/fs/ceph/mds_client.h
+++ b/fs/ceph/mds_client.h
@@ -218,6 +218,9 @@ struct ceph_mds_reply_info_parsed {
 			bool			      hash_order;
 			bool			      offset_hash;
 			struct ceph_mds_reply_dir_entry  *dir_entries;
+			/* last name as sent, to continue the listing */
+			char			      *dir_last_name;
+			u32			      dir_last_name_len;
 		};
 
 		/* for create results */
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index ae38cb22f29f..fa99b0c2ff20 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -1013,6 +1013,7 @@ struct ceph_dir_file_info {
 	/* readdir: position within a frag */
 	unsigned next_offset;  /* offset of next chunk (last_name's + 1) */
 	char *last_name;       /* last entry in previous chunk */
+	bool last_name_wire;   /* last_name is encrypted (or plain) already */
 	long long dir_release_count;
 	long long dir_ordered_count;
 	int readdir_cache_idx;
-- 
2.53.0

