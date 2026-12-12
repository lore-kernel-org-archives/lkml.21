Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036224;
	b=McL2ZPAV7udn0iXROBRA1VeVyB8KHzXJe/FQe0ZbcV0tyhsGNuyW0z8yY7TdWgBH/I+Y
	 EgRQJuW96xvSS5vG5FHQKOQNI/9s70RQ2+ltyNNKibAaez/UjEk8C/nZsTtUkzmWN8xUy
	 mjjlWvbofIpKKJe3LQOI/s6o/3tlKeRHqs7vIM9UMv8mV/zSWnOlA1paLT7wws+8kewjm
	 NqB+ckMDkH8E867pmEOjr41tZuoIFdAeP9wB6pKlkSgaSdIsizgDBOQG5nDm4jeR+Fz4o
	 wOIcexeQq76WkIjwVcYv5d3LbqxRzQwemJcZ2iiqgq+0PfhOvkUIvEFnb7vsN2xoqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WhGI8Ji9tMJkXgXD7sFotGUdal66OJbP9NAVQ99pyh4=;
	b=z1y81ylmKIMu2kJuv6uM06/KvTaLkwDGYaQCqkfVCzDDphc8He+YH22VqxLfTU8KRgvB
	 vD/xHoD+QAFRSe1ph7z1w5qd5KK39XGglR6rPwXob6Y7icAmvLrh2bv4CFEG2zmCCsRYW
	 mT8y5oWvtv0yzcF8SoT4ciV84lpPnImR5SEE52VIwEOtO/Ozf88dxY9QHwTixClTpH//w
	 EdQ4l0YETc6Pu3qXwagpUzZS6PrxtfNmtmH95bY+vrzdvDat9EQYImFcOaDhNCiwJzEDo
	 xtwFSvHObfTV4iy2dSOlJkkRgpApUpSJanRKeTptjq3mSQavIKpmonlyo+ucuoLofMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUj6mNYN;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ECAB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ECAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mUj6mNYN
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4c2da74c0so11741277b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797036223; x=1797641023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhGI8Ji9tMJkXgXD7sFotGUdal66OJbP9NAVQ99pyh4=;
        b=mUj6mNYNA/UPgERsAVs7ZLLoshWaYL4IxaUvYhsfGHmnqNRTLfjYrGuyKTnV7an/xw
         LP1Bc39kRiF8H4QDJN1gs4k1ss2mxM3LV+Ps4SIeOf7mTei51nkM7BJol53zM3Qjbtc7
         u8BMIxm0hoo+HuuNaVYeSJi7J7preG3F9ZWju66nUODSJDvBuNdDNwp3lu8Fi/ZueKfV
         gYwQYv9H84P/YmAYTqwTsdMq+SD6yJaGYDg9fcDQ+acNOJafDwChgFJ6b0BgsOXCL3qB
         GRhDxxQdmuLqmQJW586FzNovt4eGiNisRTLZNhsfk44We7ngaCYgpNdT4dKZ3t1fdftE
         Ehog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036223; x=1797641023;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhGI8Ji9tMJkXgXD7sFotGUdal66OJbP9NAVQ99pyh4=;
        b=HYfMp6eeZMTb1mReWSzp8GNedNVx4puXPEruemHaDZuixkoNv84wf55dOTmVeASjxs
         V4VgIm/1juWYkw7k05eNcMgbPEtUwS6FTvLUDDIsR+LntJ09b7bO/+EAHy4EBT8t8wMc
         o2p0vhZ6FPliMqiN9gd9nPNFXJZoPikjLj9W4IKxdeCmECHkJAjjDAEUX0BHk4715cQ5
         gQS9IxF/LDsMlpGH/KvLpKuC3CgCvpne4WA2L6lEfN9GhXqEWFOSj+vySTp3ru2SdPxN
         RmxpoOIHyZbcWD5ooNefAKkJMGC4cZXRlAx/Sbobi0cauLR/2PauW2wwJ2/JpfT5YX2c
         TlXQ==
X-Forwarded-Encrypted: i=1; AL+hErGKuOGtowDPo0w262zss8226S+GWoiCOm0FGjJv+z0Vuc+Cp72WWz8uos4YUDVs8nliL5DNGnZppjTfplA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6kqUVeaDbVKNfXaorRi2HjPw4oAGYWkhuWW8eFIR57ATNAlX4
	oBC2UbCGd7urZUKp02WuhnB4oPBD6bHQfe5nqiMJIYPhBnFTNb3uLi/bQQd5+jPmBno=
X-Gm-Gg: AZFdTZdr0uoOPo6uQbsbHfR+z9e2ChDh0XoLn+h8NDOui4Ui7wixNVSwblOcSYCoeRd
	NoN6YC/UfQJrlMKRKNbUTw06EHHM7dPzX1/PNAxWy4Rfhzc4rRtRQ+IaNzoztO5M+gTLjkNAPsI
	Y7UBtRe41BnT01nnmq+8ucU8v5h8G7LmbRrTIOgl/2mVTj6jR6HFwwYSnw6KPqZaqii9SEKoH51
	dh02HaqsSfY4ffr1uxEnNaaV5Pap+q+YKwrEddWlluXMuuhSufuotYw3giKrng2eX/q8w7BqOxL
	HynW+5Oj9A1l0gmYWLGCpDd8YXhPW9WQ7VypmcwcWomOddOGA4o+heGKReYP7OaPN9J5uetd6C9
	ENiNq7dWGy/foZq8WqAdpy0UmYY0anZ0YqHKjLQdnCinfdT8eF60u8xiMdUdP2Mir4/WyPrMHg/
	d5n5Nx+pgPXs8MrPRru5hDlxVQ9Eltl1f1pppOGhb1ycXvt3mdS/t7HY8q3JdUHQBHqDkmmiwEE
	CSGcz+Pu/XBDsdUmXKY7W73RH36G6/0AUfzENiHzKBTMK1eSFE3SFvFK+fwxRiQ8GwzO2Rjll0z
	ZJd4B6A5PYEQIFILv7E6fi9BnNAVfYiVpNDjNb+gy6K3OSK1My3l72qegSOT5oR9OFMZFlhLoUS
	iKGtooQPEgBqJLglLp/HQmkad7Grra742g9uxwg/tYJGUFFie9v+TnhB82BthK0IFmZJg5A==
X-Received: by 2002:a05:690e:11c4:b0:67d:c1b0:5f53 with SMTP id 956f58d0204a3-6804fe95d70mr2102620d50.22.1797036223167;
        Fri, 11 Dec 2026 16:43:43 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680508248a2sm2044038d50.3.2026.12.11.16.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:43:42 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH] hfsplus: enable cgroup writeback support
Date: Fri, 11 Dec 2026 16:43:39 -0800
Message-ID: <20261212004339.2228209-1-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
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

hfsplus writes file data back with mpage_writepages(), which already
associates every writeback bio with the cgroup that owns the inode
(wbc_init_bio()) and charges the written pages to it
(wbc_account_cgroup_owner()). Its fallback through
__block_write_full_folio() does the same. But the superblock doesn't
set SB_I_CGROUPWB, so cgroup writeback is disabled for HFS+. All
writeback started by the flusher or by fsync() from another cgroup is
charged to the root cgroup, not to the cgroup that dirtied the pages.

xfstests generic/563 shows it. When a file is written in one cgroup and
fsync() is called from another, the first cgroup is charged nothing:

  write -> read/write
  read is in range
  write has value of 0
  write is NOT in range 15938355.2 .. 17616076.8

Set SB_I_CGROUPWB, as ext2 does for the same writeback path.

Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfsplus/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
index 71ca14cef3c4..6b23c8285dfc 100644
--- a/fs/hfsplus/super.c
+++ b/fs/hfsplus/super.c
@@ -709,6 +709,7 @@ static int hfsplus_fill_super(struct super_block *sb, struct fs_context *fc)
 	if (!sbi->rsrc_clump_blocks)
 		sbi->rsrc_clump_blocks = 1;
 
+	sb->s_iflags |= SB_I_CGROUPWB;
 	sb->s_time_gran = NSEC_PER_SEC;
 	sb->s_time_min = HFS_MIN_TIMESTAMP_SECS;
 	/*

base-commit: 6ff40fdfc7e4ccc6ba7f64d76591ca2c288e49d8
-- 
2.53.0

