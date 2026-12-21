Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834168;
	b=LH50aO1gcoYFKueEJFHHfu8VBMplkoZB1C3G9LbRAmr2YAlImK0IgFZW0HHC+Kd8pZw5
	 sxcyW6lrQwTLwCZLMblQPAfyL87ZO5PDsPsRQLn9DWJ1IqWnlhPaXiZIM81+addforhK8
	 QsOZIX4IjFSja4ed07QgvWJSWoLUSEzORmfaqBgPevcwVmNhUhAohxH99EE3/Tj/qMS5I
	 Y7NNOPgwxG/2FnOBoVbiZF5tSbHaFKYFsS7EhSodMZQJ9XMTQsDy2TR4KJ2cIV54yXITR
	 t52y0J26RH8PUSd8RRHztt49ZcY5dFfQF5iX0bbWyo9TJBZQ+wv8d3nFsTGCIWMasCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
	b=yvU25Vc8l6F0FyV9/89+wBMdkNVsS/hwPd8+lwgo27nkzQ4r7b0rqNS+jNBH60gvb0oJ
	 1fn/5eESwwwfqv5Bg5l0uqh+el7Zzeq1xDYASmelIY2Qu6HABXpSPEFOUL9Yuuh3kiHtL
	 iBVDLMdhk6U2rsp/eZh8J8ciEIlUZjvTClV+4zgQQHQKx/uikhYFObtN36l8Fm0I8aElX
	 xoPaN5EJXUIk3jHYIc7yGDrO/EKYooDBxjWQUvJLxdkv5gV5TMqOumi0nN7vGedfxUElb
	 EkRA5Ev1gZkFN1QdYtB0uMIEZjJswJfviAOyXSiT0VKUv2/kw4juLRYg1/SfEnCCFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfoJ9tDh;
	arc=none smtp.remote-ip=74.125.227.199
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40E2606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40E2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfoJ9tDh
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1babedddaso1600465a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834167; x=1798438967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
        b=TfoJ9tDhz4Mfa60rbPY/fPr4Y18ehVhOs5osDQqdpZP8BmMcDmRpAukKLGTB5fTbVg
         k7l8qI72VrPNRRR8BWev5eNP7XW6gVlCVzAWp4DB+nlaZHY20w8+xjNleBXqfX6YKQUf
         FkrTzhvYTzwPmfEKevZgrABseVUD7Rbsg1ySc7zlZbkhIIyctN2NCP2ZA2tZD4mCEGqq
         DC4ZRsyGA+kSp/jyDttj/k12ngI89qIZOPZNPz0BthuUqZu/2e8RF4lftIQWvimHKMJH
         0eDrENoHoxQRmN/nwMKtZoNDpfOYrbDY2PGD4PmComU5nGENi0h4aJKRdF/0AVghmcm8
         VyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834167; x=1798438967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
        b=o4eN0EO6E6f85rvHN+/pIuPDAY4E03UhvkdRiTvoRv2vUBvN2mNCZttMPjmYHcxnu4
         ODbDVwoFlmfahfsGWE1Z4u8rREKpvdp7os3GVlYpWeTXGjOiu7oC9KqAUUoLefZ57CMo
         IUiwqjKssKY0MB5hkh0zXJpEJ+IwjNzRysL09QBnOiAAucZPfnR2k60PaRUhDjS2UEBt
         y/Mw1RiAYkOwEP/yshsqCA1/j2I5pGpFZpnLZHzQorzf56KWSD+LGWrdcTlPIyrp8xvg
         v4vkgxGzgXaJkTlFB7XU34Sf+ZSzkY66SRmBzsmPSYpRD+qnesDzhn1Z3p4IUVj7+YCY
         YIMg==
X-Forwarded-Encrypted: i=1; AL+hErGTOATQ8pW2G23mz4Re+k4iprxCmEcVhXfV39OQhbJKetIk+4KxYuLctntJT8LH+RneSk8nyBBA+1T4mjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1btuwPPiDrAJMncjFNjHqFnS5BtG2Cv3mAGhaTsH5zi3Z6gzi
	i53aw+GDSmNWeKxN4Y6P97YvzY49F0cUuTLG0rwGTVftEdVaOo4+qKmU
X-Gm-Gg: AZFdTZeCeNOfT+akwh2am+9eXPUcL7Nsgbq4MewLkgtVT480Wce8WILiNSCCFOM48m+
	oxGP78Ls0dDwO6Gaz8zfkvwF0ObCONhwH9gYKj4n7/+QOf2OInaD9u2OnJF8AsO4JpUJJ9yr6hq
	o0HTprbn8dpaqxFKRP7lUg36ta7jKpfw1LABuUzXiBYhN2RGlZFKNzP6n+Jn93YoMLD+XgxNhwU
	ni8zaJrbxNGXoeu5hBsyd5JEecyD87IIB+luLZTSgc7n3BLU2qR/Ve3tiOTX7Kt+OhmNyBIxf7J
	3Bu+7o75qP+8hEqdlaeH52vjR1k+JCF9cQzH9JNdgpe7SaHVFahQB6jrSQgi6Qf6Ypp65yNYWHM
	6rbmMzVwZjNiJBc+wIHa9VZQTuHDlJ4qd+yTbjRRs3YPG5+uX65ovZ4U3GAln1V5n4Tw+0buuBX
	8MxTpzu5R2/wzK/lgLb8oQ8Bkv+4G2pbcgSgGifArcWEzOCxU6IYkR/x0O12BzlpVpT1iebyqB/
	vXbF8Ylz6gNpcALhCnI01h/p3K3hN0n3qL8Bo3kTvCg5itUO7acTZ1mxKoZAvpTLYnVIvuN5Jb8
	caOJ4aSGltGfaz9uZio6128asA+nI0H/CelCaWltr2m9GWNypMkvCPreCucNQM/yPPLY3l5X+LK
	oV4EJkiSf8OdWQn89ERIAJxrG7lAp3j6Rog==
X-Received: by 2002:a05:6a00:1390:b0:89d:eb23:4e83 with SMTP id d2e1a72fcca58-8f246da4d47mr4718575b3a.30.1797834166891;
        Sun, 20 Dec 2026 22:22:46 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm4507346b3a.12.2026.12.20.22.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:46 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: reject fallocate() on compressed files with released blocks
Date: Mon, 21 Dec 2026 14:22:27 +0800
Message-ID: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>
References: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>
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

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

Hi Jiahao,

Thanks for the patch.

The new check only relies on FI_COMPRESS_RELEASED.
However, this flag is not cleared when compression is disabled on a file.
In f2fs_disable_compressed_file():

	fi->i_flags &= ~F2FS_COMPR_FL;
	stat_dec_compr_inode(inode);
	clear_inode_flag(inode, FI_COMPRESSED_FILE);
	f2fs_mark_inode_dirty_sync(inode, true);

FI_COMPRESS_RELEASED is left set even after FI_COMPRESSED_FILE has been
cleared. Therefore, this patch will make fallocate() return -EOPNOTSUPP
on what is now an uncompressed file.

Maybe we should also check f2fs_compressed_file(), for example:

--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2373,7 +2373,8 @@ static long f2fs_fallocate(struct file *file, int mode,
 	 * without the accounting F2FS_IOC_RESERVE_COMPRESS_BLOCKS maintains,
 	 * leaving i_compr_blocks stale, so refuse it like a write.
 	 */
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+	if (f2fs_compressed_file(inode) &&
+	    is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
 		ret = -EOPNOTSUPP;
 		goto out;
 	}

Thanks,
Nanzhe
