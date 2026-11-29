Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.107
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996542;
	b=rPlDE2n5EquhpXwnoI8fFv0getAXcFRRwaHw+WZOLalsmuoFKrP5bJhmTEay1hbpwPyE
	 XWhl95nzViNf8ZbFYFeTw8Gu/aTHc5pWJkt/PBTyZV8HV9YwdciCTDk1QCfx61twrSYhk
	 +R10puJECWEZg3doxPQOT6+1iaLmaojMHphA6F3es2JajQ/D2fUvmSB7n80T9lcTRddBh
	 KICSzJ5EgErw1HnSWQ0NEiW2i2CDKaRsc714t4cAVHrAsvjqu8ZBVGtgBKX38fNk1M0/4
	 bW+rk/M2A/cIaZz5ml8c40IRiHpCqTBPmNiuMuzp1DZDUnflsihSEoGuUea97JmHALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996542;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c6zSo/MwNOud2xQyLlTVWsuMeFMvBhpU7ObofKNniJk=;
	b=azT5nmMP3oGTgSexXDXoWgsxaRgl5aXk3x+MvSDYbS5p/KrV20AWLeF4vnYDnWD6kA4B
	 q9l9jlaK9XrtvnxpOflDgfjWNI442MM+NEXk9LV+NWOjle1FOROSpQQOQ7r1lhgcVh/wu
	 Ye2/yLJZb7OV2jirsiIVPXZGuRwmKcf+/SMJyH5UInvu9OFBK+s4wtCPp3Vx8mRCMv36z
	 XPMl8gFn1LzLJyrSnmdrRspqjGR2kt8/QQXkAE3+o7lq0Rv2iadF8bY4CR4i3t8yJlh3l
	 upkPmfhMo1od+7oOTR5jgDPAhhRrjvnZYT2O+cD6UbmkgCQILvapCsXS76nUmuBytjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Cqppe5pu;
	arc=none smtp.remote-ip=109.224.244.107
Received: from mail-244107.protonmail.ch (mail-244107.protonmail.ch [109.224.244.107])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C783606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C783606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Cqppe5pu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1795996539; x=1796255739;
	bh=c6zSo/MwNOud2xQyLlTVWsuMeFMvBhpU7ObofKNniJk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Cqppe5pueZTdOBqQRVg7uN83qrYVY50MpS5aoHioKwQwLgOl+G+rqZ3SZzs99RoYh
	 HAH1PUxqQ51CZvYEXd8up/zE/AEEowHH2nTA0pAt7bSS1LabJM6tUWKvwU8UGYf/Tl
	 Y8cUFzNfIqRlvEJnuaxZv276XXkVzJX2KILraht5FOZmo2NIFGsg8U+bYYO78mXhyP
	 AhUIaITmUkSRXPjjMuLZolM0jqoInfzFrloZr4mIxQlRPm9QPxrL7OJtJR7WmsTAlE
	 VxtAK3p3te6Z/BVxloxtkvTV8l6LtupajOQSX2Cb8pMAOmU9R3OVssDAwCPF3NnK+B
	 EFDfh7AgZYPYw==
X-Pm-Submission-Id: 4jd3tx6nYpz2ScWV
From: Miroslav Cimerman <mc@raidlab.org>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Qu Wenruo <wqu@suse.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] btrfs: zoned: use zone append for every copy of a mirrored write
Date: Sun, 29 Nov 2026 23:52:24 +0000
Message-ID: <20261129235226.459661-2-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129235226.459661-1-mc@raidlab.org>
References: <20261129235226.459661-1-mc@raidlab.org>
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

Since commit b39b26e017c7 ("btrfs: zoned: don't zone append to
conventional zone"), btrfs_submit_dev_bio() uses zone append only if
can_use_append is set in the btrfs_bio. For a mirrored write,
btrfs_submit_mirrored_bio() sends the original bio to the last stripe
and a clone to every other stripe. The clone is set up with
btrfs_bio_init(), which clears can_use_append. So on a zoned filesystem,
every copy of a mirrored data write but the last is a regular write at
the allocated address.

A regular write to a sequential zone has to arrive at the zone's write
pointer. Writes to one zone can arrive in a different order than they
were allocated, for example from two writers. The copy that arrives too
early then fails:

  extent A at offset 0, extent B at offset 64K of one zone
  last stripe (zone append):  B, then A: both written
  stripe 0 (regular write):   B fails, the write pointer is still at 0

A RAID1 write succeeds with one failed copy. A buffered write then
completes with one copy less. Only the device's write error counter and
its "errs: wr" log line show it. The failed write also leaves the write
pointer of that zone behind, so every later regular write to the zone
fails too.

Copy can_use_append to the clone, as commit c757edbef980 ("btrfs: fix
copying the flags of btrfs_bio after split") does for split bios.

Fixes: b39b26e017c7 ("btrfs: zoned: don't zone append to conventional zone")
CC: stable@vger.kernel.org # 6.18+
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 fs/btrfs/bio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index b90ca97c9c4d..2573f980de99 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -521,6 +521,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
 		bio_inc_remaining(orig_bio);
 		btrfs_bio_init(btrfs_bio(bio), orig_bbio->inode,
 			       orig_bbio->file_offset, NULL, NULL);
+		btrfs_bio(bio)->can_use_append = orig_bbio->can_use_append;
 		bio->bi_end_io = btrfs_clone_write_end_io;
 	}
 
-- 
2.53.0

