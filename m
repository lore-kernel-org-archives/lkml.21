Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382056;
	b=dPXG0Y9+aYx4oWvaBBYh6XU3UlVmQugBw3yHZLtUg1QOznWf5qXfBq/hnvhwzJ12tVKt
	 ju/bY6a3gvvXiq2uRyXAfm7lxV8g1ZyhKR/DSH0qPJFnMXmkWLCAlNoh5d+bBKr0bcPJa
	 hJcxFLIDMm6lFkSyHxX2h4AHicgR/O+cr/mKJPFc9o6DuD//ZEztnxwqphos9RCr+7fV/
	 8j0UoIqqyUFPT3r8zTUsr5U6FhCxMHdYpk/SmHORrPq0+8qb1jQ0I48hcHCWYS2XWY1Ar
	 sZQroE/I2dMcqvC479RiLqAfIPejZkBElgfcJ3dTc2qy8lg2b+/Qo656HfoInJnHL2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382056;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=5+cOrI9SbNON+nFpmfzpi5lPPZs1teCK8IBLtAgU7XU=;
	b=v9L+UwPzy55S0ko3LNbYy8/lDjGwN4S7GTqRLJ6F+b3ZIK/4ObYmt8xmWOLF6VzrK654
	 TnkYa1mFMQkiYP37veo80vpplHgAVW6XvFhGF2vMsm8vi5bcvl/2bU0B39dC61/PuGcu2
	 dO6on9m51c/rCuuraNHFLiHfH4Oh+QwXx16WzkVC5/SGncO3YCvHj90d2YG/WCvKo4tyu
	 Cx69vA72TMb4S/IqNeTxkHc4RFHRmIeKkV2l/YD4eJTDYAbM870kurPKYIsglVLDIVxzh
	 e72ZJbwUTW6z5Ic+qfzUrZKOZ8cIpXNDoDxOFRULbW2jmZ/rrlTCtAu/Czf+yvicqIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NY2gx8t6;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F8A606A680;
	Fri,  4 Dec 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F8A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NY2gx8t6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796382051;
	bh=5+cOrI9SbNON+nFpmfzpi5lPPZs1teCK8IBLtAgU7XU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NY2gx8t6huLtjR5udTOmW+vI7ikQLlD+QeoSnxq3qK4jxWnYE/XOrBsJ8v7E2bfHF
	 1MxRsTk6uJSrxzbw474v1Nb4sj78RC3ma6wpVindI78RoF62+D8Tlu2D25FVRTCXlB
	 aMxGsEjnWhHDL28elezywQf0PNYLjf0ebpHo6f4IwP7mNaJufvnC1FvMd+uDn36USK
	 8XTkGS2Rxhs3F2jTiPK4iRXfmFuyGQLu5TYBrZ/Nnl3R7G62awRQyiC3sC4H3TfsyX
	 bYjfIsWmNy5JXorp8VkCW+3tAxSd+IVfgYizHP6belv0EL1CnS/F1eMMUPigYRf4a1
	 m5R6+dRxKKU/Q==
Received: from pecola.lan (unknown [159.196.93.152])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 35AAA60284;
	Fri,  4 Dec 2026 19:00:51 +0800 (AWST)
Message-ID: <0a30ef2b2f3058175f7ae8300af91d6a773bed26.camel@codeconstruct.com.au>
Subject: Re: [PATCH net] net: mctp: Reject duplicate wildcard-peer binds
From: Jeremy Kerr <jk@codeconstruct.com.au>
To: Andrew Stellman <bugs@stellman-greene.com>, Matt Johnston
	 <matt@codeconstruct.com.au>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski	 <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman	 <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 19:00:50 +0800
In-Reply-To: <20261202165000.49967-1-bugs@stellman-greene.com>
References: <20261202165000.49967-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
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

> mctp_sk_hash() hashes an unconnected socket and one connected to
> MCTP_ADDR_ANY into the same bucket, and mctp_lookup_bind_details()
> matches both against any source EID. The duplicate check treats them
> as different peers, so a second bind() with the same net, local EID
> and type succeeds when only one socket is connected to ANY.

OK, good find. connect(MCTP_ADDR_ANY) is a bit odd, perhaps we should
disallow that entirely...

> diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
> index aa22c0860712..39e966996c54 100644
> --- a/net/mctp/af_mctp.c
> +++ b/net/mctp/af_mctp.c
> @@ -729,9 +729,8 @@ static int mctp_sk_hash(struct sock *sk)
> =C2=A0		struct mctp_sock *mex =3D
> =C2=A0			container_of(existing, struct mctp_sock, sk);
> =C2=A0
> -		bool same_peer =3D (mex->bind_peer_set && msk->bind_peer_set &&
> -				=C2=A0 mex->bind_peer_addr =3D=3D msk->bind_peer_addr) ||
> -				 (!mex->bind_peer_set && !msk->bind_peer_set);
> +		bool same_peer =3D (mex->bind_peer_set ? mex->bind_peer_addr :
> +				=C2=A0 MCTP_ADDR_ANY) =3D=3D remote;

I think the logic of the change is sound, but might benefit from
breaking it up so that we're not hiding the semantics of setting `remote`.

How about something like:

    mctp_eid_t ex_remote =3D mex->bind_peer_set ? mex->bind_peer_addr :
                            MCTP_ADDR_ANY;

    bool same_peer =3D ex_remote =3D=3D remote;

Which then might make more sense to drop same_peer entirely:

diff --git a/net/mctp/af_mctp.c b/net/mctp/af_mctp.c
index 209a963112e3..145b8fb66f68 100644
--- a/net/mctp/af_mctp.c
+++ b/net/mctp/af_mctp.c
@@ -728,13 +728,13 @@ static int mctp_sk_hash(struct sock *sk)
        sk_for_each(existing, &net->mctp.binds[hash]) {
                struct mctp_sock *mex =3D
                        container_of(existing, struct mctp_sock, sk);
+               mctp_eid_t ex_remote =3D mex->bind_peer_set ?
+                       mex->bind_peer_addr : MCTP_ADDR_ANY;
=20
-               bool same_peer =3D (mex->bind_peer_set && msk->bind_peer_se=
t &&
-                                 mex->bind_peer_addr =3D=3D msk->bind_peer=
_addr) ||
-                                (!mex->bind_peer_set && !msk->bind_peer_se=
t);
=20
                if (mex->bind_type =3D=3D msk->bind_type &&
-                   mex->bind_local_addr =3D=3D msk->bind_local_addr && sam=
e_peer &&
+                   mex->bind_local_addr =3D=3D msk->bind_local_addr &&
+                   remote =3D=3D ex_remote &&
                    mex->bind_net =3D=3D msk->bind_net) {
                        rc =3D -EADDRINUSE;
                        goto out;

If that makes it any more clear?

Cheers,


Jeremy
