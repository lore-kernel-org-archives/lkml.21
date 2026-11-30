Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796063621;
	b=OUZVqRpuU7x6jsSJ6H2ZNgECbyDRlzE2rfI0bj25M9Beih5m3gWdqNDukyjON4rmIMUk
	 DqP36XzbpD2fiPHOTszFlyFhLnJQnMsSUosEDKvi8ySxcwaVa47/3wM254FAflwnzLYTJ
	 47eUCg1g51V/xjfANFZXpjbO+lcskrgpzGdbRBplmjfMXArGALXTsVDbOmkFQYxRc+vCF
	 fHktBm04D8FlLJ81LLfa2EHxJB/iyP22TTWLCCOcwQTDm6laNwAFmofKx/+f084nqdJB6
	 hnmkLIjhX+rs9tJ+GSIlEgFKoY8sQOzoBDbpW9+PzHtmCnecCnRtav5K/sOT4PwZyoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
	b=tSVPUbtHbRLVwXZLApxqfZfS8UdMmmapNgJHrh0/hh3l+XzWgkwLeA1KECf9DVDe6EXy
	 AnhLPODk1n1Y42/u9m8LnWvlfli2Ena0T/xD+Upme1X2oLsZwoaQogAn4a74RATJ6wFLO
	 Yuwx9mYkNUfbNr3kRSkp5VvuYCfhZmKNy5tcfc1bciM5dv211PXpzHLa3Es+wYf+/LTmQ
	 djnTA8UZPX77Gz0euEvCgkDRn85FeZa2jtLBo7ICUtpHv6Wb1VG8q8lyXnp8iePq7hg2X
	 Wq9noso2msb10jlZV64QNmZpmP2R+BM2Tooadj8Hm4yOpvdf9bIRZx32JRgFNbTHFMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=QZXJIi3H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 909D9606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 909D9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=QZXJIi3H
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cde827b7b95so3749660a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796063620; cv=none;
        d=google.com; s=arc-20260327;
        b=Fmu+56V8zdQQMa0qBQebadgV/Vu6Z0DE1SYsFGBRwa9nc0mro+45Yyv86uZoRwtGoM
         6G7vLzeqVhHoI5RXiKlK8uvqXNs9z66WJQaShubGqQAhyLGfTTly3tlvYsuz1qNAFWX7
         lVp9bWrrBVmuCJ24E6lJGYQQldcq/Rhwny5AG56EUwMCmBdse5QemFYPgmMIdrKjF5bs
         P+qCXXJn8EpykxiHLPAnJRTkBVjYe0MguuvmXt7ubk8MZ4S6Me/klfux45+Y39Y1tB8P
         cX38eKnGNH03wI6/kFq32Q9jQAo+MYxqaiW32exTCtnB8nEKcvt99iApsMsdNXx37/f7
         L04A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
        fh=SaguSkny8MAHsjQmGS3IAi37sS7yH7W7YqCpXsLTN7o=;
        b=aqtvjklfLNn5/FfgdGYgJEVltT70wUyRpruH4RNeE4LATDp68L6cHjPVMY0ajQsHT3
         ht8WIGc5Zb0XPdHSsRKsL5jG0x7GSXG7gJl1gf3NojjoWqmURJvd0VAF8TE1qKSQQSiB
         CljLgOGpbqNiADQcHmyZMKxeGUkps3m6+fX0SBU8HxNcJudVQmOQaUjser6Y3BpbNSSN
         OArj8HM1AcFXknxbj4TniudfqD4r56oa6qsJhoLrDJ+7nA8k1z1F9AuGVdaNKdgSt1PA
         tGRSBP/DQn37N6aWnlyXnm2kNJjmqHGKWDlIGFyUyXqKM/s1LmzIeqSH9q5TvWyXUt9i
         mhrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796063620; x=1796668420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
        b=QZXJIi3HTuD3SLqQ9BJb9d2qKb6M3CO2bJMzn7Qe4W/tQ9YjQkFSrumlxXKeuGlEyL
         OFVkKFRA0klKzkwxa82I99FxLHTBfS6g3FXvg3xQSDE+DgtYrrbczY8401JbbXMYiwn5
         xz9+iqkAONOhOhgdmwnDnsMqAtgeIdrbcnqom/tRVkzIzousXHsAjOvDT0A5YB3d/bX4
         ULXCezFLpJWyYCfCkqrUWrx3Ey2ZuftTZ8ucD+b87SVfAV5GBKA4vFh/sJmBoV4zu68C
         oMKGhJXcW+4v/NbAmv2nIY5QEzBXAh0NcAfvEzSz7Jk4SbND7LOYCH7XXytAJh8xkqbH
         ZvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063620; x=1796668420;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zUvXDhxjGlLsNIjY2XlU71ogrNtd/zZ1GQYs4nCqq8=;
        b=z6EUQBmQ/sfTEPYhvACn5nVKZPpEx4dzG4wl0bv+ZimsmsiU8+3sC513DGgleIqWtL
         rXhw6kV/X7x02ds57bcXpVep/6e2s7nzK3qn1ECP5hSlhPBHYwOOAu+pJxWnHcSbn0qY
         qLz8oXZI8UhxlTEmbHOevkjrGO5yGm017FnBqvv9jr4s5fkFRhWSEG05J3PwhqWsuTG4
         +5ex04qs1fFXQA9/S3cqytfX5oLi5QJoaTrBHYI+omjzEZe6nAABaLdtKQXScPrD4lf6
         Ye7A2SDlq6KT7lqRgoAjFYGKoTdDoXZueKySwka2IY8ug2l8GGeQ4eErlZDw/cZ+sgOs
         ipPA==
X-Gm-Message-State: APuU4Z/GdAXHjpJU435SDnlb90enxWMtc+8Pis1C3k0FZ95lSO9qAWef
	1w7AAxv3VbxfO2WQAyX2LjS1nD25WEYtxcByC9vLQu3bl7vPOGpxY5RlCLItB5/y6hJS/clisv1
	XtJpo6/Qlc7h6pAjgKDK95h/P7o9vVA8Qp7vPdZjz29cXKv0ku3LHCw==
X-Gm-Gg: AZFdTZfxV9xYAPfTm3awKt8y+xq6/CWGN/tEcw5l96Xl9+jgqobXn4FMC2PmRPMFJ6t
	jzR8fIPNZYMrP5UCI36c7QGLN3U/KVQh+Re5H5Flk8/D7VJ+zqhzINidf9z7gv5ROdaEl0QCg76
	i1ZAApNkiJwxnaZvsa6QNf3IKjPXOTnkB9Y0lk0qW44ppgES0+tMvsDOkQNNHoFKdnZsmotfmbl
	qeKqX2O05lHSFqVEVqhZdGjhYI9rK2POXgDgkRqYbRzwN4ruZYEpwu6bwo2iIOoCbKdxh0nUOvD
	CgAxvCZpR15K3vMyvmeyWDTch4lRoRgwNkhpeBk24rTxxAdZkh3M7fPaq549BeHTCrZ9hYYfwUF
	yHcrWok5AfGMvyZVubGJb8KCZ1sUPlCyg6p4bNRAX6a6+7P+3vwJ+pkOBNLGuH0r5XIqLXMOytE
	bWFYJKkFxBcLUOvA==
X-Received: by 2002:a17:90b:164a:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b500a34654mr18285314a91.41.1796063619738; Mon, 30 Nov 2026
 10:33:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130002530.444258-1-xmei5@asu.edu> <okppdncjnhkdbi5ot3k2zyc3wp4stsfihdg4chmeati5ps6vlw@jz42qcowipwa>
In-Reply-To: <okppdncjnhkdbi5ot3k2zyc3wp4stsfihdg4chmeati5ps6vlw@jz42qcowipwa>
From: Xiang Mei <xmei5@asu.edu>
Date: Mon, 30 Nov 2026 11:33:28 -0700
X-Gm-Features: Aa3M54ofP2T5c4Ppp-Hfor00m6uNmiYInw_Nx80hzg_Sc2x9G4aybWUBot8fCeA
Message-ID: <CAPpSM+QoOuAPWADMjkc-gd931JGZKAr6T=k2jxrXbCSTJQ43aA@mail.gmail.com>
Subject: Re: [PATCH] udf: clear s_partitions when freeing the partition maps
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org, co+1911453fabc95dcf@bugs.sh, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you so much.

Xiang

On Mon, Nov 30, 2026 at 6:59=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Sun 29-11-26 17:25:30, Xiang Mei wrote:
> > udf_sb_free_partitions() frees and NULLs sbi->s_partmaps but leaves
> > sbi->s_partitions at its old count. udf_fill_super() retries
> > udf_load_vrs() at several block sizes without resetting the partition
> > state, so a crafted image can allocate the maps in one pass and fail,
> > then in a later pass make udf_load_sequence() free them before parsing
> > a reserve sequence that carries no Logical Volume Descriptor. The mount
> > then continues with s_partmaps =3D=3D NULL and a non-zero s_partitions,=
 the
> > "No partition found (2)" check passes, and the next statement
> > dereferences the NULL array (udf_load_partdesc() walks the same pair):
> >
> >   Oops: general protection fault, probably for non-canonical address ..=
.
> >   KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057=
]
> >   RIP: 0010:udf_fill_super (fs/udf/super.c:2383)
> >   Call Trace:
> >    get_tree_bdev_flags (fs/super.c:1821)
> >    vfs_get_tree (fs/super.c:1881)
> >    fc_mount (fs/namespace.c:1282)
> >    path_mount (fs/namespace.c:3910 fs/namespace.c:3986 fs/namespace.c:4=
337)
> >    __x64_sys_mount (fs/namespace.c:4350 fs/namespace.c:4563 ...)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   Kernel panic - not syncing: Fatal exception
> >
> > Reset s_partitions together with s_partmaps so the array and its count
> > are always released as a pair.
> >
> > Cc: stable@vger.kernel.org
> > Fixes: bff943af6fe3 ("udf: Fix memory leak when mounting")
> > Reported-by: co+1911453fabc95dcf@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
>
> Thanks. Added to my tree.
>
>                                                                 Honza
>
> > ---
> >  fs/udf/super.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/fs/udf/super.c b/fs/udf/super.c
> > index a81a8509524a..670b665880d6 100644
> > --- a/fs/udf/super.c
> > +++ b/fs/udf/super.c
> > @@ -380,6 +380,7 @@ static void udf_sb_free_partitions(struct super_blo=
ck *sb)
> >               udf_free_partition(&sbi->s_partmaps[i]);
> >       kfree(sbi->s_partmaps);
> >       sbi->s_partmaps =3D NULL;
> > +     sbi->s_partitions =3D 0;
> >  }
> >
> >  static int udf_show_options(struct seq_file *seq, struct dentry *root)
> > --
> > 2.43.0
> >
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
