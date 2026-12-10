Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932691;
	b=q5Pq/Jcs+e56jhc/aQyOXIsHP985U5mf9Qr7/FqP+1BD1uCSQTTnTgPtUYJrks5d6eBL
	 qPI3S/lW2ZuDzQsLXodOkZZdh3yq/CfZ77IQaN8P3KplCJY/5z9DbZsXP4/R29Il1JBgK
	 ind4jMyzfeGfNfY3wmBLrWpmmA5hSr1g72pqrvgeFn8IYVnPlWWh2ZMNifLJy79dhyjZW
	 3hF99PDrqfNBKoWfTPG61V2XksMIzNeZvJn5j4SoDtH7ypDgrsAitfKGZFalDekoLFcKU
	 ZIkCUgy+vC8iqd7nIzI8qUh4jv2PhioEsKyLeWN4Kt2/KZ9bA793GwAXLQriaYq1k1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V/+ai6yWbxtTpHgRnz3MaKd2EVDLhKmPIMeLyx2fsjs=;
	b=RIGZ9sci5x0vrhG6cLLrh2nwNLbL25bR6BbRdli5hdknqO5yy/E5UmaUfTWeL8kaw2oa
	 lcUL6txIi1lkazvDUNu2EpXG/8F1LaBCVNCqF4faMuqOvWq0RCxLGeJBP9ubSFXXfblY6
	 LknOwWQknd7bTVtjHVXkWYBwOjZLIYRJI+F/sJN0Gb6tCiarTmHLNHtJXw8YY7sIG1IJz
	 dGE9hIiQqrdD81ws4PXZMUVPojzihQ+fNGLICDgRrvrKNmMctRXYY2Vq9I8UlkrcXAKYN
	 zzEFvMinRWpbb848GNDmZfLpS2U1JL3Ij3njOsUlkGxNaO9xzEVFcWUh8PX3m9G71ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTjFhgML;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA2A606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA2A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTjFhgML
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a4128725so60063e87.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796932689; x=1797537489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V/+ai6yWbxtTpHgRnz3MaKd2EVDLhKmPIMeLyx2fsjs=;
        b=BTjFhgMLgS9qu0g122KRfKinMLqNZNr8FOgaIdcwcFGaq+pThiy2ftQTOlO22m3mfi
         tWHRX4N+EWcl2hAwFV7cVPSTb/nCN1bQLb9Yy3S6EHXmd9ow6yFRVM5ja+kdwmGOvLnI
         aWNtP2O+c3XFCgcOyol4tEkfWjTjdh2dRZ0emlWh2RHXX+X+LaBxWvrXidryTBnkRrvI
         SB9Q3FvUvLYvJ++f5a0Lz/sk7K1nk/zkLc+DiMLyYxU2NRJvDzuzQUxt+QMyuIY1QsfY
         RmxZZLWe6s/qAbRtn40T2jywqJtAgtwX72y2VIUKsc7rwKxRX+5qo6idlkMTj/xfW/A/
         U4cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932689; x=1797537489;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/+ai6yWbxtTpHgRnz3MaKd2EVDLhKmPIMeLyx2fsjs=;
        b=gJmaiXnesEdj5bVvTRWc+PKM9FuC1urm7u9h7/jDk4LPKgYuNktINmWCx/UWlCd0S2
         nKxS/bEMSaiSUOO3KcRP3Zt7dHlvAzSeH+8Uy+9Ch5NKG6gm2JQ9sLK6ygrqCl/tpWOQ
         4XF8WkwSF5lLAJMxpM1eky08olqxkJ6f/RXqNbaynBtHKKRY3KlXzn6hviV8tn7Dh86K
         jAIKh03qFTzIM55pru/zAyYnF6k9NBKIVb/qY/vjwidiIMhraBNbGXdoxI0M9umzF/c9
         whV6d5owyA9DTc7+OZBcLbUrZP4Q1+2Z0tXnIOr+gIoH1r8qpM3Bg3YV0YsN62I5jqsc
         r4kg==
X-Forwarded-Encrypted: i=1; AL+hErHQI1BuXh+l+k1qa7E7/LpacpnCvSYoV4Fmj7kLK/CNyTj62TZNLXI6CrkeYInXr3xndVYGuYd9CBdPh1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmAuFJu+AVGLrqPd4pORQd3lH5gZBCmhZKnBbxAGVFoSXTd8CM
	jg4AcNK1d8yESwMQtbAieSjh1rS96k+Bnc+mp1MoC0rVmgYMldD493uk
X-Gm-Gg: AZFdTZeSCqODFi8PAb5FWFW6mcAJPwPoqwa/CkkV54TUo6yQEXaJJqFjlPw65bc/Lci
	sOvTbv+4+eKwvxyjp1dQpuHFl0SJprwIxGdjC9bavIgZad2ZiUj43j1u+uGCx5H5cpUID4L6G4T
	Nq2AeGrnDE73sVJWCGj2fVFvDj8a3oHhcIxF9Xg/C99Oa2ZXD9XMStXtXWg/4KTt8+kcLONm/9j
	ODjO85hFIYipSp2GvJBirREBaed6jlcCItg80Q+PlMggctkuYg5S533X1Im3I4uu9XQ6euC6eFn
	pZjQZgmNYakVDn8fwrQL5UzHbe21mDU498QCIrW2tUPkw44uIPaklAEPrJztnHh1Kl3nv0Z6g2H
	PV1SHEqpYvwfkCkx0tnEWgaTd1vPTfjPHMuE5yKWpR7qTElY115RIK9Raf7brS089s1HhYeo7ow
	s4flVBkUUdxRSKDYBpAjQNroBLRxDmFozp/zOsT4w2xh18Jr5JYKsKw5+jcpiG0YTfxxU4+8YYO
	spOteWgq21eO8LokluKyaEgFvHl/wdwWiifhuMlGmGg0DQPYE/f966hlQMnwNsz/99Q89lclkdk
	yL+d5BNNW+m0wSLd8sVQYxA3BVmU4HMDr3rtVucMYvUPrOnc
X-Received: by 2002:a05:6512:a8a:b0:5b7:f75a:ea68 with SMTP id 2adb3069b0e04-5c505533d95mr68712e87.35.1796932688860;
        Thu, 10 Dec 2026 11:58:08 -0800 (PST)
Received: from i-use-arch-btw ([195.131.203.227])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm87958e87.13.2026.12.10.11.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:58:08 -0800 (PST)
From: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] fs/ntfs3: accept $BadClus:$Bad one cluster past volume end
Date: Thu, 10 Dec 2026 22:57:57 +0300
Message-ID: <20261210195757.9654-1-svechnikovstanislav8@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Windows may create a volume whose size in sectors is not a multiple of
the cluster size.  In that case the size of the $BadClus:$Bad stream is
taken from the sector count and its allocation is rounded up to a cluster
boundary, so the stream legitimately ends one cluster past the last
cluster of the volume.

For example, a volume with 512-byte sectors and 4096-byte clusters can
report 500101401 sectors, that is 62512675 full clusters plus one
leftover sector.  Windows sizes $BadClus:$Bad as usual:

    Data size:        256051917312  (500101401 sectors)
    Allocated size:   256051920896  (62512676 clusters)

Such a volume is valid and both Windows and ntfs-3g mount it without
complaints.  Two strict checks reject this stream:

    commit c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
    commit 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()")

so mounting fails with:

    ntfs3(nvme0n1p1): ino=8, mi_enum_attr
    ntfs3(nvme0n1p1): Mark volume as dirty due to NTFS errors
    ntfs3(nvme0n1p1): Failed to load $BadClus (-22).

chkdsk, including "chkdsk /f /b", does not change the stream: for
Windows the volume is not corrupt.

Allow the one-cluster overshoot for the $BadClus:$Bad stream only.  All
other attributes keep the strict volume boundary checks.  The stream is
sparse and its initialized size is zero, so no cluster outside the volume
is ever read or written.

Fixes: c4a8ba334262 ("fs/ntfs3: Add rough attr alloc_size check")
Fixes: 20fd9f64c005 ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()")
Cc: stable@vger.kernel.org
Signed-off-by: Svechnikov Stanislav <svechnikovstanislav8@gmail.com>
---
 fs/ntfs3/record.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9..68826be 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -189,6 +189,22 @@ out:
 	return err;
 }
 
+/*
+ * Windows may create a volume whose size in sectors is not a multiple of
+ * the cluster size.  The size of the $BadClus:$Bad stream is then taken
+ * from the sector count and rounded up to a cluster boundary, so the
+ * stream ends one cluster past the volume.  Windows and ntfs-3g accept
+ * such volumes, so tolerate that single-cluster overshoot for this stream.
+ */
+static bool is_badclus_data(const struct mft_inode *mi,
+			    const struct ATTRIB *attr)
+{
+	return mi->rno == MFT_REC_BADCLUST &&
+	       le32_to_cpu(attr->type) == ATTR_DATA &&
+	       attr->name_len == ARRAY_SIZE(BAD_NAME) &&
+	       !memcmp(attr_name(attr), BAD_NAME, sizeof(BAD_NAME));
+}
+
 /*
  * mi_enum_attr - start/continue attributes enumeration in record.
  *
@@ -202,7 +218,8 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	u32 used = le32_to_cpu(rec->used);
 	u32 t32, off, asize, prev_type;
 	u16 t16;
-	u64 svcn, evcn, data_size, alloc_size, tot_size;
+	u64 svcn, evcn, data_size, alloc_size, tot_size, limit;
+	bool badclus;
 
 	if (!attr) {
 		u32 total = le32_to_cpu(rec->total);
@@ -310,6 +327,12 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	if (t32 && le16_to_cpu(attr->name_off) + t32 > t16)
 		goto out;
 
+	badclus = is_badclus_data(mi, attr);
+
+	limit = mi->sbi->volume.size;
+	if (badclus)
+		limit = ALIGN(limit, mi->sbi->cluster_size);
+
 	/*
 	 * Check start/end vcn.  svcn == 0 with evcn == -1 (U64_MAX) is the
 	 * sentinel for an empty non-resident attribute (no allocated
@@ -338,7 +361,8 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 #endif
 	} else {
 		/* Check out of volume for normal attribute. */
-		if (evcn != U64_MAX && evcn >= mi->sbi->used.bitmap.nbits)
+		if (evcn != U64_MAX &&
+		    evcn >= limit >> mi->sbi->cluster_bits)
 			goto out;
 	}
 
@@ -370,7 +394,7 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 		if (attr->nres.c_unit)
 			goto out;
 
-		if (alloc_size > mi->sbi->volume.size)
+		if (alloc_size > limit)
 			goto out;
 	}
 
-- 
2.56.1

