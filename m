Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173260;
	b=oFSmIloq47+EW0b+qQIJuRSLlPOTj7z2Q70yBFl7qg73BLjV00PoeIhcuNyr2SfTomZF
	 3e0/WH0YKNIjYyrjdQ7Eo0hN1dcBfCTYXhRNf8p+P7y9tB0QZQ1Oc9DTKjylttMxFJwld
	 UkvF8ZsU9gFUU1h1EOmM8YDQxolqnTItXe6fhNNnK5rM4qqa18sOIL+wlmO1WyMK3+/3Z
	 vucG+1B/hY0roXtEZsTRigz8LOnDUiDmIrbfJKj9MmJw3/4LFe8loRwEzdBwDMLDuHnaA
	 D/dHLvps8NnJrjFJGp36U2KZF+Q/Mc6sdx9pt+sMeLBbzKOYcuLflfNc4myQFCw9dIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ENAa72D6sErN19OIJ10VMW7NxydYKoh/hXZnWeSgjVY=;
	b=JbI+UWwq1QXAbQH1Ucok4O5IZlNQQP5qAOHJO3m8d0CQyn+kUhjMmNjVhHqYdFaWZYwO
	 XP46LnfcXfQMaHF9OA5x/XNQW2bNVhEB0eDrlfSlEoamUn4fScpY00xgxCNa30YWltMcU
	 qy8CwKrYlVFfLmbG3nIlXw1KYPEbszCuDUgPkIzHHWiPU+VWzBY20U/wVows3wXz+1RKQ
	 H5P7iJ+SxW5IEFoEHPtUwviZIokzZrUh0sOZniRvZNstd16+cizjMZ3DRDL95E7C5UgPR
	 WwBRshpa/7zHYdV+Xzut+wa3/hcK3xp+BVQXpSN5DJBLITj8oo3T8lhLghfxQX2Dggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=CUsOYFNR;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA01606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA01606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=CUsOYFNR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so25854185e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798173258; x=1798778058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ENAa72D6sErN19OIJ10VMW7NxydYKoh/hXZnWeSgjVY=;
        b=CUsOYFNRu71xb2dW/vewbE0qUksv+26pdL9iWUcCxJnTm/1ufd1k7k2QVJgqNHJDSo
         358J7CXkX55RGCs6Yw/wXwczqsF8VPcufiIoNdfZx7N4AUbrhrUz1smWm6xlQvi2fWWO
         iNSdhOAy5AA6kIB9Q0rdTHfKzxZEWZUykPtnJVtQyTcqGJ8UOG2xhoDMiaPtPeB2rdJ8
         fqZnKwdpYVU+L7Ltz+qdEy1owmODZ7sJ+Q940XfTIIK95H6Kl7tr+K7yD2vDDrze1WIl
         qcLScOpgbZUVuZfKndQ/HBYEK6E++o+vodssxuSDd4VdTs393EMnAJXkobxUmHXIOaP+
         kp9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173258; x=1798778058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ENAa72D6sErN19OIJ10VMW7NxydYKoh/hXZnWeSgjVY=;
        b=eiWGk2xfX4Wn1xipyNO+owUlCV1PALLs7mjU9L0pNP9xzVwzFeBEKBUduYDr9yaPwx
         DofNQyECcf9RuwudX6uKqcDwiA0hHJ+YY1WHYYWQnc7wadtloTVi4E7uqknxGfYurXLw
         bPvqlg+1FY+x/Bm/ipr2QxT7+tXl7YyJ9IYVj/VhUBrmJRmGIRQrJds923jaKmMKCvqt
         7qC+jKS8WySJySpc544evRLeh6Vx6Zw6n8o1aZiNSqKH8nUfFWmWS3kngl3Ha67Viu05
         5vfKXYHyJFOc3slOUQalhyLVARSKmJjGiLG02I20UwK0tKVMPkZJg0PscgUg00SY7KG/
         XGUA==
X-Forwarded-Encrypted: i=1; AL+hErHvkqJCx5YBtqRUwcEF0iYh0Q6xvwXE6fyshiFG0BYQLIr3Ow7ICkuwFhaC9lfIfpkuO6HtQGIOCXDBxhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8lyiwVB6rQ1032pBybZeoc9O0z1xvwrFMhrv/Cfab68rSPvL7
	2b0bPJTquv2rx/04SQzyhaZOcDmaHA/8q4p2PQc3uyNaKZBVo7MhvPOrryfHfPHd5SgjeS7NJTm
	HkD8lxbc=
X-Gm-Gg: AZFdTZcj6qF078F0MaLaUPl/Z2DyKZl22rDu0xRlfWdjfMmB8U1r3ZeXC6nH7iyI+F/
	w6hKz/3tItb851W9173/8YJPfqzcYXtHDUAjrje0jzWyotHumkU2HLejHDFcZ/ZyH5ZUchNLmqR
	RUiynsPBw86bmrzVfjzYtaz/x3DOqb7284ctZapSEyb9UXvmB6llVZ7ac3glSVp65ZEO9JSggoZ
	qwxonlUU19/g/XOwaYBWKBck3e1w9+27clfxL+R9VCSY8PeFL/KxmMwhA77Tpjxj1u9fWa2ytP5
	+oFtKLcKfk37zdsn276+UOZkz65oaeDZXLzKWRT/dTBWnTg+ZgPgoEBoWJVoaxjLkGDsGCuaiDM
	+3GARZQElDLQPEA2yREWPbg+I3+WJkIXhu/LNQfOeP2jOL6ZPT5BNBe47LnVQQiokCv7uzunByv
	/Dtj+GJitCSNki5lLcy7+QleFOJ0iPuOp8c+aWXjpvVhD7M+B1ZF9C6LrEULloTPWL37h5/vANy
	WmVT4S4ulaEefIM186TVu4v8IGQAOvPrPCH+hIpz/d1DNAcplvk+BCFUf4CQA45hOYV0G1Tm6ue
	VSq9SVuaN3shGZjPYm/tFLh66IDtKLs9EpHbxxJFQMDdPZRei7GCxM5ZfWxdfC0ixTmPZ4ER5IX
	Knmq3PegQFycfVoeTqlkRKhrsPPRrlFG5
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr150358435e9.14.1798173258038;
        Thu, 24 Dec 2026 20:34:18 -0800 (PST)
Received: from [192.168.1.5] ([112.22.227.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm24186946a91.5.2026.12.24.20.34.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 20:34:17 -0800 (PST)
Message-ID: <217f2083-5c7c-4f37-be70-6f1953faa7a6@clyso.com>
Date: Fri, 25 Dec 2026 05:31:20 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] ceph: fix deadlock bugs by making iput() calls
 asynchronous
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Mateusz Guzik <mjguzik@gmail.com>, stable@vger.kernel.org
References: <20261221115027.700069-1-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221115027.700069-1-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

I tested v3 on top of ceph-client testing (52117d176e39) with KASAN and
lockdep enabled, on vstart clusters.  Test-only hooks widened the race
windows and reported every eviction that ran in the messenger or
writeback workers.

The patch fixes the first deadlock from the changelog: on the base
kernel I get the same stack (inode_wait_for_writeback() below
ceph_put_wrbuffer_cap_refs()) and later sync calls hang; with v3 the
inode is evicted by a worker and everything goes on.  A last reference
dropped in finish_netfs_read() is also evicted by a worker now, no
longer by the messenger.  (I did not reproduce the second deadlock
itself on the base kernel.)

I found two problems that need a change, and some evictions that still
run in the messenger.

 > @@ -1693,6 +1697,8 @@ static void ceph_kill_sb(struct super_block *s)
 >  	}
 >
 >  	mdsc->stopping = CEPH_MDSC_STOPPING_FLUSHED;
 > +	/* drain inode references from last message/IO handlers */
 > +	flush_fs_workqueues(fsc);
 >  	kill_anon_super(s);

1) ceph_kill_sb(): this flush is too early for mdsc->delayed_work.

delayed_work() is still active here; it is only cancelled in
ceph_mdsc_close_sessions(), called from ceph_put_super().  If
check_delayed_caps_list() holds an inode while evict_inodes() runs and
then drops the last reference, that reference now goes to iput_list, and
nobody flushes the list before generic_shutdown_super() checks for busy
inodes:

   VFS: Busy inodes after unmount of ceph (ceph)
   kernel BUG at fs/super.c:731!

(the BUG is due to CONFIG_BUG_ON_DATA_CORRUPTION=y).

With a test delay of 4 s between igrab() and the put in
check_delayed_caps_list(), the first umount crashed in all 3 runs with
v3.  The base kernel passed 6 of 6 umounts with the same delay, because
iput() evicts the inode before cancel_delayed_work_sync() returns.  So
this is a regression, although the window is small without the delay.

Flushing once more in ceph_put_super() fixes it here (3 of 3 umounts):

	ceph_mdsc_close_sessions(fsc->mdsc);
+	/* the delayed work may have deferred a last reference */
+	ceph_flush_inode_workqueue(fsc);

 > @@ -2052,7 +2052,7 @@ static int remove_session_caps_cb(struct inode 
*inode, int mds, void *arg)
 >  	if (invalidate)
 >  		ceph_queue_invalidate(inode);
 >  	while (iputs--)
 > -		iput(inode);
 > +		ceph_iput_async(inode);
 >  	return 0;
 >  }

2) remove_session_caps_cb(): "iputs" can be one too many.  That bug is
not from your patch, but the patch makes it fatal.

ceph_purge_inode_cap() counts a reference for dirty/flushing caps
whenever i_flushing_item is on a list.  __ceph_flush_snaps() also puts
the inode on that list for a cap snap flush alone, and then no such
reference exists.  If the session is removed in that state, one put too
many is done.

On the base kernel I saw no visible effect in this test.  With v3, both
this put and the one in ceph_iterate_session_caps() can see i_count == 1,
so the same i_iput_node is added to iput_list twice.  If ceph_iput_work()
has not run in between, the node points to itself and the work never
ends:

   BUG: KASAN: slab-use-after-free in ceph_iput_async+0x9e/0x790 [ceph]

ceph_iput_work() then loops with a failing queue_work() (about 2.4
million times per second), i_count goes far below zero, and the mount and
umount hang.  I first hit such an endless loop in a umount/evict loop
that did not target this bug (recover_session=clean, client evicted by
the MDS).  I then reproduced it by dropping a FLUSHSNAP_ACK, evicting
the client and starting ceph_iput_work() 50 ms late.

Counting the reference only if there are dirty or flushing caps fixes
it; with that, the same test passes:

+		/* held while dirty or flushing caps: __ceph_mark_dirty_caps() */
+		put_dirty_ref = ci->i_dirty_caps || ci->i_flushing_caps;
  ...
-	if (dirty_dropped)
+	if (put_dirty_ref)
  		++iputs;

This should be a separate patch that goes in before yours.

 > -	iput(req->r_target_inode);
 > -	iput(req->r_new_inode);
 > +	ceph_iput_async(req->r_target_inode);
 > +	ceph_iput_async(req->r_new_inode);
 >  	if (req->r_dentry)
 >  		dput(req->r_dentry);
 >  	if (req->r_old_dentry)

3) ceph_mdsc_release_request(): these two dput() calls can still evict
an inode in the messenger when the request holds the last reference to
the dentry.

In a 45 s mixed workload with regular cache drops, 593 of 8447 evictions
still ran in the messenger with v3 (base: 1048 of 1180).  The stacks
came from here and from the dput() calls in handle_lease(), the latter
with s_mutex held.  After a session reset, shrink_dcache_parent() in
send_mds_reconnect() does the same, also with s_mutex held.

I saw only the evictions there, not a deadlock, and they are not new.
But the changelog says that the calls which may come through the
messenger are converted, so please either cover these as well or mention
them as remaining.  Note that it is not enough to pin the dentry's own
inode around dput(): I tried that, and dput() still evicted an inode in
the messenger from ceph_mdsc_release_request().

Thanks,
Xiubo
