Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307502;
	b=Vz+7IMIXnD0r9PR52S576dH6sRt6qJ0HM89jfsoGsakEz/JkJ+W2K9u+nsVEgKH6vvlo
	 hefLDIFKrs5YVGp8jrC3hvJ5JrgQAfRHSNNO60UHE2waPFtjH+QYMkORvLpkco7BHhNST
	 s8sTI/cpUDFtcLCZGxTA4SwPKHfQ69te22uExuy4Zg+MV0T6eX/DnOQdVXzkWbB9vTQyJ
	 yCuI6Zm2QqlFTfnWYvJjEFTsZlsDMk9cbJ6PMirB5xIZq5vqzDNJCREQCmC1ivnJmI/sQ
	 O2qagOLHj7jgXxIR92b6X13TK9cCzpJEDe73kv/s6ZEQtecwVsA64NV0lJNSIdHf/vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
	b=N6ZiE5RmZwDfzGPcDAzQLJx1gb2ei6naFQNmmjtcolTqVaZxBBSsFmSHpPcOUoZQgrDr
	 KbVqRw5eVgiYnPkcB3S7gAMVCPbATa1KaoBf8UpX53SaD/Cw28+LW0BhYM0bftZGd7Rhf
	 w2jcFB5+3XqWVlarOAJOOubvIrnm595wMcCsWlC5uT79DTZsV2VVZ/EIuKfmBI9O0/Chz
	 J9I5+8i62DiEd+4uZSg+1hDt/XXrMNchQuA0gH1bFWbB1wxVxI7A68/+/8jkOe5ewRwx0
	 7/YjSnH5RUTtfoWHMFR+c/wuClBGmH1gWPZccgW3U13Zis0snoRDkyu0AXy0XJjkylg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=XUT1Jgq1;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D207E606A327
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D207E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=XUT1Jgq1
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso37780835e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798307500; x=1798912300; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
        b=XUT1Jgq1osv1RJpGDNHdLxQmLem4cZ5xmc9+cNPbzO33u0LIWgvQVRf9YurpUiq1kt
         PpaQMmo3t+m/FE8Cd/3V2NnO+LaDnCK3gaRPSOy2lFPLt8qaOjZQVdlAGu9403ByVVfy
         JycqOst1DohBhZI0phplHboOB6drif7ipyDu9SsSqrMybidVCQGvYcupudYoywcqGsmH
         +AWgKf7mNYsQk2K+1KiZLuoQZJzhBVsb+y6o0YFPpGt1L2Q/sKHTC8WDM4s6hTYHH3Kg
         5sNzpqb70OtTsh8voEcqmyREc/l1fT3nRdLpyuGq7vCQs2CYIE5TtAQvej95+RBDuh33
         4mwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307500; x=1798912300;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=69zzne6pdhKQBw9UmcBl2RkB7ga//QdakzhKjSWwt30=;
        b=hUUy9mQGAGDK3s7eMpfi6yNRC150MzGeZDvjsQ1HKmUErMXj5NgzZM/kz1uVmpvVz5
         RHMqmd3r8I/HAT4vxct6vBLxUay6/pCdyARYj4X7gdqyVEh/O3Ba/Obdv5d7sHJ3D2D/
         0MIBwOluASFpD56XTQo+NdDv0GKQ1ZOMQ30LU6S4YeW3Fh7NsPa7vJX0hr2VXupGXzIK
         7GMKDY/u/EwcmGOFYSjad/7o9BS6lG3dYfFKqILyDEELyrbmQxfgR/V14g/vykDijLq8
         842X4fZ/B09Su4DXgFCInlRf5pHuSpmjRCR4jcvfgiINtBIsrDTlbT+0ktp4EvwdyffD
         uamQ==
X-Forwarded-Encrypted: i=1; AL+hErF4o6hzaMxGwLUWQsMGvr+xS8naAOh/5d9awVvujnDTs9U3HwpwGW/PhMUeb8/Fw2DWc8aStV1vVIOo+dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKqOVY6oexZxshZoCYJ+Xfnrm92BR66QWrGLulfu8IqEgL9dGL
	OlER7yzB1Ez3WNwLTbDrn1AtZ/KlEQ00a75UL2Lncg0jo1mUs8eq5lnnknULtWeC7Ow=
X-Gm-Gg: AZFdTZeWYxLuGslzRT3rLGOiyG/rvzY8/ILylXoLIy+afzoKYrvTbHpkoQxsTG621P8
	wCL1YaL24RB5hgK3ZBqKq7IGGicCyylCVKzhgO7gyUYndLLcxZQnqWoAsiFb3VyYp1aI7sHXllI
	aDu5JLFzscQqgx7b31iaHd214/m/ejHEGA2r9a6KNoToNdR2/aF+anAh3FjBHyQBe8o5RLs16Qq
	7M3oa/qkHcjAZ7fsdx0mYcuSOc8OSiDv9hzEDYf5tHU9LGmbw3lt2Vjb+HL5SJJnDe7ZiDSquBa
	iDn3bNP6iAhIfttN9R09KVGYo2PTDYlPkwC8MWqsGtKUCz6xD5YbugEurnS4WIWn13gGda+t5IQ
	YWqc+oC4PzCp9XF8Q00jkFXtZXT5HINrpvKJLulWaflE+gYRtAHrqL7IX0yd7rkCZ304W7jXPq/
	7yUeWLe5OZDR15bZN3RJFYnw9Qsl21M6Bpf0ndbtLpBUJusM0E+ahvRSceiNWJBYFFgIixywOwa
	2q/QisCDpmRaW7DHQdhLfcD23hExj5PCncV3uCOELuDoLh4s2HzYw5y+dAxyZpHID8T3U7QTJJf
	3JXAfyEv+3TJPHjCi3onnHpMBfT0Ry1LhKIHGm1w2TPIr8I3GHH+wAae40DU39xnEL2viUDn62p
	H0kP/jyQgOVKSpG+/m2/9fx+pa66bLXefnlwiJTFTVWQG
X-Received: by 2002:a05:600c:3b05:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bdcf8bd559mr261598665e9.6.1798307500141;
        Sat, 26 Dec 2026 09:51:40 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm735602805e9.8.2026.12.26.09.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:51:39 -0800 (PST)
Date: Sat, 26 Dec 2026 18:51:37 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>, sashiko-reviews@lists.linux.dev
Subject: Re: [RFC PATCH 0/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <ay_-qR3vwI8JQih3@grappa.linbit>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>, sashiko-reviews@lists.linux.dev
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

This is one answer to all the Sashiko reviews of this series, because
many points come up for more than one patch.

I will fix the points below with v2, but I will wait some more days
before I post it, to see if there is additional feedback on v1.
Comments on the interface are the most useful now.

Will fix in v2
==============

block:
- Add an end argument to ->seek_hole_data() and bdev_seek_hole_data(),
  so that a query on a partition or on a dm segment stops there.
- Fail the lseek() if the writeback before the query failed.
- Handle a partition that extends past the end of a disk that shrank.
- Use the device size, not MAX_LFS_FILESIZE, as limit for the position.

dm:
- Return -EAGAIN while the device is suspended. This also covers the
  table swap, and the dm-thin origin_size before preresume.
- dm btree: release the spine before the leaf walk, and stop at "end".
- dm-thin: use a smaller window under the root lock, and ask the origin
  only about unmapped ranges.

loop:
- Read lo_offset after the Lo_bound check and the barrier, and guard
  against the overflow.
- Handle -ESPIPE as "no hole support".
- Report the block with a partial last sector as data.
- Patch 9: do not depend on a stale cached i_size.

null_blk:
- Report the whole logical block as data if one of its sectors is bad.
- Take the lock in the error path of null_init(). This is older than
  this series, but simple, so I will add it as a separate patch.

What I do not plan to change
============================

- -EOPNOTSUPP instead of -EINVAL if the driver has no support:
  This is intentional, so that userspace can tell "not supported" from
  an invalid whence. QEMU handles every error except ENXIO as "no
  information, assume data".
  File focused tools usually do not copy the content of block devices.
  GNU cp tries SEEK_DATA only on regular files, so would need to change
  before it even sees this errno.
  The users I have in mind are qemu-img, block level backup tools, and
  in-kernel users.  If you know a program that breaks, please tell me.
  
  If you feel that this is non-negitiable, sure, we drop EOPNOTSUPP.

- dm-linear on a device without hole support should be -EOPNOTSUPP:
  "All data" is a correct answer, and a table can mix targets with and
  without support. I will mention it in the commit message.

- Look at the page cache instead of writing it back:
  mapping_seek_hole_data() reports every cached uptodate block as data,
  also clean zeroes that were only read. A device that was read once
  would lose its holes. The page cache would also have to be checked
  before the driver is asked, or a writeback in between leads to a wrong
  hole. The cost of the writeback is real, but I prefer the simple and
  correct version first.

- dm-zero reports a hole while the page cache still has written data:
  The target drops all writes. These bytes are not stored anywhere, and
  are gone when the page cache is dropped.

- Second open of the backing file in loop (leases, fanotify, cost):
  llseek() on the user's file would move its f_pos, which userspace can
  see. The race on the f_pos of the second file is harmless, nothing
  uses that position.

- No limit for the recursion through stacked devices:
  ->report_zones() recurses in the same way: dm-linear calls
  blkdev_report_zones() for its lower device, without a depth check.
  If that does not need a limit, ->seek_hole_data() does not need one
  either. One level needs about 185 bytes of stack for dm-linear, and
  about 235 for loop (x86_64 without KASAN, calculated from the output
  of -fstack-usage), so real stacks fit easily.
  Only a cycle of dm tables recurses without end. Building one needs
  CAP_SYS_ADMIN, and I can not stop root from sabotaging themselves. 

  If you want a limit anyway, it could look like below.
  The counter is in task_struct, because loop recurses through vfs_llseek(), 
  which cannot pass a depth. It could be generalized to be a recursion
  limit through stacked block devices for other call (report_zones).
  I don't like it.

    --- a/include/linux/sched.h
    +++ b/include/linux/sched.h
    @@ struct task_struct {
     	unsigned			in_nf_duplicate:1;
    +#ifdef CONFIG_BLOCK
    +	/* Nested calls of bdev_seek_hole_data() */
    +	unsigned			bdev_seek_depth:5;
    +#endif
    --- a/block/bdev.c
    +++ b/block/bdev.c
    @@ loff_t bdev_seek_hole_data(...)
    +	if (current->bdev_seek_depth >= 16)
    +		return -ELOOP;
    +	current->bdev_seek_depth++;
     	ret = disk->fops->seek_hole_data(disk, start + pos, start + limit,
     					 whence);
    +	current->bdev_seek_depth--;

- Recursion in find_next_absent_single() on corrupted metadata:
  dm_btree_lookup_next() recurses in the same way. If this needs a
  limit, it should be a separate change for both.

- dm-thin reads past the end of the external origin when the pool is
  read-only or out of space:
  Such a read goes to the origin, while a pool in write mode returns
  zeroes. That difference exists without this series, and I think it
  should be fixed there, not in SEEK_HOLE.

Thanks,

    Lars
