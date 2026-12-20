Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748905;
	b=S0W05SeiitnILG+3t7kAhWxpMYNXYYdkKnkbqB6GGxgTxD9iRHvqFGQPFYNeM6cGMYbu
	 bfhgt2LRN0GB1hiEYM/2Gc3INd+U8fwYKg0ug4N9AElkjv75moznHW4nDARg2SQBj/fhJ
	 8+Bo8UkdauBY3In3DBNIO0oN89t/uhdRSKh68jpSqGdhuJedqaCt2au5yxbxZwv6YLWqJ
	 rAmRZCkQL/Iw2NdyNzBsLXHkrKFW1gRUQoj+xHdISdQm3NDAbwoOlo/CLoDo0ed60VAou
	 Itm8MNFNIJi9x/X9tLDXIu2PsCcyfC0NEFB1zkf3hegKraQhyeDO1Revsh22L+Awymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
	b=gGSIl+UW+8c9jV7UHimtFxR1LCiXlnnDvOaOPcBucuwVB6SXA5haKiMUjLpkkkKv17/W
	 lkXSLQSzsodrBx+fWkbAffFVgim5I6yhTnqZEvEIXmq22v27QE6Lwlu6qN43bmBMTIHkx
	 xaib9ngpiWfrEKKOvFFHyW+9c4fAgDG+/jZLdvrFmqJd7CnvByT8FUA/bQPJPr2ElwKE1
	 HUMk43QSa+++bhjs6hhXFoGaZ/TV8z8VCFflTD+43mWr7GJW70W+dKHXy6oHZtgy4hivQ
	 mM6geBXI+SNPYofcit/wk0Y87UnQdf592tGfY6M78l/wXdnV8xLW7uSdJMqq/RUoHjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buoidEdJ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A4B606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A4B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buoidEdJ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715e64388so1662885ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748903; x=1798353703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=buoidEdJ2+iSqJCMuYWsmv5rSwOnU1Qj8QeDPBvjO+rk9VVH6cwthgjtLkTxk5T1lA
         03TfN/PZmyiXsVPPDet9+Ip3ZyW+tOReACgEOYadfLRS8kocLH62VV4UUeceWMegrN8X
         ILV2p3gO8+xXMRiS7tnC/CGkkdvnh+1SyoeflYdtPgCuqkt/MDplnrUHemZouUzr/7P3
         klquvSCmTV9DtL7G+GihUn4oQQMCB+GzlQ4ileDrD2f/CcfQOT8wzbnC/sQa71cOTis5
         GZEBIlGa21mIC/ECNepPbd3bVYBon7LIRSMuRGfhS+SdfFLVDg3LgNh989elljoRj29S
         IpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748903; x=1798353703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=S8B5opSm+d89SGodh3luXFscp96oKVu/m3MuJ9lLBfYOuUc1iWAswiInJmVMWFrLYX
         2tBEGzUMYn9EVpa9jgiZ/SWmNJBtmlAQp778HtDYY/lxLLb0/on/HNKei14lomxPCZmE
         2dfa7ztxBY6y5j4y1ZCPW3UxYP/oSnS6vMnN//rvRVoj95EphJFPKwc9VWCD2jFymzr9
         hDZ/BT2Otmg1ryB4/2TCd+m6UO0hSC+R+l3bFgbotdCAFU/H2o+uQZSoZgJxitjVHPSt
         +UHijm13j823/UDfczvB6YaZW3zxM/fCoQcR2+tXxKhgK1l8wn3lH6jRB0IpggH9FEgn
         Gulw==
X-Forwarded-Encrypted: i=1; AL+hErE4cpRePoTkX1CINz0LoIxaJvvIDa8J9pNUqu8FF4G0702WMuG19vUgWuQLJ1kD9PkSbT/LVU5Y0/hIZmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvp2q3fnTZMOX7jTNg0UqkXNQGR59r1q8GHObh1nHlg9c8hI6g
	yx6eMbpvRXZZmuVK40SfKQNQBDfakTKFDyCXG6lQI+uDR+e4j5UtVdSf
X-Gm-Gg: AZFdTZcKmIbkhJvh/e8BIw8ECR26/DFSS5RHcxIOolPnbL7RTAfzAkbilloR4H0n0D/
	SwnhBUl74ViBOFg5RA+e+W6Jr79uzGz3Lbv0pO5OGxy5rboaVQ3hxahRUBOVOUNgyPzH3bCFCeJ
	aiWZ1sdIwnp7FSN+M5fN/wU8ymE/fNoT72gi4gGZYEWMIRV/A/A6BvzdjOfKOYfGbxafq5yUeUN
	KeStq5RqkhcgRfzQ02hEyz83BZr2RdOTlQeBLQBxNRP1J9Kv2dTPqfLrj729LEch4MDEGuPdSWE
	Ibfo10DrwSnTPCs8cZl8O8V+VnNssrKnkupN6UErNN/rdmsoAKGlHzuWUu4lWNBDVwAehDRWgbV
	0mw6sqR1Zu9V04TjfucnuFIyLBsKGCinnAw1MfYjeqcQ+Gce36I8eGMZZuMuk31oQgTAXo45+ql
	gzC6WYMkgjSm7zkvRxrgGi7hSZiihmXEisUR7e46yt3QhDp7v/NxW0yO3ELB1HgdDsuNBR/VjdE
	DUK9KAv4lFVHZsAlQKWj7CJIp16t+McRJq1OX8izcmXKwax2BYlNH8Hoda3NaSKPhoWdpXlXiLa
	k/BqmYA5JdvE/1MDq6ySVfanPFGX8p8RUUMD/NmAhm7cp9IkZxqNXUipJLkUuIeXfxiSubMuYxG
	R9IF4H5R+/7HUKHKluiiS+tM=
X-Received: by 2002:a17:903:2983:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f58f947332mr27433505ad.8.1797748903518;
        Sat, 19 Dec 2026 22:41:43 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([103.74.125.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm21584505ad.73.2026.12.19.22.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:41:41 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/swap: skip swap areas without a block device for hibernation
Date: Sun, 20 Dec 2026 14:41:06 +0800
Message-ID: <20261220064108.9457-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Attempting to hibernate a system with an active swapfile on a network
filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
dereference.

Network-backed swapfiles have no underlying block device, so
claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
__find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
kernel, automatic hibernation crashes in find_first_swap() and
SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
the NFS swapfile precedes a valid block swap device:

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:find_first_swap+0x64/0x80

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70

Skip active swap areas with sis->bdev == NULL in both lookup helpers.
Regular swapfiles on block-backed filesystems remain eligible because
their sis->bdev is non-NULL.

Verified with an in-kernel loopback NFSv4 swapfile:
- NFS swapfile only: automatic test_resume returns -ENODEV without oops.
- NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
  /dev/vda, and automatic test_resume skips the NFS swapfile and completes
  snapshot write and restore on /dev/vda.

Fixes: 21bd900572f3 ("mm: split swap_type_of")
Cc: stable@vger.kernel.org
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 697ee88f7010..b3dfe68d81f7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0
