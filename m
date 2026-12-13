Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179336;
	b=VDD6jJAZVfoIS2n9KqvS+4iqfwjqMqrIE0PznmDpA/y6l9dIvW5Y4TU22SEq8fJOZsp+
	 JU4n2r+kvh3Ns5PEv4a+zfRPaqJOU/lksbDPivCRu3/sFBBTfZYijPDgC5ek7paSnmjy6
	 TAOhj3bdagLLuSjIZdAp5bKcVJPwRN8emhLCHCLMvmFfsTyvqaZPax7f/fNtiYKbsJlEp
	 l2f7fU781cB9qYSZPkgbRd3lRBGXBOMo/sOtPG8pYkBWGnN6nzDRRbEf78ncddtwXMgIo
	 ro3GRmghjF3phE5FqfkH7Q9QK4T2xOIzkgMRErEn5E2cVERwLkpIlqrwbpWLma5xKgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
	b=qDcqH3DicgW652cPEe+EBrF4Zpqbjc2MFw8mxsTaqw+OSwUc3dGnSC5uYNC6ZW64QYIc
	 iYxJHBqDOdnLgDnJpi5O8ctETTkO40nYFQ85T6kOdoQFgiRzfDRWEiIqowH1g06ng2DKB
	 YpFQOKDYJ4Cc1zVgA5o64DYZWlW/802Y9+oC4dvxHpARx9/oveXK2Im6bTiremZm6FCGv
	 TdMwI6eCB6NwY522lpuXNMkM4Hxtnl0EBUH5pB/4KO4Kln1j+gZ+0OC9ovOWRdsVmX5sP
	 YyBZWt1aS5W8BRNz6fnwke5h+DlhYwblGKFh+zeCkUJTjzfj4r8I7+/RlQJlztOol/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZC4Boc2;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8191606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8191606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZC4Boc2
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso7034235e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179334; x=1797784134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
        b=FZC4Boc2SaUvxrVD0rLNF/cgGB8qRCiKsL3rQ0Hqb+Tg575L6RDMLcfFEk7TuyzT7+
         GocBAXM4TxdXDR7zQn+7q+93En0hoH1IjiwC87UTZBM80byimbHNeSe5uWEeMYUEI8sd
         l/W47C5G83ZiRgJZ49YwUrmPwnk255YcoDZOkkW34SAoaytr0DFsETcKVSRFiFmmgTYB
         DpwUqiEooFeblDENzzXPrnPvjSEZ3/QsqQu+DlGLmVZbVEFhuBIQMWgEOaSwLu88Fbqd
         Ae8DCU7FLSmNc2+T6ACaOF/TP07CWobPK161Kc+Uxdv7+yGwtI7+KMuU/2glUfLsA+mk
         D/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179334; x=1797784134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3GXNa5GEMfPuh56wZrl9swh9PJIynpUWsxUMZDbqkE=;
        b=LvaCQ8eTxToySu1nk8Plu4jVV/7d6qwKz2+cddQpLy+IGy3EXUVBruwmBYJsAaBVL2
         oPHrNQHBrKGyV4uCZiWC+b2kTtNbwbO/jO1CHUMMGgQi/IqRqu6Wgdt7Tkwj73uNJFSo
         vuurY9C5NajZ4ecy3jtOxfRD0hZBVBcAWLovDePrPi3H2H5JH1XwsbTfaVjD8f2rgwaJ
         L3T/3dx2a7XP9hbwRgp/bwW2TTeQkW3VRMCLU6P6VH1CDzc8rWXqI7SxiiaNTkU8t5zc
         UjOO7IB3pahAJKBJ/ArOeUp63tcbvDu+RfsHzCDCIsjmYgtg9RHQ83ZwzKXAS/VP0t1v
         lIlA==
X-Forwarded-Encrypted: i=1; AL+hErGlimVpnwxIJK9TQf0izBGJ+E2kYy9R3EmvwBl+QTD/Ioi9IXK+MT9pROtc/N1tZoLUKfxM1gYU6sQTUvE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Mu0hkzEItzf1VlPoh9jS+fx4SVOo6vHb5MgM2d0WKlU87FonI
	zQRCqmh0FiLmGn7nJP7vfD2rijDHehlbaAhM/6v0M9r+Sxl8HbC+rY1V
X-Gm-Gg: AZFdTZfJri0sMZkx018TvlwMfF2BT2vP+upOf59RDHYbpjqdnZIlSRcRa+h0GFbeJZ+
	rLCIFVqBlmeQZOOloyg96tMYMpOUpBKSBJk5ua8rANzSx4R008ylrpfvspCo0eJg+2S84NpqLHp
	1HkJxFNswHZ2nBfUSFahKCZ3N4jZ9naxp+Yu5uS9IkdsevbTj6+LGDUx0r4yGoPug/Le+AthUkl
	PvDsNbe17T9maKijIoRhQsXjKau58eTY85hjZkNb4lVTOXQ8l4WUzxlRt8Gp+fKjygJbbsr/Lrd
	4ADaqvIqfrB00UMX8/pAzefpBXhv3Lg4hvU/PCaYDOizN+goqFxAgVSZ/qlUezKQDTx/YsBQQcC
	JOZKsv1TtKt5gBS9DAsj0n/uT6c4f569Ck1RQzK2AUb+ABA8rqO0Z0Z/wzQhxxh0RGF0ZPDs4pt
	lGSF9lqg1a221e0hJK9REhmLlZOKz5qd2tHBC/fM3+km5pAyp9NMUPzdzI8/aSHSRBDa6drfgFK
	Qu4bNP+xwrSec4txv0f0c1yzqbbzSYC018jBpUKkn6tCmslPjyW6oT0+NEO7byqOVOEyTUuVUs2
	v4lt1W0656Qc22o4H8UT1AxG
X-Received: by 2002:a05:600c:34cd:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc34cb7c81mr83142585e9.2.1797179334035;
        Sun, 13 Dec 2026 08:28:54 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd7f355eeesm42751155e9.2.2026.12.13.08.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:28:53 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: don't unlink another thread's map on -EFAULT
Date: Sun, 13 Dec 2026 17:28:41 +0100
Message-ID: <20261213162841.3746050-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Commit 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and
mmap") drops priv->lock before copy_to_user(). If the copy fails, the
ioctl re-takes the lock and looks its map up again by index and count.

The index is not unique over time: gntdev_add_map() hands out the
first free range. Another thread on the same fd can unmap the new map
and map another one of the same size, which gets the same index:

  ioctl thread                        other thread
  gntdev_add_map()  /* index 0 */
  mutex_unlock(&priv->lock)
                                      IOCTL_GNTDEV_UNMAP_GRANT_REF(0)
                                      IOCTL_GNTDEV_MAP_GRANT_REF
                                        /* index 0 again */
  copy_to_user() fails
  gntdev_find_map_index(0)
  list_del()  /* other thread's map */

The other thread's map is gone, and its next unmap of that index
fails with -ENOENT.

Hold a reference on the map across copy_to_user(), and on failure
unlink it only if this map is still on the list.

Fixes: 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Reproduced in a Xen HVM guest (i3.large) on a Debian 6.1.192 kernel,
with xen-gntdev built from 6.1.192 plus the stable backport of
7620a997e485; the code of gntdev_ioctl_map_grant_ref() is the same as
in mainline. The op struct sits on a userfaultfd write-protected page,
so copy_to_user() blocks; meanwhile a second thread does UNMAP(0) and
MAP(count 1) on the same fd, then the page is made read-only and the
fault woken, so the copy fails with -EFAULT.

 drivers/xen/gntdev.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 385ba47..67d0017 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -670,19 +670,25 @@ static long gntdev_ioctl_map_grant_ref(struct gntdev_priv *priv,
 	mutex_lock(&priv->lock);
 	gntdev_add_map(priv, map);
 	op.index = map->index << PAGE_SHIFT;
+	refcount_inc(&map->users);
 	mutex_unlock(&priv->lock);
 
 	if (copy_to_user(u, &op, sizeof(op)) != 0) {
+		bool listed;
+
 		mutex_lock(&priv->lock);
-		map = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
-					    op.count);
-		if (map)
+		listed = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
+					       op.count) == map;
+		if (listed)
 			list_del(&map->next);
 		mutex_unlock(&priv->lock);
+		if (listed)
+			gntdev_put_map(priv, map);
 		gntdev_put_map(priv, map);
 		return -EFAULT;
 	}
 
+	gntdev_put_map(priv, map);
 	return 0;
 }
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
