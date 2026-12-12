Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=oAmn237PRSCHOITUzZ/ZACSS9TiIBL6H+lJOSYlgvPSgPLuXeh8VBtx3oDVC23VOCedR
	 balpqBE7SSAJ6dzI9++rp74ADEnyBfAO+Z1gs7AiGXcUKzJTJHJta8Pfm+UTfCX+ty2fj
	 vwf4/AnudET7Aglc4kOZtIEzraL25YURejhKSZmGQjDqUZD00YNSRDQMPct5hTsfO74m0
	 j8OWFDMItX245YyKOvVwJYDo2TJR3eaH1gtMmbA/XulhQa97cOmJzML8fTOsqGhHw0wvm
	 rAOA4KP8dDOp1vC1kTS9SSbcNdK4uyno/sXpDc67MQda9hP1ojmDs6hKxgtxxOw9p1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=XmR64bgYkQzKfUCnX4U5uYRX/lTm+bNLyjVPoEpswNyzcm20OFl7fTRrIllNCvKB2vrm
	 3b76KT3h6sr42POOgsKbKUrW1P3tfBVeo2YEJHjp5fUIuMnlP8MElTtS0dAV/T7cqGga8
	 034eT48+oUytrBmrTF2VWRliQzA3kYbcSY6fZ/JAJTzHJSSC0B85gTfuiZjGrNHSeQkLC
	 +RbQxnrmKQeIr/W0cC8ux+JxeMqEf4iWElI8nze2KwVV0Javs+ro/1jP9P60N5lFTfdgL
	 JsDY6a5nAGCRt2O3z4A1eVXOslzpjQm5bp8T6Mrb0HSdjbz77LW1sDGv0BhlxPlA9xA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3653606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3653606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2201485a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=ipp47M625b3/zAbNkjF0uE1d30V53Vd6Es6CFASde1jq3VOJbhYH9zDf1zhTbFtFRZ
         uEQTruTRTDC2L3fNY1v1uO5TWQ2ICnugiJtXQYIH0oDlSuOnJP/60JEoQ68o44ZKWaM9
         8FualEbQkTFpu5GwdCxXmXjx6J/bIn1sW1H6ErSbwpGcnyTWNq003nJiNWxs/8esvpLp
         Bao8oD/JlUC7lgGr/P1xpMabBcr+/HioeZJOTFo5oEGltV5g52JobOQQqxSxbAo/2ygQ
         Oeg5WUcChgFRKGg439+jI0Ww1uqkjY/XFoZ6HuvLgI/pGaTCU+CcB5/aAendSZ2rRUhZ
         4pkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=y6xomoLJ7hsu1oLoaZWdORRQ19tYx07I2B+SEPdHSxs=;
        b=Igt9hGBRi5KHNBCDMPIXFL+impANPZDXS+teIrh0U+2yqaYTL/UvNlxvyHhQxm7vpE
         XiAk6t8F5JAU6DP/QdwgwAr0SpPtEuov7nSjOZKqPg2IRnR1uyhgt9EL35fDwLxI7XpN
         11F7U4voIlTiFMmLceGxM0jJ4LysAh87InKSKvtqhfse7HSbpE361tIy0z6BxYC36mfg
         BUPObSkKHdsJlJTrb6Ntluw64MJBJ+bAYArpB7r1/owxXICYCbtviRHmDZPub9JwK0kP
         fBOuCSuwtd9eWv+JdiToF+6kLPSKklxC58gPdyvgIb7WDqzFZ1Z8ubmjwTbbByOf+qg1
         AcwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=UXDUBb05EOv9dQRhdGHM1/Gqz34HGhhJxrx1WhyCXX4YvFA7+n7M935o05H59nyBge
         hCbtJX8eY9AW8Wu7pZEoMPUyKOHIapYGcANijSaP/sloqhNsueBBAcCxDq6jQ+5SsjPC
         WR7k/rYYIf9MJ/OHIOYI/KvyHuCrB2xL5lrweAj/Xqs/rgDhsUSxTLb0dD+rNz/LK8lw
         8chl4eFwpROinhmmH6tHs+MPc4YulH44Qj504fdRtx6kZOANGeAD99LoGCG1luEVbS/e
         ZujMwqh0hUeC7LXXiYUtOLbkY2+zS4bvHHf+kd2z+9a1jfMbaIo+COK9yu3OOnUs5NDE
         yesQ==
X-Forwarded-Encrypted: i=1; AL+hErFt9flhe268tXxcVAM+JsRyW022/VtM0VUOsrced0qxKOIgWq2O0k3mMeiAAHgb3GNuX+9AgWysi1xqmiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMnzvMI6MzMQunHK1pT7ywVzA+aI2871od4eCfuYN8zSj/PE8N
	AhkOWci4yEPUaWO7D6Xqxv1yxV9uMm/V4PvsW8ZHCSsguqg8BBXI0K4cZDnmXw7LhxJYibTC1Vi
	A73FZ/J8ScR1TjQaypJ5a0Lh+jPlFXco=
X-Gm-Gg: AZFdTZewHBncejmly+9TC2Heo8s92lGW6SBb0zNwHY8aRnHKwtAQ4Qr0ouF5ZvgRDIw
	Y1NR0mML1/O7Bm3ON1ssb8yMk74JbJIKsENqKt1PwHmgYbedQEwvZYsVWJlgUwBzfwsWLMjpjjc
	yqw9B0DM78vjqZFvCOyd4Q6hRiZSdkJNfLSbKoaVfI2h8BcsLXqRxU6IlecLtQfPqEdsLDNwWAd
	R+kwVARpwZSYTGBT/H/fd0NI0wm3yCrFFn6YO9gp3A4lSYz/ceyFd9ZA36qV4g5WFQ6wBEIGcCT
	CgcGtVhHJU62yJ3H4pLM2UOuRdukH1b8jUYOyiIqdZxXwT0iJBn18Vjc6vTuZ/HwiAkhFh6CkUf
	pkf4bL2imw8SYtrEg7Ftc3/2XQSxybB0d/4vGDs7QHdeDGTAJpJIQNAx+GOm+S3V+IB5GTA==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
