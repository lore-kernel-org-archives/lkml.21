Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406356;
	b=wqniMMmuC+XdfNPilDlFT13N/Idv5ut2ZJyj+CPzpb6gEBQ7E2bJ1ieNPQ6zhViuHIyU
	 fDpFGjNrxU3fN834BlUVjK9JskWLaY9XF8qGGWN0uCuMQ9D09pnVcDunSwPXE3Wz6YPNL
	 NiFmxRiYgigD1ml9v0sOsqNM4k18ZXuZdyLOtucqn/p5O8ueSlPfy8512sMb1/HJ5mHpJ
	 39Ab2lWhHWSvyCiqyQ9Kwu+RnQcN+copJyy4r+NdOy27w9fu1IsHCxhNmgFcPhee5+nZj
	 wZFjTWBSrdkdMrYz5U+jXF02FHsUx9PmGsLvxlWzYfu+FMzGXxoci4EmHS5odn0YcUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
	b=XPyknE7B1SaIr8AYO8emYeaVMJClsoijyjDh79GZNB7B7gpdudUTVnXTvG5GeQfBW90t
	 4wBWF1ZE/a1x0ea8xx8QGTT44Rc2bRxqpjMHqd9lU5/uVBt/AImMCK+6ev9NMqHENdmT0
	 JzeFoU40l0NNIuctdvVkuvnDkqoDMoSdTEb0G83ERDeHmNEFVpjFgxEjWE/cxTKzBbjKm
	 aKyrVLKuSlZtKNjnpN+rqqzji8qlOnRGz+Zoh7msn5t4elE9PecnPJrcn6QJCUn2BtUVV
	 zR0C4UmPcYIzfPV3X6daqai1zV2TwwxeIxKGaKYQr1pPdgGfnGaD9dzxe3pKnRQkSjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hoqD/NZz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42387606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42387606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hoqD/NZz
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1562498c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:32:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406355; cv=none;
        d=google.com; s=arc-20260327;
        b=TN/11Kc5RqFMmEkygYcj+NW4lb4/vTvqTvZZqujU17VM8nxKwyjiS3GgLNGfa3PKTk
         AE39z9/AWnqS9+WTcZy2DrgiRnw8fsPybrqmtf680DkELmSJDygTze5t4Vlk8Ro++iFy
         mduxrR4+U8GdkBHtYXDW+7xXA+KTu4wDUQWGt1HLenwinyFW/bn2CEx/ikjku8EvHqlX
         qE2TBsJeAXDiZrJ7nckiCWOuK5fp7eghwTAKuzYMgqCJ7yGSkgBPaB8nhvI5Ki9xa2pg
         nzvxl8m5M9EIlQY3xygVe7B7NrP/qeBhhjpOtuUXf41pT6+NylhNua0KMsSkDIG9t/OX
         r77w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        fh=3EbgP91rnplE7emVpjmEkSBzZ4K1+jU+gbJ/2J4mPRk=;
        b=FSfE7gybGOeOMUd6Vty5nbDtHNk9DgyVNL8n6z9ayHZgdgkxyR/MvMBXD5sXpvq6dB
         cU+2J6oflkIkYhVQOkYUyfkqEsFKiQ+SFdHJQxtoCj7asxhVjuSF5Art9YpqCe8RuYbB
         lamqSIKxWByYX8g+i6bmmyQaPdUjaFLvTMFQK5z8BIW1GESYJG5ENewR2G0Y3El6yL+7
         BH8m/q4JBgZuolsKFAQCMoMHDMJtJv5yc3kHYi+LLpqYATZlLrKeAH7d2Ej800dKZLeY
         3foVskDVxvCIB5DRPH6/w9YQQZHGGk+9OCPtiL3DzAdvqFY921me0d6k6GY5O27PZY+m
         bN0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406355; x=1798011155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=hoqD/NZz2yFTXJ8Yfwq4GgT0s7YFPc/USZ2885mCAwhF/z3I0/SbL4YeqC7rqBO+76
         Q4ENz7Nh9GQRCGnP8twGhMdVJskAq+lN0lLUCJFxeUWVnp3HEgFbchlTJ3Alv59Dcgrh
         uVQkvPn1L5xcvC91iJwDaI1HHqb/d0urocUTvtO//GNNhd6z6Pm/NLmysKB2Bfi81tvw
         DJBljgSMITx9QPd84EUhTOFZCTFH5dqjnQyBVpx8cpcZGnNYi32KWwKAjbfW2HllE/xt
         jSHpz81Dcb8I3NTi79QkA6rJiyXQpZRAyKecpHC9qm/l05aYEZWJItJc3Wd2aJ5niDXO
         tyRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406355; x=1798011155;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=SKZBEd0ED0+Gt/0sZ04Z3DR2F6Rl5p5yCXCHWlivN9Q0tSGcmGHD0S3N2+GZPUj3o5
         beqFEKO1Y6l6gEZIxoUzWvHFuC83TpX2VNeGJOYcaeqbsPFltBFHmQqjM4HvHMtj2SyJ
         jG3SZmcf5/YYP07UEJCKkJidyILADHHmfLrh9etK6CLEteL0wDRcKwQ+AoD2Ghmhyiqe
         OyKNlz5VA7FiGeKRoqvQ0UJ9ei1st28MvMfBOPfoSHAEyIakpg0+6U1H3BwXccNDbQn5
         H4VvnifDlh7yckEKooBQIi8cNODZNmH07w2vcFUr0vBlQwajW9auodZOzkYiL7ACbiDO
         Kgrw==
X-Forwarded-Encrypted: i=1; AL+hErGPvyaEnYphba75Onqo4vEWopUgckfOGaWuXxn0r0VA6c23jna4xtbB4hMMNxrRn7pdgFj9htFPFPYmrWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoXAzEEpsmZqnUXKe/E8dN4bI6perTYxipABq+vxovwuOHgvqu
	kgro4jcrqyIth2NcvhTQpmZHnCa1RK1W8s6FvM+unbI/G5HIYCI+SlRAYFFwTReEMrAdZbLIjjm
	Qblj6xHY714ixu/HpB30Wr4UtQvPCES1J1xRmG3Ki
X-Gm-Gg: AZFdTZexStLnrGR5BHuQJgM691sSA/OTVB2DoOHL/PrWytY8sZxacWkYlsb1aGWCii7
	DQAHbgNAZu3c5J3u/HF1Y4UJScOwCIM+qHLnLJkS+FGdOIA5UO6GyzjrRK1xmYduUEKYHID9pqE
	lZjwlgbnjPDmac3mzM7PdAmc0vNc+jqG40AjcXieFhR30bvesMLJWmCKCsW2BIUGH6VSolnZxF1
	rwqTVsCzOTqHx/U9KZndhcXvBFQNT5mW5hAfchRBFt8ZxRJC3Gy4yJHxo4c2XgI7n18UvgWpOH/
	xTpSYlxOhygcUOWiePvovYBVnCht5WBip+LCu7XkMxxxEr6W/Yx2NaXguPCw8VjmMT89lMFiyVN
	9VRHayiAJwtIL7opUK8lj7ihDcqjq1p3ZNRR+GHUJ+mcCgj9b3o04wzxFwEYmplTAHejSeYVTNQ
	aczQ3zSIUZwLS3Gzcb2s148FXabLMC1YRfLZu429lGeqdQnCrWimQFBJAVh6gGNodD/elLBjr4J
	lBwBEd0MG3ljCtaBINrCi2QfBir
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1fd3:dece with SMTP id
 a92af1059eb24-1b857c0654dmr1970430c88.7.1797406354418; Tue, 15 Dec 2026
 23:32:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
 <axjS0mZGabl_AzvD@google.com> <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
In-Reply-To: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 23:32:23 -0800
X-Gm-Features: Aa3M54r7Fi_tUZio9TQO_MTdbJbKKE9ym2pLpqmEJ6Mq7VNc-ZfSYP433kR5eG8
Message-ID: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kalash Nainwal <kalash@nexthop.ai>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai> w=
rote:
>
> On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> >
> > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > compute_score() scores a listener bound to a device higher than an
> > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() retur=
n
> > > the SO_REUSEPORT pick of the first socket that beats the current best
> >
> > This has been raised multiple times, and I have local
> > patches to address this and related issues more cleanly,
> > so let me post that.
> >
>
> Thanks Kuniyuki, I am fine with that. Could you please add me to your
> patch threads so that I can locally test your patches in our local enviro=
nment?

Sorry, I noticed that I forgot to CC you just after sending the series.

Please check this.
https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com/T=
/#t
