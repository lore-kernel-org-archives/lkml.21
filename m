Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798758612;
	b=rezH1y0dYEuJcdAV0zbN34XS4ywEn1pMDRCrsUEaiqfGTbav39ksFm8iq7kU9V8+dyUd
	 bCAE9mJb2coZ36PkYpRSNHxj3tWGrXhnQO/Jnglr5ufbsHy7cMS6ITG3AopnnR+e0rxJt
	 agYxFNFpCttOdF+UbAGYjWX2qzIjhSM9BsDR5YnsZZFs5IYaL8MXyKuOJN6pM8Z9Vkwir
	 +HYV98zJcRsGKFCy7fqzg0oTyQ7Eio0KAWV2HA9f1eXdNSTQyuFoSxIpVz4r3jicmzrm5
	 IARCqCf2xfJoywNtvC+QKK3wXVdhjKQU5+qsu2cU5k+XDtHKeV/MXTI1zrGS6YzATsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798758612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LV3Of3ftazqcw0vNPSGQ4t7/gpAp1ZZcvMht5mOG8Fk=;
	b=YJF4f5w0Kdh/rcfXl5BV9/V7nn/dBH12FuJ7Fh89wsoYj+v11FZbmvNPWr18RhOgRPCk
	 +Uqa2wM36tuRYH04KT9CzsEegZs0mLBmoismeZm1Z4fUtey/kxWEOHSojDpyDW4j+Cav+
	 7ZCNhzlVvHw6tNLmnqDed1mPKSiRfTC6vjv4/8zJH+dlu+f8Csl9hW3mkFMalDcygpUl/
	 MbUamfXrc0cDMzxx3Cf/NDNj+9lNisHoiNKdx94aal9x4p6GJQdw3ToYimMSG78OFmLPI
	 /+3P4FClZ4YQ7cf10t08hOoU3ssbIBVvvCOkog8RjgCgU3ebjeDbjENO3zKB9aFxS+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MV2DLW/m";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C72F606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C72F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MV2DLW/m
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so60663015e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798758610; x=1799363410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LV3Of3ftazqcw0vNPSGQ4t7/gpAp1ZZcvMht5mOG8Fk=;
        b=MV2DLW/m3yBjcMDR8qrOLaaXTA6CfGAdTQ0CpFpt+KASwgb/COLPSk7zUnpb5A68Oh
         wGi6eoqdyKSPUIh7dHmUAs2auMACEbHHoaPGBRnonTxc4ZswpVBfkF7iIwjWAj1BtEBz
         k5sOHBz5qu2yO1WUfY3kvxjs5fRRKtN2yOhSZLuojuEwBMP5Di6RFDz3WpeGubN9nF5Z
         lxtPYdJ4bKOViMUcr6insHOLqYNhjj2+kxEJ+UjAG/+lLEd9CcVypTpwCLXgOyyHjibf
         GPd0Dy/mlX4NZ4+EJBInnZ2V4dh9nCCtNRr5V4C7DmkIZNcFQaefVZbg1LdKx5Bod7SR
         917w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798758610; x=1799363410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV3Of3ftazqcw0vNPSGQ4t7/gpAp1ZZcvMht5mOG8Fk=;
        b=0IrDRqqRM2c3BWq+oBgxpSRyCH2P4uVRlKWqX65QCHD9KB9d4Ksd8pKPHZ2EZMB6yc
         CYkEOw4ZUDUMlvwCPG06UOoTnStvm8owIBfuVYOHfPTUiDO5PMiw4T9PZypQYhj57yjN
         L16JcXnqrzBj3ZUkGAqN1ssowTNouSNUyJ+NNX9jDpZ80ZVReLL++uEMIxDK/xt8kyy+
         hiql6cJfMfn/FZsoXkv2HSD0kcwsjfgElMEIlcSijyo79J64NiGEszeWZKcwmELsfikj
         GmbO/cCNTspSmzOiid6VmJX092zyOK91+kb8zFKFggybXOx9Ai7n9tEgQGLVg2pbZN23
         YbKg==
X-Forwarded-Encrypted: i=1; AL+hErE2Z0B2JXwwehZ4Own4FmL/5XdmIgnwj+4H4UYQMrH2Hjzymvec7POIa128pBz+JJIrKyLN9mDOV6aslFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsL17jNB3EB28biUOLikFe3XvpU2NGbagUPlSZOzLZ6SZ5UxA7
	NQ6F+kVmTsqDzBsR6cTocNM/j04klZ0tT2Atad9fG1HpK3hc4ZSk4Q9b
X-Gm-Gg: AZFdTZcTkZYVGWbmVmTEKFwsc3/YQMWFMezwMKIXZM6vM5+Bs8s2V0MDkt2WhjglG4R
	IQf6eBdqjod+gQAKOsSobpJLiMzBcuKdqOvI9it09aqI3zuciFY+jBSdRjfz/lR6uyCWrrxm8PS
	s3HHhIZu9tVy8wdHBtFnHkphcC89GO94GdVsIX+ogY3bXV22GQs5IyktLxDL3i/hMEe+f/IbmC3
	hy+gW2SSC6DaFWXUsxWbE2aXS2hXohJbtAQ3twWkxifcskLjQT3zEaflDnoVpHplvOfLAhGjpEn
	m0NNUFKtQxXgsbJMukaIrsEHbqhM11RohkTas6wOIbI2G4L2iPFxlP6VtHip9r6iTGtdanB5jpX
	2yZzvmMNc7fIrSHOU2gxks3w0ZA+NEMtG0e5OGzYdCrLG9hw3czVzRflFb9ZAhUY9nSegtpjGfu
	+W8Tu+adCBhPts6j8zTyEMmX/dXxAZVwy6tnjtJyVpb/I2NW+UzJXxSu5AduvN8zFdj6eU2CZu4
	SLNz9Ext44Jci76CCX181k8X5jRNhiO6AV8hp8n/hR1ZcGQ3jexopD8P8qtEWDBMcf36vHnlmGw
	7sVvDXN+Ih9dvZ+YgJogcds7SqBCZ5TIRg7YbfP20wkmfso0/XZciLRlC1xcYzlchk5X1py2h1c
	vltHWORy2at4R1D+bsd8v6cwTPvEJyvYPIJtCEIWXJOzZ/PrP5/qlDB9Sw0aTaFsZ752QwjD0lt
	iy
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr455078645e9.31.1798758609914;
        Thu, 31 Dec 2026 15:10:09 -0800 (PST)
Received: from localhost.localdomain (static.160.129.13.49.clients.your-server.de. [49.13.129.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm624611295e9.1.2026.12.31.15.10.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 15:10:09 -0800 (PST)
From: Arsalan Yavari <arya48.yavari79@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arsalan Yavari <arya48.yavari79@gmail.com>
Subject: [PATCH] fs: avoid double I/O accounting in vfs_copy_file_range()
Date: Fri,  1 Jan 2027 02:38:33 +0330
Message-ID: <20261231230833.13752-1-arya48.yavari79@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ovl_copyfile() calls vfs_copy_file_range() on the underlying backing
files, so both the inner and outer calls update rchar, wchar, syscr,
and syscw in /proc/<pid>/io. Copying a file with copy_file_range() on
overlayfs ends up accounting twice the bytes and syscall counts.

Skip task I/O accounting in vfs_copy_file_range() when the file has
FMODE_BACKING set.

Fixes: 8ede205541ff ("ovl: add reflink/copyfile/dedup support")
Signed-off-by: Arsalan Yavari <arya48.yavari79@gmail.com>
---
 fs/read_write.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/fs/read_write.c b/fs/read_write.c
index d981e6bc6..25ef3a7af 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1676,13 +1676,19 @@ ssize_t vfs_copy_file_range(struct file *file_in, loff_t pos_in,
 done:
 	if (ret > 0) {
 		fsnotify_access(file_in);
-		add_rchar(current, ret);
 		fsnotify_modify(file_out);
-		add_wchar(current, ret);
 	}
 
-	inc_syscr(current);
-	inc_syscw(current);
+	if (!(file_in->f_mode & FMODE_BACKING)) {
+		if (ret > 0)
+			add_rchar(current, ret);
+		inc_syscr(current);
+	}
+	if (!(file_out->f_mode & FMODE_BACKING)) {
+		if (ret > 0)
+			add_wchar(current, ret);
+		inc_syscw(current);
+	}
 
 	return ret;
 }
