Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572385;
	b=gA1z6o1JHm95lituITnV9WdEGvc+wNCCzX4Ywx+qQi4F3lgb168ELV2spyJfYjvlC7Tb
	 1CK2ocrZfqKufvaoJ6qad6vuITAnj2hcL1UPEVHx8viV91Y9obb2+ca6eH602LBp8IQmn
	 KL9thzPs9P811S1UV0y8DRy3oBLGn+Hb/BSilvbj8nTy3LOZJP1CpGbKzjOHTkq+5LhNH
	 BJ6tuKL4G+wZZAhJBoMmuE7jtmWvC28TgSBMyM3JZXxNC+P+E/BTD5rIvAgVEvhcRSlhH
	 Ze24hhBSMu33F9eew2Ogsyw7McJHjJkDlFk4nnGnQVGXIC2kmO5ILFBYUmApEqo9wtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dLOsAGMzlZdjFc4PSFUcIx5evH1mAfu9X4mBAFJ2xkc=;
	b=EIsOeyHvIGoxmm4Cfc7yvy1WS+mCoUvMhudhUA/3fh16ozDSZ7eAdzf7SpevzAceaem5
	 kEt5F2uNi/ATq6HPYCdpnuRtRlOnkJtoK5rcaJIuzab9Wps7Gtjs+K6FBlghzsK7G5nHU
	 EeCU8rV10Y0LdYh1AgBPMvG9K067ZpgxLoulp+eD2fg8yd/A1j2m1uusXFAYMo4Aq2zSH
	 wCcarkjdxAW3ATvXpowa92DOxJUkwA9q/LwH895qnffQZ6a6UVSjyKFh6fAIQRR/fTmz6
	 mDpdkBfjEJySrpQG0qmYGHzmR//fJR+/8K86CgwWjUg4WsnbuaXMVa4BK31ucwSPWog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWIzJG24;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052D2606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052D2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWIzJG24
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38991f2f4a4so177967eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572383; x=1797177183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dLOsAGMzlZdjFc4PSFUcIx5evH1mAfu9X4mBAFJ2xkc=;
        b=JWIzJG24UtybpLNrOcTmqDWRqMKKPW17zLc51Y94t9TfKuQrx61orIHgS5Cg62nFA3
         pZqpJSScqoyCcQGyPvSn6xo4luPDxr0hQgS3Zj17geMzCV1DpInArJ1dbGhmFucv0gF0
         Q5t/NIkPoKNdO5ql9RJXyvB38BpqD8HUUN4KUiH84COCkGpf1hUnFhQuPEMT3a5u2c6N
         LguTT9+3l7MVlFzdHu6xtRF+Pw7zs0HF3tqTm6YHKt30gHKqO5VXu4xTyxL1cLQuiqJg
         x2L7FS2ZgmjcUS3d7vA6pYVRMeay1ISQVxiSx9576cFyZD1H557t5A/A12HLvdsUqm5s
         huLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572383; x=1797177183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dLOsAGMzlZdjFc4PSFUcIx5evH1mAfu9X4mBAFJ2xkc=;
        b=b922AGhHlDlvttw5+y9mXkGMr6CN0SVx2q6q630CplH8jafhsaEnmghVoN8WQSo1kV
         p57DCm62Lwi+d8JBH3/i0X7ZnLLZsirJq0ClxIkxQF54nSUftkPQj3P1xFLTn3znoO89
         ZTNyqvh9L755/wG0jg5B5RilpffcaD0cribUUnJdC4e84j/tlPwypxoso1ygTv9MUjhU
         PhIRanJz2tO+KTp9HpK/TzIEEY37aB5iAh9YsFLmTBIBwrnMKEkt1Q4vzQKF4WPJ3cQ5
         ulDmLpegwe1iDOYvpHYDu/W3ai7pKP1CduXLdBvg9qYmqO7/Hd1il6ATd6JOtZ8xrvI8
         0FSg==
X-Forwarded-Encrypted: i=1; AL+hErGcT/yMZHzRSBO8jEriuzyIug9lx2iwkIPcL4U4S5lXOQRrcLZcyjrFVp7JR13IkvZZJjqKSBP0QyHnRio=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MOo/zawXmsbI8/qWtc41Z4f4jGl7vz6IpPZRTwlHmxN4Ab7X8
	LNmq17E4FkwPKiAmFZ2e6ikESW54fBhU+0qkdDAN+O/wfXiHOJnjv4eD
X-Gm-Gg: AZFdTZfhOB/JqE+WsWK2O+bYFVuMFKdCEzCVRyP0M5xnWlxrc2COPwrQKEH+rLvSaxu
	fd+gQ7MNrvWIkOozUgK2QzJhroRNzrynGS4Cj67jMO4sqUkgvY2Ilgr2T2rQWVFKjoqFhUkzNkT
	BFHedHbhMN2kvYEbeQ4orn9G0y+POgwGy6za4+rQNJFAEsrMlxzNZr0TvUYCTzNivnxOvUI9FLm
	bKuEWYgPY3yqczrPxeVChvnFSBghQ7jOaBnQwCXiQ0Df4d+KdJGdDgAcggOhXzNGZ/Vl3en/DPJ
	bmY4YHEUZFGpypYnauBpJvIQREMvSwMGfoOBpa2qE12QiuYxDqHwqNggmHjQF5JmhiROgJC12gB
	fqh9BCZuy/z3h+0uQrh5mKJnYtBn1E3kQSdDjPqZDoJW1qKXDIfLoHNVRndOgABO5Md9dViCVZw
	9nAL4zzBXckbimKdtl0Zi00Nqy/S0UDYEbR+8D7yiFCdUbFa2ZuQfcMslK5A5JddsQG1QxE6Pik
	q9Su9Q/eq4kYRscJzCB8J8QSIRMUONc9/A5TRf6rveEFl+nJ/FId6fEO0ncS2jzwxahue+z0c5V
	lgYlX7NuQOhFYaKaGaBMX6UR+NC9dOJppjHiBNgZxgl8Bq9NZxDhIMHXAE800FSWQRx4xBLFNy1
	TG9PLKCdX6QWh+MUhe1YeIYKxl67VkVeUzPWUaYzM
X-Received: by 2002:a05:7023:a5b:10b0:1b5:92d7:4c38 with SMTP id a92af1059eb24-1b5d726ec1fmr7047323c88.37.1796572382963;
        Sun, 06 Dec 2026 07:53:02 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm26652715c88.2.2026.12.06.07.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:53:02 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 1/2] ksmbd: require read permission for FILE_EXECUTE in maximal access
Date: Sun,  6 Dec 2026 15:52:53 +0000
Message-ID: <20261206155254.47001-2-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206155254.47001-1-dennylin0707@gmail.com>
References: <20261206155254.47001-1-dennylin0707@gmail.com>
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

ksmbd_vfs_query_maximal_access() adds FILE_EXECUTE to the maximal
access when the inode grants execute permission, whether or not it
grants read permission.

smb2_open() does not call inode_permission() for a MAXIMUM_ALLOWED open
of a file that has no stored NT ACL, and smb2_create_open_flags() opens
the file O_RDONLY when the access has no write bits. smb2_read() accepts
FILE_READ_ATTRIBUTES and ksmbd_vfs_read() accepts FILE_EXECUTE, so a
READ on that handle returns the file data.

A client can therefore read a file on which the session user has only
execute permission. A file owned by root with mode 0611 is opened with
MAXIMUM_ALLOWED by uid 1000, the granted access is 0x001300a0, and READ
returns the content. An open of the same file that asks for
FILE_READ_DATA or for FILE_EXECUTE gets STATUS_ACCESS_DENIED.

An open that asks for FILE_EXECUTE is opened O_RDONLY and needs read
permission. Do the same for the maximal access and add FILE_EXECUTE for
a file only when read permission is granted too, as smb_check_perm_dacl()
does for a stored DACL. Directories are left alone: FILE_EXECUTE is
FILE_TRAVERSE there, and a listing needs FILE_LIST_DIRECTORY.

The MxAc create context reports the same maximal access, so it no
longer has FILE_EXECUTE for such a file either.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
New in v4.

 fs/smb/server/vfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index dd0b4ee549a6..30a1c9c7a879 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -140,7 +140,8 @@ void ksmbd_vfs_query_maximal_access(const struct mnt_idmap *idmap,
 	if (!inode_permission(idmap, d_inode(dentry), MAY_OPEN | MAY_READ))
 		*daccess |= FILE_READ_DATA_LE | FILE_READ_EA_LE;
 
-	if (!inode_permission(idmap, d_inode(dentry), MAY_OPEN | MAY_EXEC))
+	if (!inode_permission(idmap, d_inode(dentry), MAY_OPEN | MAY_EXEC) &&
+	    (S_ISDIR(d_inode(dentry)->i_mode) || (*daccess & FILE_READ_DATA_LE)))
 		*daccess |= FILE_EXECUTE_LE;
 
 	parent = dget_parent(dentry);
-- 
2.43.0

