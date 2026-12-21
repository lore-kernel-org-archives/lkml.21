Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797845281;
	b=K6gaKUjgVB0vgvAO7ttG5o91cRPYkGR4TMR6N0/QjSOQewLwsK2GbEEw9NYcc2Cg6lrC
	 ot7sRxx+g9t7TzqWy4O2SrZnDXkf8Q/xHtJIsombWOMn9sz+yAQuIuYhNoQPYIFsxsf8t
	 CYoahs0hs+ApV1B/qJ4yAvJKaD+co9NhOz3aKGFKlDblZ1KeX9WwRxWelk2Qe/u04KI4q
	 dNZh8I34hVX6okJQymSIMRyX29bwsSdUzea+BtkjOZv5stRCquPw4j7KA6qT7NMXCqly/
	 PV93om34Q3xdNv/97s18eADm1qd/tNVYB5/s9gTPnDrAvhfL5brfmVuOh/KvceHqNJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
	b=JLpabGlZpAt20NC98NRW8YteOC47jj5kYgBbvDc+/zqOK7TL+NUOXnLoZDd+s+bn4KEa
	 9S+1XtN5jP6rJrYVZbUEMnugaYiyO/0GstuIICqhP1D48qlXffupdRW/xjwi4klZtb4sA
	 O/0fBZWno09HhtJHKYpfGrawjI7UoqJ0WCdupV6HBP3X+VdygeTLoom4ruBJnSM4aEKdm
	 NH0vRV6ttSyV7ZL+x0ZP4eEAGlNL+xm6DZcVoobmVFmiYFzJN6Sp3GeezItPXJwR/Hv5U
	 tD+utBFjoksVa0I4F3WPGA91crjYi31T+4CJDaa/sjaSj/cITgzdWM73raGPc1c+I3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxheChDN;
	arc=fail smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B73606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B73606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxheChDN
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso5107046a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:28:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845280; cv=none;
        d=google.com; s=arc-20260327;
        b=gzkummwSC/GPA4THTd8kuD4KGH0Y4V8u3CPK8vwGprZRnRO3bgQnDQW1gKcpFss1+7
         MvPMH1XugFgXKPtkKVpNVd9j/3hlSwXSa7fp2vOfidrPM74z8GFUxRQxUYiPlJ/CagFV
         htYsHZpyCfK6HkLXXf6R3EJGHYHXUg/z0YjhcXydY2n71IzXo3EzKUar3dIVW2zA7E6V
         twTZSdIZoPXACTdBFKH76d812yNg+FHviLrbLVde2QfqS/mqnGvgM6BvphFr6l16OpZs
         n2PsmKysZ065V0gl1EcmFqnmkV5jMiSzRwTnU+z2aQkK278yMtPctlmRTsIUsuSeHHJ+
         k8MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        fh=kHPtG4Zh1LVEJVD+jWICot5mLcWkqVt2b90VKaX+s5A=;
        b=pCoUTj5NzqkngnjHWeJHEJ54UJYPhU9mCZFDjv1BP2+WWb0FGUHfyt6hHthtQQoCVh
         Ye0jG7BjHYUj9P2gGdPv7STyuDQrQYcSJO6z4A6z3qTmUX8Ie7xFMMvrv04Gi+dMd32K
         nYLgjFNqqi8ECQQ2HvC/XY5r+AK8wgXMw1h3y/DMRucMlzWwYYN7OurgocjnJm8KiTBc
         01u2JJaRs5Ap9RrQwGnWRD8JjZ157yeS9RcJeQHMc8rE1QjJPnfSxV8zrrDVaML0dmfn
         vSRK2npkhLTKLjtIrcuBbcLwxzAllj+aIWkIpvw7R3I4PKZpy1XJXZrg3c96as9sTM61
         n5+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845280; x=1798450080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        b=hxheChDNdzZsu9m1DiCRZCXnjrhQVg8vgKq5f5HBvX8Rdy3luA7ehDROs6z5zkDrz9
         BXVjJWUebw0epkeRHSP3a48HtxZb10pMLxArD7zkpk9BnYZ/G2msWVW8VtI09Hh7jocv
         TOoAI0mJdCZpLCisYu72t7g45wZs1Q3eCTCZw6q4Z66CLIvOnv81HixkHR12KNz8PTFH
         VC4kfMRbP8Q4BdOmfZ64QYwkTGf+PnuPuOeheJoXmcPBh/TsqPLEbQAxWQ8+OQNqkHHc
         g3k5hY/n9KTPtkKPsZXC6d7qsEGJHWoAovl2kD7Vb7NMKIznTaPmTAU3WVbqy+bfr/Cp
         zknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845280; x=1798450080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        b=yLZpz0++I7Pfk9yFjFYkvz4GC9CpmPTpiQY1fZKcBO8ga13PLkNGQYakbiXFC/kfty
         Q31BPruIJ+OfCah7eWhXUGCtViGdftw5+/PyaORZaZxKPuUCnYpqsyWF6OpaIigFFT4B
         Gfgk+WIx8s5T2csS0owy8O24520tUkjmzPit0DdmZJfi3R5pB8BeavxLjXaleUarmKPm
         pcT2cQFTZM76d2D5QBY+Dz6YO219w9Vmf3ZdAQxHq8+TRZPsUz9TB/VFAwVjqy/n2NrW
         QzrFr5ZSgXQIZgfg4jtWXs1n+d+ymygLHB8X/pPipdC66oK3f1dDGYnPo/37IVOMu4s7
         B6wg==
X-Forwarded-Encrypted: i=1; AL+hErGP4csvtT2vQXcZKs4Ug5IJvl+M/poB4kw16YBopWm3bK7PNxJ+Od9g+zL3P/hvVuFqtogo1aQKAmVVePs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCwQib6DG9n2i0Vl/so5uGvW0azRWppOzJil4fkowHkBqRE/BR
	+/LOwSagDq2PoPdNDsUPqA7AjRwMDoL7vfTrMPVN2naG9LJfb7Whp54EQ+2Q//TSBSmhsyM/QGq
	Jbuoff4lfdt99JKpwCQ4LN8lUns0NduY=
X-Gm-Gg: AZFdTZfJGqe6pTyXlLW9viv23p4Bha3rsedgslXQth7z7IH2aehTMULxbUAM8w6YnlV
	5p90+ftaITGpLhd3YBvTkhPAX1TRKiqD9rENTgfWqPbaB/gnxIx3SdRgbFwOyZ3vmH48GrJ15sn
	sYMi6aTbMFYeo139ySmWZe3GQcrfqrsvPXAzBHc4Qkj6iCEj7JslZSCy0wGAJDJmAbs8SH8YmJ8
	WLPkwk44/Cyv3WM0NmLAcghxjG+ue9/zG7OOguQB0xq3fXJAS4BrSYjCvImfK01+jz88e80KOSV
	a3qb70/WwdbAws5CrNrkQ22SE03xKB5cjxDPaj3lLhixfO8oK0uGO4Wnywr6aiuZZt0X+e4Cqp8
	3WHjOrfeuMvKF7eQNXJ2NiTQf/309JcFQFLP9Gp4DUljUsvVD5bK/S7wPAic6R36BsMkw1AGGRh
	jtZkpRAo2KEg9GvhM=
X-Received: by 2002:a05:6402:c4c3:10b0:6c8:7f3a:5a09 with SMTP id
 4fb4d7f45d1cf-6ce613e50e2mr2195013a12.1.1797845279499; Mon, 21 Dec 2026
 01:27:59 -0800 (PST)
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
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
 <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
 <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com> <ayi7OFqQVuUh2qcb@infradead.org>
In-Reply-To: <ayi7OFqQVuUh2qcb@infradead.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 21 Dec 2026 10:27:47 +0100
X-Gm-Features: Aa3M54piFoxEWV-PR9mQSzvo4KmsBlaLvCXEA8g75-x8THJFdEfZ_4Q1B-52ZXQ
Message-ID: <CAOQ4uxiJ98PWWdYXZCfXE-iPuCQ1x9h3RbE-ZN3Lksj-WP6vdA@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Christoph Hellwig <hch@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>, 
	Miklos Szeredi <miklos@szeredi.hu>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Chris Mason <mason@kernel.org>, Chengguang Xu <cgxu519@mykernel.net>, 
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:38=E2=80=AFAM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Sun, Dec 20, 2026 at 12:36:58AM +0100, Amir Goldstein wrote:
> > Unless I am missing something, if fs declares
> > SB_I_SYNCFS[_WRITES_ALL]_METADATA, then not only can fsync=3Dauto
> > safely select relaxed vs. on, but also for those fs, we do not need to =
track
> > inodes for metadata updates at all. right?
>
> Not sure for what level of "all metadata" you're aiming, but at least
> for xfs, the VFS inode dirty tracking is used for relatime (and nothing
> else).
>

Yeh, the naming of the flag is a bit of a challenge, but Josef's descriptio=
n
in the cover letter and in several patches explain that it is about all met=
adata
except for atime, which is why touch_atime() is always tracked.

Thanks,
Amir.
