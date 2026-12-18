Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617394;
	b=pwIRIxZ8g0ImEyNvO2EIoMG6jSZFR/Jhb0xKKM2i/8TpU953UqvbBZ8pO/4nssulKTNn
	 6vPGdvU+v0UrdOORFoE51lhMiuBkJwHubqdXNsDdQjlKwbKruszTm4a86yoeqc2HxHj7K
	 8h3cpEjeqJAQEJJ47uHMEKyD7jizc03NARO3ikmLRiDJxGwSHe0gs19b803Ia0twd5YmA
	 PATWBcZmFbXFstTYNI3Hhuh4Gfd7JtKBT0ebfeRG3IxTgAVIyn29x9usbkUbDJ8CD/2Zv
	 skPRacYWCaVp2sLWPlmw5pFYdyo8OeZ9yJvgBNg03BiqAihmNOWcCIlYP5gAS22e22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
	b=hjenJY9DrHz/RzoQUcClX+lMCrwezCMCsU+96VxgJZ2OYEJc5pBxsT0RQs+c/Z7zvIkp
	 gg6Vu9WHhGIpbq/d6DtBO92uJ4yX7olrIXfYSSUq++DcqJvIa67TbwnyqfwCsJFK0Cjh7
	 B0N3qO3E3H22DWOGd2JtM2is59S8v8WglJAHg9dSrSdgJrvdXBYGPabBOFbtBxeVKepxs
	 21Lm3PMwQBMTp7Y3k2q4DHvBL5UK79Op3vdeIqdvWPMcwwafvdMqAnEPorBDG14azFlLb
	 54vprQtsbrnZNpLtpQkEyKHU/IYbwDC3e9W7impqbEkYoe1dIXyGuFitIrlxt65j31w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB90F606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB90F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9243f3dfa76so15855976d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617393; x=1798222193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=sWD5dOAJznaCaUtWcKu6XqfCukMmVX39VhDcVgJl31paUD3z0fvsy5Skj9NjzBKsIp
         XuonvwVTxrty5A+VL3mill3NoOIQyeWG7f9xK5XwJfq1LIXqB+UC7JFMhv7nVYP4quv5
         C2wDDt5g/wsNnCgFRQbc/BzKZP/jfU/R4oaS3qnUex8Wx2qdpYeIYyPqzAnjEaVAm3nV
         nYFubhfHK/nHKnHYkoT/cjHq+lLJReiBpSC2Fl7OczUDdGY1tORfiapjrTB1jiu8fD+L
         K2EcvycCtv0Cr6YSzTyAqbndHCEQ1xZSG/2iUqYdetdW68EH49rE5jAFiSQsLlmG+SJ7
         /SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617393; x=1798222193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=SpYd99eO9ETKk6OBFw4Z5oll2E+yabgq2Ycgtnpfaj2xS2K6umMh5miuSzcImkbMt/
         rJhvUrmvTILt4qYZQydQOcQLJWcgPuRXHju2yb6yhtU1w/MkiXTHjjO45o7OV5BOYppf
         4zSY50wyQ5rHCbRZJ5q2tFDhpfHZs8bVzT372t3abTUNM+TGqR9fN8ILMLc1VOkfZT7G
         JtPPyRc6lwEDoghOLxkC3mFhYNshOl1dmXqNBrF4r1+SGMDakIKS4+f/0DKING/GDOcw
         qxwWggY9Z2V5YKOaCRDoy+wMCLVj63uQzQuU8EG3qiBtI3yXBY8umFsrYDbeQyzLSLuK
         pLoQ==
X-Forwarded-Encrypted: i=1; AL+hErEGh1lbU8TlOKTIUGICqKcG6YCaT5w2tLUz6AqzLWuua4znKS6dzuRuY4+8rnnBelDKrLdyBfBbDBSkJH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV8Ra/jE3ejlxkVN14WuVHfTDZ8naxXDocwcnYYwsOLvXFIJR3
	CVB3BDxeV+pmYHFVf7/w0XI92lQp3cloNHyNlirlhPnSCfpSY3MiLm8+
X-Gm-Gg: AZFdTZdMw/8Yn+yM3JMsrdfQnd9p9xRrhpCwz3ZcggCWBdyQuEHV1UtxGJ+BPrZf4Ed
	q/XNGQ2p7FN+AqKVFLDfboeG8ZzXOUsuPOKYzC51fpkbUBSQs1/O+FYoEt7aU+QYqiScDk2TuMa
	yoO/K+RLhGEsmRGy6rKTkVsSBu+rpzDmhTxN2Rr53mhWJ2V3DoBAJGULMVCgoGwQKECPofeCjpk
	8P5ZieetGccr1fzR8Nb0JLtaFpuiv+9+zjIvxAxy3WkjLqcxvHuoLlq8b1lNO3RPEjcpS7x9yJf
	HHjuGx8CTGViFxESB2CY8MVd0PlZkMoMphBqS1iyFZIpjffiWoQq8i1cPAclIn/ibhAunKoH/yc
	e1cupngDA+oGiZfUo/Uxso1nzlVdZ8WwsNUPKZSsl/ZYGqLQLQ21adXE0KuKZcsZNrZiZuiVy1c
	HuMfZuj0EwTVab+Wh2AML/Urv2MYNoTse7Ysg21Cl0F03WRQ6ydhlChean++Ct9nPc1Vxxfqi9s
	aj9htUKiMOjDuxQm5xuPN/a98Em1/9M3VoyuS0wCsCmdCdUPgYeQTaPCTmcsRJoEaRWGYyWD2TV
	amB6cywh4V0HasYCWJ2bs1hhu5+ZWTFSijcCZ3VavbcpJ8mBTAflHGEacF1EJIGZvQTMcvy7zrN
	0GS3ftqanOBtOlUeY0boRaDB6y7Djwqz3d9e8PFqL/+TQxiI=
X-Received: by 2002:a05:6214:20e3:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-924534d1f99mr121424136d6.55.1797617392667;
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm74482576d6.40.2026.12.18.10.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/6] ufs: fix 32-bit truncation of directory page offsets
Date: Fri, 18 Dec 2026 21:09:41 +0300
Message-ID: <20261218180946.77-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

ufs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  Also
ufs_readdir() computes the directory position as
ctx->pos = (n << PAGE_SHIFT) + offset, which truncates when the page index
reaches 2^(32 - PAGE_SHIFT).  These become reachable for directories of
4 GiB or larger when dir_pages() is fixed; fix them first so bisection
never exposes the shift overflow.

Use folio_pos(folio) + offset for ctx->pos and cast page_nr to u64 before
shifting.

Fixes: 1eff23433e73 ("ufs: use u64 for directory size in ufs_last_byte")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..def96126af2d 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -215,7 +215,7 @@ ufs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -442,7 +442,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ufs_validate_entry(sb, kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

