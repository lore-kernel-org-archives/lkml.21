Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871891;
	b=VqjlqsUFLdHhtitAOexIE487wuxKFKaGJdPFFApjXFk03JCBNlta8wHWJG9qUzdccVTM
	 4d/FhK7bmj3jHd/FeS6Ifze1CJrWGM8f9VV03fRw1S8V+dS+skoohJ0ZKr/xDSoCXJvZR
	 lzg505lS/P2KoEhz0JJnQ1omJPwmEsRCqlMLupndJoVCnL85n1yEpcabMUizJieIYbrdL
	 iZAE8xu5zlaxCB5AgKt7pYgXXFhgQlE2NeP99ZZVeW3l5HbllpwWTEZ7Hwz3K36LiWoMM
	 dBWjPHT5xZh9/M60Aax3Lvz325iy2CHZS3SffWqx5PBLQ8bIc1TZziNd7iqKMQf151Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871891;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=8FFFyWGWBBBbesHvv7EFn0KMXB5rB3J+TL+DWLkGLv0=;
	b=hSkfj4wSW0r2VYeZMZsMcTGYcrmbh7yNedfeyNo/13jbOfsb1BMQXxcwf+1dXkh+FUEH
	 ii7bpMn3Rp7RLB6+Q7LXtiQSLmOb7jPnYPWnToM3LI2ig5fRdXcFy7OF2Xstuuyl/oGqr
	 LZBgCLGb7qjH8yTBkLMieIYuK92uX0itXijzuRFHMxZcNmInTlD1hBpl6WBr8Ydsl9Q++
	 qBnEZPFNbetmP71uCLss9MdD1ZPXzTteFss4IBPttzSyjXM+7eiLiKsDCrw9SPXaZgKiE
	 Og9wB+2Cvi7u/zRXwvlSWGdKCBIaAeNihzg8KoMeYuARgrQ+wdK21N1YqU2iRwj2xpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YnhEKwfu;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED558606A31D;
	Thu, 10 Dec 2026 03:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED558606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=YnhEKwfu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796871887;
	bh=8FFFyWGWBBBbesHvv7EFn0KMXB5rB3J+TL+DWLkGLv0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YnhEKwfurDd9WYGNF1DXhuneaauVZIQWRMSnctKbli/JFPifGA1j3I6cXcA1ExlrW
	 plF16i+4zoU4ON2j+1R2hDlB+3YgJJsuQHaDThRtQznjaPFEJPuVFjmqeBtiOgqdHl
	 8Dq6p37CRgc70Jhtvw1O4QT28usjElVsVrljcxux2/apIdZrbNhTiYoaeUxJj8zc3b
	 OJeNP241AaN+5ybHqxrhFyLxPC+OcVINjF/9Bt8Wlc1eD8vhjMxlSCSMkv1uIJGK3S
	 /3YfBPEGxMv7mBAv00Ih1EJrerh/0Lkh8VztlHVXli2ga9TEQ4C1lLrMtrENDdUczZ
	 SGA0wjP+dFmDg==
Received: from [192.168.12.105] (unknown [159.196.139.42])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 562D76029E;
	Thu, 10 Dec 2026 11:04:46 +0800 (AWST)
Message-ID: <90760d10a763b3223ba82f42ecf0c80f5a272d52.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: Reject duplicate wildcard-peer binds
From: Matt Johnston <matt@codeconstruct.com.au>
To: Jeremy Kerr <jk@codeconstruct.com.au>, Andrew Stellman
	 <bugs@stellman-greene.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski	 <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman	 <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 11:04:46 +0800
In-Reply-To: <0a30ef2b2f3058175f7ae8300af91d6a773bed26.camel@codeconstruct.com.au>
References: <20261202165000.49967-1-bugs@stellman-greene.com>
	 <0a30ef2b2f3058175f7ae8300af91d6a773bed26.camel@codeconstruct.com.au>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andrew,

On Fri, 2026-12-04 at 19:00 +0800, Jeremy Kerr wrote:
> Hi Andrew,
>=20
> > mctp_sk_hash() hashes an unconnected socket and one connected to
> > MCTP_ADDR_ANY into the same bucket, and mctp_lookup_bind_details()
> > matches both against any source EID. The duplicate check treats them
> > as different peers, so a second bind() with the same net, local EID
> > and type succeeds when only one socket is connected to ANY.
>=20
> OK, good find. connect(MCTP_ADDR_ANY) is a bit odd, perhaps we should
> disallow that entirely...

I'd be inclined to disallow it.=C2=A0It doesn't have any use, and wouldn't =
have
had reliable behaviour, as you've reported here.

Andrew would you be able to make that change instead?

Cheers,
Matt

>=20
> > diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
> > index aa22c0860712..39e966996c54 100644
> > --- a/net/mctp/af_mctp.c
> > +++ b/net/mctp/af_mctp.c
> > @@ -729,9 +729,8 @@ static int mctp_sk_hash(struct sock *sk)
> > =C2=A0		struct mctp_sock *mex =3D
> > =C2=A0			container_of(existing, struct mctp_sock, sk);
> > =C2=A0
> > -		bool same_peer =3D (mex->bind_peer_set && msk->bind_peer_set &&
> > -				=C2=A0 mex->bind_peer_addr =3D=3D msk->bind_peer_addr) ||
> > -				 (!mex->bind_peer_set && !msk->bind_peer_set);
> > +		bool same_peer =3D (mex->bind_peer_set ? mex->bind_peer_addr :
> > +				=C2=A0 MCTP_ADDR_ANY) =3D=3D remote;
>=20
> I think the logic of the change is sound, but might benefit from
> breaking it up so that we're not hiding the semantics of setting `remote`=
.
>=20
> How about something like:
>=20
>     mctp_eid_t ex_remote =3D mex->bind_peer_set ? mex->bind_peer_addr :
>                             MCTP_ADDR_ANY;
>=20
>     bool same_peer =3D ex_remote =3D=3D remote;
>=20
> Which then might make more sense to drop same_peer entirely:
>=20
> diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
> index 209a963112e3..145b8fb66f68 100644
> --- a/net/mctp/af_mctp.c
> +++ b/net/mctp/af_mctp.c
> @@ -728,13 +728,13 @@ static int mctp_sk_hash(struct sock *sk)
>         sk_for_each(existing, &net->mctp.binds[hash]) {
>                 struct mctp_sock *mex =3D
>                         container_of(existing, struct mctp_sock, sk);
> +               mctp_eid_t ex_remote =3D mex->bind_peer_set ?
> +                       mex->bind_peer_addr : MCTP_ADDR_ANY;
> =20
> -               bool same_peer =3D (mex->bind_peer_set && msk->bind_peer_=
set &&
> -                                 mex->bind_peer_addr =3D=3D msk->bind_pe=
er_addr) ||
> -                                (!mex->bind_peer_set && !msk->bind_peer_=
set);
> =20
>                 if (mex->bind_type =3D=3D msk->bind_type &&
> -                   mex->bind_local_addr =3D=3D msk->bind_local_addr && s=
ame_peer &&
> +                   mex->bind_local_addr =3D=3D msk->bind_local_addr &&
> +                   remote =3D=3D ex_remote &&
>                     mex->bind_net =3D=3D msk->bind_net) {
>                         rc =3D -EADDRINUSE;
>                         goto out;
>=20
> If that makes it any more clear?
>=20
> Cheers,
>=20
>=20
> Jeremy
