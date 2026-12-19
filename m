Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797723431;
	b=Px7Xi9CjkG5hsRhIX1KGAnRfWoRsB1Jnz0v3tTdsHGFi8Bqf6VzVG4MAONrh6lAHbk+Y
	 +Y7rRkVmp+RxABuFHXEc2IXR1OWauJz9TVMwbQxvAhfxs+fj4ezvE5V2yabVc/lrrspjV
	 TO0lfySGNYI4EZTCm9UfmgqHPh8OAzBjPQ/B8i/mmdnlmRFlXJHrie/z+d6HRM03npFeU
	 yb6v7NgwpWOeCdlLiRXbZmZUnkpS+CDxdC+ttvEMBFsf2u0euSJu8j5HlyksppAikWyth
	 4YZFKZ6TGdqiUYp4ChkUw8bi3iiva9tuzLB3X4RuAZr5gRr9TaP75RIhI8xD/3bQdmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
	b=NoEt0cOoBv5ngU3jzLELkivmG0QKdBAVLn2AIk1yATqIKrMYMJCVNwal/ky+5rypeAOc
	 H2sk4FPwGOYHnqJSI5BiSwbuh7W3LFu3MVqBMOUBkuSldNg+lbWm9g0TAnL2E0K80VGUl
	 4neIdtssMuJ5XpYZIVAkP/5/fXPSafGGW9ZwCzVg/fDROXmwjetNEnLHP6FI5l0P4ewrF
	 R72RzC3ShhqxEqr+avx72Kc1lASURSTA2VUQ6X/BNvEH1S0NH4M3sRwg4/vBAtIsERFLw
	 +ej8U24QO8U9CFv027qTmTndOPzsKAC/A83mNtfNABiRiuYT4sfJlYn7AAC6NhYQAyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbjZe3X8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72449606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72449606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbjZe3X8
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so4260122a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:37:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797723430; cv=none;
        d=google.com; s=arc-20260327;
        b=QjL28C42awQypLl0SgyW5iBDrXc9WF2i2i8LplgyZ++uiVmux7EGqLmCiRJkgTTyid
         luFf89zX+iKkjLD6eMXePO9slDDULuIMDQN78vcC6Fe6XRagKQl/D616cmrDwLk49ozq
         Q1xp8mgI2XjSW1r00iQAD89ttIE5/4V5GRO+05gQn3x/Jiy0A0p9jZRoU7HHKqHqNGZB
         49+lo6Rsq5eOFeYb4riI5B7eeM6GzjlYspjhnReh+1tyaKKpaTW2YpMmKWiZXry3IMir
         EGrxmo6oWsQDBgFs6IyRQ5y0aUdSkLOaJDbXPboDnql8z6rwLXJa58ySKRqgo6n5O1Mp
         q6yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        fh=5YQspQw60Xjwu6ZP5239skFA2wgvi2R23CGL0rgNz6Y=;
        b=Jd43yf8xqQImTi+pUohMMjdGleT/OimsPLWgIgD/vjA35cE/NcOCHalxbvbnZVt0Fb
         TmDB9YGnTs3+EEGs4o45yllOA6UYcuuQQXKwKE8Nx7faHqLw6smRuIQrQZnwoBT7wuVt
         4FTk5dtbJ1KBy3t7srpK5eXPo7C3YDNw+b5K/ohHmeDa+DUdKVoDWvRgV++iZseoQ8nd
         hUU03t6iq9QR0oHXiJrtOhqBb7+WfGPXGgTyi57pfvbbR1Dq9NqgdezPX9mKDgmR9QKE
         8Fs+wMJjHnLV2v/GZHht/g3daYIGjQ1V+QizbGs1fD5o1De4kM5uj49kSaEyrM25BJMr
         ImBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797723430; x=1798328230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        b=lbjZe3X8AaQJ16lyCzzeQjMdIVOqO1h4e7F4lnPtrFVe8aL3kcWCWWxMEYFjrKx8py
         Spht+1yzMBSDjyhLZsyeENF03XZ82si9h+hdm17eImpugsU55GJ9XhGK2Y/0/OM2YGZX
         tgu4HmFDeuTD99xd8vBomScQmBMkAe3TscUEUmxG8zfbgWfAODqnjLsfqTQZOVsaLwbZ
         z569udeEOpd/GnZYyI4ufsyb9bKbKq53reWFiGND30+9EEg8hEBmOhPMXVWJz0gSo0oj
         Z7CRzOXTvlen9sy0I/eaoRoI5Skp9RhKXCm2dXLELfqIW7rVliI/dHwLcTNljpfrW3wq
         B6Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797723430; x=1798328230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        b=hlvfKKSE90ty4WNbSkMKmQoTuP5EAl/0bzHTjaei8LxecerFnUA8Gqs+h2HCKfFVGq
         z5roEC0VBmkzEOR0/1fodyH04fhOkKlmyx6NQskD3prL6R9YgwnMmdNEcp0zNMRWYb9z
         v8a/GmK2hVp0GYsl5hghZe7Xnc1YtsV51lwRRxHR6+Mbh1XYS8+J4Lzfkw9EoFm9m248
         X4oMwp/uT/Vi/oXhCjQDFWlyRIkSwWdRliyBdWZEein0MR5zB7raA/L+YgRpke7aCX0g
         nSYKBbPc9ECCBrMlZ5JgLrK1BdUxJYjpRdLPMGaOfh3aflqouwLjW/D9ILu7xjCQX0eh
         GJmA==
X-Forwarded-Encrypted: i=1; AL+hErHPQiSGicbtxbP+XqCfUZSTPaqSBvhb6ac5D8M8Q+7skSx2SHtph4kU3VB9l8vsQa0FJvoa+dvu/JPZrK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Gu85qUQZt1t/Ye+rNx8Pip2ggcNUjCp0OuhlUv5AhaSq7z9f
	3DQcSshI1APIHbsN//o8/NV5rQQdOASPfTar/sUgIYyZeqv8wdnYkFuNoH8UAj3aYia1egMqZCH
	r2GHBSx8HhLiOJI13UwdV6Mt4AcNlhsE=
X-Gm-Gg: AZFdTZcOS3W8dTUAclgVdrKv+CL/717aqih1Nxsq4kbpIZ4ImZqvKHBu6P7yXCMxjAB
	J4m3AKb5Dye+68xb7Y30A7wKnKLI4gFGaalf0QWnL6got0C3gP+0xudpUn70rzfubQILJSvqrkj
	rzO8Wy9LuFs7hZymMJpoxMEkNcuV7UO/RM2SF1GKpfck9C/41Y91es0Qlu56yogRHIXUNLEzvvH
	VOQd3BT8a4+0QhSNFZeYB403VQEWwb5QF063HkC5bORiUA/MhPYSwCHZTwcWWASHEENGmXuPpph
	l0YXk/6Z9i36uPJJ4a09DWQ+PYRTnUK9Ude2g/KoIGlWXfgPq9m9W31nMwq6+BwwRoXiOlyFwu1
	NkNpTdg1ampSzTBiKnPefRa4uX/pg8LSJS6JWjg4iNMP45P8puQag5Xs0STD29U+zfgBBo1lQ+a
	bjgFkchzZYkB0sooM=
X-Received: by 2002:a05:6402:2744:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6ce64987872mr1195625a12.26.1797723429568; Sat, 19 Dec 2026
 15:37:09 -0800 (PST)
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
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org> <1797586802.7e8df8ff7dcb51c0@bacik.io>
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com> <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
In-Reply-To: <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 20 Dec 2026 00:36:58 +0100
X-Gm-Features: Aa3M54rgIsyGtRNIYFzynHVmlcWiwAuaYQFrViMu7BicuhXE8uUe3D-UwCm58xM
Message-ID: <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: Christoph Hellwig <hch@infradead.org>, Miklos Szeredi <miklos@szeredi.hu>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 11:52=E2=80=AFPM Christian Brauner <brauner@kernel.=
org> wrote:
>
> On Fri, Dec 18, 2026 at 09:01:45PM +0100, Amir Goldstein wrote:
> > On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Josef Bacik <josef@bacik.io> wr=
ote:
> > >
> > > On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > > > Leaving the knowlede of file system implementation details that can
> > > > change to the users is a horrible interface.  At very least there
> > > > should be a file_system_type flag that the auto behavior could be k=
eyed
> > > > off on.
> > >
> >
> > A file_system_type flag would be wrong for example f2fs with checkpoint=
=3Ddisable,
> > whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.
> >
> > > Yeah, we had this conversation a while ago, and sort of ended up with=
 a
> > > "play stupid games, win stupid prizes" thing, since encoding "this
> > > syncfs does this specific thing" felt kinda silly. But I'm happy to w=
ire
> > > that up and we can argue about that first, then come back to this.
> >
> > Josef,
> >
> > Your analysis of why ext4 nojournal is eligible vs. why ubifs
> > is not eligible gives the direction for the name of this sb trait.
> > Something like SB_I_SYNCFS_METADATA.
> >
> > Anyway, if we go that route, which sounds wise, you can
> > have one patch to add the opt-in flag and fs and let this
> > patch use it for auto instead of the RENAME_WHITEOUT
>
> I don't like that part of the series as I mentioned on an earlier
> version.

Good, everyone is in agreement :)

Josef,

Unless I am missing something, if fs declares
SB_I_SYNCFS[_WRITES_ALL]_METADATA, then not only can fsync=3Dauto
safely select relaxed vs. on, but also for those fs, we do not need to trac=
k
inodes for metadata updates at all. right?

If that is the case, then for !SB_I_SYNCFS_WRITES_ALL_METADATA
we have two options - either we do not allow opt-in to fsync=3Drelaxed
or we split marking ovl_track_inode_{data,meta}().
I am leaning toward the former, which removes most of the
ovl_track_inode() calls and leave only the ones that we can reliably
warn about, on umount time if we missed them.
The touch_atime() call site can be conditional to SB_LAZYTIME.

WDYT?

Thanks,
Amir.
