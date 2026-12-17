Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797535459;
	b=5ZFz0evHxIIiPZMjqOcTT5n6U1VaQN7AXkztKDwtfeI4r46WtzUtQOTxUxPTmSY/LTCH
	 WzwfZDH3+1nKUIhU340mBYOthTrGo6RKQ3OqFHN1/O7XfbLJGc2X8Sws67u7bnr46VAEJ
	 QoxZMerz7U4smSGQVtSzA28PgAYog61aG+R9UXjjSefi7CJfhxRgaTjRjaowAkVoC03UD
	 APpMWZLc/0eDHDFRVCEY9cPyrqhllB2V03uvIFtrr/M4USbLPGE5ahTZa0wO7UNS4Dzgp
	 yINHqT06jWhz6e/+aW3EeF0yaH2ICsfnaGlvloh6Oqpb0eV87nw8z7Njh+iF1Cnw6gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
	b=12vqYoh8xIUk6mMreQdc1EWMmF0HSyGIzUi1xXqZBuTIeboU7+fKkKHzmp4PZq4OLh3O
	 JfpCbGH47F2qqek+8ahvMIPV9pEd6sAEE6Dv8g8BIWh4bmqU8Bw3bxulYk+34MSa9Lbdv
	 VQ0U8WEGN+KB+MvjDEaTblH1lWqEwCLIBBdp/ZAjbUJN1yt8bc9P5zeB71u/JU2T/eN3b
	 rmW4+g78YKqo01r0Q/sfiomLcfV5ij9iZJrXaYzT+NVJV2hicRInGqV4fUMww993f/LIf
	 PRhWjISoWVGWVsJpyeh6nGU0YNm0ogSGr9DJU7GZ2ia3rtH+tX5MHIqO4EKV+Z0eeJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs3z4ErZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD95E606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD95E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs3z4ErZ
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1495166a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:24:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797535457; cv=none;
        d=google.com; s=arc-20260327;
        b=fhjQSZNeOF+W8HC9pW9fIhdh63oq4TPoz4t4DiNFcMrRpWMPFWl8tzBIVI7DtVxSIq
         C6SvRt5IwMthujvfHzckNbOp7aK/kDAmR+8nwB3oXYFfdm6/uDgVOW9d+VR0i6XYEykL
         AzXBX0Dqx7AcYS4tcGdhPBI4GkV+vfl+xc8eaQfbcL2GPr22xuq4/Y6vevCNUOmdv3Dk
         GuuXrL4SI/sov03lgQPLQcTT66YlQztF25VNosZdPFhLkxP/77Iqgp/hCWtm7VExi+Kf
         mA/w7NY7YksFp02ShC7ivs8gQbJBu9KF7BQAVWhtDx/U6iyn1RjzRNX9/1yueaNOI7PH
         Ufcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        fh=QPDYRmtUVs9BmPKsZ7owUb8vDB+hs1v3NXYinkZEXgo=;
        b=ewjCB+0sfrpkvJvybc9w67plmL9NqCbF5AVNV8smHZ3IG6Ma0SX2xtMHEdSqbEH5IL
         +/GUmLPN06NcMh7XuEeRWCBhkt+JKLngZ11qBj53wQ1iKn7tEkhCx/FNphpTsMAhR1xA
         3e8hfDCaOMrqfxBX1/ztEh+Qnrg3ZPUpgojaDyA4yPl7diSmax1KTbTjWS3xsbVqF5nh
         Rxvxb9XW9hq6kVo6ZnNe80T5/7Dj1NbpWnKE++X+VN7G6MqPIu/Gd7GxnfN+7xZ4dwVw
         TCmdRraTu3IQOtqY1woAjdXZk2SvMBYtI5cdfmbn8IaSdv49VsYokHGHTRVlv4NyGHbU
         Fjwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535457; x=1798140257; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        b=hs3z4ErZHTT1Jpnhg0fA8YGJcE+xIEuJHC1MAexs8y5EO5Kls19olIKE/etWgoYGG0
         fRsME1Od/foblIQLf/14iM+FgJ59ScyJwO6VyL0ocSp6Ijhk+/P5r86KQsMYRcFTxUXg
         bacUJjiqJbhOuY9HotvNQjrPuHPnIgYWL9M3xjqxFSQtqDUiGVNWf+Ki6BNrH5Q74jcn
         P3jGjr5Z5QVEtlwA2tTIfC8RZmJonuxMJVhihUgluqZ4vlnbZNPnlBsPaYJ606J45hzw
         p8iqq8gYObhfrjL5qCw3biUCMu671K9ISfLfnStHBz7022vo+yBsfe5U3xyKwYgSnhtu
         cHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535457; x=1798140257;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ybt9daKFaQ0vWgI8nnWcxO5DC5Q56hAAttzAW7xdlSA=;
        b=av0zXwDmvZmSaj9P3O2REkR2Pl9A1P7nk0pOZCq5a03qweklCYj89Df5OVFWI5jwnp
         xSFQVmcXcklEYoVw84razsVtkIM7QmFzCdfPccFUpD0ObmVMPhk6V7VqUBFq1+GU2PP9
         JjOZzJDVxWifEK83khNShHqogjRYJAGl+MqYNpEOAbKYx5KvkGL/xgFvp5U6Hbbmxyx2
         xob3RwQyT89bM8wur4UdloGOl5u3jBfKQPakLflYntTn8ZVZkA1Xd7cmBP3dJ2rVlNUO
         evv777BQzUE5eCCIGG5y9wifYjNY8pOJEWgSic4+iRRVPT4y0r9TS8TgYSuyoYwqI1iV
         fMzw==
X-Forwarded-Encrypted: i=1; AL+hErFfQSy0gbIgr9GFlHBaYJe3yTTvxiZak3qaLV+R4PA+d+VkqgQzxyP4NJIyQz9hoRHCbQ7IXBMjlCpmZm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdMygxfzNX8ZihiKp2aknS3psqELgKVCoKzkeSHOcncJ1/6sIo
	J9dZ5oUNVOcA0CliF5oVX4vvz5HwkMlsh8/1WdftIv3OFtzxSnnFydtPw4KkhnhtfWXcr7d80Lt
	spxuTeXYiaTGPZNHLgGVME8MFiJAzEFU=
X-Gm-Gg: AZFdTZfYg07/hN+cYh7d5RxUpJ+TJK+sCYTT9+fVCtaxePgtWNnfdi8WSmxZP1bv03/
	eBrLSb0mM/Hito54kw4BA4thWRbAdLcdHN8vjGbx2WGxDC3lb7tGfcV31ReBZOqd6CNpf5Ljon7
	mMxREaya2FoVipWsBCE3/VXkZvWKA3H016n8GMkZ2JIkThD230nSg+sIKjhlDOXDWFjBZno2ZK5
	bFJTHL6PVd8nm2tCVAYnAZY+IDy52HqPtFA4iK4iw/YhZfHz6Fz7JBqAw/ZGRJNjCsXB1bZjm42
	+TxU5CBbfVQHFzQxIvaOBxa7XUHu3ODXpsnsgxPeEMhWIaKb2bceiMszTnqjD2F7ifOmAX8YknE
	UoRzpk/SmCMcDSz6WT7bzjHA7NbAO+lJEWtx2smFqPQjBBvzal+Uuzki8xj3QG/t4mvC5li4aue
	1h6xg=
X-Received: by 2002:a05:6402:1585:b0:6c6:2dec:7017 with SMTP id
 4fb4d7f45d1cf-6cb348bdf9amr1853555a12.14.1797535456720; Thu, 17 Dec 2026
 11:24:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk> <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
 <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
In-Reply-To: <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk>
From: Matteo Croce <technoboy85@gmail.com>
Date: Thu, 17 Dec 2026 20:23:40 +0100
X-Gm-Features: Aa3M54q_VMaBKhsgefkqzGeQPu-0ptnKZigE3hbZH5_M1qc6vB1jw62OdSU7lG4
Message-ID: <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno gio 17 dic 2026 alle ore 20:14 Jens Axboe <axboe@kernel.dk>
ha scritto:
>
> On 12/17/26 12:11 PM, Matteo Croce wrote:
> > Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
> > ha scritto:
> >>
> >> On 12/17/26 9:49 AM, Jan Kara wrote:
> >>> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> >>>> rw_verify_area() fails with -EINVAL any read or write where
> >>>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> >>>> Such a request should not fail: a read should return the bytes that
> >>>> are there up to the maximum offset, or 0 at end of file, and a write
> >>>> should write what fits and return a short count.
> >>>>
> >>>> This breaks ordinary programs that read a file up to an end at or near
> >>>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> >>>> the last block, where it should get a short read, and cat fails where
> >>>> it should get end of file:
> >>>>
> >>>>   $ truncate -s $((2**63 - 1)) hugefile
> >>>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >>>>   dd: error reading 'hugefile': Invalid argument
> >>>>   1+0 records in
> >>>>   1+0 records out
> >>>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> >>>>
> >>>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >>>>   cat: -: Invalid argument
> >>>
> >>> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> >>> application just for fun accesses a file close to 2^64 boundary, has larger
> >>> length and expects things to work... I understand that theoretically things
> >>> should be working like what you write but IMHO it complicates the code for
> >>> no practical benefit and only opens avenue for bugs where the shortening
> >>> will surprise some other code in the kernel.
> >>
> >> Agree, I feel the same way. If we could fold it in with existing checks
> >> it'd be a lot better too, if it needs to happen. Also not convinced
> >> that's the case.
> >>
> >> --
> >> Jens Axboe
> >
> > Hi Jan, Jens,
> >
> > Fair question. The 2^63 file is only the simplest reproducer, the real
> > problem is with large counts, and it shows up with ordinary file sizes.
> >
> > I hit this while experimenting with splice() in cat [1]. Like the
> > existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
> > rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
> > returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
> > the file position reaches 1 GiB, because pos + count then exceeds
> > LLONG_MAX:
> >
> >   lseek(fd, 1 << 30, SEEK_SET);
> >   splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL
> >
> > So piping any file bigger than 1 GiB fails, no huge file needed.
> >
> > copy_file_range() with the very same count works, because
> > generic_copy_file_checks() already shortens the range. And short
> > counts are nothing new for callers: the VFS already shortens every
> > read and write to MAX_RW_COUNT.
> >
> > That said, I agree v3 touches too much. For v4 I'd keep only the paths
> > where userspace actually hits this, read/readv, splice and sendfile,
> > and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.
>
> Not sure what that means, why is userspace only hitting it on those
> paths?
>

Hi Jens,

Indeed it doesn't, aio and io_uring hit it the same limit, just I
don't have a real program doing that.

> > Jens, I can also try to fold the clamp into rw_verify_area() itself
> > so the callers don't grow extra checks. Would that be acceptable?
> >
> > [1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6
>
> Yep I think that'd be much better honestly.
>

I'll fold it into rw_verify_area() instead so all callers get the same
behavior and nobody grows a separate clamp.

Callers that work on an iov_iter will truncate the iterator to the new count.

Thanks,
Matteo

-- 
per aspera ad upstream
