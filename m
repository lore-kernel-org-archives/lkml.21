Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570619;
	b=ZwmtBABM6PfwA+4dvQhZTGLjOmZghEw8y+KRc1psiJOvGuENoxxk7IEv8gQsUtaWxoBB
	 2pXwnNzcwUPnCQ2EaSqJENOj6KvyN2nU9iG3QzynGTqHEwtgh6hJ9WKAOObtl6nVmp0bS
	 3W0FF5BBsb8sNfoQSYSN2tUKwPIgALNI7Why9ILZciF3l31JsYkGuJ+7yRznq0Dm0yFV8
	 6Bi3O5Gmm6yjLWLyObbyYx8RsgX1OvbvJNc73DGoqz2jq6GHYQahsoqwSstwpOpFTQVWh
	 BRa0Oas1CcDCX4kVlc6PMpif4GHqEHNwNUaBOJ5XKmMaRrwUVs4qDHkTr8eONyM0Kqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yhmst8WuFR6wjZO5/utlSu4gIOrC3sIYPtEowPKDvro=;
	b=oYLu71z6nhXVppSj4zGtcuzuIJYaZwrat4noZ9xVDsV7bBrneWdNP/Hpdf7/B5l1ToyF
	 3Sb2leDWYoeuYGpyEhwAwRA2OlYGK/h9xt7sBdiIzqfV5wclziifityPp45FOlzSU8rd4
	 0CiKCfp0htNHd/5xOR5tM4JTOXPy01HYoIqIpa4uzGXHqwa9Gl+C/3hPpN92SUH3AUJa0
	 OoziLhHaOhmdEOLf0i90No/KbdcSvHPrW14wx97OCa72ZDmp1NdYH/f0MFPw9CVe35OQN
	 p7nQ2XmJyKsYbicIFWEsFY6fdhIbWTg1JVZYPpyb5zL4hYwPFJBpubtLLqOgBGGFErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNOl4dg6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93758606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93758606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNOl4dg6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f16c8604f0so1111507f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570617; x=1799175417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yhmst8WuFR6wjZO5/utlSu4gIOrC3sIYPtEowPKDvro=;
        b=yNOl4dg6DIxgiSLMJQr0PoVoKhjXgkwZW47wl+isOmHvakFE+Sq/eTIWOf53sYdTYs
         LqGgHNcJr+VZPla1Cl3Tl8yY6RcPIFGAdVDqNpEnzh9SAmAGwrObVx4a3wEkOd5/6Tz/
         L92vmHH+eAWulQg9Gl1Kw9aysrKsQEfeBWCI1y6HyvVS1DCPcyYYXvUcgYZC/p2Rf4Uz
         QFLFFP7PIqL5PNfMqQe/cBEG9xcxLugeK8S2O5H2pyztGx6urMG2oEQH3A720B7jwEpI
         nf10rwCLcmAT1vMnKXYmQSRljJuNqthGhNqNP648o4i3gKj2Wp9nvMIabFlmvkZzH68p
         ye1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570617; x=1799175417;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yhmst8WuFR6wjZO5/utlSu4gIOrC3sIYPtEowPKDvro=;
        b=qNu9DoK6uhoVr2f2W3UbvfrAmiZYD5g2bNKg6XIeNUZ32W/vwTDEolhUAAyCR+vd4X
         FIQdkklzP5fmudi6b1SLjR7fbObRi8EE9mU7ybAr9JopKOLgPTodRNZ4YnS+OjWOcDqk
         TqzKjO2ZsQ0a601l9OuNaYEQ+FnncOKx2SWEhf2FtGQSs6pRoJl52CBCyWgCfPyWTS95
         WdS95nd3cClQzkBQlqDmVNfiPNLD5GKPt2td47FaqovmsUhAZ9eB27BjfQppOWD+QBea
         BJ3FRVPw2nIzwhgVLc7cEbV85c+UJPEs9mWijctOjQ5nAFhCnsCj7LhOn99Ug+hraxaL
         AAYQ==
X-Forwarded-Encrypted: i=1; AL+hErGIrP+FD5obVDzvud7XFZnPsqQDjuE+hOHIz6BuF87wc6jxnYjrC6ZJRbqx1lGhNpx1g/pJqF18AAXCqBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELLfqvBxrCGH70egZwHnsTzATwN2W6Rs+mthWDEC2sWkSpBsb2
	Byxt/OMmVstUkBrDH1sPDmAyjGghQ43IAiePXh0Qe85P0M0Cbdq4n7XW
X-Gm-Gg: AZFdTZfTgYCq1FYhJsy6S2t6x4P/em7PaRau9yVQsLTEaU5fKtGgSvBA86heNI5EmQg
	EtGFGwUc7pXWYIMgEx+4c9Z9bi0zveQG4yPmN0GVhX/2i4L66/HUYhfpGQ6/iRcA0Wsy/U+iVI+
	CeG9lRQ+771B4L6gbTpbH5360/Mt0p5XuwACfDU2t09VoVuFMHarSDfED+TRvMgsuvASPLF8orS
	5gz+ze97lEAU/NW4PjN7rBveRloTqi8Txit+TkpqI401qIjSVj2b7oxfupi2nt01+mquMIrzKel
	L9VaZYjwYU0liAtUwruksMiCIuExiw61P+0x7BeuCDPhrjX2mbx7+7AVkeCS43P+QfiOl+KIcbA
	4o4oXoOda70WzAiD2svWuou2juBV+1IRvq1nyLuaDDN45yjSGZqaSwUUe1kt+DxnbIi/4uLNcsa
	IjOS0+H+IDJBxmWAJ1F/u8/568DYlq0CeUxmYS6YndcCpTILKVn+BtA0cYzDQwwsUs1tNPefMJU
	XIksyISkT2Oi6Z8/xPxBy+DgG6ndnoNQvjvvtkjK45kl6CX1TXQpL4sCOuMsyaCwwpKsTFS3VWT
	mrcMFUAiTYSQLh3J5TyPWliMIUlBbFIY8UFGwcHv160L+YcKxSWPhplFZxpiRA2GK2RwnhZpMe+
	V7T6PX2R3WhxBBTMhCsa5Ay79k+H5njbyQJ8ajfbWGvQHKcxREfMyOg==
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr394985655e9.20.1798570617464;
        Tue, 29 Dec 2026 10:56:57 -0800 (PST)
Received: from localhost.localdomain ([88.239.134.139])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm860971655e9.13.2026.12.29.10.56.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 10:56:57 -0800 (PST)
From: =?UTF-8?q?Ey=C3=BCp=20Can=20Akman?= <eyupcanakman@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>,
	sulamufor <sulamufor@proton.me>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] fs/ntfs3: look for the paired name in the same directory
Date: Tue, 29 Dec 2026 21:56:43 +0300
Message-ID: <20261229185643.78326-6-eyupcanakman@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229185643.78326-1-eyupcanakman@gmail.com>
References: <20261229185643.78326-1-eyupcanakman@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When ntfs3 removes a long name it also removes the 8.3 name that belongs
to it, and the other way around. ni_fname_type() finds that second name by
its type only. If the file has a hard link of type FILE_NAME_UNICODE in
another directory, it can pick a name from the wrong directory.

I tested this with "A/A long name.data", its 8.3 name ALONGN~1.DAT, and a
hard link "B/B link name.data":

- "rm 'B/B link name.data'" fails with ENOENT and removes nothing.
- "rm A/ALONGN~1.DAT" removes the entry of another file if there is one
  called "A/B link name.data", and keeps "A long name.data". This needs
  the name from B to come first in the file record.

Only take a name from the directory that the first name is in.

ntfs3 and ntfs-3g give hard links the type FILE_NAME_POSIX, so I had to
edit the image for this test. I do not know what creates such links.

AI assistance: Claude Code (Claude Opus 5.6) found the bug and wrote the
patch, the tests and this text. I reviewed it.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Signed-off-by: Eyüp Can Akman <eyupcanakman@gmail.com>
---
 fs/ntfs3/frecord.c | 6 ++++--
 fs/ntfs3/ntfs_fs.h | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index dfcf60ece..3715e9045 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1693,6 +1693,7 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
  * Return: File name attribute with given type.
  */
 struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
+				     const struct MFT_REF *home_dir,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **le)
 {
@@ -1712,7 +1713,8 @@ struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
 			return NULL;
 
 		fname = resident_data_ex(attr, SIZEOF_ATTRIBUTE_FILENAME);
-		if (fname && name_type == fname->type)
+		if (fname && name_type == fname->type &&
+		    !memcmp(home_dir, &fname->home, sizeof(*home_dir)))
 			return fname;
 	}
 }
@@ -2718,7 +2720,7 @@ int ni_remove_name(struct ntfs_inode *dir_ni, struct ntfs_inode *ni,
 	*undo_step = 2;
 
 	/* Get paired name. */
-	fname = ni_fname_type(ni, name_type, &mi, &le);
+	fname = ni_fname_type(ni, name_type, &de_name->home, &mi, &le);
 	if (fname) {
 		u16 de2_key_size = fname_full_size(fname);
 
diff --git a/fs/ntfs3/ntfs_fs.h b/fs/ntfs3/ntfs_fs.h
index 41545a21a..c1c14eeed 100644
--- a/fs/ntfs3/ntfs_fs.h
+++ b/fs/ntfs3/ntfs_fs.h
@@ -625,6 +625,7 @@ struct ATTR_FILE_NAME *ni_fname_name(struct ntfs_inode *ni,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **entry);
 struct ATTR_FILE_NAME *ni_fname_type(struct ntfs_inode *ni, u8 name_type,
+				     const struct MFT_REF *home_dir,
 				     struct mft_inode **mi,
 				     struct ATTR_LIST_ENTRY **entry);
 int ni_new_attr_flags(struct ntfs_inode *ni, enum FILE_ATTRIBUTE new_fa);
-- 
2.47.3

