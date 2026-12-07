Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625493;
	b=IL98ctqDlehok/x864cxZgIZU4y79laqrgd3nwg/FBJWbCUvWTIvVvNrKu1KXCM5+G8H
	 ssjv63739FI88YABhyPUCURwkm4jKqjFRH5yRiURXhYA0es1xRCOMG9NZDoNsvIaI/xX4
	 6bp84Eo14yoq4r1g7WU1geW6VcRL6fxcO+W+HOZeOGyxKLGAKzw3ozP2RR3eRUeH0iIR1
	 VUneYcICQTJ68Hr52QvLlvUB1qXBFWt4dGPsKhojcx3ppeoYTE1IsT089dI05K9Nl4eHk
	 AJcqAEmhyr9z6R7TsYGfM5o2H0ssO3TJueDShCAhg+ujB8GYIvp/hhg7CobBoYY6GFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625493;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dca76PT1FSSesLusKo7Uq4LelqAIJ1zbMUUw7mSlVY0=;
	b=ldhvmtnf6eN1LNgtZnpMFz+1mofLL3LJhXEwh8uGCyXJcxY+wcBxXs2lwiaxa1dr/TIW
	 mOhXh+xbntUIe6zcohtMxs2F2MfHT+QUQ3oXtTl2apkJWELBtDm2QUV4ScilCYD6EPPNa
	 8s/wqI5TWSB1irN+XCWwz22gwCNMapp7SPNTuAJhRbV4FGpvojDRBJvEM/95xhFxoyyVO
	 Jqsviv4/7J1HjKubB1RtyX3VEE2YihFPljC4IkcWYonk5AK4E3DPDN1zK2j4KEl5UxD3b
	 O1/tDiWEDDFW2pm2IlarFafopvXySsMwHf+lT5H3a4V7xG4gTGD5kdjPwxfFDYVlwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAQ6x9QL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09206606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAQ6x9QL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FDA91F00A1A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625492;
	bh=dca76PT1FSSesLusKo7Uq4LelqAIJ1zbMUUw7mSlVY0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=XAQ6x9QL2mMyYJGrMmqjSlI5lb2vmJAxbf2z4MCZKcgskX5Xp0EbbDqtWusgf58ub
	 Ud1bzM+13fFlQulEz5OOXXKKTVPMLIRZuaqolKDSCdtazcyYDTQNxFTTjz/70yzLjx
	 GG9mux89ef0lUWUAWbwGAWTFb96LGtPMZwyRH4coDQT++fGzpbgICI2ijarNCHa498
	 0JFYh+rqnPJSJz459/2KqJP1/8IaV2m9LEA8rbp78W1Ai67ukFUgKYdXMb9cwqiflG
	 29FbFyOmIexlL5czh4tMSrpAIO0gGEn53zYinjeRSRRKzTmgerzhoLpPERc167cNNU
	 P+nBPtvQaU3vw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5552e47aa3so89470666b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 22:38:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpYtgyL348uPJHkCOi6m8oenNxHOYukb/QstQ1r5anIMcCRQy5jg2uT2cAw/GIgP5ZdmuZbWRs/Kyl4Ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z81slsGSTGjHiHG6WM2VbJyhGvsdEO8vqmYLHp80EtVKlNtg2vX
	9sc7iFBRmclwBqEaKm6baBPQwW9K5Mwmil1Ml8FDKf2A+oUHDhkCrEvwkAQGx7xd0+sI2STZwmj
	u3FGm5nTheW41SIxsWp1JQuX6hI1KDeo=
X-Received: by 2002:a17:907:9485:b0:c55:4633:c1fe with SMTP id
 a640c23a62f3a-c554633c307mr231164166b.12.1796625491403; Sun, 06 Dec 2026
 22:38:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206155254.47001-1-dennylin0707@gmail.com> <20261206155254.47001-2-dennylin0707@gmail.com>
In-Reply-To: <20261206155254.47001-2-dennylin0707@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 15:37:58 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9hgV-OGFRQ1AcnpxtbVebEG7nz=yBXGqi__P9Zmnu4sA@mail.gmail.com>
X-Gm-Features: Aa3M54rIant_O1BXne9mIVQ4Z-mtlkOBC2Gf-YCIIGzpftY2aAnxI73BTzyTzzY
Message-ID: <CAKYAXd9hgV-OGFRQ1AcnpxtbVebEG7nz=yBXGqi__P9Zmnu4sA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] ksmbd: require read permission for FILE_EXECUTE in
 maximal access
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	hyc.lee@gmail.com, lsahlber@redhat.com, icb@fastmail.org, 
	linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:53=E2=80=AFAM Hungyu Lin <dennylin0707@gmail.com>=
 wrote:
>
> ksmbd_vfs_query_maximal_access() adds FILE_EXECUTE to the maximal
> access when the inode grants execute permission, whether or not it
> grants read permission.
>
> smb2_open() does not call inode_permission() for a MAXIMUM_ALLOWED open
> of a file that has no stored NT ACL, and smb2_create_open_flags() opens
> the file O_RDONLY when the access has no write bits. smb2_read() accepts
> FILE_READ_ATTRIBUTES and ksmbd_vfs_read() accepts FILE_EXECUTE, so a
> READ on that handle returns the file data.
>
> A client can therefore read a file on which the session user has only
> execute permission. A file owned by root with mode 0611 is opened with
> MAXIMUM_ALLOWED by uid 1000, the granted access is 0x001300a0, and READ
> returns the content. An open of the same file that asks for
> FILE_READ_DATA or for FILE_EXECUTE gets STATUS_ACCESS_DENIED.
>
> An open that asks for FILE_EXECUTE is opened O_RDONLY and needs read
> permission. Do the same for the maximal access and add FILE_EXECUTE for
> a file only when read permission is granted too, as smb_check_perm_dacl()
> does for a stored DACL. Directories are left alone: FILE_EXECUTE is
> FILE_TRAVERSE there, and a listing needs FILE_LIST_DIRECTORY.
>
> The MxAc create context reports the same maximal access, so it no
> longer has FILE_EXECUTE for such a file either.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Applied it with Ian's tag to #ksmbd-for-next.
Thanks!
