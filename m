Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848040;
	b=I9wEWAHbtVYOn+kkWhcGnQ4smFCuzanLe5tb4Ua1B32xbaCoGzkZzP63szpu9DbW+cgU
	 O9R/GshTfNdFBXefnXaxg6QGS80mLrTffaNT3Mc8/14hKUUWt6Vo/cSCM7MYbceapptqJ
	 fPxwVXWnhsjWjj9kWjrX/eQkTQ4uXZKzBfnxah21kpeGCi1IUR6gNXZ4yyGYRJ5PlmjVo
	 /vn5G/L2C+FQenFhs3hD092W0Op6vzd57cpycwTIBtHUPWxY7rrfdg40TfBwXmqxa2be9
	 Lb0tbEG9qK99bUj5dgB7hYxh/IlLCzdKrVv+LhFEl8kANzZ9OJZ44nznzAX8yNF2YCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
	b=tH60JqyNOafBITwAB1L150A/NiHQVTdXIOK5BvQ481OJ7zuiB7To4kS6KXyKiQszDiEK
	 pSwPEldGIM5ZB+PJ1xFv8y7b3eWeFB8JIlsP5WevFuBKVJaZPMWWvHGglSphLbG3vA9+o
	 cZkglgTan6U0stxl/Ke+detv7nwnfrie8c8op6AFZ0Skurzh6rSuMvbfcEb+F3g3n3hNx
	 PEWkNm5jB+nvgSqJ/xwAcX/tqej12hg6E3/lnFJ58UpMD7lDpJYoS1W3PUlHnbPhhsfJg
	 wFhoTAZ4aobIVQLZexduQAV+FJrdap193kMqfYKRhpfCQIYzEAX/+Yiv9LtK5yoXP5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fCy1/suw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A13606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A13606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCy1/suw
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso2691055e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848038; cv=none;
        d=google.com; s=arc-20260327;
        b=p9O9+7SKUGEjpo2IMZ/9Zf1kzco8Fo3pOy/L9aQAN+csqOhdFu72P3vnlTzq9yulop
         mCb70wstqWWCzFOHxSBzT0f+cQyYbTX/pNNbQrNY5j0D6k8wCjty9Anh3xrcVCXtVq/n
         rAiZdHHNjcvmw37gq01FaskAsNfvWfda5oqnpvxwY3WFyiNVFTdqEv2T/sVM5nm2VeHY
         YRr01xnrY0WmSsL1kpNe9MRnJOMDq9V+tQQ1ujD4l0z12iopSlfiSl628BXgEX4WnNuF
         a8me8xyxqJOTDWfHlhChFYyr+La4okvSoqGbTaOa78hwBBg/S7rLs66kEXe4QZ+frJ+z
         ZLzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        fh=XnnGshm6MWnfKzbJdydYgD6kSp4rVRHkhZES0FLniDQ=;
        b=AzPw/nPbaXgMaA75F9Mz0nPF2HN9p+W//ErtfdO/eitzBk0oLuFMUvjPPIK0FNzyQk
         EfVJorqK8IioF9m6TS3f6Pn4Vh0WJOlLF77ovz4/0b2nbkfDjGebGB3xZks/KUjY+sOK
         tIm5B9+WUFCUbnUChOjmDCsyzF7xtQsamA7jjS6RvsNfj1Avb4SNCRnxiFcycoskseKJ
         /rOnW3LVvcNfNmN1rd+DWaS5GlVgjKeFjJJxDFBbsOcK921R5RVf6AolaHz19ha4BtlQ
         zYZTXrQehp9SP8A7WmjmP4LoWZzesP047v9sOT+pSs0S/I+4VaX4ruxG5ReVdXh0q+O4
         p9cA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848038; x=1798452838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=fCy1/suwQiUWJhZ7fEWuBfdDB0/emgTrY/TZR5bx0ciM+nHmRQQT0DfStjkME8Pdo6
         BRfr30oYF9Wqwb4OaGDZ2xwBSNxvF714TykCdmMk2qZUc+kzZ6ChD3s+kPkstVUEFwZY
         DLZnrvUguB5mEvpuYGfMwCinsNTWAC6DULSXKoVGdBeyeEz9qPaHTC6TVRm4rhCAscgM
         L5CaKclhJRGjEviJdn63lcStFcUI0zPrtYXmTqtfkQKC2FgkxD9bN4P4yMMqiwcnYj6X
         rMB/gBXSU/2yo+jHdZTbNC+7cI5i9ww94I2FqFyp0P58YyeQ75voZf5vCgvjJF7iy3H5
         CnWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848038; x=1798452838;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=O2RSKjyCtVQtYunra/SRJdY9xqK2lai1Z9aKdh6mcadiYqTSVbQ4kHftODwG1MIM1A
         sJMvhycTJ1jocdygm+pOrwwp9+ycUmHJADD9esM/Ce6owQpFF9MQjYM8YdJeKmWOlqO+
         MzQc90lfkX/iARwl0LjSo4c7g/9Kg0eHrjwmB/QZRcCKnJJYcrqkFIgiXPQrmqEuRUfa
         zoCSJLF/78BYUBmzhndU3X41tckFlcYB5Unpxrl1iiGJkwQzoGrRD24YlgzCs0sDE22+
         o8EbUTqP7dfvhu+b8MYuj1huug2HMc5O4nOvTc4l7qmFhwrw86aZjXsIGB0mCgw5CjH8
         aAUg==
X-Forwarded-Encrypted: i=1; AL+hErEZd4WsvbjRtafpwXjhKAOunKVPSTW1irx4PN9Yurbuju92Cgan8iNCg3/5NZym0mwHizoq/5zk5ig+8Z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhU1+i8DcOSqwVROjr5hRjRXO1tHtai6eO1fbj/V6D3QsYYPwS
	nKO/T4j++9+RprRJMKNzNZIzz+quQo6tIR9Ysydjkho3PtwWP8Te8Pg3AwWkXQ0a5HtJp26hH7p
	Pv2je/39MpPyLSWcWx8WdVcHxxt7Funs=
X-Gm-Gg: AZFdTZclXijA5PFj8DxFIDLs47K9SBK3lAwBI2k7fy9lsRHKig+wTqZ4Qw+oTzO35q7
	ls6mY6Jg6MckwuRmoBZECqyeLzw/lnLudxoEhMfTU2R3NvGOSmLk36a9Kon7CTr/3hqJDDyZV2H
	r4abMzYS3wWSFaGHJMoRgmAoEivqhsBrjbo0mG8f9IROydNPTHWSILIa/j64Nmxn0pj8sEj+f8c
	kdYXhYbmpnpebWqXunAP7yfjZUjpqgoxRK+VqsSYW+8Uzth3g6JS+47RJE/5u0bqqD9VJVEvZNA
	mIwMiweInZhQ1p3GXT5GKI16WT+nH0BpK/h+9NZniZ3yj5aBqQ9IHEtC2LxU9G44Qm4qryf3r/f
	WY+G+LJ9pIm7/GqY/dfXUJ59LP5yOZy84MyzUYla6N3MQgTDDTk9gRmXIh57XT50riDgxSyiEGB
	eBUPsvA/NzVms=
X-Received: by 2002:a05:6512:10d6:b0:5c3:a38e:cb0d with SMTP id
 2adb3069b0e04-5c580a69143mr1355580e87.58.1797848037504; Mon, 21 Dec 2026
 02:13:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com> <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
In-Reply-To: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
From: Jianyue Wu <wujianyue000@gmail.com>
Date: Mon, 21 Dec 2026 18:13:43 +0800
X-Gm-Features: Aa3M54o0MeIakhULIyWP-XjzbPMGcrAwqv3ZgMe_NNp__cwLWLxPqOVi8qo1AMY
Message-ID: <CAJxJ_jjNJGObJnVLMwy5rzvXrMdT11YW8cUZYKb9T9gM66OpWA@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:49=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.co=
m> wrote:
> >
> > Attempting to hibernate a system with an active swapfile on a network
> > filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> > dereference.
> >
> > Network-backed swapfiles have no underlying block device, so
> > claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> > __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> > SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> > kernel, automatic hibernation crashes in find_first_swap() and
> > SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> > the NFS swapfile precedes a valid block swap device:
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:find_first_swap+0x64/0x80
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
> >
> > Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helper=
s.
> > Regular swapfiles on block-backed filesystems remain eligible because
> > their sis->bdev is non-NULL.
> >
> > Verified with an in-kernel loopback NFSv4 swapfile:
> > - NFS swapfile only: automatic test_resume returns -ENODEV without oops=
.
> > - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
> >   /dev/vda, and automatic test_resume skips the NFS swapfile and comple=
tes
> >   snapshot write and restore on /dev/vda.
> >
> > Fixes: 21bd900572f3 ("mm: split swap_type_of")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> > ---
>
> Reviewed-by: Barry Song <baohua@kernel.org>
>
> I'm also curious what would happen if the hibernation device were
> zram, which is a block device but not persistent storage.

Hello Barry,

Thanks for the comments.

claim_swapfile() sets a non-NULL sis->bdev for zram, so it does not
trigger this NULL pointer dereference.

However, hibernation does not check whether a block device is persistent.
If hibernation selects zram as the target device, it writes the image
into RAM. Even with a zram backing device, zram_write_page() stores new
writes in RAM and the slot table is lost on power off. The write can fail
under memory pressure, or finish and lose the image after power off. This
is existing behavior before this patch.

The block layer has no flag for non-persistent devices. We cannot reuse
BLK_FEAT_SYNCHRONOUS because persistent pmem and btt devices also set it.
Can we add a new BLK_FEAT_NON_PERSISTENT flag in a separate follow-up?
zram, brd, and null_blk can set it so hibernation does not pick them as
the image target. Hibernation can then use another persistent swap device
if one exists, or fail cleanly instead of losing the image.

Thanks,
Jianyue
