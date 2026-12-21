Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838708;
	b=f6iN/jnsys1B5Ywj9CTuu6B6u5e36iKqA/JbP/wrzaFT6tex1Ihf00yeMF7HCj5g9u4k
	 PU+6kMWY9vqoNiLC7LbquA+RM4zdUhjN0SDnXYRTwXMhBv0pIr3U3L2nVFtAC9nZEjYb9
	 HPn5GUnGRV4QFkAEaig+bblg0gn/dVUq2axOFaa80rUgrkjqIQ/DHIW5CPVLRJDhQ/QsZ
	 7vrFHXSkzJGLQbAs0RTx4VexZXc6RCNc87vR1fWxmyeEB9PTNNCnwyis+RxWzR0nEnZ6y
	 kxZJaPAMXG5/8tDHijUCLHc9KxDrHteCpu8XTsuTBb1AQEYvrZ3J4X9MNj5XNteGm4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jRLRKVe+6LlIjzUo/LhZlo9wQtPpLpWOolHerrfbXww=;
	b=zNUbTffhlFrGVZqvE93TeM6BpNIMLUhbfSX5Bq8T9iykBHycxK017QqtjNCrz8sDOJA/
	 bWOz5cOwUzODNz/LuZ1iTxxApwcLpv+SXXn/i4DZ/l/+E3ufzyRHOlCUOHh9AvCCiL0us
	 5B2waETlpa4y9frGmzHE1wf2Mt0Xq0wOw6XF2xU/Zseoj/e3Ttv6wm0t16C7FXjY7sikn
	 BcTUbd0UeQONw9I6l6/2XTHcvgU5JCDQgoPG7FBiMu4EDlPz3d0jJLfo8di11gfaOuQYa
	 PRYrHFKaOZN9FNZNvFHfSp7aU3qLsks1qNMZwYpuKjbU9eVVzhUqsgvPrTePxkGxKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Rs9slOd2;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EA9606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96EA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Rs9slOd2
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1662647a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797838707; x=1798443507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jRLRKVe+6LlIjzUo/LhZlo9wQtPpLpWOolHerrfbXww=;
        b=Rs9slOd23d1VH7WiWfkmTx4dZ+JJuD/EzBU8/iuiihq0Dn31A7CqSchiNypKGqc40c
         BNxgOCJ+yTyqqTl6At0NQx6ZHWI3Q7kwqkIZEwGTp6KZTZ5KLUgDSUae420gEwKdA0dt
         55bVhnm00vvqnbO9qB7ZbhNHm4Lj+DjgMfscSgmW9pj4HvglqxQ9gTHxb2ibGjOHKRaQ
         mMFAOMd5vzWiwtPDp0mXaEm/39f1Ck2zyVIqJK8LUZCfofyfi1H/qi+DvmC3TclMxgNr
         8A2tYgThkc7eFhXnfsN4k7k71WzCDB7UkblFh0Nt1q/w3GlsvQpA0BB0ggMfaFmOU4pM
         GHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797838707; x=1798443507;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jRLRKVe+6LlIjzUo/LhZlo9wQtPpLpWOolHerrfbXww=;
        b=gAT+LC5X/mc+MMwYmRjCj99XDc5x9LV8mGpNSA9GHRQmOBkMef1jl+mJ0fJ2Z9P/Hx
         h4WVKrCN8uetbtGK/OIWWCJW10RPIGrkzZlm7ZgXFBZd9qO0aqxT68DxgZbZbTEMRPjE
         reCiQXQLOIV3U558HJAZuoZ2wMXdo83/qmy0P17tdrbmjmj7XEqNONEruDL3SVP8yc9w
         iptzTqU/eEQVSL9WOacC0VitjT2yET91EbV4msmXqEIxAz67KdoWxNyi9Ti3dQhJIUdL
         IuBJBZ2Jmz6/pAW9C5LboEV8y7+/Owwv9hkd9spHY7VguzY8bU65l33eHsap9rkfxm+a
         gcYA==
X-Forwarded-Encrypted: i=1; AL+hErGmdmJENjYYEwevAnTcOZHZUmliBNNhdhDvyEf9AIhQiCtqL10KLadLrRNVoDFMUwjf8vxs7k5/1nvdyck=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrOmqjR+z9abDNpbkFYYVPfig0eONnwFnpdRKxyn05YgftN/Kw
	SjbtPrfmnvUKgQQNLNYuipHnzdFF+kOngeJY4e+zwYjvOeYHwqxSeFYOHtHk9X4UVmU=
X-Gm-Gg: AZFdTZe9ezZjVcjCUiw8f6b7NxtdxrbhbNQQz5ecHkUOT0irEqMlacsM5YvZuZovGBq
	DfArFsPYWMsBNeYFg0Hj+cbENv2GpR+ecESREJfQlDgGVAZdgDT/q47rIHd+owPotHH7r8vGGLN
	Ng9LZWrviLE/y4xxpiXE5/5/aVQrJzuq24ChdQD0yswUGtQc1QhqwCn5Tb7GHHomuLpz8sr6zmy
	LoXZrMmIVmASqbUxSfBq04BFRxhoS6QXUTqm6B4BXc84szflqCN5wiX6kyXf7YSZsHES9CLVEtC
	fhGhl94uaisMMaqI1QnYEMmLnCCvgE/CjdN/EYwSrIF2ZmS8hHfq7B8zvDygcIsu5RFAAmwlZd5
	4oGkE/SzAyTVBvdhHYy6MkdjDm8jgARsQZ2SQ+PQeDWbg0Ny8UvMnZFfmWmc8N1s7ohDGcm1VxS
	sWcHcPeR8yxVLJUCfHxd+sFr8UmwCOqhygIAk9FsgVvVhX2gNFFXsQ06/aHhIhf+kIGk5uVA+xh
	h22ycYUrBPgtq15P08UmzhredoUy3815NXDyrlMeAMIuckQf4LO/KddU4NCrKu7sq0aHush9j4j
	HdBb8Lx81TII5P8dvcAXgvxWiXw8462ju3uF+ggzYUQDNHO+KrLuy34lzov3O48W0nKhWoLgAz1
	T9CPXBCO3UPgDwzSroA==
X-Received: by 2002:a17:90b:4fcd:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b9b388f54dmr4841062a91.3.1797838706548;
        Sun, 20 Dec 2026 23:38:26 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.59])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm10305221a91.0.2026.12.20.23.38.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 23:38:26 -0800 (PST)
Message-ID: <0b9b1747-2bb7-431f-bd88-801de933eebc@bytedance.com>
Date: Mon, 21 Dec 2026 15:38:21 +0800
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
Subject: Re: [PATCH] mm: migrate: avoid blocking in
 buffer_migrate_lock_buffers() for MIGRATE_SYNC_LIGHT
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Wilcox <willy@infradead.org>,
 Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Matthew Brost <matthew.brost@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261220133856.3478257-1-sunjunchao@bytedance.com>
 <20261220213229.7d546adeaa064fd2d916d3ca@linux-foundation.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <20261220213229.7d546adeaa064fd2d916d3ca@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 1:32 PM, Andrew Morton wrote:
> On Sun, 20 Dec 2026 21:38:56 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
> 
>> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
>> MIGRATE_SYNC_LIGHT") made buffer_migrate_lock_buffers() skip blocking
>> on !buffer_uptodate(bh) buffers in MIGRATE_SYNC_LIGHT mode to avoid
>> stalling on read I/O.
>>
>> However, dirty buffers undergoing writeback or journal commit still
>> have BH_Uptodate set, and buffer_head has no separate writeback flag
>> (BH_Lock itself is held across write I/O).  As a result,
>> MIGRATE_SYNC_LIGHT callers such as kcompactd can still block
>> indefinitely in lock_buffer(bh) when writeback or jbd2 commit stalls on
>> slow storage.
>>
>> In production, we have observed over 100 hosts where kcompactd
>> (proactive compaction and kcompactd_do_work) triggered hung task
>> warnings waiting in buffer_migrate_lock_buffers() -> lock_buffer(bh)
>> (median >600s, with stalls exceeding 24 hours), overwhelmingly
>> co-occurring with slow writeback or jbd2 commit stalls.
> 
> 24 hours in a call to lock_buffer()?  Observed behavior in production? 
> Yikes, migration is an innocent victim here.

Thank you for the list, and you are right -- migration is an innocent
victim here.

On the 5.15 production kernel where these >24h stalls were observed,
none of those fixes have been backported yet (some of them are already
backported to our newer kernel branches).

To confirm this is not just a 5.15 artifact, I reproduced it on
unmodified v7.4-rc7 using ext4 on a RAM-backed null_blk with a 2s
synthetic I/O delay (completion_nsec=2000000000), continuous metadata
updates + sync, and vm.compaction_proactiveness=100:

- Unpatched v7.4-rc7: even with only a 2s I/O delay, kcompactd0 blocked
  continuously in buffer_migrate_lock_buffers() -> lock_buffer(bh) for
  4-10+ seconds across slow buffer writes:

    __buffer_migrate_folio+0x263/0x2d0
    migrate_folio_move+0x155/0x480
    migrate_pages_batch+0x808/0xbe0
    migrate_pages_sync+0x190/0x240
    migrate_pages+0x2c6/0x4a0
    compact_zone+0x302/0x6a0
    compact_node+0xb6/0x130
    kcompactd+0x25c/0x3f0

- Patched v7.4-rc7: no stalls observed.

Because lock_buffer(bh) waits unconditionally for I/O completion, the
stall duration is unbounded and scales directly with the underlying
storage latency (well beyond the tens-of-milliseconds limit that commit
4bb6dc79d987 aimed to enforce for MIGRATE_SYNC_LIGHT).

Right now mainline has an asymmetry in MIGRATE_SYNC_LIGHT:
- Read I/O on a buffer_head (!buffer_uptodate(bh)): skipped.
- Folio writeback (PG_writeback): skipped.
- Buffer writeback / jbd2 checkpoint (BH_Lock held while BH_Uptodate
  is already set and PG_writeback is not set): still blocks
  unconditionally in lock_buffer(bh).

If this looks reasonable, I am happy to send a v2 clarifying the 5.15
context and including the v7.4-rc7 reproduction results.
> 
> There are a spectacular number of possible fixes for jbd2 stalls in
> flight (below).  Do your servers have the appropriate ones in place? 
> If so, do you have any theories about why this is happening?
> 
> No opinions on your migration workaround but please let's get a handle
> on the cause of these stalls before deciding whether we should
> implement mitigations.
> 
> 
> I/O priority of journal and metadata writes, and blk-throttle:
> 
>   6a3afb6ac6df ("jbd2: increase the journal IO's priority"), v6.7.
>   ac1e21bd8c88 ("jbd2: increase IO priority for writing revoke
>       records"), v6.13.
>   0f3b05c1215 ("jbd2: increase IO priority of checkpoint"), v6.18.
>       Yours.  Checkpoint is the write which holds the buffer lock
>       kcompactd waits on.
>   46e75c56dfe ("ext4: increase IO priority of fastcommit"), v6.18.
>       Yours.
>   86e07d4b9b0 ("ext4: temporarily elevate commit thread priority"),
>       v6.16.
>   29390bb5661d ("blk-throttle: support prioritized processing of
>       metadata"), v6.12.
>   a9fc8868b35 ("blk-throttle: don't take carryover for prioritized
>       processing of metadata"), v6.15.
>   6235ea3f8b8 ("blk-throttle: schedule parent dispatch in
>       tg_flush_bios()"), v7.2.
>   919b5139bd1 ("block: flush all throttled bios when deleting the
>       cgroup"), v6.13.
> 
> Lock inversions against the block device folio lock:
> 
>   981fcc5674e6 ("jbd2: fix deadlock in jbd2_journal_cancel_revoke()"),
>       v7.1; also 6.12.86, 6.18.27 and 7.0.4.  Needed by every kernel
>       which has f76d4c28a46a ("fs/jbd2: use sleeping version of
>       __find_get_block()"), that is v6.15 and later and 6.12.31 and
>       later.
>   bb94c7a5d31b ("ext4: avoid buffer/folio lock inversion in
>       __ext4_get_inode_loc()"), after v7.3.
>   2e6506e1c4e ("mm/migrate: fix deadlock in migrate_pages_batch() on
>       large folios"), v6.11.  Large folios only.
> 
> Other jbd2 hangs and loops, less likely to be the cause:
> 
>   9d98cf46322 ("jbd2: prevent softlockup in jbd2_log_do_checkpoint()"),
>       v6.17.
>   27ba5b67312 ("jbd2: avoid infinite transaction commit loop"),
>       v6.11.

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>
