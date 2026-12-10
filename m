Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890106;
	b=o1r3DO4JeJn3HNbU7kmoYa1wxHPqJ03qrwn2GywHYztgE65Mo3jZVFIk7XXVQGvfxR54
	 x3yb032+DWaZxu+posx8Q4G8huCTanQrCcfcsGJtzq5hqyTmtyRH9SJG3X9HWCYMrvAYm
	 A9UsckQFnGVSFhqfFqQtIerC7QjZb8Dw1Hw90NRiRO4gw3BPOSqQHqrZkFvKcEYZgpJ5q
	 kYzuPY+lJBnnhO5IAuoXIGYwRsxFJAhAzyeQriXv8M/+1nVOZq+AjpsVHgtg8pRwv6h6x
	 yhVwY5tPwYrocb0dgZzXuhiQF+/EbQA6kx2c7wkuiA254DN44z9OFh+HUel0tMA6BnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yK5ImXpcA6ttddT+ChZbfXHJtIsrUNAmi4azoIbN9jA=;
	b=RmG5zCyNYK/eusY/T4NnfJQjHgi63svzDLEmRnqQ5156k1Cm11n/OY8w7lY83Cbo7geg
	 L/FqZUHPVD/e9fMpk4eej/3ezBLVSLW/Y3X9fHg0KLN+EDPV5PVg+ygamE4Ec0/mNG3Oz
	 jOxhnHBD3OuRzu8edS6fR9eLVyTDmnBTgs5iRMV6Y/kvqFwT1L+9ANbS2pAEKmDOhPHxL
	 puIjEdWvpjHSGOK+ZOV8enWRQzWFoGh0cWCnbuvzIjDqsnm8z9Gb9Nqj7UWTKg9o3Xjln
	 52AJBbG4Q03EAwMSybrPcut19WjieORhssYVbDSfQ5DiPlu7jW2k3H4j13MveBZ8Lkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOyhBY2P;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB1E606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB1E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dOyhBY2P
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b83df6aef6so832314a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890106; x=1797494906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yK5ImXpcA6ttddT+ChZbfXHJtIsrUNAmi4azoIbN9jA=;
        b=dOyhBY2PCzGt5tuVeOVpuQLDOOx4JjvDWLt8n92ilAe6qagrRWWMhX8lYGPiwEG4YJ
         rye8+78H6spk6eE3r1Y029QYfc2kADLVB3Foj/M8xElFdrfDq9WAsZdq5r3VXHUUtqvv
         xqLZDDMXd+7/MSCYqyyr9APmQPyqbiF4noPEaeMjbFRIwyUdmhiiVTabZI6aNH/dQPjY
         bSSxtEbphXvg/zaSB61+s1jMpOeDHqCAjsGrVFcbt9LA1n4JejSMJ+MNcYMwUiNZVqbA
         Rr21+O0ZtbGV+RReYAvz1v5LRHTzoxjh4np4bpztWHeS/bszmrkA01oIRWZqjgWco4IM
         PC5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890106; x=1797494906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yK5ImXpcA6ttddT+ChZbfXHJtIsrUNAmi4azoIbN9jA=;
        b=C7WLO14uv+aOoK+QBkah7XTDgLvYZEjzaz+WBk/OJ3iMWQe4o/PLeCb1NmVdZVGpxU
         H0COrXex3AS2jnkCcSwYalQ/v4UKp9ioJUA0/wEJkA/OmHU+DnFdKNFkNqohTUWcT55p
         6BAjHE0ClubQD2eL+DGbyZYWTRw4UuwpDKdSYzCEV5c6sKovv/iypbWGwsAMB8YK9MYI
         2ro4pCzcp96uQqHmMGbQqrQ3n5uqCSk59r10gciqYtfYwDjCcU813jxLuwxgM64Sv0Pu
         qaPvxKbtxgnEWse528WmqCgvSO+esvaERTcLBPHKpnWa8xEDKvJAO5Wo7jXSuS6WYsTm
         gy7A==
X-Forwarded-Encrypted: i=1; AL+hErHIDM+c8v572ypW0cvQoHPDD1nEuCumFjF3fXsM/tWJHt8kbNnwSkRRArlw2Vjtt8saPGB3stkWOBttigQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGglPixg9K1lJrXej4apQGod5ELEmDer5AJf1wHGhxLAYxQU+2M
	o6njNBfn+wpS2J89uFLTa9xyi3ByvzlGk3gPc6+nu8UFQI+qTQJHzzCh
X-Gm-Gg: AZFdTZfiSWOiXPpFqZ96nrd5DRNnH7kSfVRa/VJooP8rcgQpd2u0+tDcP+tIYUxKmfZ
	KJ/xtPBdiBLmXwyNhhu3x5Sg0lQhsK7cQJ/cmt0rlAvgPIVn7y3PctR8jR2IRpZ+Dizg8h3Bdak
	xThZeZyDaIzMzido5kKVFOBdHMrijv++dXO1WSx7Ep0RjdJwKThofqHwFvsCBcQdjKdihloTA2o
	nPxBzynRi6hDVSGx02VOk53PfqvA3V3zdzGqlT0vhylNf0OUPdGw62OQjvKH1SqshLEA2tAT5y0
	uZ7/T1U0XsPg1rxmsbjNCJpLCQdu0eyk6Wq/d3cEhAa3O8ziKRh/uX1vl/ckzIRiIN2X/fjLCTa
	zzjWb/kSC8QOYJibJNIoGFZiMHadbu44Kw2kqZBo93Rf2PEobMsjK0LsL/jztC5dVIjwYB1ANI8
	AbmwBgM2k3yIfiVZwDRGGJJ145Dz+vnHLS1eEWNj0kJE81dvCsRbBRudtg/VziYLqKXqMAUITFF
	BpnkORpE3XovwwwFtvK8FCUxzxdNqzCku299T8EKG6lujFSXwvaeKtK5ONfxxS0b+qDXnInmgBS
	+/gww4iLN+ygJohf3WBh4brRZ5eWInzKU9V39ou05+fQw/Ow75w0O/NybHOo2u0=
X-Received: by 2002:a17:90b:270b:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b86f387371mr5285424a91.28.1796890105732;
        Thu, 10 Dec 2026 00:08:25 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:25 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH 1/3] f2fs: return an error when the entry to unlink is not found
Date: Thu, 10 Dec 2026 08:08:18 +0000
Message-Id: <20261210080820.538533-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080820.538533-1-yifeichu24@gmail.com>
References: <20261210080820.538533-1-yifeichu24@gmail.com>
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

f2fs_find_entry() can return NULL with a folio that is not an error
pointer, and in that case @err is still the result of the previous
f2fs_dquot_initialize() calls, so f2fs_unlink() returns 0 without having
removed anything.

That 0 is indistinguishable from a successful removal for the caller.
Through ->unlink() it is hard to reach, because the VFS looks the entry up
first, but f2fs_symlink() calls the function directly and the rollback
added by the next patch has to tell "the removal was performed" from
"there was nothing to remove": return -ENOENT when the entry is not found.

This says nothing about whether an entry may be left behind; that is what
the rollback path in f2fs_symlink() deals with.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

---
 fs/f2fs/namei.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index cac03b8..4f93e1e 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -582,8 +582,12 @@ static int f2fs_unlink(struct inode *dir, struct dentry *dentry)
 
 	de = f2fs_find_entry(dir, &dentry->d_name, &folio);
 	if (!de) {
-		if (IS_ERR(folio))
-			err = PTR_ERR(folio);
+		/*
+		 * f2fs_symlink() uses this function to roll back a name it has
+		 * just created, so a missing entry means the removal did not
+		 * happen and must not be reported as success.
+		 */
+		err = IS_ERR(folio) ? PTR_ERR(folio) : -ENOENT;
 		goto out;
 	}
 
