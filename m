Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566353;
	b=fD5WIEjXalJ9G1UPOzmU8Ttt/e+bei0LxNYtG0B2rpfGF3vrP+WKZwTZAl3qspEyfr/d
	 CNHUzLSYvpNlJvrfrNK4OZ5bcHQTTs1z6WyYPLiaCI4aFG3H70DTW2z5K912ERNAXVBsd
	 0lvuq8CjNUBfMyyepn71OjvemKBvfGk2BQ87VMRnEkEJ7viCGAIJYRdNNo2w2jeQFGxiC
	 iWWJmP9o+7eMJw/3C/nwu9XW2ue8Wym5s3po5wB3dGBM9rG48O5OUAS+lEm35+BFZO095
	 9tob4rdsA//3D3SzjrZTJjp0NuSBs9X90z0LDebniB/8sCXsbF/KBw2yRp+wSqXSbtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=K5SNXrGOyq6+E68Q9yAVTLARM1YyBBnvgcJnFr/nJ8JHKXNv4YrphjAtGut6aUc+UzZ9
	 2FMdOCBYp1DqGEfEXnDeuiFlsKLkndk16ZpdCOJRZd2rWYrhEXZ2pyBYQSIFbaz4mPnnZ
	 z+1jHyJ1xymytfV3DK2tLcVj5sdedG/xDgdcE5FJPY1jdLm4DaVGs2ss5XIZQyS2GWfna
	 mUOUe/iP4d8xgR1BVOOV21Txsfd5hevihzaYCycUgm7zP2gwyzPzgVZTLjUnbbslXAGV0
	 hHLRe8ocZCpYpUE/Lqd5sZnPAUJbaoAJJFlTny7gMncnYWuydYU3DgC2YJ5jSU4JgjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3772C606A33E
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3772C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3019705a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=mbpN4f/NFdidCO1lz6c7L3ePPTMeETsPOGAtRi4HaQdpyQPP5SUJPF8CQNbms8erSi
         XTOGzCLeVkneHTI8T8Jm0O6smuFsyH1HJMTMq5+I809MPf8oqYDpiC3AMPrFBGpJDyQe
         fHd2xyFHF3ryV9mCopgBdarpZhULP/4/FGPT0FW+hPgisQiV+x4BhbLleeFMllZ1Ah07
         09HuTr/OGQt2aBl+f1C4F5G6bhnSZFgnRYFygu2rIVuXTdcoGm8z4xALbhZF1ZQx5vAK
         yMGjjhYndT9dr6CqX8kmvep3JTVh371m/i0AwIFA8Dhq43FLM8HMy5jQbOShlwFSbKAd
         E6ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=rJ1gm+XN/YDHYsTgVvS9imWg7Gyq/lb6fer3GGxueCk=;
        b=D8PoMYYTeUQRCQWu86BXfgbyO2PY5bYnTndEdmM5E8dIuDeq6D5ea6Cd30mkRrbM3x
         EgiGa60kZhCgJruIA9C2ZfacCvJykz8W8JXHpMZv8gMp1tovcD5clTknP2qMSSBL88He
         q7zFCuRT+HIs6wGKtu1H95wVSosw+f/KMM1InUwiRHJvWbp8EL94tyKffIy8RbG61X5x
         BIZ204SRxfagTEQn3GJeqGd1rjSwCGA/lm3zjlvKXoUm7CE9bWQ89g5/gM6kiaXWw/W2
         2Et8b7L8ZAtrgFg/cGs+EnwaM7QuUg8n/zRhgq0oZLOXxrbSF4Pj5WzIN/r12CO+15Co
         0c9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=vU7IhoOpBEl4WDhSjrcasj63ndr+82oofdp6P8mh+GRHy27AGUDf5xS6GuwznfM37/
         7lmZHEHDr6/hLLaMQHQsZxy/BeU4MDgQcpff4Rky7stYfWpAm/TTcs/RlZMyzFdlPyUy
         d//h+XmcQRSVlLboj7h6cx8faBzFh6rmpMWyD/eojjQeU/L4pvLeXZRszZse3ksClrc3
         24PqxXYENbuK5VAU0SQNH/V4vD9MJfQ6/Y8sVjutObmWqtj1ZyufjUCbYeCgBqG3/voi
         OSdD4ZwG9pmSCzotrhtD/Hq4iKEMTzs4RrVZRMEVnbZEJUNpdRA8Jcx4SqGZfi3LZH6u
         3xtg==
X-Forwarded-Encrypted: i=1; AL+hErG13F7luZgyMAN2EmgVvK7Gh1fj9r4G9/iEhXXx6ILHwx2m63W4++el9p7ovVFWJLdOtIInYcnFUZyVxrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEllylNoxVRFw4kNi51QCtVXKKSjw4Xwm6IPpurisUOyM/I7R8O
	QK7EqqeK9mCwxlmhIPXJfRiDP7ihtpW+hJgDgW6cuCsiweIeNvkKeQ9VKK64ZuVBrA+onsUZ0rz
	unP1c85j9QFmwXidYyURCyZ1wleRRTts=
X-Gm-Gg: AZFdTZeF96lmzDZCISJ4zN/m1anyxZqS3G+GZAjUGQsgucw+QOdJgHCvqGzXZqQXauk
	PsqPraZTvGXp0UVNoFRoK3zl2K6k9iIQoNEZE0NH1klODsq+scw0DImdX8+ka0S8blCEfjcTD9t
	9Hh4Z6aiM9fiI5XY2PEPQF6U0zkdaRWEobb5Eu2qWoVonnM1M4zW8S9f0+tNRO+WtwKIaf73dB1
	LBDQpN964WSc0mKANksvU9Sj59fFFZyJsEw0c4JvHuMNJgcdo/y8bTNpVUjM91wKB4xJNUI4Max
	qUg/VC2D6a7cDJ50nqT5n3aI2wJP/1X8nVnQm6I5vMwJpeAbRWJa0B8J22kJ2bK54emcRwPJM3U
	JHzyHL5KGuzRjen2F/l/Ap9bXf8JfeFtsW2grVdX7VE1Qsbf3+6hp1QlWvXnccq6y9/5nJQ==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
