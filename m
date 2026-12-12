Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036213;
	b=TPxo1AJgG1XL+IrQ329GvCmNQkYG8u7pPm+MRBp0BHTSjH7kIda3pgawYvciFU2YTuBH
	 FEiIqwSLkA+UoKq5iU/jsm3sUQiGNgeIHFxU/uzVc6cDdaCT46bRdYpaDVy1bUHJaU4ZW
	 GGXsBuSFSv4h1SFdrd80gYx0QLpw4Lm9J/Shyrqa4fzEtkwgdsQTzehqb8R6U5QMYVvOX
	 haaTAHo8eoD3QFuV8/dlsijcINM+sf5YEApVJ/XZwtJpovjE0o5wFT2WC8a9F1xpjnekN
	 iSjkYN4r6nNLo+eb8a8CH5PMz9uVBEzoORyhInzEykU9G6FtOBPUuRljgFBTG6UOy6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fjaVJTAJGioQSmOtyIfKyWy3t7PxO8ZEw6Qv9ZI55ng=;
	b=Jkdjw7qCdYXEch8MuHF/eQfdh6lO6giXHINLe3ZiP02A9CsT/pPWSqrjYZrQjP5X/Nx2
	 ZyYEfEdjF9mXPv/wFYwthiee7m3l+tR/tjLR6GEDD+Rjpc7F1wbqa/MGEIzVuYnfGEZIT
	 f+X+X9gdePrZcvqhQ+irXbQxBsZP/lWXdMfRadO2aiSzQfUorC8uGxJc2vovuJgyDQ0eS
	 1E5E6daJ/SXNiKBK+IQEJ7LCuktiMBBpqwDFlSEpqP4HpadIiyU4wmcD0LndULxl/NzHP
	 +F43vb2spwB/PDJ+04njKuTHbMp6jnqsAVFPOQiRLwk6tpYsdcIAVv3yZk/sreO3W+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qG3uHs8D;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A70606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qG3uHs8D
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67c246c0c60so1143807d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797036212; x=1797641012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjaVJTAJGioQSmOtyIfKyWy3t7PxO8ZEw6Qv9ZI55ng=;
        b=qG3uHs8DH2D6Ft5ke2V6wNxqqLEFqPP68tqP7z+2ARKrR2AcXYN5jGTwRymP9RXeT/
         A9bg6TUa+DPeiPuWqcikORQHKk72KorD+O4B/Fb5f5dq3lyftia2YBg8KElhnB3tQ64x
         2d4UaSj7jGRu3RyGA9HgHaHDsBOy0KTALiJM4ETglwn9J25LXMeFpVdlpXYi+FizC34F
         iyOSOrrSkm8Y3GshdSQT2zp88Smnttdhhc/xR1kM07J+znBEz6uR2QRDJiaeYJmuy1mK
         EFNKpDR3U7Pr49De5dZxT/e0hERIHfELBYZ4HSjwj6mEcHnyNjNad5AMFyft9ToSTzL2
         RI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797036212; x=1797641012;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjaVJTAJGioQSmOtyIfKyWy3t7PxO8ZEw6Qv9ZI55ng=;
        b=B+XnNDqpmw4aXxwLXBHTPXpXeynWJr0xao4Rx3yJNREwgcMl8VslS4F5DWI6uWYf6v
         QtL/9LQpWijU6I7r9peDt+TMUz+zUwkX/MARWIEii+a4v0jQWg+IOTNBWB2kzWC1Uv88
         4zYYZ0hWcLaG99ZAcVlCe5cO+mVckoLorn3ENRbxlumho23w4QfvLH7HaROpox0ozhRg
         cbpbRZqQsh8JjyMWBzXL8WtgJ81iwlf7kSpTvE5aAsy9SkeAJXDxkz/6Vb+SOx9gdrrL
         adrDHz7jeQAnWnkovRiAPP0ai/OmkNrhfKhZ84QQezaTLaT0AOonoN4rNIKXpXaHTHoe
         yGJA==
X-Forwarded-Encrypted: i=1; AL+hErE5C8apqyHtRwi2Rn+scobylOrX+5cwWUfux23alWe7lM8M6t/OY8XMCIvF42rzvjYSMmSQTj9IXzBR9kM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPIP0P7CW2JHyrsWjrjxVm8iTgpcVJ6Go5QdxmZsh6emNlI3re
	vcUYfu+1OjxRXBW/7+xkYlhWjCR3YZH6gzHq2vRHnh7dYIN0KvmAY8gH/kE79WVvf0s=
X-Gm-Gg: AZFdTZdWnEr1/B93Ek61wiUNClLcIG5Jnxzf3DaIwmgLKfjIOj6pqiyAwCWj0v/1DTm
	HMq+IRDknZzTIGaJKFjKhxDzlEcUhhY/9qYJSVyynxEPYBlLRP3Eqa2NZKBDVOOcx2bHxAxLWLk
	w885UwcwBfJHjVBPzhyWJH0azpeVOBshrF38eNVN12g6jwFmEn4N30uw382xp9077BPZT79CfJ6
	Gnl/7rhvZculAs/wiNQ2dggow5lcHc2SL3DG0YlwVkMm8YIPL4IPge8gJt/DLJopuI/7+ECST9q
	bhHZ1JhEO7i/RIA5gcl/J6YH9LH9YTpPwhkEUJzaVmdsMmXgbra66nB4YpgWaPX6z20ea0SNoWn
	ThE+2urRd8U0GxwOBcnYAflr5GkV87GCfldFSg8CvgFHTvZEHXzT2TjDRPI8EU1+hxipilWLFYC
	4vXS/vMTXJzE9XdPjmHeC/g8y0Gpfq4/0In+aFyNn3IjLnjyLo4F8/t7SKaOe0cvS0yhQQASgYf
	vZh1A0HdtPjWQUi/B91XBtlCC8K94vl2cfM1NJQsE0LP/At4+tQ6lru3RGV2l30yuybFZIyEC0O
	jzJAkN+LUh0+KhPowf0P0QF3aKgxbwGyIrLB1nNIXjN6kptdOGkFdcjytesOoQ1hNUR26BcjqB7
	bR8ps56NOIYN0U8E+vbxmfoIHuM4p7ipgEiScdLat5YnCJO5YDF8TULpfwbr/8hzTuTIptw==
X-Received: by 2002:a05:690e:b4c:b0:67d:b5b3:b9a3 with SMTP id 956f58d0204a3-6805e9b478dmr418752d50.42.1797036212105;
        Fri, 11 Dec 2026 16:43:32 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b9ae0bsm1986683d50.23.2026.12.11.16.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:43:31 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH] hfs: enable cgroup writeback support
Date: Fri, 11 Dec 2026 16:43:26 -0800
Message-ID: <20261212004326.2228105-1-slava@dubeyko.com>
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

HFS writes file data back with mpage_writepages(), which already
associates every writeback bio with the cgroup that owns the inode
(wbc_init_bio()) and charges the written pages to it
(wbc_account_cgroup_owner()). Its fallback through
__block_write_full_folio() does the same. But the superblock doesn't
set SB_I_CGROUPWB, so cgroup writeback is disabled for HFS. All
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
 fs/hfs/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfs/super.c b/fs/hfs/super.c
index f4983e39daf5..11ff43fc5cf5 100644
--- a/fs/hfs/super.c
+++ b/fs/hfs/super.c
@@ -345,6 +345,7 @@ static int hfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_op = &hfs_super_operations;
 	sb->s_xattr = hfs_xattr_handlers;
 	sb->s_flags |= SB_NOATIME | SB_NODIRATIME;
+	sb->s_iflags |= SB_I_CGROUPWB;
 	sb->s_time_gran = NSEC_PER_SEC;
 	/* on-disk timestamps are in local time */
 	sb->s_time_min = HFS_MIN_TIMESTAMP_SECS + sys_tz.tz_minuteswest * 60;

base-commit: 6ff40fdfc7e4ccc6ba7f64d76591ca2c288e49d8
-- 
2.53.0

