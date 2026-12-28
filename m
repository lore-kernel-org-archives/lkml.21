Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443719;
	b=kHTKJSG0xWE0lxy3W0o+WmEd5B9C/ZJjfEB3jMVQQWr293FueeoiTmd0scddJV0W5GaG
	 7pXUCKZMzJuOeh/24nykygUlkb/xg+gntU5GKpZSNgUtgtdZwF+yfkrZ5G8fV35oYbfQj
	 wlsAUNaHn2fiErj3qUNYLKPw6/FtgCPCi9G1lbQr0YjbpW1Icl5JAGFuvwb0dFoJCVba/
	 hFchKADXEih+IPUN8DRcD6IJIhgIol9ye9eu3QSb66OMk34dAJ68LnTzC18sr2RyOi1dQ
	 9ph6Q4WHU7eKeKxLNbzTv2A3dkJMg1CY0iZi4VbMCJB1rcCAUWvo4iYRLcqgXYfg8VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
	b=S/hS47M/2CB06/3IBQ7CVtJT0rGap4dLkKwCNjKwdSfQvzG7Zmwj41zpPVn0zKcvQbiZ
	 NZ9AHm5spZvobPMgliu8WJpQKJ8PPdGyZuw2sKMa5FjY0eUlyrsRReE4DeevpyfOOmOR+
	 kcTdC9TePE3a9TdFwrGRaX4ZhCX631kPH178GPZcSWmlHxRhyyI2y/glopdpoZKS6EtMd
	 w2O2PxZpZhDGuVXS19j0e86v27IDlitpNb5XHKI27wnkSb6xgXx3GhmM8oYRXzPgraAB5
	 vofUk2XxA2zZYnZJ2XiWWOzBd8SVtEslqn/Cc4jXWSHjE3T4gTXIu9XJUkJK+IOc6Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195BC606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195BC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zK4F2d2A
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b90daf44d5so46758177b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798443718; cv=none;
        d=google.com; s=arc-20260327;
        b=mKk1lj+xD7+xoaU5ulmNnaSf5gQ4hPht9rDaE9x/xy749cIuUdwXmH+gwE1R1yDnvp
         UJwq0yNKtdOS25jdLSmBQqznjrZL5SgTbOgGd8u8uKD6iYFJJ4vOXpmPAu/Ehopkp222
         Z5PUchkE/wfMWSrhvCPD2ELgys+iN0O6+X8GR2uAEE6dzmpsKRzuwvPmFDCV/9IC1LdB
         TPYfKHW8O6j5G+Vx5hiZXZxyIpjqDyo5uV7pf4+rKw2RdnQzsU2lXRYOLSQQ88LA+cds
         aUJxI35gC7Vrsi/L0ERQbDGumJVG5B6jA5kdGXYp5hdYqWWK7OX/v2YnBRNic8ZB7OEp
         XxVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        fh=iRy5wh3fbXWy1L7UEjQjLs7MtMy+Ke6bogwFCCkSZNE=;
        b=eF5+2wGSU4C3FRILDQmsXvx7pwf/VCyqZUPSj4ZIt1DGlg/gu1Ei0+uc4JVRFSRkYf
         saFJ1bdm/XjIlZnCWsplhNWyX97eISoA2yAUwYNcDFG3wTDbN83+QNPf6as5syiA5vDN
         L0CjKYyqisPzA42LSnuT6TzhmHCbcsv79wdSMNVGJbpCsyov/Aol+oPhLFDomf1ZGq4g
         o4EtQ84uIj0pbeyhAx5210rJ3tScbk8Kq7WNMU7ZplaEvt6cBXUqRbfuHmyXfNASQmjr
         bN5+x0yqu1tPm0jCaFXglo6iyBB765eGZpNec5/D0TEx8oObpB2+fLYX+C7WMe2h1/Oz
         WA1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443718; x=1799048518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=zK4F2d2ATUejK9mQDIjHhrfLhkK6lv35WEb+FixNz1YRIBEHrx9cfrUBMiMysPvwsm
         wGmUYw9eLCgItghLYUWEjGs3efpWCb0dE8EI3ZYyDko25KusmIVfomWZZRhwT+ZMsbsc
         /Xu8xldvM7ZD8jZsLvFpsZ9RQm8SeM1122iwVyfTm9gQtvi7SymjG0PurKQRBlIltYkr
         xtXbV4i1PhgMuBl35Dm6D87drXNCQHt67wy3nidq1713Xm9QH5820a85M+0d2JHPJif9
         CMoT0zEcJ/Whtod/gBy5S3KrDincUL/gH2riESOo3nTsUJWC8fZ5vqYYWtUV0K+mDLxG
         sBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443718; x=1799048518;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlvWtkyM9ha+qbXZ7PUJeasKR8U8DfPf2NGFvTnDjUo=;
        b=xIQOHqpi6mFgtmSIUTH59RUvY4HahFeHpGSV4X2cS1M37JL7z/SGuYg+4M/CCQc9Qa
         tABtfSG5znQZyH4eoDSL00tTvmQE42yakXn19LFlh2yAnj2srMJfH1Cp51rZn5zSEuRP
         a6PcIv6dfOThK7/B77GMS5D54sDnXOhFyCZlkcwy7N2ekvPaJ7lqxcB4Lbw10ihgGRdA
         aY5L/fXOhnx8yXHU6aEuU8/H4hymsFkxn7EQv5KDAURFYYfdnlt6Jg2Zuz6fEQnwtzhn
         /aWor98JNroteKEuYC3JqOtf5+fwpm4/E/fChDWk1nJsYPmMDyA9fsaJeJPELb+aaPUr
         RYSg==
X-Forwarded-Encrypted: i=1; AL+hErFwG2iq0qMeIGVckKO/h0tn697kFAN5btqzycK7JpmBi/gbBf+byNi8WJUrU6DD0bs40eUt7eC6aeSjm3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9C0YR+0vZyVPaRXmtqf7TNg+GnygoDaLVP5+eAbD/Rr2n97ic
	GspWbXG9ZUvksE4cC/3l9quhu5p1e4gsdOi8xHYFtZMsJzem0ebx6H1sKhznSuKr8tDkxoyQxZL
	BN303uaGTC/+wASsTCDtVlHPvn5MMy/k=
X-Gm-Gg: AZFdTZflTsEfpTmc0pglM0ecnhYT7gXeeBemX5wFViAV1utzO+zYqCRNaOUiebu0J58
	I6Dt/5Zk/WyEwJgYmgv3s3lw7pF93tjX5Tvgx9G3hRVKGoKhT5iEH3hS+DpCHHXrTFmxZ2fIi3J
	kLsSJ3HESuUZDVOLwlRZeNyMHX7hckvE3CZE9Kjq21W4zsI4FIwEcKpiEp6wJIZefseehsToMPr
	UC+mxXv5+ftitmejrXbrG4ow2MZs/LfY6MrAT9TY1AJB+rJVTGV9gHb8r29cb1RC9kRFfDM3WkB
	aNy95KE7L0w0MuRa5HShOvQTMAlUgd0Bj7DIqmyCbvIyCbiRjLGr8VwwYFioc0Bri8gLFv4WbJZ
	moKEGxOVP5DknbsbBFDg449MOMI6MWDhAUypHWxIJfMdyAPx9BvvvXSRE9BkQOha3H4eoyAUX5Y
	doDiI3nWHA3iLXfeo=
X-Received: by 2002:a05:690c:d91:b0:8b9:4207:c0b7 with SMTP id
 00721157ae682-8b94207ceabmr27359367b3.62.1798443717992; Sun, 27 Dec 2026
 23:41:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <20261227103423.GA3890513@shredder>
In-Reply-To: <20261227103423.GA3890513@shredder>
From: Weiming Shi <bestswngs@gmail.com>
Date: Mon, 28 Dec 2026 15:41:21 +0800
X-Gm-Features: Aa3M54qaJR3rSeMER9qdqiXiD3qBjc7YDLpbeEKrogVk94OL9TVLihRlonqcDzI
Message-ID: <CANgPUi3aot=Y6=BaWFQsSBtHGy1QCMsdL=2FSf-paGGBH2Q2ww@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: Ido Schimmel <idosch@nvidia.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	bpf@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 6:34=E2=80=AFPM Ido Schimmel <idosch@nvidia.com> wr=
ote:
>
> On Sun, Dec 27, 2026 at 01:28:28AM -0800, Weiming Shi wrote:
>
> [...]
>
> > Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
> > NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
> > encryption encapsulation while rejecting excessive reservations at
> > device creation. Found with LLM-assisted review, reproduced on an
> > unmodified kernel in QEMU, and tested against netkit headroom/tailroom
> > reproducers and tools/testing/selftests/net selftests.
> >
> > Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}r=
oom")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ido Schimmel <idosch@nvidia.com>
>
> FTR, I suggested adding the limit. Whether 1KB is OK is up to Nik /
> Daniel. FWIW, it makes sense to me.
>
> > Reported-by: <co+388b6aaeaf83499b@bugs.sh>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Thanks for the suggestion and for reviewing the patch. I'll wait for Nikola=
y and
Daniel to weigh in on whether 1 KB is an appropriate limit.

Best,
Weiming Shi
