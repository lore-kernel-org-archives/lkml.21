Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797719859;
	b=s0cETxFUYX/ZFghU9LegGZYpJKxGnfDANGyE2zmdK3i1Plkyz39SLc9YS0lJg1Xk/Z+l
	 jsKPUGDDX3YFqFv5RKv0bvKwHPlVmoPs5KFzxeCg63fadLhlaLv4ClItcdGcJjn2MCjF/
	 UndzCtOk4kf2FTQmX4dwBIg04J2GPKP4lB+knASspNJe4bZfqMoHbMdIO1I52DM5KlSRT
	 AjEUL1i0lHgItQ0rPJWzEy3YlFWyYhrERlSme0KMmFJBsRMBcSb3aI6WvGF0TPzsTFD8u
	 v9SNeJe+AechmnPjnU5WuILIpPNmfrTTt6z+SmPLj+5OOWNpmbWcSAv7M9YaMJkollg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
	b=eKN4Xwgc/NA+nMvvLbafeUesPPQxdi/OPlkgEidGrfzOvo8xGZVSsUCpb+mJv15n1sNQ
	 ewlVTLpG55LJ0MXndV7obIrzAV+6BrTsRfmEgITIky30J0fmbRvAZX9BSj442KbCLjclu
	 N6xRUU9zdC48pSJhIn8wgp+NhnbbZmBFB0oTVueiAFJ9ZMgRep1Mxo6jAwfwwE9Cic0XF
	 V4j0zcTh/vIrm8g14b6dhzzXwa3QJtLgQ0xPGh9q40RiT2tvYq4jFlXW3+KC0HNp5sAQn
	 J48Js89cmOuTrHMghZnb85Qvk75D2Wtrlr40brjlnPCPq2zx4hdIKw+hHBziFmfHrOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9W0U+lm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7C7606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9W0U+lm
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2921958a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:37:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797719857; cv=none;
        d=google.com; s=arc-20260327;
        b=PX81AxEqMsmxMZe/WbZoeBaBLi4QXz4kL9E1crYLUlhX/EW/vBDPcwpC1HmB1SgLJi
         Q7/ZzOb60U0a78ievWQFIUeRqErydi7gBhMje9XmlZFREkZ+k5YoZkNUOStGn4t5nspd
         MMt4YtBhGFA/2l6Gk/A+l5og/gTCfbixLs14FkXIMgrQ4uE1ZklVlrZTGkItfAEULzfh
         vGhlNwMp65KuNpd+S2qp3TrAiaw/WBqt9ZP8Z5QhmKtZErLeRPSXQQbfnpg6IFTMP0bY
         eUzuA14HEox939ADW3CwH9i60sJZnvNr/E5TXed7tmdA9R9XnhkYTzSamjZXXaWGGUKk
         tEBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
        fh=uNbzMh9z7UOgs0lrDZaRLntAw6ren7r3tTMBXjnyf6A=;
        b=BC/O3u4w+Qin4R+gHUCmeFQzT0zkvj40SYp0sR0bm6iuJpq5ZEO4n6nF2p+nYWOT6Z
         CmFhstGxtGp/nI9RymrF2aKuzrpM//xfQNtOvHnxpU9xTa5eKXpbeD19r8aaDvXBuRzT
         2Q2dwBzXY6NTaqNEC9/ajCB124DDoCdme8ZMVWxPBtIC+0bFbMh+8jItxBkaO28xl0C5
         dEEPc9fJykkUrJA7V78TRMP+p8wfIH1YIzbwU5p0UeLbY8nbt7gLyqithVh0DgPoU4G9
         jRXutYbitwZZr2JmwBZPmMKG0hnWgpFqg9ksyQd685jarFJbOuMJsClxRO8BzUawxcFh
         f0Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719857; x=1798324657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
        b=k9W0U+lmKPi1OEKQsiYs5CmvAU22swCCghWXCvuVkhIHXnrocBG08xcjHBkOeGsPCW
         rJhmhaxm+O5brfFrPv+qUVrjqHmn/YOxj0EKZDz2U4jCV1y3tHrvIBB6JYsD4bvY8y7P
         9Ua0gpGVxEJWJ45pB8Bb3WTje89qJIfYMvNQzmS9OAvykI1EVWgw+MDlBbS+5TZ8Es40
         Rp6jmCSmmfu3tjbRSpa3SnacDHK+nik247GyNEzmvRcUexNXY1nx3eFo/cQMkoKg5+cC
         782ZhAZS9zm8PzPDhIjPx9ckOMdMIZhLiUk4nnPCPaK9C4x1bkz8DF8oQkeJVviPojah
         KbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719857; x=1798324657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
        b=FgD+Vdfb8uLy3TRXFssZqloR6cjhi5slEsfkaovTL+kosSoDExuaTOhblr94HHQBmt
         Az+7ZJFoikSGL6NyMrbhxBB1bTuuu/4YbGg4Wt7uNZJm9WQQzIJvAJ7lNznFC3bzuZag
         eWW9CqQmy3e0sKsPeZHLvP5FyKsJFZU8xAR29PsYU+UN7pYzIyrD5CCv2f1YMI43u/S1
         qxqKsltWWT4k5FReZFgMe9frUibhq8kLMuZUk1WlAJEBotHFR3zU1ALkWGvkFfIGwIAE
         C0UnztYsgaOoeFnCJmY5vnHSDSckOosI1Txccg1nHWGKIs5uxaLb4Ird28KEmF7VJwDG
         Kxrg==
X-Forwarded-Encrypted: i=1; AL+hErG6I4yo+7gEQzqO7U2HTGSJg8buYYTy0IQmMjukiKvg+MdONkGoi0m7shfPiHfX4OCcUCyOFSCYaBSesS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfDO7T9mMcpKcFrx7R3VUs5J4sGOuqxDLzCPd63SGsVfLZLFet
	tPEjw5OdEYbYk3ftK/wwm0rmMy+CSUI3VbQICDWG3XMuQbxJr6Xqv0bLNntNGRxmvfq596ex2W4
	cF2e8dHnKp4+1duY6/lNWDufh0vPmpP4=
X-Gm-Gg: AZFdTZcdDDCoZYvHrLwlnBr73oMVo4w7LLf22ZY7ZuSOQboSmig7o3b5ZQkMKigEeoF
	jRM049gwSx/80WLirDQGVsEXQz93VIPNmb2wAh5GDJtEbYxGSMGBSethpF3GX3e1zO6jOXL/wcv
	8lDFlldXtCmG3nDzmrJ+yDtSFDQJ18pWFz7SEj3od9L8/3ud52HvcvUgFat/ekG9bFPW1YkMiut
	Wjr1N7o3BZW5Cvgz2BElVzFoT31AZxKC9mqi+DJ7Myw2Qe049oJz0gFj4BnlRbmgL3u/fryswsJ
	qw3YTmBxZuCflOQ6lxgG+qbW50mOlBVVmBfu0/f4t34y1vcz1Unp6c5KCL036kU9VVpER+Dc9um
	Zx+2wx+8Sy+bU4pniTRnZjWoMD/y9Ui/IVAXR5JMeLsyA2zvFVi0iiX1lVQPEO5ysoF8ywsvrb+
	z9ZKrZL82BEVULc5Q=
X-Received: by 2002:a05:6402:c544:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6ce63ac3f46mr763145a12.8.1797719856796; Sat, 19 Dec 2026
 14:37:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 23:37:25 +0100
X-Gm-Features: Aa3M54qmFolti9wSyzb6B1dCw2WjzRoMkM00AQ-3oBx1OAt6qB7hA9kIK6C612s
Message-ID: <CAOQ4uxj_G=nzpoU24AE7K+5Aw49N7DmdBW3S4mHvb=c-FOLitw@mail.gmail.com>
Subject: Re: [PATCH v8 0/9] ovl: only sync what was written through the overlay
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> v1: https://lore.kernel.org/all/20261027-b4-ovl-containerized-sync-v1-0-8=
02e512379a6@toxicpanda.com/
> v2: https://lore.kernel.org/all/20261029-b4-ovl-containerized-sync-v2-0-4=
e9f08e4a052@toxicpanda.com/
> v3: https://lore.kernel.org/all/20261104-b4-ovl-containerized-sync-v3-0-8=
daa20144f53@toxicpanda.com/
> v4: https://lore.kernel.org/all/20261106-b4-ovl-containerized-sync-v4-0-6=
ddde0b7dd8a@toxicpanda.com/
> v5: https://lore.kernel.org/all/20261107-b4-ovl-containerized-sync-v5-0-d=
34b4ae57fdf@toxicpanda.com/
> v6: https://lore.kernel.org/all/20261110-b4-ovl-containerized-sync-v6-0-4=
3d1be16a4d6@toxicpanda.com/
> v7: https://lore.kernel.org/all/20261118-b4-ovl-containerized-sync-v7-0-5=
4f45743fe55@toxicpanda.com/
>
> This is the design that Amir picked, a single list of the inodes that
> were modified and one sync of an overlay at a time. It's on top of
> vfs.all, and patch 1 fixes something in there and doesn't need the rest.
>
> v7->v8:
> - The xarray is a list now, and an inode is either on it or it isn't.
>   The list still holds a reference, and the shrinker hooks and the work
>   item still drop the clean inodes. (Amir)
> - Syncs of an overlay take turns on s_sync_lock. A fatal signal ends the
>   wait for that in syncfs(). Unmount and a read-only remount hold
>   s_umount exclusively, so they never wait, and a signal doesn't make
>   them skip the sync. (Amir)
> - A sync holds s_umount of the upper file system, and does nothing if
>   that's read-only or frozen. That replaces the trylock for every inode
>   and the fallback to sync_filesystem(). Only SB_FREEZE_COMPLETE counts
>   as frozen. In SB_FREEZE_WRITE freeze_super() has dropped s_umount, but
>   it hasn't written anything yet. (Amir)
> - A sync checks the link count again before it puts an inode back on the
>   list. (Amir)
> - ovl_drop_write() and ovl_rename_end() track the inode, which replaces
>   some of the calls. (Amir)
> - New patch 9: warn if an inode is evicted that isn't on the list while
>   its upper inode is dirty, so that we find missing calls. I'm sending a
>   patch for fstests that catches the warning. (Amir)
> - New patch 1: in vfs.all, syncfs() on an overlay returns 0 after an
>   error has made the upper file system read-only. It used to return
>   EROFS.
> - What counts is the link count of the upper inode. The one of the
>   overlay inode can get to 0 too early, and v7 didn't sync the file
>   then. New patch 6 keeps that one above 0 as well, because an inode on
>   the list that has no links makes a read-only remount fail.
> - A sync writes all of its inodes before it waits for any of them. With
>   a task that keeps rewriting 1000 small files in the overlay, syncfs()
>   on ext4 took 4.1s with v7. Now it's 0.1s, like without the series.
> - The walk plugs like the flusher does, so a lot of small files don't
>   make a sync slower any more on ext4 and xfs. On btrfs 4000 of them take
>   153ms, and 112ms without the series.
> - If the upper file system is frozen, the work item still drops the
>   clean inodes that have a link. In v7 it didn't drop any, and a task in
>   a small memcg could get OOM killed.
> - All of the sync code is in sync.c, ovl_sync_fs() too. (Amir)
> - Dropped the patch that adds write_inode_for_sync(). vfs.all now has
>   writeback_inode(), which does the same. Its comment warns about file
>   systems that rely on a later ->sync_fs(), and a sync does call that.
>
...

>
> What it does now:
>
> sync_filesystem() writes every inode on a dirty list, calls ->sync_fs()
> and writes the block device. Only the first step is expensive, because
> of other people's data. With fsync=3Drelaxed overlayfs does that step onl=
y
> for the upper inodes of the overlay inodes on its list, and does the
> other two steps as they are.
>
> Whiteouts and the work directories have no overlay inode, so nobody
> writes those inodes. That's fine if ->sync_fs() or the block device gets
> all metadata to disk, which is what relaxed asks of the upper file
> system.

A behavior that we want to mark as SB_I_SYNCFS_METADATA

>
> Things I know about:
>
>  - ext4 without a journal supports RENAME_WHITEOUT, so it gets relaxed.
>    It's fine there, its metadata is in the buffers of the block device,
>    which we write. I tested it like the others.

ext4 is always SB_I_SYNCFS_METADATA

>  - f2fs and ubifs get relaxed as well and I didn't test them. f2fs
>    writes its dirty inodes in the checkpoint.

so it gets SB_I_SYNCFS_METADATA unless checkpoint=3Ddisabled

> ubifs_sync_fs() doesn't,

so it doesn't get it, and won't be auto relaxed

>    but the only thing overlayfs leaves dirty there on an inode it
>    doesn't track is the chmod of the work directory to 0 at mount time,
>    right after creating it with mode 0. fsync=3Don is there for anybody
>    who needs more.
>  - A default mount that gets relaxed shows that in /proc/mounts.

I was wondering whether this is going to alarm people.
Maybe sysadmins don't like to see the word "relaxed" near fsync
or to learn that the fsync is not "on". If we are going for the official
sb flag to select what fsync=3Dauto means rather than heuristics,
then probably /proc/mounts doesn't need to show an option
that the user did not opt-in for.
If the user opted-in for relaxed on ubifs or ext2, then yes, it's not
the default and /proc/mounts will show it.
...
or we can call it "fsync=3Dultra" :-D

>  - A tracked overlay inode, its upper inode and the dentry of that can't
>    be reclaimed while the upper inode is dirty, like a dirty inode of
>    any file system. After that they stay until a sync or the shrinker
>    looks. The shrinker only queues a work item that does the looking.
>    The reference it drops can be the last one to an unlinked upper
>    inode, and file systems allocate memory under locks that deleting a
>    file needs.

I think that is already the case with overlayfs and Jan was cracking
his head over this?

>    Deferred timestamps count as dirty, the work item hands
>    them to the upper file system.
>  - When a sync reports an error it marks it as seen in wb_err of the
>    upper mapping, like an fsync() does. A file that is opened on the
>    upper inode after that doesn't get it any more.
>  - syncfs() looks at every inode on the list, also at those that the
>    upper file system has written by now.
>  - A file that is open for writing stays on the list, it may be mapped.
>    That doesn't cover pages pinned through a mapping. A direct read into
>    one that completes after the last munmap() and close() dirties them
>    when the inode may have left the list.
>  - An atime update puts the inode on the list as well.
>  - A read-only remount of the overlay syncs it, so it now fails once
>    with the error of writeback that has failed earlier.
>  - The error reporting has gaps, in all of them syncfs() returns 0 like
>    it does today. With the upper file system frozen or read-only we
>    don't look at the inodes, so an error is reported by the next
>    syncfs() that can. btrfs records an error after it has ended
>    writeback, which can be after we looked.
>  - Data that an earlier mount of the same upper directory left behind,
>    with fsync=3Doff for example, is only written by a syncfs() of a later
>    mount if that has looked up the file while it was still dirty. Today
>    it's always written, along with everything else.
>  - If the origin of a copied up file can't be decoded, like in a user
>    namespace, a later lookup makes a second overlay inode for the same
>    upper inode. If the first one is tracked it pins the upper inode
>    after that was unlinked, until a sync or the shrinker looks.
>

That's a bug. A fix is in the works.
https://lore.kernel.org/linux-unionfs/20261214121529.1640-1-rinkairinne2.28=
@gmail.com/

Thanks,
Amir.
