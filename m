Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951223;
	b=nceXougArdF2C3Ja0F0DITWImWvvw3lxVpVkBnIlGhpyiHFNQWwD4lJXmzZKwgcA2OVL
	 4G0zmPEtXbk0NK3MqA7o/A+dvMd4vijtJQYCghMEYm6av+/zZdDMJEYHOzKfGo2U1IxPp
	 2eKYrCo+DOiuGg7xJDDMLyTdtldcdc7UXJEhicnOziG2YeVDLPulmqNa5TfztOyR4c3Mz
	 E4C+GFtNqEbwd21EYTtRhAak4394LlI58n94PDqvPvgy4QnKGya4xVO9lQ/urqBdRMF7Q
	 VPO4Evf23tDSV7a3tbGY64+uOs9HcelvuxzNPO2I1UZqDtO5Y65D/PGvwISLtlWAYBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
	b=O6BD0IgUbK3fGob3DLQbEjXA91zp8HchktDecnbL2cn+Fx4vzVWz4VW7g12v3Gb8Sari
	 WTz/pYL8FIcsy+gih/0yVMdPUsnaB4qTHLvSaS4l34zT7gzh8AEDIoC7U0IemXrnLEpou
	 2r9HRLKOqO70j2iVJbwlHdkyqGgNMvln6hwGlUCyu3Xu50BnKQSSQHIzntCdbgOqboaH6
	 e69xi25GZwCVKkNN2v+qeCXomSBi05CtTIRmTZ2mjdtIPYGj2zUbDwW+BHgLExG+zhbjT
	 OS2K25o7DvUDPFBkP54Ults4vGdtuj5Ilmr/Mx55dl5FSE9FX5XvR+Td8kgrizVwP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C9ls7tfP;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAEA60A261A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BAEA60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C9ls7tfP
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4cd576f2aso3360147b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951222; x=1797556022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
        b=C9ls7tfPZeuIiJlji/rDm3+d0CHMaYtDlyNyoE1iG7Dz9m1Iu3WlaM98BYj72zi6Ei
         VZRNyHuKx2eZee3l/qjTRZhk/8EUkhwoQiYkwrSjMMUt3j/MRGybChda3S3pA0bmP0lT
         t90oO532Dj8XOlohmkmnCSCYnFdhzrbipbfNIvafpnrzFcwjTTzuR7VFGtsFMGLmO2/J
         pIhiF0cdqsr+ZWJzUvDuIdkFs4hYV/ylrlI6joKj1vU6FwkF8MIAOLm+wUyYyaTWsjlx
         /rlApOOgXmUOYsQkQ9igTKWWU8M9B5FrfWlJFma3Ln6KYMSIPEDqzUFEbwGKzuBwdx8S
         H5SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951222; x=1797556022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
        b=X+XA6VmRz+AnoNBTNIXS75FDqIbjsXJHgiP7Vnl0ufgX83HhhehE2JLz36+Tkhyjcl
         Kw0iv3xuzhQ30x/mHJYdUlwUOyiGShvaUA8OMTQIWHfD0NShvGlLisVC+641KQW11zZL
         uFVTDlyxAtNb9oTacO/Fw3TfhycEwaAVWMFO2VjBMzbw+iJ1v5wLt2DSKNk5TVijW57s
         pKEVOnp16yAbhIed0v9VIOAR0VuEsyc+MdnsWGuFQI7pH6iIC/D9SC8ty5smh18vKqGK
         9k5d/IK1xpRjqDEVLSZuG2VSTDiSpwDPbnCIOTmYIsDUQlo9Xldiv056Z84l9ReIdBVu
         itbg==
X-Forwarded-Encrypted: i=1; AL+hErHimyqNaNCRCt1EHT5XxMMMShR+zuVzY4I/Bz6gJ/ypq4Tf0yHG3Lve690HN1r+dch7oUX3iS99+1vbO6Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AbAKaHMUeX06QipGSSFvvcIs8c5jnRaTaYE2x7qiBqgtcjEoc
	F/OC2I7MVcPn9myJ9PfySSL3hXM2pkHC74zG8woFdQsoMX1N6OpwqK82HexPQeS5nl4=
X-Gm-Gg: AZFdTZcyFIkIzH87pFilZ8acPLnyT8FBwGJKLC2LhlwKilt5waeW5z98LunqE6K+dtp
	3gTKPr+fVm5mP0uKkEmL5VvoeeL7ZC6Hm46I9JLtDjhMlOLweGbS8OlrO3kZdSfT2vaYZS58nWz
	AMFa8PWSigfNhhDI24BTUnM7ruZctIKcN9CFXG80M1SxhJKgcW9jADp7G4rcxNSLckMxk2VyJ/+
	4ZEkcGBBlCAv95of6hajLmitZo0uuhc2/pl4runfWgUKg7g+/xisE/30qSEktZGCMd7aatApZYX
	gkS6902XTVe3leJZv6P3nItncAKLiSohiba6wEVwwoJL/yrJSyj3At1e0z3xUu60IhTfj9u02JD
	jlFiC1xYZuXAQVECR293sBHay6s2e2xYVorIlk83gHURDNn8/i/Ky3ZQvKagnQq3A+vrq0ohrC6
	fxx7svap1q7A/zRRkl4xMRr8bwzwjKhQG4qeBOGxxBhCu2L5My/NXJpzFmH/shx4eTr32v2liSC
	3UoirMwD5Z2BH+l+VC9GR5/Wi/aJ7LzIoasxwb1UZifXPMUOcqZUd8ZvbZ0LDO78/4sYpf9Whxr
	lHQRhUNPjIm2JEW3YsPHYOupQza4wTzNLu7zoz/CKKwSv8+oUJnRkkHJpfj+b69src1F9rIl+NM
	jaVe/sPHLWCLm8OSqm5SDKzQDBOj2ncJ6e6QWYpnOkPeD5jBF07OfppFzU0s/cyopdLHC5t4=
X-Received: by 2002:a05:690c:6e90:b0:8b3:73ae:f479 with SMTP id 00721157ae682-8b75eb581e1mr5837877b3.68.1796951221574;
        Thu, 10 Dec 2026 17:07:01 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:00 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 10/11] hfs: return -EIO from hfs_map_extent() if no extent covers the block
Date: Thu, 10 Dec 2026 17:06:32 -0800
Message-ID: <20261211010633.502503-11-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

hfs_ext_find_block() walks one 3-entry extent record and returns
the number of contiguous allocation blocks starting at the requested
offset. If the offset lies beyond all entries of the record, it sets
*dblock to 0 and returns 0. hfs_map_extent() ignores this and
returns success, so the caller gets allocation block 0 as the mapping.

This can only happen on a corrupted volume, for example when the
extents overflow b-tree lacks a record for a range that is below
alloc_blocks, or when the found record does not cover the requested
block. hfs_get_block() then maps the file block to the first
allocation block of the volume. A read returns that data as file
data, and writeback of a dirty page of such a file overwrites it.

Return -EIO from hfs_map_extent() when hfs_ext_find_block() finds
no extent, for both the fork's first extents and the cached extent
record. The iomap conversion later in this series relies on this
too: __hfs_iomap_begin() derives the mapping length from max_blocks,
and a zero max_blocks would produce an invalid zero-length mapping
instead of an error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/extent.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index 6d8b9ac9a279..be99f4e27fde 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -86,7 +86,7 @@ u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off, u16 *dblock)
 		}
 		off -= count;
 	}
-	/* panic? */
+	/* 'off' lies beyond this extent record; callers treat 0 as an error */
 	*dblock = 0;
 	return 0;
 }
@@ -378,6 +378,8 @@ int hfs_map_extent(struct inode *inode, u16 ablock, int create,
 	if (ablock < hip->first_blocks) {
 		*max_blocks = hfs_ext_find_block(hip->first_extents, ablock,
 						 dblock);
+		if (!*max_blocks)
+			return -EIO;
 		return 0;
 	}
 
@@ -392,6 +394,9 @@ int hfs_map_extent(struct inode *inode, u16 ablock, int create,
 					 dblock);
 	mutex_unlock(&hip->extents_lock);
 
+	if (!*max_blocks)
+		return -EIO;
+
 	return 0;
 }
 
-- 
2.53.0

