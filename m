Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361653;
	b=3vLF03Nn3uVTMKQ0dHxXQhYFNMT14zv3ZPH90MfoN962eDF/3yzMfH//Xlh4U9HtEPXo
	 H0UM2LWXtZp/UQBXeB5ECZbGkCuBoM4THULmdmkOAz+0jGSlCcxKw/nTn0Kqh8/II76W9
	 Pks+BrMl9jIn1l5dOBIK1Hpfd6cP8PdGHaq4WrbY8owVfm4Ok/p3y0Z7p/8w/InJfAdkg
	 +nSOvPJDg0HusOpt8aAoz9+WPQcs+OpAm+GojKLmshcMJXNV5GUhrlOAWkvP5oZewxC5y
	 tzMUihLXWYSU8rb9V4/2QDxug0w6yLr62AhbctCME7DmdxGwqLnbljvUJwhhJm3lPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361653;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yv1vYN1SQyq6FWA5pDwrq/dkOUGplQaqp0Kex7HgTAU=;
	b=3zWSah5ptSGQyhzIvSRAicJypmWVrOxP4gnFGSsncGBK0KDfoTtcn7bz4Q5KCh321BFZ
	 o/cd0TjsX/I/t21e7ug6YouyN7LY+Tr2IeNpn4iu+pCcPzBYal5giW4VrKvrQzAqaP0Tn
	 rvBe8F58CAnt7I2xdYMXoDfSMMPtZTCmhnOoSQjreh/J6WdUqjw+1ufVzODJCYMSy4L6K
	 84NM7j/P3zLOMrlnrJGnMpoeLrv3tia64jYioWjFuNjJy7K3K1dGqN6m0rHa3Za1CGmvh
	 qsyleEuBayxCSDfupzTzCKO4hKed9u+G0Xcx4uh1T+xdh1xeTnkpwGps6zwYPHS8DbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A56AD606A689
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A56AD606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f596e11047so17432035ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:54:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361650; x=1798966450;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yv1vYN1SQyq6FWA5pDwrq/dkOUGplQaqp0Kex7HgTAU=;
        b=hxBAuPFDUgolsfN6XLMOfqujV+XqK6v10++lsO8orNv0abTRtbQDIXfiR+ps08TS8m
         uiY2+wjntrZWbItoLojP+ND2KGuVri44SILu7zmOaYhHd5SQrioE0X1R56/KPALNDeb+
         maDpcfbJxo8D0Jh7kQjQ0b2Qu6jM3MQxO051lJ7zqxIVOFfrmOhmU/4dAg+pHbA4HVCZ
         diHTbT3CIW1NjWaEQXMvl5lkzeenB2tDSUY2LeAup5XxwirsboS64GVSyV2seLQPVN31
         vZenL+KWDRFiBqv3el4M/8jwUnltwW2E4emSh/Liawrr2DkMom2Ri1A8ig12XsWbJ/F2
         AlFA==
X-Forwarded-Encrypted: i=1; AL+hErGom34u4NWlc+Bca0bVMf/JGTvTkQaJk7zpzbwGYXlL0ZZLMo7qfloPMNlvZuLmtXSWoPE8OMToSQUxIUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFuwIpAgtCR+T434Dbtk3A2AMIuj474pbGzQWbeDocYVOnKSaS
	PlKjb+pAXN8Hh11ByTvc6+FeLc3lJ8gOrETkdG+x5ee6ITbx5l3Za2Mt
X-Gm-Gg: AZFdTZfZ4NMia2AVqlf7uHIuiyx2UPJW3XKj3IFhqAlVp2YOVDAN/XHOjeOCHsLo3/r
	V4TSItvxKoEj62m07OLiXczt2ZdV0y/zR6IPmWtAZrfqxqU2GFXpcyMC3BX5+EQNQYq5AUDSeHw
	WP4Ncd3wqBmhK59VC2QobSpv0AnkBRl+2bsLqVNxYc9mKM+OBMDsw2ddC+JgBxLvXYwgpp2jKA9
	vWpkEdV27n33Qvvkk7zG2p3eTiH5Ej6KhDWLqG2DiNCQxhjd+LjzLg7pKqePsir9fdPy2MbiTks
	c6vvdo5Whd5rbeDfGiTt0dqxnph57hEQqBqm3d4ZTab/TCUh+CB8C6i2/1fCQ5yXWu6t7GFGDDV
	FDNOrYdk4trFXaZfXHP4MeGQfmzjhyV2CeYQJFme/MEO56kgjAdR6/qznXgEHwwfS2s/2ZwW0ch
	gxw2VPUxGAkPbMxAEjMNU+jeEsESjwp0p5VEPF0/x6tqSI04GeAMFoU9SoFtzALjP8FWV2lqVdt
	6VQO7jYOyMcOm/XB2P6CBNbA/fgroU18Ko+grjWb6wlLrjlla0BeqfjU8T37Q0jmpwSzBE9Qz2Q
	zcmOmomgfyZU9tZlkR20mzP6PFOknZmY9IdlOxPnBWVXJk5fppzP
X-Received: by 2002:a17:903:19cf:b0:2ef:dc42:10a9 with SMTP id d9443c01a7336-2f771d48158mr143096175ad.7.1798361649691;
        Sun, 27 Dec 2026 00:54:09 -0800 (PST)
Received: from [127.0.1.1] ([103.142.140.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21297asm107284935ad.18.2026.12.27.00.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:54:09 -0800 (PST)
From: Y.f Chu <yifeichu24@gmail.com>
To: jaegeuk@kernel.org, chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: [PATCH] f2fs: reset compression level with algorithm
Date: Sun, 27 Dec 2026 16:54:05 +0800
Message-ID: <20261227085405.3001686-1-yifeichu24@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During remount, default_options() restores the default compression
algorithm to LZ4 before applying the new mount options.  It does not
reset compress_level, though.  If the previous configuration selected a
Zstandard level, the resulting options pair LZ4 with that level.

New compressed inodes copy both values from the mount options and store
them on disk.  On reload, sanity_check_compress_inode() rejects an LZ4
inode carrying a nonzero compression level as corrupted.  This can make
files created after a remount inaccessible, and configurations without
LZ4HC support can also fail compressed writeback.

Reset the level to zero along with the default algorithm.  Zero is the
LZ4 default and leaves the level unset, so explicitly supplied options
can still override it when they are applied after defaults.  This keeps
the algorithm and level consistent on initial mount and remount.

Fixes: 3fde13f817e2 ("f2fs: compress: support compress level")
Cc: stable@vger.kernel.org
Signed-off-by: Y.f Chu <yifeichu24@gmail.com>
---
 fs/f2fs/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 52ce49c128aa..d505a761276d 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -2623,6 +2623,7 @@ static void default_options(struct f2fs_sb_info *sbi, bool remount)
 	F2FS_OPTION(sbi).s_resgid = make_kgid(&init_user_ns, F2FS_DEF_RESGID);
 	if (f2fs_sb_has_compression(sbi)) {
 		F2FS_OPTION(sbi).compress_algorithm = COMPRESS_LZ4;
+		F2FS_OPTION(sbi).compress_level = 0;
 		F2FS_OPTION(sbi).compress_log_size = MIN_COMPRESS_LOG_SIZE;
 		F2FS_OPTION(sbi).compress_ext_cnt = 0;
 		F2FS_OPTION(sbi).compress_mode = COMPR_MODE_FS;
-- 
2.43.0
