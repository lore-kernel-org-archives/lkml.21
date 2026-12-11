Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961630;
	b=GMdhwxo0qsZl+qYhQbNKiTMvtsgG85sBKGF1d6nWMFy8Zz12CJCZZwPSq3DCAEY9oHra
	 A3ZOIjnYZvCdX1FU1DeV/c36/bFwEwa4nF2HpaZLiqI6v+eRW0s9RDF9EcY6gl+SRBWb7
	 qmTmXFwaYVwgmCRTyZSaBbAxWjnu2+VcZJ5feuCxDm1XhVdWb6CdKpmMEk3hXcmiE20uF
	 71CEi9yRzJrTXWuK49DRWo17rHIEsXy8H6TjnKEhMnpPZIYcx0CPUDW7e/THk1BjYcsTd
	 nxg1bYlVWo+nbmJsDz8OrUygNHUZDsL71WJWH3kIlxOypXSzp8kXVzWJ/DYEWQjYu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=8sjnb34UBO5gW4Hs290sP7D1fMCfbMCc9KJ1zZ6HNOo=;
	b=RyetIaOpn7Gp3XGcxhb5lxJr1z/AwM6m7582Cdti74cLwRnxW3pD9OFHalSLTIVSVkZu
	 PgATP4EO1AFqV9esMmFN+ZAW15u3JQ8FDHzeiuZCDhI9klxvQmpq/cyXULeq04IF93pWS
	 4uUMd8khtMmhWfx2WJ7L2Do0Bri2rYiYiwuJ/QGyb8mAwRdkgqmfyUveUufypjoVno78r
	 l3ax18vi3A4jLcLXtUSZDM4xU0pCaLN0UlWvUZ1NCjgXYXJ6gx583FUn2gDVnpHkIMdmq
	 m87mOEIhlUxrwLxauTlR7uEsCFxxnh49mJ4EU0bpXvoWdr4/cOwq3eweqSfvzPbqJ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9GFhonS;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F16E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F16E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9GFhonS
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so232862f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961628; x=1797566428; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8sjnb34UBO5gW4Hs290sP7D1fMCfbMCc9KJ1zZ6HNOo=;
        b=d9GFhonSCOdMMcrSks6f468fk/4JfDFj51+EP4lKYnngtiReFU18v1fE2/Feh1ebYm
         9lVyhxL/FV34mfvEKHVL3hDOnXUCt+wN2qY8xN7rcKupwn6aocbBmzpB8dCamWQpdO20
         xcqBv3BOO9B5oAz7sV471C9O7FHLPCg3AsQPaWHYEzB4fV6EQYOiNzMgu8WO8wYmsvC/
         m698NPIzXaeY+ex+MkO9t5R5bFAK22Ve+AX73FTLIMfmipzl6g7Y0qpW5gMsyqgPNSIb
         azcmcyS5i1VqBWOBJg9OAZXyG17x73NYU2iH0a+CEoiP4QtJG2TzUI5oKkPtEtV93CK5
         TjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961628; x=1797566428;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sjnb34UBO5gW4Hs290sP7D1fMCfbMCc9KJ1zZ6HNOo=;
        b=NI01jAftJyUp9+fNdLHQE3gfjKPxSLARXsiwrj8+ONC+9CFT6/1Oz6sB2/ZKjdATOI
         qGjetgkCU5mwrF5ZzZ1aU+3esLPzg0D0pEO9XleZr0cZtR5BXkAtLrn5tfV9YczceJY+
         bNX87d6Z8HlsB0cqZNyAShkxPaF6yWNWsuF0RDazcqIJB+dLwzQZDJXKJSRsCxDHhtww
         3/UpzOqRtViXwEOOjARfdDJ2WQdyT8wtHvAqAq27qXP7URnVBVUJ2U9gMm7MALqvbN6w
         WR9YoaS1khDSfGUrqtJadXC3cmuuGX1xNoxfdQTP8ygcuBXKj5bHBYMuGBrNpaKKT8I4
         FTgg==
X-Forwarded-Encrypted: i=1; AL+hErG90ZVNfdcqeKcuW8wZ2Htlg1KqTBLR0FbHdZRMzv3ZHvUZU6BU/dUl8Z0yQOXBVyZ+DTrYfAVzUlTMKsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWrPN3VaDaQBm/5LU0znL/kwG9VZUA/DFbUVm+2Krlfeg0rEd0
	3422qtQbB0HQkdPqXfyGxE9h/UibFuCv0rUfmZ8dk1SOf+byjIQhIPE6
X-Gm-Gg: AZFdTZdes4uQYo16G9bb8SkQH6POCi7vrDaPnlZtqxeDCwHL3XVc1ZMGnQW7k0kAlcE
	cc6tLaZbHdGzGLfV7fP6rwKKncPg6cIZH59jufxKQRZ+GipiV1Bal7mXtN38RTH02vsbynYY10/
	r2tV/u5CydLvLNc20Y2AJy1cHQj4dv5icWxAAxeVfNSOj5Qavast1TolTPQtjaQIqgmABZ0xpdv
	2xDhhugOYbYwYAaQgCjZbMBvhgT0NuEzpAZnMG2rcf3H+NnH8p6LPT7oLr5R40+BVDhNuP2q7uN
	wZ1Kuik4ROyG4eFIvEbO6c/H/X0KgQ8jIdUXGOyIRJ3lXU5uRNX6h6ceI/enCRatDh3i9PDnRO8
	FAP1hS/2Ur2Xcg9xSVGjeUVw5ATeaq9dmO6EkuauAbCxDHH2cAkhJa8xegiDUIMJgPmBCViTET2
	i9WltvZPTF6ektikd7z2VZOg1UP64s8g+pnG+Nk+RRpiIYt22CZweCd2wChi73mFBn/1Av352ER
	ETvRqunXI3LlWFDjXnCB69mq7SpijTb4h9Y8Wk7MOZQMCJBXo3/DJnwpPLq1vzdjoLFs20h/vWz
	td4nsxjM3cRET85memIWNY3aZFNBd8hDqZM=
X-Received: by 2002:adf:f2c8:0:b0:493:2eb8:e7fb with SMTP id ffacd0b85a97d-4e33fdafe9fmr1281650f8f.41.1796961627931;
        Thu, 10 Dec 2026 20:00:27 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b730asm2493964f8f.57.2026.12.10.20.00.22
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:00:27 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v6 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <axlx_D-Hr_k-mtzW@ashevche-desk.local>
Date: Fri, 11 Dec 2026 11:58:21 +0800
Cc: netdev@vger.kernel.org,
 "David S. Miller" <davem@davemloft.net>,
 David Laight <david.laight.linux@gmail.com>,
 Eric Dumazet <edumazet@google.com>,
 Elena Salomatkina <esalomatkina@ispras.ru>,
 Simon Horman <horms@kernel.org>,
 Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>,
 Jakub Kicinski <kuba@kernel.org>,
 linux-kernel@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>,
 Victor Nogueira <victor@mojatatu.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <5414C419-E4AA-4623-8F84-86E26EF7B005@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
 <20261209121301.66308-3-163wangjack@gmail.com>
 <axlx_D-Hr_k-mtzW@ashevche-desk.local>
To: andriy.shevchenko@linux.intel.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)

On Wed, 9 Dec 2026 17:21:32 +0200, Andy Shevchenko wrote:
> Not sure we need this detail in the commit message, the lore archive
> will keep it anyway even if it's in the comment block of the patch
> email.
Got it, next time I'll keep it in the cover letter.

> Is it very strict requirement to do this kind of indentation?
> One line reads better
>=20
> 		credits =3D q->credits + timediff_to_credits(now - =
q->last, idleslope);
>=20
> (yes, I know that it's slightly longer than 80).
Yep, one line reads better. I just wrapped it to stay within the =
80-column limit.

Thanks,
JW
