Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796249488;
	b=4VAcTUz5O9+gVZxTeeGKlkWUJgKAbtJNQ5mpNHxwaVoo5wVbBus42SgF8oCgHR8wpnNq
	 R507OtljZ321GTkIuPC1aPWBU5L5JmzzfhriCc6w4hZOPjHZw/rktfwwkwLjy8+iBCcpd
	 fDWIV8YE5kD/2DH8wMsOQx/9qoXGPvfzc8iVTyQVFmpl8X22kYkFypBc0Vojo552oSSaa
	 MfpfXPWi8CVoTRh225I2ggACfEocdk9r2TGYACUET3jP474w5rOBDERL0+ZneK4NX2Xwp
	 BFEGw75ZxEAZt7TOCkqD5HT+HtnOu5PquxqOcZGNpPvmonD+aOQWiRGGXZ2ap62hzQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
	b=eyyCrJ1dz0vKfqxGsHFMrHNdBsvYKZyLZByDEILk+NjklEfIp0ayAzYWw/dyc+QaZz0Y
	 9FXmRSU31ua0KoWaQg7PxYdWQieqbEwT7BgMNtCEi5UK05dlpBXC0ejh9Y8Rzk001kwXo
	 4Qgwk2pMnoUeFFD55gsHf1AsB8at80Tg9e9guAoTjACa1uMIQPZkIwTPYDY0OqhO1W93u
	 GmV+WdliENdMV5l25YznWDggWKeWX+/I+xA2LoYJfP5Ti9uqDb0zbFi7pj/XcwXiRWPjP
	 l3gooB3QugvBgB2eP2wpz+3ys3MQoT/r/RZRRd4640HYkDCDFooIAJONV3wFcM8aCfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBme54V+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B439606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B439606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OBme54V+
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so10410048a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:11:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796249487; cv=none;
        d=google.com; s=arc-20260327;
        b=sEGRhXEvZALVvjxoP1KVkTtN2SIGi+sEhmv+pIHVj1ozzRWr0RX18CphTLuQcmyrAJ
         UEj8Ew2r/DWxxUiWY912Gm41vKnnO2VjMFRGqR6JbzZsfapSlZbz18HxzVscMM5DGfqO
         JQi2wGQbj6VJ4767sdpvTaxFwwuChoTfZ9LbEnMs2r5LbyeS6fgCMBrwU3Uxty93s1Bu
         NDFUev1kH7kAfmxcZMUy4yqy1ELDHHAbf9Lj8+xwSprdpYqV3qh80trGduUtcnVrF5Ie
         kIzz7Hd973KgXr9QLAgbkyj151jZq8qtkMIY7OvlBtD8iOYMjIixUioXFakbyuZIrESJ
         dZsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
        fh=UL7QFX9s1JU+/S/98df9OpxbqA2mZs7ttVipszcKeKw=;
        b=Js2pp/c7bYigvwzBhDUpVT31qnnYIm0Su1Kh0/6HCLOronkrn4se7enLCcXBYThOsz
         zo8IoZnSMBMPaGOCQYagy0GqfJkHFJDNcZriT461ZHvgDXOIosxax5gVnzM2nURAIyU8
         imBbj3TnfJo8HBHzxERKvmeEpY7yne5bZuiplxSsJyrQlYaWwZtYJ2nalMT5ezuLr3LB
         NBgheNk6mlreJ67c8piVEnoQodAeOHhbK3GB+fbG8slVFAgWh/a8hRZCXNMw9DcsdJFW
         j5WEIpQH6ELUrd4J0MCN/CixZM6T6j4PPVJnt2oJyiYLw8YSBViyWO776vVMXPbj/aZf
         +oog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796249487; x=1796854287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
        b=OBme54V+qhsbHGayFYDGK44PMimKsNxN9+tVC/KoLByEvqxcgV7TyevzQk1G2J9jG8
         3GCAix+8hoCYlxLZMRwyfb3skccPLoMW7Iez3kpILCi7Q+06pdjt9hh6wJ2slw29Cpwa
         wXFAJ1cbmkZzeKzeDYgbYWFFfhU0/k3uxXJOeyDYxJu3zaDAqEtTrZ7KfoMjw4uK3T+0
         TYPWCg8jtSOeFU1Kx/UJMxlacrGDohOZVZl1pPTlknvCWrMg1W3qLFV993Qs/I9URD9v
         kJ0ul4Ju1vW1pCKUYVXhpRY14LbSv05GtQ7V020tapxHmzaPlrCq9b7nMOMsE/lPVl6O
         85LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249487; x=1796854287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+kF7vDKHqjgFC7UPRlQooJZb4Bg9y5FIIjS3La/jwI=;
        b=E1xpIEVLKZHvwCBtWcmFo/k6DdeLk5DAryEO4sGsoljGjdS3CMtK3K69sUfFIkYzI7
         LLHTHpxbuCjEUaZXAau1gsg1kAexf8c/uMNObEjoqsWX2YgWWRgWDDoXgzwTnxCVDrMa
         nK1/vpF8B+f5Bp9/BEsRI2xuSnc5OWAIAIQw+C6Sk57Q/c+B8r9wbvxH2i5zBag90rO7
         aIpY0d8W/4j9TVZFRQ3ura/8zO8aHqpxHCJUd7SF2kaOFQ8ySA44lCWF8gyAiBv4+6vt
         zxLgY47ZuV8qkYFpjhQwtabzxhJSas/FSZZsk80mGO5VgChlgSrY3HSp1AM10piyemVy
         gTuA==
X-Forwarded-Encrypted: i=1; AL+hErG49shZK/WbEQNyOCYDpgpaim68dLeTg40UZcv1jZ8ECl5TfQKI5XUeeHId2EiRRR5UdmZnh6UitqKf4mU=@vger.kernel.org
X-Gm-Message-State: APuU4Z87lkC0A7eQwf5ughYhUwO4Q0DpWbVI6l45N1ey188gBzeuPyuf
	6L57p0qO2jctYxnV+PWqCoOCFRQoeevU4hnwzB/QpzXkrcuN7yd6VxpOlSvvsRSUB4+n/H95/6s
	Q21VT3UphvqkT6ENXbC23sBRXd71MraQ=
X-Gm-Gg: AZFdTZe+XZ5zCY6DlEXGE4XbGgKKqLBHpQ/6Kcad6MnwQFjZlKj9hUjpVq3d3Pjhydr
	hRzGLGTRcgz0o0t9z92tOxg1ZfmnWTmmXQJ+8PWGvHdwmV+hk1uqBnzqL/i7ymvg8tLS8CbCqyL
	8GRtgNzh13G+UTcAR2X3iJ+vVHEAAyDLJJxbj60UMyOYmcNukTtikEHvS3LXdP8UOv5LBvCORQy
	tHKieIGLebDHkCQVbMN+05ZmJtVpnI3dOFY36IccPITFGgmWBRbvact95ZIybUCI7qiG3R9B8aJ
	YV1+LewEqnsBDjrxqq/Lm3LipT5SgR9ZJ5hqfmGnIADopx+ktbzc3wrN/0Hy3HmPlrflHg9wNDJ
	LgY8Xd6+er4MgGmUYcxfZ8hcC+/fsnBkf3dCxW+fWcujqwKuRHHvQ3U6MR1T5aqSUwvrECg==
X-Received: by 2002:aa7:df08:0:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6ba37d63d91mr22143110a12.10.1796249486604;
 Wed, 02 Dec 2026 14:11:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-b4-ovl-containerized-sync-v7-0-54f45743fe55@toxicpanda.com>
 <CAOQ4uxhXTeTv_ydiQoq6-dvbw-ttFKkdNVUJanKmF6haSnbFWg@mail.gmail.com>
 <CAOQ4uxgMO7DQVFwOsK2NTad2bwyktYr4fyeCEFWWVZK5pmqdAA@mail.gmail.com> <179615492018.2.4940547056624271653@bacik.io>
In-Reply-To: <179615492018.2.4940547056624271653@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 2 Dec 2026 23:11:15 +0100
X-Gm-Features: Aa3M54puSWvVJpH3fhhr-HXRqgmVL3bGj3t6--gPiYPeY5goAJHp9DHzyF5B6ls
Message-ID: <CAOQ4uxg_NhTiVhG2TgQuVOB70e-EmvVBqtw29iwwYhcpOt+5hA@mail.gmail.com>
Subject: Re: [PATCH v7 0/7] ovl: only sync what was written through the overlay
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Chengguang Xu <charliecgxu@tencent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:08=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> > 1. Serialize syncfs calls with ovl s_sync_lock and use dirty list as v1=
2 did
>
> Done in v8, and the wait on s_sync_lock is killable.
>

If the fallback to sync_filesystem(upper) stays, this would cause
a (false positive) lockdep warning.

And unmount and ro remount must not skip the sync on a fatal signal.

> > Holding upper s_umount shared during the walk will remove complexity
> > around freeze of upper and reduces the 3 states to just one dirty/track=
ed state.
>
> It does get it down to one state.  The sb_start_write_trylock() and its
> fallback have to stay though, because freeze_super() sets
> SB_FREEZE_WRITE and drops s_umount before it calls sync_filesystem().
>

It takes s_umount again before sync_filesystem().
If the walk holds upper s_umount shared, could a single
"skip if frozen or ro" check replace the per-inode trylock
and the fallback? That may be simpler and won't have the
lockdep issue above.

> > 2. Replace inode references and shrinker with reclaim list
> >
> > Only an evicted tracked an linked ovl_inode needs to be added to the
> > reclaim list and ihold the upper inode
> > syncfs synced the tracked list (no extra upper ref) and the reclaim
> > list (with extra upper ref)
> > This should get rid of the shrinker hooks
> >
> > This is not simple but maybe a lesser evil than the shrinkers?
> > Not sure.
>
> I tried this and it has a problem.  I haven't run v8 yet, so this is
> from reading the code, and I haven't reproduced it.
>
> The reclaim list gets one entry per eviction, not one per upper inode.
> The upper inode isn't ours, so there's nowhere to note that it's already
> on the list, and one upper inode can have many overlay inodes over time.
>
> A user doesn't need memory pressure to force the evictions.  We have
> .drop_inode =3D inode_just_drop, and ovl_instantiate() and
> ovl_remove_upper() both d_drop(), so writing to a file, hard-linking it,
> unlinking the old name and opening the new one evicts a tracked, linked,
> dirty overlay inode every time around.
>
> Each round adds an entry and a
> reference on the same upper inode, and pruning the 4 oldest frees
> nothing because they all name that inode.  The memory isn't charged to a
> memcg, killing the task doesn't free it, and only a syncfs, an unmount
> or the loop stopping ends it.  The next sync then writes the same inode
> once per entry while it holds s_sync_lock.  v7 didn't have this because
> it pinned the overlay inode, so each one had at most one entry.
>
> An entry can also outlive its file.  A file that's evicted while dirty,
> looked up again and then unlinked stays pinned by the old entry, so the
> final iput() that does the delete runs in whichever eviction prunes it.
> That can be kswapd, and it can block on a frozen upper.  v7 had a work
> item to keep that iput() out of reclaim.
>
> I see four ways to deal with the first one:
>
> 1. Cap the list.  Past some number of entries add no more, and have the
>    next sync do sync_filesystem() on the upper.  A user can then only
>    take their own overlay's sync back to what it is today.
> 2. Index the entries by upper inode.  That brings back the xarray your
>    first suggestion gets rid of.
> 3. Don't evict a tracked, linked overlay inode right away, so the next
>    lookup finds it again through iget5_locked().  I haven't checked what
>    else relies on overlay inodes going away at once, and it probably
>    still needs the cap.
> 4. Go back to v7's pinned overlay inode and the shrinker.
>
> For the second, skipping the prune when the eviction runs in reclaim
> and treating an unlinked upper inode as droppable would keep that
> iput() out of reclaim.  Which would you prefer?

Let's go with 4 with mutex and the single list.

One thing to watch: in v7, ovl_untrack() clearing WRITEBACK stopped
ovl_wait_inode() from re-dirtying an inode unlinked during the wait.
With a list, untrack can't see the inode the walker holds, so re-check
the link count before putting it back.

>
> > 3. Try to gate more ovl_track_inode() in existing helpers
>
> Done in v8.  There are 13 tracking calls outside sync.c now, against 19
> in v7.

Nice!

But we need a way to tell us if we missed a tracking now or will
miss one in the future.
Please add a check that warns untracked dirty upper inode when its
overlay inode is evicted, at least at unmount after the final sync.
We probably want to use pr_warn_once() rather than WARN_ON,
because there may be false positives, but then we also need
to teach fstests to catch these warnings.

Thanks,
Amir.
