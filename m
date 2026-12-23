Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066310;
	b=g4wSdwRpTGVrZeBNgdqLnLY1nIsjk+S4G16u+1EgxJdbEluEqm1skAyYM6GjrYfQ/mYD
	 5AvempMsL9Npuu7UC57hlAcbQKdo0+TdSHHADp+/2AY4tq+2UMOxWCZKtxhqDZWj3F/PS
	 WvysQAqLA9A4y976R66+/nYL3DE/ycaasq8A1Xhm4XXYxMRlj3mOY9dxaolKX/22RxpLy
	 Vv+noizqONI57yqm9lfPTLmi3j6ji2pphBPQdwNlwPEW6K/Ebd8L+v58OnGgOGhyU2juv
	 EaosOFrtTQyf6L2mQwkk6j6tKD40GpXGLwDfz+ZPlisa2pClOWSRhnxz5nDCv9mmapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
	b=XyPuArVhFhjVP7g+IsNqpR6V9BpYLXZy07iZ64V4yhdU+wFpnAXt/VEAI4uNqpANv+TJ
	 /RVdMlHvr3SQDX3eUxMwR8yRDMw3ilVYtMwv4LMTRiyox6BIsPInxVtNPQ9WvtRVR12y0
	 uSWoiqPmdn9Az2XPkFFkMZWPavxylsDB/54gxeZ0XWLEwCdY+tnXa2ho1NPD9+X8cOh3n
	 JrzayjOgsttq8T58C1Rp1Q/6Wl9POCL5R5xoAUjJI5q/7FF4ibNYqjCHt5Q6kJMP7Fw/x
	 3rQaK5+9CqbEqTsTMJP6DeKbTJN1MKG3jxbb45b2Y19aC1EC0hfmHfWenFWnSk+1+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g72+FITX;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33AF606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33AF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g72+FITX
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfee7so167631185a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066308; x=1798671108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=g72+FITXV/tv6FqM4AmfOSdNY04Y3qAg1sJYmZAiM5DAHEBRFaG3PT0HHAp/MWQyUe
         KVY0tE/YZmoSwKaeEN/8cSq3J1uCohk8d1XBIGI5mf7Qh4N2Tbmt/wonz6yRIy8zaQdm
         X659PLCVugiYq40MMd5q+aVX7MxJUjaTWm1MXf2nZsFFaKrZd/1usccx1MC706vGgDEn
         R2XVdoVEhHjpxS5d0Hl0KFsNb4vzgXrGQTDzIhjgAQLkNA48gXOUmAWo/YJ1iyFdd2KL
         cSthUNExaUbpKjTy/mHlbHzEqvs6fZHfMo4HWu5eYsPP0CCyPkbyW6Osd3uliM4Yo6uX
         ETqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066308; x=1798671108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=mF4JT72JVycEA5URR23LsoVmywYkJD4ph9Q0JIRyRVJNDZ2o6YGQMF/wz/nu9illHo
         7cg5pQ8ok4eAKlS7GxOL5zOoA7Ph2PVS54Z0CAbicDzk3g2qcInxNbVJoh2Id4PBmg58
         FFAJxQFewAeaBE0nxqLX8AzGXFx1TqpL46oOy+8ysfkiCtN5IfeIj3U7JXFPa67meB+I
         0O4rc7gGDBNmJYBX+BvHT83YXwBzDhAXhf/TkDpbcy7OatGjG9tP4WepDTaik90w60cm
         kLzLYaw90ZCFwk6HkRb8Y600j3JpVvq5eGUeSYzRgE2JYB1zCm7FSILIOjQ/PMjRc4Up
         gjBg==
X-Forwarded-Encrypted: i=1; AL+hErGd2NcDySCkinMOVlzF7vvDDfTCmc//yVLhUurYXLiqL1B7FeEXjpYc3J1o4ulK5SDjSKfpcc2e4M9FcVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEslTn701PcZOF3q1sic2IwID6uIIPeSKB6pHJGr9O+6hVcfhGg
	pEX9okeZqqj9NrMwQVbemL4sDVsZeJrxiZrqFK9q8zHobr6el7pPPM7k
X-Gm-Gg: AZFdTZeo1HDrsXZRV7ucva7I71XSfPzSV0tqzngdjA2gtqhBkEULG6mgz2/vGCxhHc3
	IWSQtB6VOL0D5ggfVJAsM2mg0S1uKq8R3gbD2KuBtb+vSxEeH7xXha+8e1zsz722fNGgCCQeogX
	YFvcoxbdZYA2/DPV9VmE+lXmu+hsM5qqnlykRu+SWboaC9FFJPu+LUQVfLO9uI1pGUB6ZrA1ipR
	8AzbOh+//Xnk2QmkhUGYuEn6oEZzme8jWMXeDkgwv21K5JxINejg2JIp+syXDj6BmAP8f33Zbas
	JSzys3BR2aQzcDaq9sy19J4Q64BXlFneu7NRzdFagtb/25bzzTPu27yxE5I8zAHhdVxhfyIbd6S
	si6kxly+jue2Mn0y7Cub3SLEDvxmac1AAGZ0iCt41eD+gy7BJVoPs9EIR0advYL70ZPFBoGQ3jt
	AEG0LaaSThtH0Wp9M6NmrYydDxP4g8yAtqCVTQUQtrj9q7cxj0hNcm/ygRJZO3QKEDP5CDrqkgj
	OwGSFL9WZ8W/XIvrERMxTjDxJ9dEzm8N07eDvtOpJU4Qo1j2bEwgJLXjdox4gjpWdarCSgxrA2J
	CmZtCMatjwaqfp2KOlwyOSl29iFJopiQfnS8bdGRKRR1yKPaQicaFrVpw6rNPk0Vwex5mB/5jdG
	PF01jBEcD6H5hoL4NxkDn7s1DDQ==
X-Received: by 2002:a05:620a:489a:b0:953:6409:3e0d with SMTP id af79cd13be357-9562d93af6bmr1297981185a.36.1798066308513;
        Wed, 23 Dec 2026 14:51:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm1108551885a.21.2026.12.23.14.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:47 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 09/10] minix: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:20 +0300
Message-ID: <20261223225121.304-10-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

Minix V1/V2/V3 inodes store i_size in a 32-bit field.  With the fixed
dir_pages(), minix_add_link() can grow a directory to 4 GiB on 32-bit
kernels (and already can on 64-bit kernels); the on-disk size then
truncates to zero, making the directory appear empty after eviction or
remount.  Refuse to append a chunk when it would make the directory size
exceed U32_MAX and return -ENOSPC, and check the actual end of the write
at got_it before modifying the folio.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/minix/dir.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/minix/dir.c b/fs/minix/dir.c
index ba0dd17ea8e7..0e5d97081ec8 100644
--- a/fs/minix/dir.c
+++ b/fs/minix/dir.c
@@ -251,6 +251,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 				inumber = de->inode;
 			}
 			if (p == dir_end) {
+				if (dir->i_size > U32_MAX - sbi->s_dirsize) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				if (sbi->s_version == MINIX_V3)
 					de3->inode = 0;
@@ -272,6 +276,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 
 got_it:
 	pos = folio_pos(folio) + offset_in_folio(folio, p);
+	if (pos > U32_MAX - sbi->s_dirsize) {
+		err = -ENOSPC;
+		goto out_unlock;
+	}
 	err = minix_prepare_chunk(folio, pos, sbi->s_dirsize);
 	if (err)
 		goto out_unlock;
-- 
2.43.0

