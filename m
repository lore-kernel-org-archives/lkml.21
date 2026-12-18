Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583887;
	b=wlLTBHIX3OqDxitcP/JFqmp3/geV2qJnI49bnBZpSlFfid0j9Uv+RkNoy+NAYYu7HkE6
	 QBSSgsogILl2CaKInsDIagXIxGooAbOTapL8ZkTsMclOfecoGL6Cerv00xpAVWlZOdpIp
	 HuE6jxHbZa2C7LKjleqxOypQtz2+W7rnCwr++w8P+XfW9HQtBdqAaLF5zRpi88brQxROW
	 Qe/P+Ms5IiZsYWsGiivbCDZUeKR7Oay/1BkIm1lPRoDcp9rDOzLhn4cESu1+tYCbDeQSh
	 TmA4ZTxHd1PAVSypfG3slM0kbiBSVBh9CL3tpm8/R3HwQ4ysQRF8PXcUpLwLbMrG4Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xl/nArvyEvg0ubCLr5/l9SZfG6VCujRkFMF6uuGjKpo=;
	b=Y0gGG/+YL/2tzVq0Vqh9MorCWqiDdJq9n1395XfQZoB3Czl+afDXT2cuKjdkgljgIE59
	 5VzcDuDInIU0pafVCpHSvg/2o6Oxt+kXs/mXn0JV/UfuJa8dUTv2evjCyzGMygMZ23w5L
	 6IbP45vxVDQPgO5y0KBU+v+wlDpOkpfA7Rn3+FmlPp3edi5Uh6V52e0Sr9feV4QEVNFDm
	 2rA73diT9PmKiSaW3I2Z0m239EbcHQwmJeNcrJ0kC39UeTaH2XCgWEgmCuGW2tSSLMLSF
	 OD2BLjb2Ll5+66eeUxoFXvUTtQ9/WuFDPVsLwr2JG0mnwDoWt3pwrxRQbt6v8mq48Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jThjhQcR;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CC9606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CC9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jThjhQcR
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso763597a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:51:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583886; x=1798188686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xl/nArvyEvg0ubCLr5/l9SZfG6VCujRkFMF6uuGjKpo=;
        b=jThjhQcRjJ3fcs8JHZod86i2HcW5B4by+gL8iKH3GhSh4i0P+7QlunrwRk4ytmJs5n
         1i3VFq/nql2NoUq4S6h08+y7KPXJv98ccosddQg41371ahaOGQOjY8NxnVvNrPEmY9dA
         mtXtHCqUqi5Xpd6UqattsIJrvgRDZu3bZGd3dqzYDBYYJgfCtTMTPIoW4oMegEBhduM1
         qHJKIQ2Rl3d7Hke8xnticjPAoRmjptJLbTBLIGEO15BJ7sIh3+jMxJTSXNEPiV4mP972
         nSu2x4BHo6O7tdxjScrMJxtKlQFZ35wwsKF6H6lsnrtH1yTr/RTxdbObZzKegoLYOE5z
         1u0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583886; x=1798188686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xl/nArvyEvg0ubCLr5/l9SZfG6VCujRkFMF6uuGjKpo=;
        b=wxi2XECMsOdnMltV4SryCWOQsPrmfujujwzayTDK/P7l2edtxgfGP/t2eWXqYr7+5v
         lDTLCIUobbI8eT3IWHJLJ0vz3/DccnyN3NKLoWnuNm0khr0IExpuH7ws6uxE96ZJEdD9
         5xqkU5e6Ynpm/xcOZCmaFK9eq4kLG/L90d86Ll4AsphRRask8oBAs6NKRJB5+R9D5Osl
         Yz4l+K9sfbX/P+qKmeWSjLKSJkur243QjEgn7Hm8i9zgV00oxBg2ha/kFdy4XhT3cH3G
         h+GEhIBP3kbWMR9/gHwzCMLnP3oMiehQUrYDQJQNZAQ0RQeCgW8s9ykEmtYP5aDGjwnG
         75bQ==
X-Forwarded-Encrypted: i=1; AL+hErHd4p9wXP0ND6QaETED7QeNVV8n5gWi7wMLPZ2oaj+3kEgDWQUyIaAlnoEKtoTSJsFGBeWI2nV7OlP7K/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCoTUUASu5euNcqwzMf1eVe2Uaq53HJYGIRyHmXEZU/AnS2K7l
	Xb4udPI9YXQy1n9o+2RJtMRuhJb3duwV4NdOBAvrJEfKUxC++uPnTizj
X-Gm-Gg: AZFdTZd9ecRdLNKlGsdW8FyLf7HIXz8TK9vs2+eK0y5f4C+cok7PmqIMTYVe2qB54Bt
	Y7vGAJpV/J9No2VJcnSc62vrMHHlULU1R/WE5r97a2C77/CM20iWrpOYuaFM80veQgWb7099has
	zxHyIs3j1rLctg3SVCKmeXCWwN6s/Gr9bKinuwJpb3ytGukWYoTDciN1Z5HhT2wCm0Wmz+XE3V8
	Va/KSz5Jrqou6QpA0gOZLXjo5RXsBfFveLfjJxPNwDGxp8vs85MGpw58cfRQLUApuUr535PhNlu
	gGUVoW47jGGWKdv5amLJlg9eOHVcX3DIE4bklskZvZdmdbnwmIBltpHN8FLwTs0NVGhW87kmS7e
	bKngw4MeJtNfeEDA99zimnuQzVIo42GNmBFc+u4kvWKFcagbFzPEiBMkaUoguM/qiCSf6u/MHEW
	i5owMX6PLGyuDRysSE+vSSC27mqUm1VscdqYVXPe2ZIDDZD0ljUfsozmrBil+m/Hkzcvc/zTuu4
	vk8KFMp2+ThonkvohcwKD7AnOYlt+lN6qbfj2KX61U6+tQJS1Olii0hLz69dXRReGy5LZ/B2siO
	CNd9VwShX1gG2GxFwe6/GrN1xC2UPzh3MR89yWm9yBkLJz+eU7cMhzMUO/a3YycVnuVW/ySiv3O
	UDQ==
X-Received: by 2002:a17:90b:1d51:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3b9701ce139mr3477407a91.11.1797583885809;
        Fri, 18 Dec 2026 00:51:25 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm10325921b3a.0.2026.12.18.00.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:51:25 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH] erofs: hide unsupported features in sysfs
Date: Fri, 18 Dec 2026 16:51:20 +0800
Message-Id: <20261218085120.3018611-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The /sys/fs/erofs/features interface describes enabled kernel features,
but attributes are registered even when their corresponding support is
not built in.  This reports support for compression layouts in no-ZIP
kernels and for long xattr name prefixes in no-XATTR kernels.

Advertise compr_cfgs, big_pcluster, compr_head2, ztailpacking and
dedupe only with ZIP support, and xattr_prefixes only with XATTR
support.

Keep fragments available with either compression or XATTR support, since
packed inodes are also used for long xattr name prefixes without
compression.

Fixes: 168e9a76200c ("erofs: add sysfs interface")

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 fs/erofs/sysfs.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/fs/erofs/sysfs.c b/fs/erofs/sysfs.c
index dfcec9376cd5..3723182759bb 100644
--- a/fs/erofs/sysfs.c
+++ b/fs/erofs/sysfs.c
@@ -86,30 +86,42 @@ static struct attribute *erofs_attrs[] = {
 ATTRIBUTE_GROUPS(erofs);
 
 /* Features this copy of erofs supports */
+#ifdef CONFIG_EROFS_FS_ZIP
 EROFS_ATTR_FEATURE(compr_cfgs);
 EROFS_ATTR_FEATURE(big_pcluster);
+EROFS_ATTR_FEATURE(compr_head2);
+EROFS_ATTR_FEATURE(ztailpacking);
+EROFS_ATTR_FEATURE(dedupe);
+#endif
 EROFS_ATTR_FEATURE(chunked_file);
 EROFS_ATTR_FEATURE(device_table);
-EROFS_ATTR_FEATURE(compr_head2);
 EROFS_ATTR_FEATURE(sb_chksum);
-EROFS_ATTR_FEATURE(ztailpacking);
+#if defined(CONFIG_EROFS_FS_ZIP) || defined(CONFIG_EROFS_FS_XATTR)
 EROFS_ATTR_FEATURE(fragments);
-EROFS_ATTR_FEATURE(dedupe);
+#endif
+#ifdef CONFIG_EROFS_FS_XATTR
 EROFS_ATTR_FEATURE(xattr_prefixes);
+#endif
 EROFS_ATTR_FEATURE(48bit);
 EROFS_ATTR_FEATURE(metabox);
 
 static struct attribute *erofs_feat_attrs[] = {
+#ifdef CONFIG_EROFS_FS_ZIP
 	ATTR_LIST(compr_cfgs),
 	ATTR_LIST(big_pcluster),
+	ATTR_LIST(compr_head2),
+	ATTR_LIST(ztailpacking),
+	ATTR_LIST(dedupe),
+#endif
 	ATTR_LIST(chunked_file),
 	ATTR_LIST(device_table),
-	ATTR_LIST(compr_head2),
 	ATTR_LIST(sb_chksum),
-	ATTR_LIST(ztailpacking),
+#if defined(CONFIG_EROFS_FS_ZIP) || defined(CONFIG_EROFS_FS_XATTR)
 	ATTR_LIST(fragments),
-	ATTR_LIST(dedupe),
+#endif
+#ifdef CONFIG_EROFS_FS_XATTR
 	ATTR_LIST(xattr_prefixes),
+#endif
 	ATTR_LIST(48bit),
 	ATTR_LIST(metabox),
 	NULL,

-- 
base-commit: 3d8a9611e776f9e6e28fa72138d7f98dac373fb7
