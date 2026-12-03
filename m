Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=GQvUfP/q/zO6FxK9sQpweaNg4OhLkxirv0PD8Bbxh5XT8jPVDIk68zLwfdpGP5Qrz2Hs
	 AKFtkoaC2x035PE9tfjMHsQe6KFS/sIYl3JJry0MsVAv99wOFzAihOwu5lkgtJIID2/Jg
	 jMgAY4prIth9Llnuv41N5O+f3Gt78cB/XK3x0daBl8UlgWuKVAhAbpDOkzcx81+i/dyFp
	 aplgNv6wMNko8txXFH8pRXOdwOCsJXN+JAVlxHFPhLia22FxnIuh1rnncvYrv6x6gO7kz
	 amGLrsTSnCSxMIHfilaa2P3ynr3NL/MyRnt9UepUBSLYN4JM4MlJml8MCmoZA+5l+BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=CX1bG1sNHHpSVQ26kut+7tbq3r2orczHm+oaFGopll8cTuKQD0NdeA8lOCKAbKp2uGR4
	 Mx7HA8E5U5kWpQCQDEX4SwY//zsyljGZ5OTXTF9z/kBH7OU/CG41WqELCZiZgoPwwy5dM
	 k6PWNnfauNIPOlt//oPGtCTBM7YnljVSLvU2hd3rx+RabRDTTGK/TvIoAbIfl3IxIRDsV
	 5cB+tc4ajEt52SQVCz5E/d6dgxUGlSxEB9NSZFZZujU3WMUy6Qj/I9Nn/HVwQXMaS/hF2
	 yUYGCebFf/wPcC149P4Fr6VdRg6yx4qXqAvwRhesv4Qj5d0lu8+TCVXNgvenNos0Ydw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5102606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5102606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so49682a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=kWV4g1AFQHzcBjY7BmFlhszJmUo1LFg6MI8bmdfz4df3U9EgEYUOlIHfvCQgafxnLX
         3JkFDldLVvHJUy3FMyn7+Vrb7HfbdBZY1r2Didghhqp3av9SPgIZwVpn8Cs/vg7hM8Y/
         vfeXsgVWMZtxPpv4YgiJliGOhtO6p2SdDFujActa1nM6SPdmbfAc+KlUp3+ilaIlP8yZ
         2yzKfLUrJTd1QWDQwRioRmOw40HXB+yIPQFznuwt7dCYbArHGbrhpSiM2/jMuVLDrJVD
         Xqjpi3MmQ+ZhefaSlkbMRSH8TOKZkCXbKctF5SPp8wsYvywn/tHCXIBKvM9lUbjXmtP4
         pEpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=zeOzceHc5Yr/WPFAdAAIprvKW1HPPIJgLauiPEo89uk=;
        b=hPVj3V8Ab4FfFjkLwRQ2hfPPI4f+LVT5lXit+f4ZIgp71tK06O6c1ns3YesGAsQHIu
         cWEzHVwB4SuIJOCtmTyYuGefEOF8+9IAhm+czqesY/3F4pVHfx3AJiqFtNLI1BzG0Xmi
         ckzRwehNrl1jPiZGnoN40GH6A4ZnuevAyfY6KYucuSgVAFgyZ26czxuMnebZG2SKVw9g
         yFJZj2wpGHhs73/26ZrzT4gD7HQSypg4zL4RBjGgIO7/8/nWxjtdUGLuPSey3S+hB5QW
         xsnf9blEgjwQc/OzrK5RaI0rBtirurN1InPY3gH3oDhSh+Vkzy1mB2FlCFrd2yqkg1Uv
         tBAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=J0E7nMB2S3KXGMfZZZ4r16LliKoE8fpyHoofW9OURQuqRygV3B0GccCkAGkKT3wfwf
         RIZYqIT/hswcdkn2kzcuBZd8yQUKwpGwxX+FZmyWp3oJvuHHgqHD8vUKzw84ic8fhrtX
         eTq8nyxVADh0MSNh+G2TaaBj17OUJglgoW+KJHMAuRebDwmGGWzr0SpOBcSfrZwraZsv
         /yKFsWKBbgy3qQUOIL0TQ7Hrd23PFQb5JKyda6fwWz7FNcNdfmSVvoBd/BmLGHjY1r8y
         l0UUC89v32f7uPZR5F3HLQCccL5tHf/JNYZoFz0L4Dt+P8KbkU7dPw2PxbdfCyeQFJkN
         fRlw==
X-Forwarded-Encrypted: i=1; AL+hErHMOeAMhFNv4nykL39BaQC2OUTyYaEP/qNcA5hFNE8tiwyrqlmO3lRed/fUF3IeAGeOfw/inBSzrXdB09A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SYzmP5GWWit6+utGSoubLwK7th34gDTJAFrDz7KAwXvOFn9ku
	WuXWwt9wD+o1KrhxqVH59oHPeAXqfazkUXAt242iynBjugMkR7soJouJ6JPWMsc+4yViqZF2uy+
	XY89aX4uvXK7IZEzr7WSWba0OQMm9rBo=
X-Gm-Gg: AZFdTZep1ogd1CIm7nbkahIcQLvyf1XXVjK2NFX6++VP5gQei5yhDWw9Ne0QYMryUhy
	uFAf8ONNOsUj8Uyrc5feyfN8TubDA7dVVbG20GnB7mf9Sc0oea63Y6yb7TO+++NrIBS2S0yzApX
	VXxwiENWA4OqMqUo+K8L3V5LwoHYWXNWlEK3+zpmX7TUEHq+s6MLZkFk/a+Aeu8H2ki+JKSJC4N
	5+wRvZuBDhvqOzjW/G4Otnk0c0aE5nSFLzw1LAHYIDMvqHd/VKwGwse7bhvQe4K+PEvQPlViCHU
	QxBQ57h3MCU6gYn4Lg6mrfkhA1GtUpj++AxLEq3eUIuQRe+Bv0tucmPY1M8tO35yOQ+RPbJSuAD
	HhtelJ6jwKOfVXKuqytK+Fmbb4oyi7Be39mK72ixb9VMCYtYoki60x8tux1Y4XSnpA4ceCg==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
