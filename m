Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414000;
	b=sJtxtMY1+ZZEh5JwiRixJA8LL3FrT4bXH4RtifCIh7aMsOfh+pDK7b7EvYUnpDBsOL1C
	 UwP/2AjTMoU/kfkIQCGfXEHb++A4qp+tfSMMyZzWGEoS43YpYa28UrOALTm2jOuGsnzJu
	 fIiNDuixzi4wL2Fp1i51G95KL01xwfWhDYgTAl9Vm/hvGSX2X0ZlvoDFD2QcVNZeLOOnJ
	 T2Xpz8SCdY5ogfwl3gTx2Pp3FBCjLFE7fYln+pwLnUbDIh++y5gdTFD1WOq1WT4w6Zhpc
	 CZAWvYPwUI5uKC5XuVlh8vpfbd6GK/h+BVTeZyioUhhZZhiuFBid7ZG3LFF190Zzgww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
	b=UzWqlzzC+Gf+MIJmHsIlVgNeCiWa/300jpA3H0JjBeXOzS5tEbS0HquobZN8klw0yDAI
	 SVIjv/j2RaMBLjfmvEVEGax1ABqpXqVIBKRlvqmzb87CNa/96nt4jJG3qh0nLoQPJpmbX
	 5M3bG9X8/XAZ72tpGT3EyzFxTZmN7nWPqVS0BwVysWe8aNHGfHmP/1S/QVHUnD9bUvZS6
	 ECN9iuzJTWPSKEodb+/+AsYG2enDkaDDEvrbQMZuRqVQReoBvclnRHkO4+aLAmIMtNpr7
	 v2IztpqyFZeP0O7jNY3Nrps/wx7p3EaQCbXkGJT5LDL9F/6NUsld5NO/0JAmtoM/QTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J9CsW4SI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDA8606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDA8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J9CsW4SI
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so47025ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797413999; cv=none;
        d=google.com; s=arc-20260327;
        b=XSKRpRh5Q2jF0o0uXthhjBbQ5QXYYRi7D8RP/UMdc2dqd8L033ZrB56xH+MRgs8MJh
         jcU06TegQ4OKRDpQGomek1YOpyzU/CqoWIgVYZiCbzl1POZHqrmAd7w9rEDZhnWK3eh2
         DPVJQFPmDWIBcw2+92XjohYx6IIP6N77AgJyv8hFbr6qBfTL4X6dqHsWPmb/1d/wlB6D
         wOYg2Up1+Cc4C+gQxWsU0KlQWsJjXnjMnnUpojsRZmDAMd2HUdeGrAgMTxHSPEHf0E8B
         tVNC4UVf9UvgooSYZJeMPLBHUtrXYC25C+ngave0n6SkzwgCYa/NOzSFsg6tqH+jIbuE
         BvDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        fh=pSLFLO7EOAb+RvrYcw9yRJW+/k3NwGCqnQONuM3k7So=;
        b=DtDV7MKK4ILkias6C470VfZRgG7Ib7cIFLXUIjnTtrwTJ6wIIl0hG9yxCiH0SrReOT
         nahzJ6PXq+cIbLUqMs+UveacB/jp6dxt9VBReqOXsTmevtGdVh+lgc4zI9ixnpmUNEOx
         obq6yjhlNzjOfUn0mk4YthIui8XT3ULif86KB//KQmC5x2S+k+ZcQPaLTOvTVrLcEaFm
         iscKH3ukQvneb8ZBtBopdZbZRXIBLzIjagyjiIKUac6RlEhiNJdN5MQ1sudA0bcqnQI7
         M+n16ewN5gTIWfn8tYFZzT+wLEUQTWMPX/B7luhF0gZ30/XgQo3azmhTmUZ/OJaJcKH7
         9tjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797413999; x=1798018799; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        b=J9CsW4SIzrGNBhEA7l/MJEWmMa3pvYinerLGnnIUgFHTEMytmoQlRDeU9RTaBqAboH
         AYmG01M71wvNPgCVTQnBKJ+6XwLwPb6wcpM1l3mLou4WVTxdlxU8bCU2pJRlOEgIg52K
         r41SYLE9ahRKHUeOPDL7UscaVKbAw/c5Lctb/3RazJTm7o2ig7usPTyOtTAWziP31v9g
         t+magAyDuldKS4KfPc8oHBJzm0hlX6qcJd8VLdu+4TBdZ85v3rWG0QabGGGzevjX8/Z9
         uDUjX6ZPry7fH2jnl27E2FVtlzacQ3pMGRXQgm0GRdnbUL/CGLurS5VM5VH4axWnX22T
         uvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413999; x=1798018799;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        b=qBhZxyRYsnWv2e0IXY1oRzORrEcLT0Ml+9SoJOVpdmbmu/+LDX8ZpKrf2KiNstG+Fm
         NqOYbuI0K1c92VwIi6CFYbZ43pMXWQoFcTLWCs0R29WFWors/0dlzZl8NGjJ3Aqahah3
         +xHKzfPIX3qEV9c/KJ86aMBj114N9rlbPXkJmeX8Qa8gCla//Ux/yVdCVzGfmVFXtaDW
         XVi7zIzJybxDMTElI4AVdHUpGQPfaPHFgdEp7wrfC5ZwVfZdURUt9njEFzyZZ5KJ6s0e
         PfACAkEhdHeX1O3roovvZTH9+xwuTlKcpncfTV9OO3v230Ui/HUh/M+wrGdd7SzqM64i
         OfLQ==
X-Forwarded-Encrypted: i=1; AL+hErE6sRzRy0Ua/zUgjgAScy21gH8l+0HjjjKUkE8tICmgohD8OVLZJ1c713R8EFWHJQV7x0IIFBEpb6tvcxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3bnxZdCnUA6fwuhEEvknXwa3HiZu3Tcu6jLOpMLicOSc3mQjb
	osOcEajnrAbvy0reuniZsfsC6OzUc6yAItDP7x7XeM3JpH9UQQkDmoxh9xMeeQCSxoxk9yS+kYX
	lgBOlC/0Ra0YqBeYdRE2BS1VCClKhuJIPgX44FAf/
X-Gm-Gg: AZFdTZfEwTMWuXuVlg/5i6WfsLSB3wCgEFi8i2uuFjSz2ZZPQ4rHB9vFmmcqy5s3y2r
	hgC3yiHM2jAh0Wgl24rhQnZEWQToWroG+/VUR7RT9auLG7r1mZe7UcpEUoQh0mNK/B1xWknQNia
	WWxohMwdUGQsY5DgMW5za1p9WKnEpo5tG/U2f/RdNUve/YB1pE5IY4+N8yyE9LnjSSdHNcg+TmU
	nBekOUruIlN9xAhRSBGUA9gfForzkSJMhnpUujHK3ApxfE9T8mBj2gKE9zjaFftVgPgUz9nTFt3
	uQYAifCdV5/ZfqVQs9fiekpfSurI2xR/Q1Dq+waMnX2DZga3M33bs7wRN604jt9PoMbbPUowTm2
	Qsb3sk1nD5ukH3PnDXzIiSwI7uQvhc/39TelVG2yZYIt2kxOi9oZUqfZwCwvf/ETDyEZHalhQP4
	pQ/0S7qtDi7L5VZElF
X-Received: by 2002:a17:902:c942:b0:2f1:b893:6697 with SMTP id
 d9443c01a7336-2f5206a11e5mr2232895ad.22.1797413999036; Wed, 16 Dec 2026
 01:39:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-8-stani@google.com>
 <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
In-Reply-To: <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:39:47 -0500
X-Gm-Features: Aa3M54qlSj07sMOSVBR45rLizYNO1WAgu8ooARcXO0YPIzL-EOu0jfDRXrGF7tE
Message-ID: <CAMGmCKcrgigM83HpKFm2E=EO0V2Z5Ae2W-Sz-Q3Ok_wX-CYq7w@mail.gmail.com>
Subject: Re: [PATCH iwl-next 07/15] idpf: psp: add support for fips compliance status
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 3:40 PM EST, Daniel Zahka wrote:
> You should think about exposing this with a netlink uapi instead of
> making userspace parse it from dmesg. Maybe PSP dev-get.
>
> I would also suggest moving this to a series after the PSP
> implementation. It doesn't make sense to have the PSP driver API
> implemented over the span of two separate series when stuff like this is
> in between.

Agreed on both. The patch is dropped from v2. I'll send it in a series
after the PSP support, reworked to report the status over netlink.

For the uapi I have PSP dev-get in mind too. The device returns the
CMVP certificate numbers of the modules which implement the crypto
offload (none if it isn't validated), and the list doesn't change while
the PSP device is registered. So a nested attribute of the dev
attribute set, filled from struct psp_dev_caps:

  -
    name: fips-certs
    type: nest
    nested-attributes: fips-certs
  ...
  -
    name: fips-certs
    attributes:
      -
        name: cmvp-cert
        type: u32
        multi-attr: true

absent for the devices which don't report their validation, an empty
nest for a device which reports that it isn't validated. It would show
up in dev-get and in the dev-add/dev-change notifications, without a
new op. Does that look reasonable, or would you prefer a plain boolean,
or a separate op?

Thanks,
Stan
