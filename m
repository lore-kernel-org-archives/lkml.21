Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513977;
	b=gUPiKKSIDwjMGTCYKfefvNc7bW2AH0Ymx9aH2CgbIc02V32MZcEy9u/HydkyKkgEvuS1
	 9HnLC2n2lYBNarrK2/2eG8tUhZ8Vowy7ir5nPxuxJlTW65Fcu14L7YdTE7XXnWtCsyY0M
	 54bU6JPeODB6ubEf7J4rmcHKv3hM9Shwmebzd16RD2a03fyXAwhgMHc+VZFImUDNYdeIc
	 YyMLm0Jf2KU2qBHpbYrl9/yjAqYG4Jq3NYRGIcgKoK54VwWe5LeP1zcigBg2ehpZM6u02
	 tVAFbTJLY6BhPkT+e9YcQdgEh+2iwKS59FOAqa49s/rWk6DidF8O7BUdnVJQjSc/2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
	b=hrB4t2H6bBWV8lxQGSDVgxZsd4jPEUIQ41Wei5wRfMCy1mu0CwAC5BkA923y2QHlOBvP
	 I6Bm7f32Oys+y+1kPkJmaJBP3LzRo35w00P4wkyyOK2MRxgBBSc1B7kgQcBG+mQ4gmbJX
	 FJBdqrarVuT+Pg26FVOHkLFJYxCzsPcedAqsp7hlZpNB0PmRb3AdhxQ01Lo5NK8sLCRTG
	 FT75zFTJzHZgc8t9gw4eBSnw4CTJotPFdWZe9fFcJKi5oNckDeLM41+Lv9EWV2dERq2F7
	 OXEt8IJSHqNbe+EiDSG5hQdwfLZBcdeFwJFqQeMFtkdamtg1azh2RV4v35fT+PBBdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExpo0KH;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3D0606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExpo0KH
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso18627935e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 15:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513974; x=1797118774; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=aExpo0KHnpzvD//gkUgMGh9JbSOYZTunIpf8D1Xtqet2zj936P1JRyLSlBOwhAiIGq
         rqhMurq2TCp43qLIqJLdb/bRtEf02Si049ce5e+KAAzCeYgZgtVGY0R4lptBeQb0sjTD
         O+q+mJFVGAGi1fWEYOPAaQGKgwN1coNJ/PJew2oFBd6s75eIfRZlUCrdNZ9cQfBTyxwd
         uEJN19XDAGY8gI0vOj+ndidphlB/adz1L02V2Z26Z69irrkTNJVY+IaU4Oy66oLY71Nw
         xZCciqLSX/J1k9A05NTXC17ennwR6D80XCPVa3DrW1yAYG1bRDR7KscguYABB4Le6Kn5
         5PqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513974; x=1797118774;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=Xam6x5VRsN9K3ugNZief5Tv10S0JKxt/ioML2eZpxMjyN2gYWPHaFmZ+kSHVZYQ4qX
         xj4Q4ocj+Zi60KfGQ5xeefwy+DEeaTzwIQIhi5NIeCvxbu8XTi0XVX8l8Nk4fs0fkHiy
         0p1K+X1r4zQ5fRx/gZKFqQV9AULVDJ29gXSI26yacVkBL0ckJ0UN3vzROdqhXEjaEYmh
         A7Ke9HX5hXg4YL+O3+Z6R1wnFQxGgimSAI1L1qVUWTXHPIT5mv0wWs+Sla74FjxGY/6F
         kzyy1Y4fV80g3pkjrOyPYAWvCu0PC/pAhtErUQGtrfyOOIIoolgkj6PsAcapaqY0+I5l
         6XUw==
X-Forwarded-Encrypted: i=1; AL+hErF8FuZurTwLB6VJfzJwwvPgi2B4tCJLBP+OtddUZhG3yHHUCfjp/eU9n86S0i8KVDFaHE9PZJhJGIOQ8KY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9apjhjuhLBofOoDwUdmMADkfGLTOvnhe6LuV6E6zKiIILFnwwd
	Al0iYXiNf4p1RnXiKiV/b9L75CXr4E8hIV4ckEdiLBFybCxBBDr+N1pv
X-Gm-Gg: AZFdTZfXG/Yk0shde5YQhq3X6qBhe2HCdjTsysWjD2akKtH4HpsEwDS2NPkQTahMS8O
	qM54yTvp9wvcx7mjbAgBy1btXm+ziJYeDuYDc67iEqqMdB0gCsSBXFF5b3qk5zdwjn0yZu2WPs6
	/JhuQHLj9r1GP4/9TwFa3JbjiJhEYn2nh0dZeoY9GbpoM4UDGeasZQrO/JUcatFNXnUWjOCpmwf
	fNNIuW89LL1Ne+Qf/EqrBg+7I5yoqw3AbBhwgb+1XizvIka/BSyVrED3zpigs15afc0avZHhckH
	H6PKkQrEL87tDb0regkhh5i9c4RRRBxxxeuJyz1PIOzFSP+YQbJD31Mt2Vh/OSLdZ/sdqdmPOq3
	WmThSszTAFgkWCDyYqCyacFldn6I18/g138/NaO+oy458yAQ/ZtP8pqJvUzu9Tgyi6/eloFS1nx
	AJiwfzII1HVwD9x6FrhC45LMC2joV3xfmJmPe7D+fNRLysNjfJROmBWW0FitFFxp1s80ujqDOmJ
	3CXqIm/PnkWlhhyCQxLtXtv4faq7eBwzTROUPnq8UPTmxPhKlOITRba30O5PIWYfwbvZbRa/it5
	/+0HP0YzxvVuyhfYKoMXlrCI4A==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr126003965e9.5.1796513974425;
        Sat, 05 Dec 2026 15:39:34 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm305683235e9.1.2026.12.05.15.39.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:39:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 00:39:32 +0100
Message-Id: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
In-Reply-To: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Move FILE_ATTR_SIZE_* constants from the user-facing
>> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>>
>> Move old flags preservation from vfs_fileattr_set() to a dedicated
>> helper in preparation for the addition of masks to the fileattr API.
>
> This is a combination of two very random unrelated things so no.
Fair.
> Please move the move of flags to the definition of VER1 unless
> you have a good reason otherwise.
Yeah, I did it like this because the robot suggested it and I thought it
was a fine since it's a preparatory patch.
(Moved the SIZE changes to the uapi patch now)

>
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 26 +++++++++++++++++---------
>>  include/linux/fileattr.h |  4 ++++
>>  include/uapi/linux/fs.h  |  3 ---
>>  3 files changed, 21 insertions(+), 12 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index cc1621d3b710..77e2f1bc22ad 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr=
 *fa,
>>         return 0;
>>  }
>>
>> +static void fileattr_set_preserve(struct file_kattr *fa,
>> +                                 const struct file_kattr *old_ma)
>> +{
>> +       if (fa->flags_valid) {
>> +               /* FS_IOC_SETFLAGS */
>> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
>> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> +       } else {
>> +               /* FS_IOC_FSSETXATTR or file_setattr */
>> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> +       }
>> +}
>> +
>
>
> Excellent way to make the code more readable and break into
Nice.
> understandable pieces but this non trivial helpers needs a comment to
> explain what it does, similar to the not trivial comment that you added
> above FSX_COMMON.
Ah yeah, makes sense.

Thanks,
koraynilay
>
> Thanks,
> Amir.
>
>>  /*
>>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values a=
nd reject
>>   * any invalid configurations.
>> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>>                 goto out;
>>
>>         /* initialize missing bits from old_ma */
>> -       if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -               fa->fsx_projid =3D old_ma.fsx_projid;
>> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -       } else {
>> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -       }
>> +       fileattr_set_preserve(fa, &old_ma);
>>
>>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>>         if (err)
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 79371aa93a61..d9e89e171f3e 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -3,6 +3,10 @@
>>  #ifndef _LINUX_FILEATTR_H
>>  #define _LINUX_FILEATTR_H
>>
>> +/* Version UAPI's struct file_attr based on size */
>> +#define FILE_ATTR_SIZE_VER0 24
>> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> +
>>  /*
>>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>>   * flavor. They must NOT include flags that are read-write via one API =
flavor
>> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
>> index a13c7b32a1bd..f77e2b929f6d 100644
>> --- a/include/uapi/linux/fs.h
>> +++ b/include/uapi/linux/fs.h
>> @@ -240,9 +240,6 @@ struct file_attr {
>>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>>  };
>>
>> -#define FILE_ATTR_SIZE_VER0 24
>> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> -
>>  /*
>>   * Flags for the fsx_xflags field
>>   */
>> --
>> 2.56.1.dirty
>>



--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSgtAAKCRDmj22qf5IG
XDYOAPkBPXI0PWeTIstR5LukrbDqlt1u4Y1wuWf91gALvX+/2wD/Qt29J/xGsQcS
k4UaLw2CA78FqEKISZiwpCtx1OGgBQA=
=1JoT
-----END PGP SIGNATURE-----

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc--
