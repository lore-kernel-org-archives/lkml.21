Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526814;
	b=Tjui2fl+V2iacQyAV8Pm0wib86ty92p8PdDgYWwXVrZGHjuheLzaPiGuPn0cv+zgLpEO
	 yQg5sVL6tt10OUcQHKKXK2I6QHh9SdZ6mzhFP3mpiNTDuvrAE3TOy9At67TQF5P7dtcu1
	 UKzN8AmnWaoYgMDRBj9RK2ySAfQnX+J7T0WtrB492YYmr8yQIiq14/gvYW7hWbp5R/jWP
	 YLYbhFe4fw1G2HH9dLD3vnhklLnYqhuNjtPbBfoDNfgjN56PtiNoePH3SLS1Xs8F6Y7CN
	 y1pTLxBgPtkRdGqNoPgBGQVOdTZcWIbLdEXhO7GhxqBPZrLJfZRNJ8RLTaq/e3+TCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
	b=oIou04fbJd42nEiG6gKxINVOH4C0GpPoa71FxSVl7cfRrBaiCy5AbgFvk1dURTUCzhQw
	 aPh45qxRfWrollal8OHtpipmDdejygjtUHpEgWcw6mJm4UoyE2Z6d2KuZiDMLX4F2mcGu
	 k3w1KrKmkqoteQv+3mruZCn3MCDowIS7SpTqGv5JZfpf5TZ8NQ+dtZX1cEyEW7ViAoOX1
	 0dey8mta6M5MpD3CBgTSaonWCZ/UWAu2fZ0UnhZaWknstrtfT0TQwx1namSZA9Bet8Y6H
	 bfGPuAEXs7Y/tuFYoA0JH+FEB1I/7JpX0Ucxf7QFjIDV8xMSI/EMBhHIbF3yGohqd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IWTIIhSy;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A3460A3838
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A3460A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=IWTIIhSy
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so769081f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526812; x=1798131612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=IWTIIhSyhFHIBaFgNQD65+L0UtFW15cPxThzvHOsIdRcI2jcFzL0bX2+UrikVqZdV9
         BEGAmsw3UWXVZeKZCd9V3ktU6Cc1EZ3nCNgb9nUrcxpup6OSpWpfw/adudV5xsVc0WJ3
         ngIqyfmSHatwWz+ilq87biHgvRO2aZh7Ymy1dLi9ZJWal1xM4j8Rg8oQCmnbXR1NBN9Z
         SYGEvcxRFxJuibDaZqEy0cu7aCcnxoVnYQ+Px4pu0ku8Mlfv9GpFATpEwQGDPwUUdq+O
         SB/M4ATsPHf+9EHVX8R3LLeCShCRVriuHoB0yXV3zH4FRWqdFzdrZhJyQgMYdXszJp/w
         q1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526812; x=1798131612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQ5uEGf2faC91lrtAjEa/Bm/aY6JNYUdQ0abZdrr3Sc=;
        b=Z2B2mL5iyb2+nSLwLNpefn7/V6EIkpdIDDWawdnOoInhgFSdKem+Z/QYGS/8mlhNfq
         aFfO+TGpsRzPK7JrojwfO6EZzVYoP6cK5oLiRnW1AmdtAzb997OVWhTltVDpbZjWxw0Q
         zDWBMezYR271kb9eZKyA6buBzSvd/HNvwN4WOtbTIf0XOVC/KZIcvUJcPJTWYlkd4fDE
         Bkmy733eeGCpq6jzatxFXEJ3okKjE0Rlp7aluglV/aTTE5dI70rJvt9CImIfxf+kr4qj
         R/Jhn+ZujwCX83aHd+SwBrpy2xfugmtB+Po143DiLAu4BC0I4alP58ly2naV6qQWhHMb
         s9iQ==
X-Forwarded-Encrypted: i=1; AL+hErHyW6E8B7syunG1o5eKa8BLiIc1OefEB/bh/mNRZIupG2xGyuChvQRz3VJjl9pPx8aK7998ZBmyPteY6nU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhUSNlDhIqllBdsrr1X94h3GRNTyNynxRcPj8xL4vOA96FUNuO
	te3GjGxJyXMq86jUqcwVi+xoMM3fevSh0uQf2l9QDZK5r+LiyfJV4WCT5q1qzNMD63k=
X-Gm-Gg: AZFdTZeoZm9AJ2Nba4NUeGBgkQj7NVsu6S/sqYMGL2wVo+gvi1G763WZOhMmTkCjGdV
	0YM28OpkrpsoOIjQvCsljv5JbPOTl9EWzKtDCu5f9eb09WhCe0VqJKv5kshSuYG/pTBqeFjzACl
	jj7uXGfJXXv/g/uEqG/+TVlNZl3R7zo0uBcERZRD1JP7nGLuTp1c5MfeANPUIGTqJc9akmTpf16
	yy2AkvYfh0+cWG4K5MmyYZ7EUeLe6CHChsAccQUXmQjRlgdeUShT/UqoBBWrju2AHQt/qzLWDua
	CZGfIt5Orsw3/mkjWMI4HmTkLvurEOnbS4uCa6/49VZhWGFpU9Wz1twJwCzPzt0qe0biR08jlC1
	IXXGifgTTwyt886hnISY4kVyjRRXfBy6kPFl6tKs/wLU2zRkj1VMEYkRizVCE7BHFyATVRks7+C
	5GUBUSInjD1BQMvCd0dpVHc+nTqt0dyPtcltKqcbndavQZbaWQZ3i5nNY8DEzdfZDQnPFptFLbw
	JdFy+H0HptYl5Qx+Ttrf8aKpa9DlAARBDk874fWDVGEHVA03gFx39dKBAcEL/6gShoe892Kq8TD
	9Je7F5pWkH0VtmZ86yCnqEORjs4/LR50hKPSOq41CtxOoWMsVPnVXGHo8SjFobHZXMcwXzYUcAj
	RHkhYK3hO6Xs9YwRxvPmHllGYkasLL2AcWP9AWhC3eeEiqfGie7UPB+QCtqI7qWjqzeJj1bVr
X-Received: by 2002:a05:6000:4b1a:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4ec1e610b33mr5183113f8f.31.1797526812553;
        Thu, 17 Dec 2026 09:00:12 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:12 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 11/43] ceph: don't wait for the inode of a long snapshot name
Date: Thu, 17 Dec 2026 17:59:23 +0100
Message-ID: <20261217165956.2732454-12-max.kellermann@ionos.com>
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

parse_longname() looks up the directory inode that a long snapshot name
refers to with ceph_find_inode(), which waits for I_NEW, or creates it
with ceph_get_inode() if it is not cached.  It is called by
ceph_mdsc_build_path() via ceph_encode_encrypted_dname() while
create_request_message() holds mdsc->mutex, but the thread that
instantiates the inode may need mdsc->mutex to finish.

Use ceph_find_inode_nowait() instead.  If the inode is not cached, e.g.
because it is an ancestor of the mount root, keep the raw name like
before: the new, unfilled inode that ceph_get_inode() returned had no
encryption key and was not marked encrypted.  The callers no longer
need to discard a new inode.

Fixes: dd66df0053ef ("ceph: add support for encrypted snapshot names")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/crypto.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/fs/ceph/crypto.c b/fs/ceph/crypto.c
index 2ee893e1d508..234275887f85 100644
--- a/fs/ceph/crypto.c
+++ b/fs/ceph/crypto.c
@@ -202,13 +202,13 @@ static struct inode *parse_longname(const struct inode *parent,
 	}
 
 	/* And finally the inode */
-	dir = ceph_find_inode(parent->i_sb, vino);
-	if (!dir) {
-		/* This can happen if we're not mounting cephfs on the root */
-		dir = ceph_get_inode(parent->i_sb, vino, NULL);
-		if (IS_ERR(dir))
-			doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
-	}
+	/*
+	 * No waiting for I_NEW, we may hold mdsc->mutex.  NULL if it is
+	 * not cached, e.g. an ancestor of the mount root.
+	 */
+	dir = ceph_find_inode_nowait(parent->i_sb, vino);
+	if (!dir)
+		doutc(cl, "can't find inode %s (_%s)\n", inode_number, str);
 	return dir;
 }
 
@@ -228,6 +228,9 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 		dir = parse_longname(parent, p, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: keep the raw name, as without the key */
+		if (!dir)
+			return elen;
 		p++; /* skip initial '_' */
 		prefix_len = 1;
 	}
@@ -306,12 +309,8 @@ int ceph_encode_encrypted_dname(struct inode *parent, char *buf, int elen)
 
 out:
 	kfree(cryptbuf);
-	if (dir != parent) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != parent)
+		iput(dir);
 	return elen;
 }
 
@@ -359,6 +358,12 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 		dir = parse_longname(dir, name, &name_len);
 		if (IS_ERR(dir))
 			return PTR_ERR(dir);
+		/* not cached: the raw name, as if not encrypted */
+		if (!dir) {
+			oname->name = fname->name;
+			oname->len = fname->name_len;
+			return 0;
+		}
 		name++; /* skip initial '_' */
 	}
 
@@ -448,12 +453,8 @@ int ceph_fname_to_usr(const struct ceph_fname *fname, unsigned char *tname,
 out:
 	fscrypt_fname_free_buffer(&_tname);
 out_inode:
-	if (dir != fname->dir) {
-		if ((inode_state_read_once(dir) & I_NEW))
-			discard_new_inode(dir);
-		else
-			iput(dir);
-	}
+	if (dir != fname->dir)
+		iput(dir);
 	return ret;
 }
 
-- 
2.53.0

