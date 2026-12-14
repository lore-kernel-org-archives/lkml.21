Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250930;
	b=QpSyiwCqNXndEp/Ja07z91/SZlVHywXmjfCFsxZ0shFwF5thIBa+g3w1sVQZllKGohBA
	 bmIzQLXIEH9yiTsfuxejBKTo83r/0M0UsTrYfc4CHaco3w9N1+Rxn4wtuGVtL3AzW02Ns
	 +c4mrfs51i8B9r5ATcleLI2T0gEfk26aaqRJfcxP738nHl7mayF8RmJ7oU9mfsdqmLsj0
	 AhZ32dErR2V/MdcqFm3AQcLTdLuv1O3Jf2y3JLOKTOjpwGxkp+r6Eb+EaXeU1E5GRo8eG
	 NZJ7oIFJNKgUvL2aF1VXjK/qy+eepfdMVyYtnR+7HdWhAT1VplFAi0jKr0tr+pDTbuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
	b=rLyOt00qkDsKV1bkm4BfnM4pLJg9dmUrmeClosGXHocgtbA0rZyWlgqEFfdHBoLQxWsg
	 cdxEoQI/ZamYmTC8dwrvUv+xp8t9+iHQY7LUE3f6xC/R/Ou926DG7QzWgWygBDCy/78Fk
	 JoWnr5fP+oKLD4bX9tJ4D6ayTNIJJpZqdq1JpxE3irOWS6PQAloFjRe6qyY7KCvxrvz8P
	 aqeCUXDCQJ9Uva4OhwsAHrLTIUigMbc31AI7vEhlRpCMNpi8JvZRYjuNSGZGzYpV2wA1a
	 etD3fwF+JNKLc/ZtE0wOLrq/j8ExkPCVyZcs9ESYsBvlx/pkAHBVhpxUMP3SnIIFz1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XBHCUxaZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61231606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61231606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XBHCUxaZ
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so3394670a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:22:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797250927; cv=none;
        d=google.com; s=arc-20260327;
        b=bl2mMuQAWpPHcRLeLSQYj9b0F6izgOiKpTBdG5qqDDGeVJhsHobuE+kDaVEWS9WFuc
         Vga7bYH/tqjCg3Ei2KYMnpms9UVmz9mHcfICsfbr3p6ivT7x7KAnPG4PbE3HKBPhajgT
         MDM7QqaCVMFVJizKOrDLlocvTGvOrBdSe6iLAImwRivcjMaN8/TPkENId5faYZgphygJ
         qy3Ig6BWqKeMUAPGGIagsNwMB3FZLlnuOOc6u8OjG69uRXubZ8UP/2kEYsvBfeVmHK2w
         RKB8YzmmFlASb33116PrGEXkMG6mPegANMYm2Zs/VkY66mMsJAeL+xZtIkTtKZwZHGUv
         jZbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
        fh=WHabVesz+mfWmRM6nnWpJixwMy9qLpT292F3Tj20G+4=;
        b=ol9PeMfKgPHSWxWZJk7n319C5zILhTmg594aMsjHtE+Bdp7t57KHQirOaGf6/UOqkg
         dDlZInCwfTrDi/T+6Sogetzm88PH7+AIkJ5afv2/3kEhALcQkfPF35HN3whHJU3Qg3BG
         uJcjHcQtZD1Xocjq6htalxfuDKgkWOol3WPCYQtwYij8PrznWfvB4ySINs8VXK5NmpX4
         Kh+OG6rZnXPRQGKmEAkS0s/m6lpjhj/qo2O/6G/Gn85H3Hj7uEUOD2dVWZ3pnbRKH1Gc
         h+02BHGe6RyB1JPmvH6e6R7iI2Qw7kWF9v5MNpbANDGDA37Y9FclhtBD3GInQo3KhwAa
         aZyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797250927; x=1797855727; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
        b=XBHCUxaZd4OWEUgBjbTd27xKzMAO9j4/IKFM5wAkeh6/zmiTY4T0cmnRF4Uuttt2Sb
         LP4CmJ8K/SKE6OK8TBbTSQCWY0HYNDXgF2huYMQWoXYJUhMmiS4HxKku11L/58ftbShC
         sY2mUisAd8yYsiGYLIFMMqbe4UiFLaRERGR+oTz2Dw9IT3IxvC9YyfpjLR9hLqMJLnxo
         xz09IyRut+qwGceSMle4RgUpxUGk3tGGHpFS10QJVaJnKOXALz0ccIOdrCL9vCFrDLgK
         uSZeA4OGi8Pp5nGK+U1LPah1GXhAK/bLhyJ+LUnyXAr7FJzwBB2E8CEl4IEMUdYK5dNw
         WWjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250927; x=1797855727;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QD5zoA1Oum35jZ+tvn3z28mwwdMUCJyDW2THFjdV0Yw=;
        b=J0CFgCZxjdBjFQS044yObrvB20w2LzfJa9gG0ZA+2sgc09sVA1KUhOVta7hNXZG1wC
         wrBlEjFjKl2aMFpYdHEWw3qzkyiFDmibn2JCQbSR/dVsRSKZXqPt+0fH0S9k66iMoAO5
         nRuyJmYHen+B9ltWjYRKy1h3hXbc7ubsHaDwInwsJ0SeZTRvuqN+pZW6ROMVIhtJz532
         zTbmV51/DcoBnojRAvu8zAeCdlYjcyiaSpAJdlDXsXmuZEv5uHB8hg3fuZ2UU8JJ8pAC
         Du1MrVS8OfiBN+5jX9/xY0A0v7hHyvXxYieXyJTWxG3w0Xge4Kggh7soTowUK9yQ4R/e
         LxKA==
X-Forwarded-Encrypted: i=1; AL+hErEEofVcY93p63UaYwNB8vCWG+L3nVzGdr53ldeLbUENp25RfQtAi8NDYXy/caYP6lN7yaQ7sDH1o/r32iQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0n8rmGhT+s2/klIHAnSDeyz4yGTtPVIfGsh2qWEr3OCwNfTE2
	2vPvZS9J3B0rlzo3ej2hBWmwgcG9PioH7DJLWJVf0rwFqXXrTYOo21m/uRnYkLEVYJM4TBKfmFm
	dZQxsLuP18UUu7TznCw8OJbHyRbmbby0np3LyDZRZFPKKYvNVhMW8XRb4hyhy
X-Gm-Gg: AZFdTZdBbeWLOceSD0s4XqpazU3xVlrGrU36mpoBLUQy/GuPUWY4rVfEE+no+gzpN+Z
	Djzdj0O7az+1VE2hRFaH2lj5qFSAVl9/1T616vi+BWnXrjMxfg6yYSWngQeg39hI3C2tiPSu/p6
	VGaX2u810+KrB/t/YLMkeCBzymhtMhATEPdLYszDXMdWzs8oxG9jki/GzwqmtDSSuhVIFpVMFnN
	yQl4argwdBqQWff9udEKBZqGdwXIvf05zsz87kR1Ndf/4NUQbKVWQ4RKdkA5jaeI7wpPPTgLZ++
	iUqe4lVR+8dEMqUMwugWmnLUDvWAANaL8HNnTByFie51+jdjG1EdMmPXyxFCoVomh70FwxpBV6P
	spY6vgRhMvAh55KkkkymKlOj2x7COQxH5cgNKu8Y3lctLKGtEV2RB3PyWL9kH8sPeA/fTD4FiS9
	NY3IKZ3cEZIkTVzR24KXgcDe5skbGHHQhbsb3PnVzIqdnKSwhO
X-Received: by 2002:a05:6402:c44:b0:6b1:d2ee:392f with SMTP id
 4fb4d7f45d1cf-6c3c6787c8dmr3020507a12.25.1797250927467; Mon, 14 Dec 2026
 04:22:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-libceph-upmap-primary-v3-0-8d0bedf164bf@clyso.com> <20261210193352.3126102-1-amarkuze@redhat.com>
In-Reply-To: <20261210193352.3126102-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 13:21:55 +0100
X-Gm-Features: Aa3M54r1Nwf6Uks4ffKTSHQOrUg3l7lF6Aed-sHpNsf9LUc3odflCMJQak8XBpM
Message-ID: <CAOJNxRJbX0daRrBU3ijU7AQNFfhdc8qK5Ae4x4tEvihzDdoTpw@mail.gmail.com>
Subject: Re: [PATCH v3 0/5] libceph: support pg_upmap_primary (the read balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks, all three are right.  I reproduced each of them with v3 and
fixed them for v4.

> In patch 3, ceph_wait_for_latest_osdmap() stores the result of
> wait_event_interruptible_timeout() in an int. On 64-bit, a successful
> unlimited wait can return LONG_MAX, which narrows to -1. RBD can then
> skip breaking the old lock even though the blocklist update succeeded.

Yes.  With v3, mapping an image whose exclusive lock is held by a
killed librbd client:

  rbd: rbd0: breaking header lock owned by client4210
  rbd: rbd0: failed to blocklist client4210: -1
  rbd: rbd0: failed to acquire lock: -1

and the map fails with EPERM, with the client on the blocklist.  The
wait is now in a helper, ceph_osdc_wait_map_valid(), which keeps the
result in a long and returns 0, -ETIMEDOUT or the signal error.  With
it the lock is broken and the write goes through.

> Patch 3 guards libceph's abort-on-full path, but ceph_write_iter() still
> uses the cluster and pool FULL flags from an invalid map. If the client
> skips the incremental that clears FULL, a write can fail with -ENOSPC
> after space is available.

Reproduced: data pool full by quota, an incremental fails at another
pool, the quota is lifted while the map is invalid, and write(2) gets
ENOSPC at once.

In v4 ceph_write_iter() does not fail a write on the flags of an
invalid map.  If they say full, it waits for the full map with the
same helper, before taking the inode lock and for up to mount_timeout;
if no full map came by then it goes on without the check rather than
fail the write, as the OSD requests of that write are held back until
the map is valid anyway.  ceph_osdc_abort_requests() ends the wait,
so a forced umount does not wait for it.  In the test above the write
completes once the full map is installed (20 s there), goes on after
5.5 s with mount_timeout=5, is interruptible by a signal, and gets EIO
2 s into the wait on "umount -f".  A write to a pool that is really
full still gets ENOSPC, and a write while the invalid map does not say
full goes on at once.

While at it, ceph_wait_for_latest_osdmap() now waits for the full map
only for what is left of its timeout, rather than for the whole
timeout again after the monitor wait.

> Patch 1 still misses a stretch-pool interval change: the peering bucket
> fields can change without changing the up or acting set or advancing the
> force-resend epoch.

Reproduced with "ceph osd pool stretch set" changing only
peering_crush_bucket_target (1 -> 2): no PG changed its up or acting
set, last_force_op_resend stayed 0, and 43 of 64 balanced reads that
were sent before the client had the new map never completed.

libceph did not decode these fields at all.  v4 decodes
peering_crush_bucket_count, _target, _barrier and
peering_crush_mandatory_member from pg_pool_t (v30, and the optional
tuple of v31+) and compares them in ceph_is_new_interval().  With that
all 64 reads complete, a pool change that starts no interval
(set-quota) resends none of them, and unsetting and setting the
stretch values resends the ones that went to a replica (49 and 41 of
64).

I also compared the rest of PastIntervals::is_new_interval() with the
kernel's check.  What is left out is pg_num_pending, for which the
monitor bumps last_force_op_resend_prenautilus, the epoch libceph
checks, and allow_ec_optimizations, which is for erasure coded pools.

I've sent v4 with these.

Thanks,
Xiubo
