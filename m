Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160154;
	b=gKCP8kRFnnmA1AbBJOtBpjh/UDOFfoad9OylwT6/0eoJXlCubnaMN3jb384mx2I/7mnb
	 3+r9rm3BaO8I/EgPBpA0UFgsYGPoiuRy1HWIxB6Ifpv22c7sknuOY9yxET97T7kD+r2QN
	 6tEaYip4S8swlAP3Y9k3hWcPZTV0Tnpy29OuVWcE9o+alZBpFcvi98F/5dRNC77RUly9t
	 dnpf1N5cTmVq+RZv2p7DZeFisdyPBdYLVmhGDoXzdzBCLARgxcKprK97lKbXyYqRvoVjf
	 SChoQpgH0GNc/XfQigZK991EL38mLdlA3iKIDPprQR/gTg9G2AFKmwl/FiuWtzRFOMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=wL8rR9xqigwIGgId5x+gQPT1UNb5ag0dt6v8xvarAtI=;
	b=TedEEnAfbnupdMcghzR3yPSrpxkdCEo0sOvlrQ/kMZe8KoTHv+qLJzHqDakOGsy3/iW/
	 aLrcfttY55ifgPb3ygPBRiZJu0/vqIKxf2NwO0Je1P0KeNXQapCuLN0B4GKjj/ySkVOCZ
	 yoH7L05yMk1iU/IEChGUk9BAfyXtX6yuZ2dSK01lje5G/CQ+G4J5WJdAAkG+hPbWdscuf
	 3ZlGCZVmxinD/LeRVxNGKiBAblK5IAeSka3+tyrZ8WJpwpEHTbS7xhToZWtNXO6I/b8yF
	 eLIF1wYb4ege6MazQ8Evanxy/xgLb0e4MNDtaOT/0dLy7m/WwQwTEbZs9sEPNaH1MLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxjfmvCt;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DF8606A338
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DF8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxjfmvCt
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1231845f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160153; x=1796764953; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wL8rR9xqigwIGgId5x+gQPT1UNb5ag0dt6v8xvarAtI=;
        b=sxjfmvCtmC4iEILjwQQTfUZCsVtreyxsFh38CerFY4KyW2liYHRsbW1S1l4FlCYkFu
         2qCrG6eGvy+jg9KAVpy05ngIMEUtGmF0inwjmqFs0O1ci5ud9swzk+XC3t2XgC8s5fy5
         yoi6xPxr9gmOPmR4Y9i3+k7bA5OZPey/t/Pq01SROx5gqsr1pkx6cr247mmQHH6jIXh+
         nfVdBA0DOk/NC4DlJHZ6Kw6i+ekZCPelRqYYX8Z0OzmjRCbiXFTb8999+fd4o1NcLlrK
         4PJ6XDJsF2Gvw1lKscZkibOxJbEKEVmbM4w+xPmHR+6lOq7BhT+b4Kw5Ssi3CNhMV5Zq
         SvFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160153; x=1796764953;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wL8rR9xqigwIGgId5x+gQPT1UNb5ag0dt6v8xvarAtI=;
        b=pOhafg90wSMLub2FqHOWFjc2kEeB2GM5BS9E9h9kbrSvvMPbypAvZdw1/82FeH6GIF
         9onX76bbj93fuMF5qZ03dIWPsMCqAuM2t4Bxzix1G8AOCp3lyBlHMZSQDKZQqICqlrgw
         qkyY2J6rkFQ37wFhLi1khV+wIfDElRbxB7kTt5dNXocToGVJz4+plcfE5qyxj01Balog
         PzuQBL0jaKUBEodrf+KUwAn/Q7y4bmUvfRR+vxzbqHT/dvtY9UqkfcMzi5BzQiEif5tV
         a7LM65rFLzfNX9815SooRAHnaylWcQySq3C/KnjF8grxOdi2Z47p6vS1FIgb9s4+x96y
         sYMQ==
X-Forwarded-Encrypted: i=1; AL+hErHQeFfQna/Jd87oZHiC6FpIpFA9oy6MWSydG3x7kbzfcT6k+7kb0b+ZuzDTdyTJYRKwf/Gtvv91eye10WQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FY3dtMfx6ekcE+gS8HA2mndHCYJ7NGWf896PGVOtFfpIEA5q6
	b7f50p/hU4fewtERiVEtIn1ycg3QLPrp78b5v4TEobaZ1eGCjLZbd8u1
X-Gm-Gg: AZFdTZeQVcRQ5h4TTqR+wGqy55hoZAwTbGLKDndTSu/X2C2ED4A6VIdaSNeHngM6IXY
	WEh2xwQPbTvZG7xXsocxKkN+5wJg1rECTIdu8ijkOTqBC/XFV/c9arzfj0E0ZClVjV4FW0C/VB9
	VZbNNegb2ka2SbtJGeoXZNEQuRkA/j5YOIMVv1lL1LZDRcFbXeQ9gcChQPJ+VZ4+8Uj8s5xpSZ+
	vGGQOcj4ann2im7ylTZmUfG6D9sD6yZzK+DeBURmM+7vGknsvX/G0oimyg7lxDnGrMGAMtK/7EA
	fLHG8Qaa5LF/gey5dwxn+bW/E1g0jCNrk7usyADoSeg0AzykdarWYk4KCbAh7y+4rHpES6Rh8Ze
	ipRqFtznBfHzbRMqSnCW6wbfLIWNwn5uU0oXdUSAM5dsLLPbX7XGWbNl9rIaxgR4A5wK9aQ+2rI
	Jw4iWEo9PaBkBDCKo9E8Z+rmB0+l6RiEHji2z5WgfUON4JhmafNa/XCKexcC/T0Bhk2W8bd/xn7
	G4AwrYGhnMNAik6hd+6n6bpog1LoDDPCQ45FCTZbRFtF8Rg9WoUQsriE4aIJiEuwe6x7S1cky31
	hqCQq61nmtChs9qXK3mJZYsbFQ==
X-Received: by 2002:a05:6000:2501:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4ac45921a1cmr70287766f8f.18.1796160152326;
        Tue, 01 Dec 2026 13:22:32 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm74057335f8f.2.2026.12.01.13.22.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:22:31 -0800 (PST)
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
 boundary=a6e1a6523bdf7a6e2ec77ce4cfab5b9870610f2bb66618f0b9e2adfebe5a;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 01 Dec 2026 22:22:27 +0100
Message-Id: <DN9PMSAZQ7DK.3PE3GT5PUNR2S@gmail.com>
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
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
 <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
 <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
 <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
 <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
In-Reply-To: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>

--a6e1a6523bdf7a6e2ec77ce4cfab5b9870610f2bb66618f0b9e2adfebe5a
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Tue Dec 1, 2026 at 9:22 PM CET, Amir Goldstein wrote:
> On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
>> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.c=
om> wrote:
>> >>
>> > ...
>> >
>> >> > This is exactly what I was looking for.
>> >> > PROJID is only singled out in one place (here) when defining the ma=
cro
>> >> > and a comment above the macro explains why.
>> >> > From this point on the macro describes a trait, which has a very cl=
ear
>> >> > meaning, without mentioning any specific flag.
>> >> >
>> >> > Good job, bot ;)
>> >>
>> >> Yes, though, when trying to change the current code to use it, I'm no=
t
>> >> liking the name too much, since it seems like it's a subset of
>> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
>> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>> >>
>> >
>> > IDK, you can try _[GS]ET_MASK
>> > it's a more accurate description.
>>
>> (definition reminder:)
>>
>> /*
>>  * Writable xflags used to check and convert from masked request to unma=
sked
>>  * request.
>>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>>  * filesystems that support fsx_projid don't know about it (because
>>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>>  */
>
> If they don't know about it why don't we strip it?
> This comment does not explain this at all.
>
> Let me try:
> /*
>  * xflags that can be changed on a filesystem that does not support masks=
.
>  * The VFS converts a masked request to an FS_IOC_FSSETXATTR style reques=
t
>  * for such a filesystem, so these are the writable xflags of that interf=
ace.
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the projec=
t
>  * ID via fsx_projid.  A masked request selects a project ID change with
>  * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
>  */

Rewrote (the robot + edited by me) yours a little bit so it flows
better:

/*
 * Writable xflags for filesystems that don't support masks.
 * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lack=
s
 * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
 * Include FS_XFLAG_PROJID here so masked callers can use it to select proj=
ect
 * ID changes on unmasked filesystems.
 */
#define FSX_FSXATTR_SET_MASK \
	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)

>>
>>
>> Which of these do you think is better?
>>
>> FSX_FSXATTR_SET_MASK
>> FSX_SET_MASK
>> FSX_UNMASK_CONV_MASK
>> FSX_UNMASKED_SET_MASK
>> FSX_CONVERT_SET_MASK
>> FSX_COMPAT_SET_MASK
>
> FSX_FSXATTR_SET_MASK is ok.
> None of the other names make much sense to me.

Hmm, ok.

> You could consider FSX_FSXATTR_MODIFIABLE
> named after FS_FL_USER_MODIFIABLE.

Yeah that's basically the same as _SET_, so I'll keep _SET_.
What I don't like too much is the "FSXATTR", though since the project id
is part of fsxattr, in that case it kinda makes sense.

Thanks,
koraynilay

> I don't think it is better than _SET_MASK, but I could live with either.
>
> Thanks,
> Amir.



--a6e1a6523bdf7a6e2ec77ce4cfab5b9870610f2bb66618f0b9e2adfebe5a
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw86kwAKCRDmj22qf5IG
XDjsAQCwxS/p/HIKK3kV+uy7dRTo1KlKQV2AgZVovhh+zOZxSQD/ckr/Z8kZwkri
2e9R9tGoCv8JDhsjabQwjNFG59TdkQ0=
=MIWc
-----END PGP SIGNATURE-----

--a6e1a6523bdf7a6e2ec77ce4cfab5b9870610f2bb66618f0b9e2adfebe5a--
