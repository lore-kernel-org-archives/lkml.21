Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266025;
	b=KShfuO9rSRBVuoSAqWbNgmT4HIAlUpdKNjcOIOP9EjFv0bDXAFRljHqRuInmSAF8d18e
	 0Qs8KIDlGhpQLO0/W0oAmcyUtZl/I1nUfcJJFUs5Ago7CQFlUlE2Zsk4DofkYn5Nf1JK7
	 vLvCX3PAfwQEw+aEViqwvdbkFfGyRqYlTETnF8qFxAdZl14ktBVPyO3LtQ85tjVagzw5l
	 ierqPzQvEc5k1LkrfdB2xfG0Yn8EaZInsbbTQIdegAQMxqvYEQikz7OFegcUY3dU7Vwo3
	 CrVcQ+4HrQrkyiI+55HiT5rrFiBAb7exSJFTAdJjENyT883elp7ZFPLUnsWIuCaXrcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266025;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=84tszUpafMX63TP89jpgpwTGgpaSFWbx58xxGF/qr7Q=;
	b=n9H8NnlhAWEvrxGhkKqxZlLbeQO/RQtDj+N+SkYhwocSyUxnuKSxCCrWvcjsfPuAkf6L
	 AEKj37n5SVA0P8VsYssYUKmaji+ZzVNPlWcsitgPdc4NhAcOzdhkrhj2rdGYHIcmm/EYN
	 Cbpmko6ivIJGZxUX3cA7Zw7pRLXU0ufVOQIfqycEi2dJJ3zP6DzUTOP2VF//38dWOS00h
	 5RvH5G0M7Eibmc1xZkxwiOtke+UF87tsY7VBn+mEboFX5OONJTWlmCAV07gz4boiTweDR
	 GFrrIfm29GJXVqco6pS3p2Uk323ewcjqtnftqHqVuTQp1R/im7jeyEJfiOzBZMhVomQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZlHSu8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D2B606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZlHSu8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8C41F0089F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796266024;
	bh=84tszUpafMX63TP89jpgpwTGgpaSFWbx58xxGF/qr7Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fZlHSu8fZLDWmoPWFbIf7lSXSxyhWbGkgVqOVBPm3+eTiPImxKtI9bBqoh6Ae3beM
	 9y7dft59Ky14g/Ggjj/z5I+rGQNPBRAS9EQX0qMHBSdjxE/sDd5rsICICWvOpJoHhH
	 TMBrj1vBFBGRA+vMr+FFKKcid2d6nknxPz6fBCbo2bpj3U1Ljc4mWcIbX4zQK6LxBT
	 dBqj9w/fXKmnzhX30AawEswt+tjgk3alBegp9qDSW8ok9HqEuLoZJvBIhFeaZoweJi
	 aj4UaA7x7dh4gEfHvGFSR7vKkbF80TspkdPBl5j670SgnVIIKGXHrqinb7lP7+OqJC
	 UnmvrHfOIYsCA==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50933bdf4bso96650766b.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:47:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5PcZsUdJoXWCpjAt5UV5eqLV9gi5KzRv4ZjpKyXmJXPGLoY0Xs1fCQ2lndxG3nmN/azTmH7DoLgM4epw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iVS/CyxCUeMgwN5qugcnTXTroqdar+Rcbbcp7E0fydMVy53hx
	0P5y0c0PmFQCtoO5niKX5f8XfmFPk08mmm1JSIjvA1TwAgehOkl+KiEdjhtzd7lDgql+v/T4ZQy
	Mqf2bCykO7DfhZ1XkW4isiFcBRwEDjHE=
X-Received: by 2002:a17:906:eecd:b0:c42:bc58:f21 with SMTP id
 a640c23a62f3a-c5248fddd95mr40800666b.15.1796266023320; Wed, 02 Dec 2026
 18:47:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796244426.git.metze@samba.org>
In-Reply-To: <cover.1796244426.git.metze@samba.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 11:46:50 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
X-Gm-Features: Aa3M54r9wW_JYWejymQoJa1MnR7qnB76RhYep6PIFagTu1MCFIJxiUbgWJyMZLw
Message-ID: <CAKYAXd9DscctwO9nE-GrcNC8NOH40j9aieFY0dhcvG6SguYaAA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] smb: smbdirect: don't use the iWarp port mapper
To: Stefan Metzmacher <metze@samba.org>
Cc: Paulo Alcantara <pc@manguebit.org>, Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:49=E2=80=AFAM Stefan Metzmacher <metze@samba.org> =
wrote:
>
> Hi Paulo, hi Namjae, hi Jason, hi Leon,
>
>   - "RDMA/cma: introduce rdma_set_iwpm()" lets the upper layer decide
>     whether the iWarp port mapper is used for an rdma_cm_id. If iwpmd
>     is running, every listening and connecting iWarp cm_id gets its
>     port mapped, and a connect asks the remote iwpmd for the mapped
>     port of the remote listener. For kernel users with a well known
>     port, like smbdirect with port 5445, that's more harmful than
>     helpful: if the iwpmd state on both sides doesn't match the actual
>     listeners, e.g. a listener created before iwpmd was started, the
>     connection goes to a mapped port nobody listens on, while it works
>     fine without iwpmd.
>
>   - smbdirect uses rdma_set_iwpm(false), so iWarp devices always listen
>     on and connect to the requested port 5445.
>
> Jason, Leon: the first patch is needed by the smbdirect change, so I'd
> like to take it through the smb tree with your Ack, if that's fine
> with you, like "RDMA/core: introduce rdma_restrict_node_type()" for
> v7.0.
Looks good to me.
I=E2=80=99ll take this series through the ksmbd tree once they have acked t=
he
first patch.
Thanks!
