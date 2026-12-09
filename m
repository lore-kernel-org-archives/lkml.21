Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855710;
	b=r1kTeY6W12/ETQPY5xHP8oIt9C7js8DWYxs1E56fxc9Msa/2P98Ey0Go/DKG014nnRp7
	 embd+CQf0usFRBetJG/kB157mb9eAy28SZ0DHrpi5P7WLgNTHhU7T43w8NJ6mOCHgE1qQ
	 j7dBtK3KIoNErQlsDLTsQQwCjig130cMQ6IRH3QudhbQKGOm97UwMBpvJE8e9v92NDcXz
	 V1s5CHiqwUWE1MjioGsEF8lc1oh04cFi1NF7wkgNkljUZCMoCWaMiDjxf79YBvMiWFPmL
	 5I0SR/SimDO9LN5Xeolp9Cs8d3qveZOP/ZJCUouOhrQUQeAP48QC6zN5erNH8ov2s0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855710;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tjlNfMSQAvdTh59HQvdRZYZUta1u4XleHTnT2pq/Lsw=;
	b=0KrxhkE9r0KEYY3VJ9/QuJJe5CXZLzOtTfgKDtilKEihtsB3otk4Xc0Pa9Tku3Y+Lksd
	 Qs8VynhpCrRuu+xBrHKDxtz0q79bLFsyamuM0yShrN93M9xB3eVdrValalciXmYA+G2fA
	 klD4Ds7IZ2BmDVt6r9dl+cpXgU4ZsIIzwUTgOgdnR8iRlmRVJ74C32NVv47gVWsvr3B4V
	 mfchiNUCU0NT+nTV2mj6BfYbwXJGT/2xcghugFEwQI460RXLGIGLx/MO7QOJnjGDYH8RJ
	 Ezm1KhWQFZaeZZj7XAbVMLy/sJ5WjEmzXd0DPGUKnAdJw0SxTAoUtMoRTjlvHT7qATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNo54L7W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADC4606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNo54L7W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D1C1F00A22
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855710;
	bh=tjlNfMSQAvdTh59HQvdRZYZUta1u4XleHTnT2pq/Lsw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eNo54L7WOp4qlWoZrKsrp6A7YpEI9l1177R6h8tmKUeV0utBk8jTV8VXzeCtKTTD6
	 beGTiUC0dTDD6ZRlnXR6CYaUSip2CPSOf/AJsaHK0R1sxIjqAFs1h1X6tMKxKBM140
	 qLNKCaWKtDSgtc52BTvqmaCfVZm0xFuzN0DB686cgKtBmwmgKOjhQd4saSTjMgDAJO
	 ZSWWpWmtDOdYz4qSS/c/kT+8L5zSNH/AqNCeQriqhslfqhZMS9eBFcObi1vaTN7zUD
	 NK14hBYCpaRg/maWNFGL4VNJgrLO0Si0DJDTwAvWUb2CLJzGX7RPECPs9Zw3OK88OG
	 8bkD5glKYzIBg==
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1972117a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:35:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7GClI0M6wEWK7KI0K6OtIFkfI2cc96YKoA7ErFTlr0rTsUCnf1ylZGXrXJhgeYs8Dz+WG2RB8r/TBNko=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMaFdHf3Ej00xWRXngi8TvmQ7TVwfP7FbjCg35raMINOUkRPVI
	WjdpXXWKln2es+OwLN9oUZj+x7XXnPvxEYVxLDI43eUvAzvSiSrH/sfJ9oNRRjwLtjBk82/kLEa
	zBMfQ/AMYiI0mVvtipTxQUpgmU5k1XuI=
X-Received: by 2002:a05:6402:2350:b0:6ba:85c8:9fd3 with SMTP id
 4fb4d7f45d1cf-6be65fd7fa8mr2865532a12.31.1796855709163; Wed, 09 Dec 2026
 14:35:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796819475.git.metze@samba.org> <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
 <7035825505d625368819e8238d6aa678@manguebit.org>
In-Reply-To: <7035825505d625368819e8238d6aa678@manguebit.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 10 Dec 2026 07:34:56 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_u=rGhKN_=joPHJNXafC+Of_tfh0+FgO66N8QfVpfgQg@mail.gmail.com>
X-Gm-Features: Aa3M54rgLbPZilH19VjL1zIE6URaSRTM28YBT-U8eKmy1aKgOYCzkarz7s61cy4
Message-ID: <CAKYAXd_u=rGhKN_=joPHJNXafC+Of_tfh0+FgO66N8QfVpfgQg@mail.gmail.com>
Subject: Re: [PATCH v4 0/14] smb: client: don't sleep through reconnects and umount
To: Paulo Alcantara <pc@manguebit.org>
Cc: Stefan Metzmacher <metze@samba.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, Eduard Zateev <hackerowskiy@gmail.com>, 
	Aurelien Aptel <aaptel@nvidia.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:51=E2=80=AFAM Paulo Alcantara <pc@manguebit.org> =
wrote:
>
> Hi metze,
>
> Stefan Metzmacher <metze@samba.org> writes:
>
> > This series needs smbdirect_socket_set_status() from ksmbd-for-next
> > and is based on the client fixes from cifs-fixes-7.4-rc6.
> >
> > ksmbd-for-next is still based on v7.4-rc4, so there's currently no
> > public tree the series applies to completely: on ksmbd-for-next only
> > patches 1-12 apply, patch 13 conflicts in SMB2_open() with
> >
> >    d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only file=
 without O_EXCL")
> >
> > That's also the reason Sashiko is not able to apply the patches,
> > so there's no Sashiko review of this series yet.
> >
> > The following smbdirect series depend on the same combination, so
> > having ksmbd-for-next on v7.4-rc6 would help for them as well.
>
> I don't think you need any of that.  linux-next already has all the
> commits you need for this series to work.
>
> You probably want to use the 'base-commit: ...' tags to tell sashiko
> where to apply your series on top and then perform the reviews.  AFAICT,
> it should work.
>
> Additionally, this series should go through #cifs-next with reviews from
> Namjae on the smbdirect patches.
I=E2=80=99ll review the smbdirect patches once Sashiko=E2=80=99s review is =
complete.
Thanks.
