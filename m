Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153201;
	b=H8FZ0JOV5GpmMAQpK5jZOr0U8CN+AZ8rZQUie7CbjTn7a6uQ0WmE7kXWQ/hP7ObObEMy
	 V30S5hYDTk7/GRcpkLVBSOV066KZZmP1WMqd1RohZIKKvFVNpDo7y//21/YIJwV3y3/Ik
	 +mSxmpgXEk688loZCM7VtpD0Ki/n8WaGZgXHZ2acuQ0ddyQeesxDxWgsfcWStWzWyJPAr
	 pMTx3rFioCmOlHif7YJvh6HkHZH/uWDxByU6/r3bK3bF+JW47umxFoVC+G3DfhVIxP46+
	 kmUfOktzB6fh9PI+WY1k/gNFLbKb4ZCzpMIVxwQa2tYYx0tSdpiJPIOhJqKpkhjcCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
	b=41MhXiiwwpvmphcbj5cN3LWnVXBRJWhfCXKUpDcfe4pSRINZ4CxcaxWg69Vw5ydDFHpH
	 ZjK9DMYfB3tGbWm8fSMQosHebtiaEhsApiQlK3UirkfqNmE+eG/Eoz0eCKbVFMsw+pj5C
	 /TD3y3pJ0PsYVR+/lkdnXIoX2aFfemI3HDPvDKwYQwhRULD8gNiyZld+e/WBUgcFccVc+
	 HZJtiEueYzecPoaScUmVgmquwP1oxhxY+sspLZYLuZ2wzpHA7/CVA1HBTIxKeio1wrXR4
	 in7Jm0ic8qJojLApJjG0J5Vr9vtBAIvc5VYbb3Hp1bS/PzYWpfh1BX/HNPQTVBxy0IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA+cV0WP;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1349606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1349606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA+cV0WP
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1981701f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798153199; x=1798757999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
        b=HA+cV0WPN8hQR/X+Dqclqs8T11dd4QhdIVmUaXa1+T6r9/eyZYsQ44M6hA6hMMyIph
         5iaLNQQTdh7Oe0IMLm+BYkOzxkgsDgk7ifx+kqRAcMdh0gRPpZvXL/K/B9Fm/YVPTzgQ
         OhCNj18kmq/kNKkmHJynoA9mKYgBnoi0xfYfgf1Y92plKE74XKucnncnZa5cbxsND8MI
         wKb4LKoKbNBaDI9O+u3huONtTlHuMKuCsmpWf7/tirzEpbuQON0WmnSHRJb1zKFQVLBS
         lFHQKLHy3rJkeW5nAiFpFmQfTG4YxFiscoiuhmAo3KTRBl9rylb70DXlmSte2arJoXv4
         Nv6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153199; x=1798757999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uVHjVARfIeJMfZH+zYPyXZOMMTAGEmClz8huxwQj5ls=;
        b=zUgGqRbfRvkKjG+9AEkTsRH+TLaaRVCQLDnVq4OqtwmcnDYISj66ZOMaVJSbcg4ufj
         7gm3xgBCl/kWbh1vcQ2lHMW4VFJ7J7S0DrEAsc08KxTAp93sqJv0ENaP0cICygHxUnOc
         4sPYIxTK0E+OwvxYBkA14PutMiL5CLhCPcdfTikXpkery/gjcIXjd+8eo7C/jBvePOYh
         jW7pzMa4/SC3ZcRWlNwrWEAs0uvA6AsV07i5TGj9KMuH2P2DJrS/kP4p3BdN9b/e7XRK
         R3AkamVc+UejOUNxLj3BaI06q4DHoDtWZIIUBUZQOoz0dpxNaDxMgQmNzxIBMPC1ri5j
         NB9Q==
X-Forwarded-Encrypted: i=1; AL+hErEPKJeGBF5FZJGlyu0r4ztYxpgnd6IGZUnqXvpx4qut2VsnZwJIP7bFjZtgjKOCYTV/Y9YOoCp3SBtgkqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8UcliDlUSbD4v8x2NBMNbwIUaSRbB5mmmOL5zQPCQEdnjOWfM
	XLIiCEuasBLy7IqgImLxScEzfNyBkkmrHrSFdwq2uS922xWhipETyWmr
X-Gm-Gg: AZFdTZdJNzSlKz6sPLmQRWVpSma/I/S5W/2Lm0VsW6v2HVo756kXiPduFu+YwkH2+RT
	jIXtmibmirSnwTmJRZixPJHCBJErZlZcuiI+8U40quQMGMnz2nKmHNCBN2pONEyL3XbXWJoSTLX
	//+eqTjxl7StkHwYKB41tlNQlUiH5Beg1Pj5UKX/3iO+37/7SRicWsPh4/50v3P9ulVm8d8JjDF
	SbCKXzE/7w5eWaYO0xQWrQDDSUwkuROGovNfblasPurfohHgZhYoTKvdI18qMnYdxP8G1a0oZ7p
	8NnOjljzRPPkl8193UmsF8860rP3cdh85Qp57XRl4fw97tB5JgAMvc/vUK49JQ6RnTqYq1SOvmT
	NhmlUGJVw+4hxaWwg7HH7H4gheCTKSP0OrmaG0YgaEboysU6FIHQ2aBqU89cMPi6WAnzS7KokS0
	NVDnlSNTYGTmO6Kge20ke1o6KRvjLkLUcwIsh1iIGLt4N+LuznUowcLUwC0QyXDHOZP8BKzU1GI
	d9M6Tcvy6jjpUKsnjp8c1FyUN1pWxpCkigWwBugjZ1Faaz6qQ1mzwbDVpuJLEn5pGCSEYR8M8sg
	8QcnQdi76h0v8tio19/fuWpL4O9aFlI3LPKjlp/CrcQ0GLbK3udLEn3aXpuN0p8YnSE=
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr158128685e9.18.1798153198885;
        Thu, 24 Dec 2026 14:59:58 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm482446615e9.13.2026.12.24.14.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:59:57 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Jay Vadayath <jay@artiphishell.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH] dm-raid: bound array_position by the device limit, not raid_disks
Date: Thu, 24 Dec 2026 23:59:36 +0100
Message-ID: <20261224225936.66668-1-andrey.misyrov@gmail.com>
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

Commit 11b5cd14c0ee ("dm-raid: bound array_position before indexing
failed_devices") made super_init_validation() skip any @role that is
negative or >= rs->raid_disks, to stop it from indexing past the
failed_devices bitmap. But @role is the superblock array_position, and
it can be a valid device number that is >= rs->raid_disks once the
array has shrunk. dm-raid accepts a
raid1 (or raid10-near) table with fewer legs than the superblock
records, so a leg that sat at a high position can come back after the
set shrinks.

When it does, the new bound skips the leg: test_bit(role,
failed_devices) is never reached, Faulty is not set, and
super_validate() leaves In_sync set and recovery_offset untouched. The
returning leg still carries a superblock that says it is in sync, so no
resync runs and raid1 can serve stale data from it. Fail leg 2 of a
3-leg raid1, write new data, then reload with 2 legs and old leg 2 at
index 1: the leg is accepted as in-sync and its stale data is read
back.

Reject only a @role that would index out of bounds, and let a valid
but out-of-range position fall through to the existing reposition and
Faulty handling. MAX_RAID_DEVICES is the md device limit and the real
upper bound for a device number.

Fixes: 11b5cd14c0ee ("dm-raid: bound array_position before indexing failed_devices")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found while reviewing 11b5cd14c0ee. Reproduced on 7.4.0 with dmsetup:
a 3-leg raid1, leg 2 failed and written, then reloaded as 2 legs with
old leg 2 at index 1. Before: "raid device #2 now at position #1" then
a resync; after 11b5cd14c0ee: status AA immediately, 65536 check
mismatches, leg 1 reads back stale data.

11b5cd14c0ee closed exactly the stack out-of-bounds read its fuzzer
reproduced (array_position == 256), but a valid array_position past a
shrunk raid_disks is a legitimate reorder case that was not exercised,
so the new bound turned a bounds bug into a silent-data regression.

 drivers/md/dm-raid.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -2420,9 +2420,12 @@ static int super_init_validation(struct raid_set *rs, struct md_rdev *rdev)
 		 */
 		if (!test_bit(FirstUse, &r->flags) && (r->raid_disk >= 0)) {
 			role = le32_to_cpu(sb2->array_position);
-			/* Bound @role before it indexes the failed_devices stack bitmap. */
-			if (role < 0 || role >= rs->raid_disks)
+			if (role < 0)
 				continue;
+			if (role >= MAX_RAID_DEVICES) {
+				rs->ti->error = "Invalid array_position in superblock";
+				return -EINVAL;
+			}
 
 			if (role != r->raid_disk) {
 				if (rs_is_raid10(rs) && __is_raid10_near(mddev->layout)) {
-- 
2.40.1
