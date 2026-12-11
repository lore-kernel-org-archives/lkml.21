Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998957;
	b=lNfJXAlubJv0Ft4DDPdNmNRkVow2b4n3U0+fBmp4hjlrPrebX482EzklUiyVwo+owuUn
	 0d5Z3X5zH76theOrcLbpS9QBPj1gaGBO/UluruRJJAVQQgyuJd43au3SqA4AFXo7VdvGr
	 mrMVhXv0LPLweozK4R5cjSrFO/QbWvzosFmawA6uSyBAtKFYgM5CEVNGfaaqkKDtEwoTz
	 vw0iNrQGl6CJ5N0nsWC173k48yfeiU8oLRG6kxc0L3Ka6j7swNORNEt/O+Wmtx0XzePWQ
	 uQhqSM3VMJpbq53WkQym/CcRDpoa7NOZe9kt1Q6/8Uer6zapbPdVdJNnlwGe29Pu/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
	b=OFWULx+MuTnvA/UBBsnQC6iJ1vsyvGkYUZRJ/98nnMSEUqGH4CWYdvugtz6KPgwSVpsy
	 UGTd47HxemceklmIzKBhmRsKx+wXBZuMDvO+vhM/lYWPY6ribsWQoYe8sh4sTaxbQhtPA
	 5wy6E1QNgq+K4RNRzBqcHsM8w/cI6P6XXilJ/AuXurp8ADk2iSK4jQ2+wflA4vlbX8Nhl
	 8elIBu1ilHpEbxJ5sH4R2rhT4fDOg/ESfb2ECaB2igb8XF/ZeEHn0T3eDyU8IB/rQ3SOX
	 8Y8rM9z+mYvBz2Yb6HXFUbEi0ihOC8ZNaSG+Cb78XxsTwW8Ny3CBvnEoVF3hmGotKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeD51C+I;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489BE606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489BE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeD51C+I
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1536812c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998956; x=1797603756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
        b=TeD51C+IHb+s3/3Zt2C8Pgs1rOnvUC5hDP9gJHuzks2yV5xqUYsQkO3zBHWXHcpL0S
         +j03a3NwUYroFqGT61XzJzSSyMn7Ylw03zPn7HJQiQnrOPVQUbrhXn/cRopCFkiO82wX
         vonOYXoQSNdlMeCo6CoRgaUPsKAytwv9GZldUJnpE52zN8LNZxkPCWhJyGBN1P2bOieM
         C7v/fEr/atFEcG/uff4lJTAEU/HLtyZmXIQoZ+MdQPpMlK/PovLzTNuKNuNi7x70sOMg
         hLQUKsz43rDJBJ5ruCI+MZGeS07hWQctvag+4eAotNinFI/wurf/3kkC5Iz/vPxlUizc
         nrYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998956; x=1797603756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wC4iUfHiWXfPnGRpZpgSptYfBeXUQzpiMc0xlvSh4ws=;
        b=pFmkPEgH3oWAw2kDWJfq46yYOEOkqDHJzV1yvrxYUbW4dps4elLVkdGEIQEV/DR6Qg
         CRfNIksVSxIX3gUgxWVr21wDRnpQUmJ92R6qiRghBk5jCb9y3Iakki8xuBjA3pLICKE9
         bHtMbWurOVzF1HPeo87UCqU1x50oP8UIjvcP9jp2ZLM9qgHTwGecAI6QW981Fgt5xjiP
         Z5dMhgQrKO8siqewkoHfmVqbENpdLDWvhJeCwt1Dbxfw6XeEN4JX4UgqMhBsxGMQtP5O
         lxiu3xKVPNucGhQwHsyaADBM8IZu0U0zLgBU71laxvJ3LxplTZDYDIbXw82uyWm2gGVr
         9rjw==
X-Forwarded-Encrypted: i=1; AL+hErHvj8FrOjnkU2HpIhGL8V6pdmxJ6uuwoMTsW4hhgHAE9xUsJseL6l/EUuUKfgDP7CtWsEnT96fiOwUacaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hJhI57+ofyQPtXXbDpIBYzxrdiuLqWyxn8ibHcm6r2cS55Ic7
	tC+sQqSSUtjfv+Nz5jpqFye47utXALFmUEkI4iw3xwRUbo52P28KqYXv
X-Gm-Gg: AZFdTZcm4TLy7sYCkkPKV2ur/9PPm9vd513AZEfkQZms7hb1WuACGAH0wVGNCbkULcg
	bkkuPsJ5XjDQyaE6UXm9jDPQeMd5fUBH02BuzDDCNUWdfDrV093gOvVi3Hmh7MpM6ZzvDfsQWGF
	Jiu+hLn69YodkLhy7uwSwnwMrCUvEQ5O944nJAC9yr1dyfdU+NV6YeN/W8pb6BXYofjKwrp4SgR
	XN1/qn73Jim/WlD51uDbc9q2NIZXC3XJMmx7NdDrBQsXdyo8wuKqyM+AaQgF2VcdYAvPYTz5Yfc
	vX83/9Y5wcODQtFhW4lZd6bkDJ5Jk5oJZL+Tz3mYu7PT/0NQq/knaquRoluupsyJ4faFPAA0JIZ
	djVJAgfMsNm1HRorrqN6fjxwkibSo6VKZZQpCeBgbqWBziv26YHIa+CYkQKNenXW7y78QaoAouR
	eha08S2IexAsaYFXPOTSzW7spxYKuAxZt2wJrLiwDCME+QO78ckCcvtOO7MAMG+Lje/wqQPh8Wl
	S9L2eNrroq6iUpoK8NNICqb9KlcbpLQWSpeq2mBlyY49xri+2AkJ+ae1KqbCFQyMdZeXN4+Ltsh
	Bq1loPOydzUHENfaj0d1mGT4j3/QjdP1I6xVK0NJyU+CgFNqKHQYsym2kfFxt+DpUtvRLtqwt9x
	/EiqVwVq4fEX+Je1zTrKTM1g=
X-Received: by 2002:a05:701a:cc91:20b0:1b6:137f:e2d3 with SMTP id a92af1059eb24-1b614e0f49dmr2326194c88.41.1796998956320;
        Fri, 11 Dec 2026 06:22:36 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm6235615c88.9.2026.12.11.06.22.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 06:22:36 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ntfs: reload the extent inode array after retaking extent_lock
Date: Fri, 11 Dec 2026 11:22:32 -0300
Message-Id: <20261211142232.51609-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

map_extent_mft_record() reads base_ni->ext.extent_ntfs_inos into
extent_nis under extent_lock, drops the lock to allocate and map a new
extent inode, and then retakes the lock to check whether another task
attached the same extent in the meantime. That check still walks the
extent_nis pointer read before the lock was dropped, up to the current
nr_extents.

If another task attached extents in between, the array may have been
reallocated and the old one freed with kvfree(), or it may not have
existed at all when nr_extents was 0, so the loop reads freed memory or
dereferences NULL.

Reload the array pointer after retaking the lock.

Found by code review; build-tested only, not runtime-tested.

Fixes: 115380f9a2f9 ("ntfs: update mft operations")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---

Notes:
    Found and fixed with the help of an AI assistant; I reviewed the analysis, the reproducer and the fix.

 fs/ntfs/mft.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index d2852fc68838c..6721e107e7efb 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -350,6 +350,8 @@ struct mft_record *map_extent_mft_record(struct ntfs_inode *base_ni, u64 mref,
 	}
 
 	mutex_lock(&base_ni->extent_lock);
+	/* The array may have been (re)allocated while the lock was dropped. */
+	extent_nis = base_ni->ext.extent_ntfs_inos;
 	for (i = 0; i < base_ni->nr_extents; i++) {
 		if (mft_no == extent_nis[i]->mft_no) {
 			mutex_unlock(&base_ni->extent_lock);
-- 
2.39.5 (Apple Git-154)

