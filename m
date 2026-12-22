Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941525;
	b=NY8Xnk4BYvf+qptB5rkjrzxiasniLhVpKn1XSvqhffdeUtDDdaJtdIC2bD2YjBFJInnt
	 yr+ID1X4WFU1frHCt26hFx5VtHL9ERQxD61bqL+iFHyGciCb4Ei6xrud7Xh3tQa6wySTu
	 gW2QWzH+LYAeY8cU5YeThU7M1fCBm3B+cqQ90ExcrCWIwvSqiCMXRQ6scxXBLNZ5nLggF
	 HBHea4ExC8x3Pv7v92F9IaIldqAJW2P8y4MlIi3Ad3Vlx6ktl3VljIQpQIZ3vUKT6P4I7
	 ItkiL/0l1R6oieLiuQCNWi0O3o3ksGFQci9mnYLB9qwNAUz+YAhFqZ0Z5WGupDzDDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
	b=EWk9OPJdA2Dufq1oT8S3oHXKkXmt6pQwM7wtygy7szVKZwS9qVWQsDxuUbTdeJUDwxsm
	 zPKXJ/XIVzMWa96inMsYKaVdXDaham7mdhXqFQS/aAkqDQZ48Dgbc4J9G3iB+BbgOm31L
	 34wMHgRacZ7jJDiGX7wf/oANT8HgIR//WW0kefuUho6Y+Mrx/MX8K//AjiocSJS0WvUYX
	 12aSzjSgBGKmUwD/rMC7LpKuh/qjY6Z8XCN+uvcvoZozADUCv1foM1hxeaGhcFZ1AwLyG
	 R82ZM212pmDzhGMbEXJ969JIsdBBo3hM3DLpqmxmckS+6htj6diBdlyLUTx9Y8ekxaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqjoRZE;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C01606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C01606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVqjoRZE
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so331704b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941524; x=1798546324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=SVqjoRZEiGuc39ke1vSae3oqi9z7rZ/WdnKEjUDJ3e4ENqonX+oTA7eISH71WTm4n9
         uGHryd/1DF16WcvvGLMbykxiX2rGcNE1OX7IJZXSjsybj5JW004zbHk4GQ9aCuAJKepy
         z+oV/J3aZjUTjnt5LevFwbqCs6KPrp/a7+mH5rJy2tfiXra7utnumCMVUhW7w5YFxpZB
         JU3PjfWFOw1qAuj0wofWnw5CZaSXHqQ9V/FbZnDa4TqNTN3FwMFVrQmiVlw7IClStRu5
         6dH9ufzxPyrlBvx9J1Ef0xKJJ72hkbUm/lXgi14zHttdQGcEmbtWp2n6KR3QGjiqsgtZ
         XEbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941524; x=1798546324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPc6ZqKIpshiYt+cNEZ5SgjObKpUmZv477/TJJBDLZg=;
        b=RZYKZUwLu+PmUvC+027jWq3j/gENrqhTZjC3XVI7Fyr0PCbmM3sMOU3G5RPfHP3MKr
         +DbDE1+6jceDxZSLEMQgoBFj+enb3n1JFfgVAa4HicJPwyTb9i8ky8XcdW6/W3PPVRnI
         2hGezqjHNEx5EQ0WOE1ZTCju0gfxxYtdwEKKbtYLZCOv/dVGHGNLZbgvCXi9XSpoEtHa
         WwY+2U0qdHUR4yqWDgWW5LOEOg/q1U3mfILO6O2FBCwhvjAhb5JFF7kfxI1aGNS5gquy
         5vZpyk5P3llje1fJzm30cCiIcFHlpJDgLcwDms3c/y+8o/fDTSZyLRdJ+5YcdLhv9mkY
         bEQQ==
X-Forwarded-Encrypted: i=1; AL+hErFLBRQLbdjS2qSj/RhL06O7bRWSZTEr3IGP68HsYrjcRGtzHxSdxOjmF7Ur8MaxjNxI4FqhViPVyhJgq38=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCvxOWStD3JMzGWWB2sdrxLSnNfECK4/i5bSiqVj07uNFqBMp3
	6r3VsP25/r4AYRi2j915bK8u3Xsi9FOKRpR9doJ2q4f+vJ8DcPyWVUoC
X-Gm-Gg: AZFdTZe/Xc4OCssCZfsiT1suSiu4yOpOvam8aRi5HTkvNSt+UrViqi1RcpXni86EHg2
	WPT1/s6erit2Qt03qbxMAQ6FCKiHm/irIbyL0OZvIQ5HpckeTem1zdLq/5Vhu8h79mE7in9C9jd
	Xd+dGZ1YBUgiloZX/RgyCDjtrBdC+3b6MltazhSCbCs7Jhk79l23p8YgdArjhyipO31CMkSYwpO
	6ZTHsQl16EGOAvyd+X7v9Jc8YweDBlCqumFzEJvDBKjf6dOn8nASTHnswG95tovn22vRx2Cc2L0
	zdQqhIcKe33L2CE6AEQvuUtwnMucCSibOqU/BMQcy6KEj8UQyOMazQ45ZrOVemVpbqVg8Ja77Ck
	EVTwcngIsfFsdyd499GxasIVwJnedHcKJQgaMULkh2SKvn3e9FQW9jdhT50zM4A9qjFR4Ww1DXl
	vRoIGy1HVSRaR71IDDBJZOmnValRCZZXXNKny9kzt13fUBVicVt7rAnnIzxctAUGuWqQ4PfFHvN
	WB/xrubOwPd9/hKL7gSLHJugHSBxGjaBe3y+dvc8+jWTVapA3qOfUyrC3NAtBJrVtwdt0X+a3H/
	P0T6gu7lzijuPse9uIfh1SHI1al4V3vZwkGgWiNr1DyR1H1HxWI3fQGd6/hS7yWfonyTsIntuWJ
	aV9B4bsDWB3THPoOdR9iO
X-Received: by 2002:a05:6a00:99e:b0:8e4:c8c5:df06 with SMTP id d2e1a72fcca58-8f274d8acc2mr1734006b3a.43.1797941524422;
        Tue, 22 Dec 2026 04:12:04 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:12:03 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:46 +0800
Message-ID: <20261222121146.209419-3-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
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

RAM-backed block devices such as zram and brd provide a valid
struct block_device, so hibernation currently treats them as eligible
swap targets.

If a non-persistent swap device is selected automatically when resume=
is not set, or selected explicitly through resume= or
SNAPSHOT_SET_SWAP_AREA, hibernation writes the snapshot image into RAM.
The write can fail under memory pressure, or appear to succeed and power
off while losing the image on power loss.

Skip swap areas backed by bdev_non_persistent() devices in
find_first_swap() and __find_hibernation_swap_type(). Active
non-persistent swap devices such as zram remain usable as normal swap
while the hibernation image is written to a persistent block swap
device.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b628..0cf40c6bae93 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2300,7 +2300,8 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2487,7 +2488,8 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) ||
+		    (sis->bdev && bdev_non_persistent(sis->bdev)))
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0

