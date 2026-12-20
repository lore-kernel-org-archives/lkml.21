Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780103;
	b=FhZVRdhGqjsV+MowUz8BQ8CdiQ5hoejBg589ttTDzmBjHjgwHOiW3IIPFX2kRrM//+sN
	 uYKBiB3RQfgIy4pd8jKStiXoP/xr1HC8XQScr2UMIY4/sEbE7V684PoO/LtVG2QDPbD6P
	 IQj9TOWMbNWuLcJT9iscRGq8t7xf7SkkWb4swGbKT74ipFX4pGmGnuDx3MBN+A1vMbSoQ
	 Wp/JPHsu7gVeeA7TeaMR6/HBYb2xWyP4Phi6wJ3/hGNU9Ux7vBrdMrcGDNOoXE28SblwG
	 59CcSg6N9e/JAJwhwHOsDnGuiM5+n9OkFYz4HhY2WoRaUoM1XYvNMisrUcPXPHgF4KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+oPPCyU/EK75l2SdS7ATsoz3NX/98wMQis6XGIBdUfk=;
	b=Gb2HGZlS9PotR7ItuWb+f2Go1DbWLTpnCed92GZBdSISOkVWFEy2tRdIx0I0cBfGSy5T
	 RnDLwma/JLxZdOiay6ogM8p7M1UnwPs4XViO0eXAKTvgMAdUFpEDg5AqdKN3AJQN3xH9j
	 BhXpxfUJPruENMrx/rXaLYVNb0Nz7kflRYdT+1Tml89r1fMkZocwp/NEo8grEbffD3dwm
	 7UsXpfVlkiDze+rR1toW4YLSzIemHK23QxP47d6ff+5kMKxLzxYmb9Itc1TFr975F6xFu
	 nfS2M6CtOo8xbObs+oHsYS7wfzRLigetEX9wpq56Ffa9eb6XONJ5f1FEXR419x8p/+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycfmdDkM;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AD7606A338
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AD7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ycfmdDkM
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so1922620a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797780102; x=1798384902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oPPCyU/EK75l2SdS7ATsoz3NX/98wMQis6XGIBdUfk=;
        b=ycfmdDkMsb8uR26KhLm3GerAQNCNI8jbJ5hAtc5HRy6vu7StLtRgPujd5piQNqgpue
         8EPvd4kCukOUkr+PhFo/xC0g0m0yDbpbi5jZ7Ql+NZLaMPwOHEPBKFft0TzAV+TB93nB
         RfePMwR6gppbKPKiK3GmaEaSP1w+WY4+YyE0AEvegn/sCnB7vGcLU0luluLdJeFLXO5P
         JzZ5n7Pkhul/3PJDwTCMebMd9uwtb7RXGaWf6MqAoDUg7EWp8AhYfwEZiL/uzIR0tcN2
         s1n/Umx5FI/EpoYj6bHWMAeqi7NSlcAc83s7prDQXfcODazkcqHwHvzUDibbeUWIt+nJ
         3UrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797780102; x=1798384902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+oPPCyU/EK75l2SdS7ATsoz3NX/98wMQis6XGIBdUfk=;
        b=V/cAAARkTaeOemi7SGE+dsTsa4HWi1Fk8pAlCzms0QAqAlPdbud33kPWp0xUUjNcGv
         AutzfJQE+OXhIO5K/a60gKzLw7gBp0Hjg//Jv8h3nUQMYa7p59+a3+vWTPA3/iCeA/Zx
         uF8olxUev1eKl0c2kXdzLZYekwMe6Mgh7mPoE1ROqLKoS+gFKpiGzE87rT+4ccaYqRXY
         9w0AehF4hi9kK0oTKJHtL9+PIkGP1dy+p7apNzdAKL2fpo2xDGKc1PEprTiI+ypoQ7/L
         Dqo8kk9DIswWtYMqv4msasW5qbsJtW0wzvFJ1jZ6ZdzxTObPMbZ299EHeat+u24H30hD
         JmTQ==
X-Gm-Message-State: AB4q+uE3UF7G/a0dVIAr/a0usjJ1xLblaQ0bJ1LnRA22u7h25/WgrzcZ
	2meM0fDhz1wgImf2QkWa9Mps+gaXKbJm4LH9y1rnmTACtgDKkCp0GyQJ
X-Gm-Gg: AZFdTZcoM6ZpkyYRXy1scKERwZEf1TflcovHds6iQsd7HbZurkG0Iw0z5W5vzk3b/qq
	GYHYkt90zFPEoB3oB2Mmy43H5u/CULaN77o4copdjm5psDhV9mSpOdNpmtuVBZD1ESm7GLUy0ZM
	DVMvOSbeISH8UyUyv/E10x3to2468qhjq3NcAVhe9jkyLGJfSAxhlKv9FEpfelWPvXf2RAmF6bl
	6mu/4vhNHXF0UGi9u/mgsvn99x6G+56uN18se+XBglDOeKIvlpRVblrkQi8UnAZ8eycjjcM0c2j
	L9E19bI38ZESYu13AMaVj3JGddmO/uqeXU3h3CP7N0ayZKm5lQklxgsPuY0uHwqmuPhWbbBdjsS
	zURHA6xelqU1M29JYz3Y0yWG6GrRJjQl0gepyq+c0vxxMDcZSNa966j5s+FgsFw8X63EPETFAMo
	YAyQfacyHaxkMNjRdZCazqITE5dZKZ/lG9tCpuq1n6PMY4XB/OkJ3R6V4btFPp/bGfGw579Jo8j
	8riOi+9HJulWicQtlcv3e4MgRkCnEcrmCgXHUMC1UnzY+a+oHnivvqESNYwenWqVijjoGiCZ/h7
	6g0HX6MeNVvVKR4qm2bGWg6Q3MNE1WRPblwIRbGEZ/FFdsHqiyg=
X-Received: by 2002:a05:6a20:10e1:b0:426:56f3:90a with SMTP id adf61e73a8af0-42cb399a957mr3810809637.2.1797780102451;
        Sun, 20 Dec 2026 07:21:42 -0800 (PST)
Received: from thangnn-ASUS.. ([2a09:bac5:d435:e6::17:33e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm3635262a12.29.2026.12.20.07.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:21:42 -0800 (PST)
From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
To: syzbot+6931616d57696102d8aa@syzkaller.appspotmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-btrfs@vger.kernel.org
Subject: Re: [syzbot] [btrfs?] WARNING in __add_block_group_free_space
Date: Sun, 20 Dec 2026 22:21:39 +0700
Message-ID: <20261220152139.129510-1-ngocthang2710.1999@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6a791c94.01d0871a.3a0d52.009a.GAE@google.com>
References: <6a791c94.01d0871a.3a0d52.009a.GAE@google.com>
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

The -ENOSPC comes from find_free_extent() skipping block groups of the
old profile while a SINGLE -> RAID0 conversion is stuck on a full
device, although they still have free space. Testing a last-resort
fallback to block groups of the same type with at least the same
redundancy.

#syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
index 9b0a5c6b96f3c..834b7a4977172 100644
--- a/fs/btrfs/extent-tree.c
+++ b/fs/btrfs/extent-tree.c
@@ -3766,6 +3766,30 @@ enum btrfs_loop_type {
 	LOOP_NO_EMPTY_SIZE,
 };
 
+/*
+ * Allocations normally only use block groups of the wanted profile. Once that
+ * profile is out of space and no new chunk could be allocated for it (e.g. a
+ * profile conversion stopped on a full device), fall back to block groups of
+ * the same type that are at least as redundant. Otherwise we fail with -ENOSPC
+ * while the space_info still reports free space, and abort the transaction.
+ */
+static bool can_use_other_profile(const struct btrfs_block_group *bg,
+				  const struct find_free_extent_ctl *ffe_ctl)
+{
+	const u64 type = ffe_ctl->flags & BTRFS_BLOCK_GROUP_TYPE_MASK;
+	const struct btrfs_raid_attr *want, *have;
+
+	if (ffe_ctl->loop <= LOOP_ALLOC_CHUNK)
+		return false;
+	if ((bg->flags & type) != type)
+		return false;
+
+	want = &btrfs_raid_array[btrfs_bg_flags_to_raid_index(ffe_ctl->flags)];
+	have = &btrfs_raid_array[btrfs_bg_flags_to_raid_index(bg->flags)];
+	return have->ncopies >= want->ncopies &&
+	       have->tolerated_failures >= want->tolerated_failures;
+}
+
 static inline void
 btrfs_lock_block_group(struct btrfs_block_group *cache, bool delalloc)
 {
@@ -4682,29 +4706,12 @@ static noinline int find_free_extent(struct btrfs_root *root,
 		ffe_ctl->search_start = block_group->start;
 
 		/*
-		 * this can happen if we end up cycling through all the
-		 * raid types, but we want to make sure we only allocate
-		 * for the proper type.
+		 * This can happen if we end up cycling through all the raid
+		 * types, but we want to make sure we only allocate for the
+		 * proper type and with enough redundancy.
 		 */
-		if (!block_group_bits(block_group, ffe_ctl->flags)) {
-			u64 extra = BTRFS_BLOCK_GROUP_DUP |
-				BTRFS_BLOCK_GROUP_RAID1_MASK |
-				BTRFS_BLOCK_GROUP_RAID56_MASK |
-				BTRFS_BLOCK_GROUP_RAID10;
-
-			/*
-			 * if they asked for extra copies and this block group
-			 * doesn't provide them, bail.  This does allow us to
-			 * fill raid0 from raid1.
-			 */
-			if ((ffe_ctl->flags & extra) && !(block_group->flags & extra))
-				goto loop;
-
-			/*
-			 * This block group has different flags than we want.
-			 * It's possible that we have MIXED_GROUP flag but no
-			 * block group is mixed.  Just skip such block group.
-			 */
+		if (!block_group_bits(block_group, ffe_ctl->flags) &&
+		    !can_use_other_profile(block_group, ffe_ctl)) {
 			btrfs_release_block_group(block_group, ffe_ctl->delalloc);
 			continue;
 		}
