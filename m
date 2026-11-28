Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888527;
	b=LN1k1v5bFABx4zlK360yYKHneMw80LcHrntd6snwv/Df5AasiKu2RjDk+qxq5tdXCm74
	 pRUXZW/+vBGtPEAqbASU7T8seyBF62NFaN/fW92qcpQt4XCIiHIH/W8msqLszRo45acMn
	 sAY/rH0Qb7styEOlFqTYbhS2f3HQ8mx66hZq4Jy82T0kqJ+jtv+l1dZOWSgo/yUlCyAIv
	 /dWLDBvGKg/x0eE6yWAALG+I9FAtld7RNdZ8AXYIL0pqFYJO4mUZg0SGDq7r49NHu1MQ0
	 MNFHvyUCl2n9P70Xm45ThHEBLDPpMfE82UeSE/qX5qZ3w3/oHRSyfnoXeb9Pgd3nO3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h5zb6lJQYMDwWAEEeMmJwC7b/7ybw72JPoHqzCfadr8=;
	b=a5um3oLzzb35Q2ikcOiMZxFU7GGkZUZBZ+bQWn5wbRH/nvTAzjFlgZmt65rdPQsphYBJ
	 xdW/vcz9YEAL1dCcFMbgLfzFl/tJ3bPqPQCMhx890gzsdHJOULz6iC+zB6IUSJCp8uIU5
	 wj+GXaa7f20sQugM3zVtczuVtNoq5OV+yXxsN2LVKLe2kuLUXWapAB4AAPvttS4Zc/Br0
	 wT2hJIxQAA86IbaqldrtczEpBtS6aGOsIN9W86Dh6d44HJjKvjGAeLe50ivv+jCpKrGlZ
	 n4waGUtc9psDIdSP9LXUzooo5Wk7yw0pzfxIcP5rpnHkHtMOUQYMZQVaX+E1CmMvZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjA7CZ9q;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAC7606A321
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FAC7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjA7CZ9q
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso91615825e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 09:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888526; x=1796493326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5zb6lJQYMDwWAEEeMmJwC7b/7ybw72JPoHqzCfadr8=;
        b=LjA7CZ9qHniosjLcYmkYr4BaPrWrAvRJX5O4EBpucpCUEE6rQBdgB6/VlO+CgPthTw
         t4mwo2Dq1uOFxgjjlu5zEUloJy/mMyvMx3kUy2xQjGI8hjFtuuqg2W0T3AVL8HPHHBl1
         pjlSs12G4CIofrdVcle/V+x2XIajUkn+w1e7+aMu8azHOYnD5WfRHwOGjLsfD2/U+dLy
         74T8jaCWmZnMdgOWH0rFehlQzAM5oyLosqGYrI+xFVbz3BqEUATZCOjj+ym2ykcsoZHI
         cZkTqHZ+JDbP2cv/bSzTDhT1vK7pCKnXAjb0+AdYSxWhMmzRBH85UISs5pd2MAHxWvbf
         tysQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888526; x=1796493326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5zb6lJQYMDwWAEEeMmJwC7b/7ybw72JPoHqzCfadr8=;
        b=d8VE3neafmCfEAeIJeObkSAOlOsL75rTlAKMqpbGBLzRxOf9ggiwRuq4PrArTgGJCs
         PJMl2pNtlUXjwfmNhbQK+QqnLXe05wsMxevsdlRpiPNQzgPPfHgY3GJCdgRrIZrzc0F1
         7Ta5BJrWr63UHDHVKnjWNU1ID8U78EF+CV6ks6I5r98wfp5drnxCdLM8Vv+hntYnvQaC
         wGYSiQYQfYD3vuvCJeYyByQgiuLWFYvssROUsbbR4ddNVxAxIqItaPVG5zPABZ1adcqB
         dzvTBXqyCBx2R+o3IkSxFdiR6DDzItKXo6ncHIfLyOcTqDj9l+dHcffUcVM/Siq0BX4j
         wiWA==
X-Forwarded-Encrypted: i=1; AL+hErEPlgu2mSrRuVwgkAAebW9cf8XI6Tk+J/xXQTIYjGn9qCT4OLPhJy6xr1QxXz89DTIF6wA4LoeFd4YXbXQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CdBxj3eZAob6LSNLdO/jEmnEsLR9d5/ikeS+J2yl6dmi4z3YY
	4hTQvUzpbdAPO47+CCq2atz7pIhmsWzQ4GXr0sglaf7OwSfxdkNAFgVh
X-Gm-Gg: AZFdTZdiGtrjmRQZqU8GWPiR3yz9KSnM0+bjlxcZMUElDZxMmPXudZZeFnwNUzu0cf1
	mnHtufQZCPyGlyYyALbIz15Kj8s8eIayMqRwvZLB5ii4vj2eGTookFIJTKO7453y2bMVPoyrpUa
	0FdbcGbi3b7hTGnP5Ed4yVNrnJNXogqgcOXh2kbBMQ7acYnV9KIQMF9pUXUqw+M5bftuyr4uCkw
	nE2wl2CbDwdKD0WLZ7fxARLYi7j/0f3+EQJyfPTsnHVjcsNoG5ZprMb240cc5gZeEgKh09qlFcs
	1wMTU1hayBzgE4bT1wNqR4SjrSIJ5d9zOOkvcxlK2FgKchMe+GPdop1YQvHpjP/ho7ZgfdVVzR6
	/fLuitvVIU/dZ6THkAD+HdvbJLm+lFPsOSIay/no7G/ypZ9vIQz3QqJp2NJlzsWlEgCjDbfYdsm
	/kLEuH+ZXhWW8whFdK9HUWuOOkgQa/bcA3x2Msvf6OPECaZvay3Hg+owswB46Ktvwhhju3gKTPA
	pZg3/pZmc2HVlu/Q4HZ2BhzELaYEN+PKLA7y183XwKNpmtWPVERZ3NI2Vaol96G/1NBXj0y0SAd
	BlqJM3klMXTShgm/5FFLZyjqnkwI0rrzwhVQqalAiNjNoaKgWos472Kwb2yW5nM6z8LxhIG6FtD
	69g6B4WRqfD0er/4TWb07erI2sOmxR5kcv2oZmDhxgT8hpdU=
X-Received: by 2002:a05:600c:6218:b0:4a0:1b14:e283 with SMTP id 5b1f17b1804b1-4bb887c341dmr579051515e9.1.1795888525765;
        Sat, 28 Nov 2026 09:55:25 -0800 (PST)
Received: from DESKTOP-IR7J1S9.localdomain ([105.97.33.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm810277255e9.7.2026.11.28.09.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 09:55:25 -0800 (PST)
From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	syzbot+daa4cd155cd8696efe4f@syzkaller.appspotmail.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Subject: [PATCH] ntfs3: set iomap uptodate bits when zeroing folios beyond i_valid
Date: Sat, 28 Nov 2026 18:55:22 +0100
Message-ID: <20261128175522.4263-1-drifabdelmalekmohamedsaid@gmail.com>
X-Mailer: git-send-email 2.47.3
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

syzbot reported this warning in ifs_free():

  ifs_is_fully_uptodate(folio, ifs) != folio_test_uptodate(folio)

When ntfs_read_folio() zeroes a folio beyond i_valid, it sets
PG_uptodate but leaves any existing iomap block bitmap unchanged.
Use iomap_folio_mark_uptodate() to keep the two in sync.

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Reported-by: syzbot+daa4cd155cd8696efe4f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?id=f47e98cd0b0abcb731eb137d938f08861dbae58a
Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
---
 fs/ntfs3/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 45f894d182dd..1096534ffb98 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -849,7 +849,7 @@ static int ntfs_read_folio(struct file *file, struct folio *folio)
 
 	if (ni->i_valid <= vbo) {
 		folio_zero_range(folio, 0, folio_size(folio));
-		folio_mark_uptodate(folio);
+		iomap_folio_mark_uptodate(folio);
 		folio_unlock(folio);
 		return 0;
 	}
-- 
2.47.3

