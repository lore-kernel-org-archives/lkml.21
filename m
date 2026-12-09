Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855553;
	b=NFG6QjTfmODl7lJPNFhCuYjTmKZr3f9eYsWNtig/bfcITsvq0OOc7vKl4bOLA9zBXDVv
	 xm2eIuRYaMRf6E7vnlI4JInnqM1+VvcOYsW+k1vLTW5XHBR5kBesNEYLD3VlUMTD97hDN
	 TqJ/rkUnNpCRofK1NTqIAuKU13kAMRhwQfN8RQ3E0go480zDOgG1MmBKfGGjqDj2SlmUN
	 DXr6r88Z8jgM6qhPeY+V7w71VecFKMALGdmsV09Nsxg4Pp4xtH0yKv76zgG30lRDmFBGz
	 +Yf2pJRmrI3vmGp/aaC27rAKZWSMNjF4lpJ4ZxvV3OQEXZR9lID3DoVkj/qFE6xFGrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855553;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Od3TtGRpBzBjyU3SLZ/L1UppiiYeM7PYtNvy80joBTc=;
	b=fni3Vyz2DuCTRMg0eV1veWvedbSH9pDKP8ps1PBgqFY6WLj/KL5Na5EoI1KascqwEoH7
	 uKfR81IALzdlYKsPcADVeihvpqw1g2kDotVbrtr+1ialKyslRojrhd8Le89k/ba/3c+zD
	 HS6mq9P15lAL2X5zm56ohtNLh2xbtQCpXECvyM5Z0lZj6nDu078glTV6v14vW4rFOdmyd
	 F0mASiZGvNwkQCG4536XhXtagPyh1K4pbfD/0i0HzTolkx9OAx5oym8tAt7XjaYomZss8
	 1LdK4OvRACOybcu7lcysY/4cP3yz8pACxZKK8NuFGKl0pN71deJdA2k9T/+pnzG90Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvt0R8M6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6E9606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvt0R8M6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42DAA1F00936
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796855553;
	bh=Od3TtGRpBzBjyU3SLZ/L1UppiiYeM7PYtNvy80joBTc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Wvt0R8M6ZHGU1kq7SD2a96M75+U/RZ/tuypm9Iw65U2mXPCC0uxVdInYNGCIaT+dX
	 ygk9XJLxbkRv8vsGG+HH42jYyyLcNU+djEMkASZDg8YTKQrRBPnk1pN55BebrUJxwv
	 tXRtvgZSYTNoCX1Zui9L39GrQNgR7G4bvU1mZlL7jKjtvyUSQ9jfnwa+0h+QnZRf/M
	 SCT6zCt6dLH2FTHey6NaZnJAKByjA8Pkm2tPaF/qXvKoL3n0iOhn590373RWlwcQ2t
	 lZ0kJNgkWRRG2UDXXUrkUR2okGkdvx/rRcQ5kaXHiYBo4U1Jbk9fM7LRNRTB5D5JLX
	 nkUE4AuAuaOOw==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5545be03b2so6329066b.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:32:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbWncNg2lvQ8xhvnAeZPm2PdorPTehrNRbHPFIU2h/9jOxHJQMOQqgHnbigI/Ve0TpMwIJTZTOQaxkypA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaY8OFIF9FY/8usXqVDYYJQoFUPCT+9g9llmpcDj6xK8oVnFi5
	jkisdBGCUk7A71sghRWHwFMM+ljai6GWPjbetmtbxpC6koZ5qhNMIbnDWg8lzp7WRkg1eKCR3OB
	LMbuXqq6nfqbZiUxagEWHwDarIkjrhb4=
X-Received: by 2002:a17:906:d1d0:b0:c55:8349:bceb with SMTP id
 a640c23a62f3a-c55960f5b77mr261261866b.12.1796855551981; Wed, 09 Dec 2026
 14:32:31 -0800 (PST)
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
In-Reply-To: <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 10 Dec 2026 07:32:18 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Oa3PYXaFOfaj8Z2UR8LY1AZTTSPJ68J4k6CrgkSva8A@mail.gmail.com>
X-Gm-Features: Aa3M54pyfsjWZ19g2mE2gBYEDrkYw7xvmCb6CKQeo14URoontCY_oDG7MsbsNHU
Message-ID: <CAKYAXd_Oa3PYXaFOfaj8Z2UR8LY1AZTTSPJ68J4k6CrgkSva8A@mail.gmail.com>
Subject: Re: [PATCH v4 0/14] smb: client: don't sleep through reconnects and umount
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, Eduard Zateev <hackerowskiy@gmail.com>, 
	Aurelien Aptel <aaptel@nvidia.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:06=E2=80=AFPM Stefan Metzmacher <metze@samba.org>=
 wrote:
>
> Hi Namjae,
Hi Metze,
>
> could you bring ksmbd-for-next up to v7.4-rc6? A rebase is as good
> as a merge of v7.4-rc6 for me, whatever you prefer.
Okay, Done.
>
> This series needs smbdirect_socket_set_status() from ksmbd-for-next
> and is based on the client fixes from cifs-fixes-7.4-rc6.
>
> ksmbd-for-next is still based on v7.4-rc4, so there's currently no
> public tree the series applies to completely: on ksmbd-for-next only
> patches 1-12 apply, patch 13 conflicts in SMB2_open() with
>
>    d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only file w=
ithout O_EXCL")
>
> That's also the reason Sashiko is not able to apply the patches,
> so there's no Sashiko review of this series yet.
>
> The following smbdirect series depend on the same combination, so
> having ksmbd-for-next on v7.4-rc6 would help for them as well.
I will send a PR for smbdirect patches(20) this weekend.
Thanks.
