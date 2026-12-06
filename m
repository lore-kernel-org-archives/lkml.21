Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564966;
	b=PkCXAmSv8xveWWSNXDKTUThsl9Ol8VCCk1F2qL1Qb15e5KCOCcqehFwhmo14s7oxc3R/
	 TM3OpPHUTP7/LyVmpdfVa3DuGT7Vanm4b45hKdlmFfzE/PoJ4GQYIfflZ65GmqYBXQI2B
	 a9bRKrVrdpqXwXC0X08llAOTGc5+A9JgJAJDujLsHS0YjZzV9aRwL2vSZucgcXyE81OYr
	 0joma9b6hpefxHnC4nwpQh7DED0CwLOZ5BCawCWkOyDLYSsmGfDBNyMy4GLgDTElbZ9GC
	 xTvDbylCcN/MBD9N3pjoyJEdTagpSLF9bGeXw+gQgRf54xi5DAloS9ZOY/QejCgefyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=wsvl/On2KEEcrtU3kFh3sdbAUOn/oFf1/yiBKnIxFSMXDcgCyZg5peoe6FifdNHXjyiZ
	 2vM7uIpOPy1/xuh8M6Qy7/kjXkzq+sb+ga5VWdRQr9j736buTV9cnmUwGRykq+9ep01oL
	 tlX2Xg0xd9ABnQZ6oJJNdCY41ELEcksMgzw0LGlwAkEDkMmbPthfxtMV+LembU18gQUxn
	 IcXGzYrl18LkAkWr6ypdZye4fsyLZFX31wbsTMPEJ+vGp6xhbJMRa5CMb5cEtWuzp3sRD
	 NeR4gV/i93W/nHhZmHD5avDliwxyig8mToznMu+MHL7hrtHJAuPIZ6L4DZFJHMTDr5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C84606A680
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C84606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso3017285a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=AdPFgZM3enZzPQybmBvLG7f1JXqrWdvIw6c/5W1K0YAu5dOeeE3M3akRtXvQJp7WBb
         Meya2i29EEAj5g/BcN6UqEyWWLEKcXKy+ftB6AYeMC6LyGKlH01qz1L6I9xj4z/ARPXF
         p6s51OlMohV6qQBVjJ4gLB8L6CaI1fcMZVIPs6TEDCSvcKzJm2b4HxEk7/UVvjS72fDn
         Ju9hFWk/vTjPrC6s+/nR4sHdB6M7J/5gEI2r8XiDAApixmHOf6+v2gGJvRhorwO4Jxsr
         Z7J9nggyjH6USyWC76cv+Vk22nWT1V3YXmicH8rnOmwReUWCQVzSA9Ut76dqgMflXZHH
         p5JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=yfcIdWcSjIkRJ4F45Oz/VTbl14eVVCWQ+gVEwWR17n4=;
        b=kc3RPrmwj2GTOdw33p7bT0vaxGLHG3ogu1e/MvOCS9JEkLXkzYvAg9xi4i7q/CPHtB
         oK7zqH3x1sH47pvI8mtL4uVku26Iwx0YJqgvDGMfZ8SrCx8r+EY16mJEjWhRlN1seo4U
         FY7ACnF4gf9iT+nYZ4GV5z3IFA++EDd8LnLi1Q7aeXlXCrWaDzQdJjxec0mkh3giRzeE
         doTedzbdrX8BpuY5CQZPGgpkXPRjVJKg08dayHDC0GlqQ/RHZZ5yWwYzxK4DCbYl1DjN
         Ifvn6Ckg49bcheja3ptsjiPjFka+bn7Qsnn65BSZvFArpFUSxfQdsCMXlmb/0okWRyHU
         T01w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=um97GLWCP0fTI+jvK0w9je0WbmKHbCwCWaGQYtPTXJyL1H4UxRFLdOlKlp77w1CIRY
         5QxABJ8oq9GR4kGDymB5D+Oh/huwfFjqsHTe6dFFQGGd7uHsFReYdOdDnrwJslbW7c8c
         LVAO30l7eh2A+l+bCL2tejQNQ4zckzxCqzk3fOAybk8zYCdW6rCXUZQhNk0mA/oAog+R
         Sq8h41aAlzJjisV3UJ65AduaOVHHZFSDirkrfHQYp+wQF9OOSLyDxwjd6rTBWJYjl3wh
         oV9B0vVGVCW8qYnE18kK69/jMBJylza1FzRRixD/Rv42NS3b1qTBd3CyzQfpxqqF1T4O
         RI/w==
X-Forwarded-Encrypted: i=1; AL+hErEBr2jHYa8RTURdjCzq9wwLlbkMgqcB23q4dyN8IhOtke0HhsHDbEQWE+OvMciobIkWWoV1K0RXOCa/Tdg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFITgTEOd7daVyO1O9+TaYf3VwotQH7oJ5n3UcejyZgS5vrLRd7
	NYd6uR19ekLsiXIgO6iXDYHvIukK7gr1t7hs/u1NS/POTNmX4UWLn4tvymn76ESSXc7Sev9sOSs
	LrR0BMnglJY2s6AwyV8koTZSsPIftJM0=
X-Gm-Gg: AZFdTZetknc7uRG+xZo2hY2lsFeKwiUz6tPCNknHjSijoPEGqqSLI5ys5Z4IYevYAKE
	NSFmMxVpv6aQTXUHrPGu3KBnVM7OJkI8JTx7+cpG3mhxr1cD9Cs4/M5Bc3LeagVPnTsCAmR9FqR
	5TNlaNv4uKPK11jeSzqu/jnQN2nL2sLai1PCpKvS38eU5Kz2I57d1kCsWNHZnU3FhNULCCoF1F2
	fm4ABIAyyB07wVLJwKESUzjCVpwYfn31XgX8RjduxHBGNanZA1HdqJ1rX+PZMEqtRdKIAa/fG0a
	UbxTxsEQmF5vWTwuacjX/C6vSf+tQh23NsD7dn4l+SxbCnyPTXjosGTqjigEc++m2iv0UHM7mvS
	JHrsGUYBa6vs+OtPa/Q+F8mSByRxvLzfmofvwwjv1SGFZjPqhmrcWkv62pgzZ6VcxJuDmAQ==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
