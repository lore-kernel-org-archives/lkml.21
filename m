Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134990;
	b=sPLbyLMbcuFqYfQMa8mirrUxMrO2TWpR5is9OvKr/o7fuSe+6HMaj6BhHlhiloD6Bfjv
	 MdJY6OPOvqIhKdajxZ+c6c+yuJar4R/f9XKebKXjNqN1iV9koQIlc0bLADZ/cktI3lykZ
	 ifBpcfMrYAGao6UIbnXaYZPdxrLAk/+hlDaCvUm8dApADH5bQC+hrsPaMMzek8JE3doDE
	 FTpczg0ccZY0+79x/p0mWdlgfAgkZYPmdUJ9vgDf+nYJQxYe2nqA+DqNtc+NrY5GKPqAE
	 sKk4i4+tNfN6XvhJIJtnm5kONFD8B4//XTKh2J18dGBt2IptnCxo3iHOKhH1W27MDWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
	b=r9zd0NLx8+r4uRuXaWl/+etbFwVrjfpQPc/AF3fjohhnWX0mGANjzWv6lSLJ4OnSlK2y
	 qZIypOl9Dj+0wQdany8p4BhtlSfWiCoCdrr5wWprqUXuucifTu3SCWPBeNW2desl2F1yP
	 45E5EjSoP3Bgk0xCIQw1ka5edzGd+jzDfWwlJyEFWZd6NVrP43a1Up6k0rHuVdCyeBQDR
	 VKznC3xTWOzD0oJTh7QDjG4+i1Pwt1DlighEHm5WwBsPeza7zS66rwOitfAL292hsPPam
	 TUIkHS1y4L14/2oT2vkONCwDg6gcB8dxqtZzJmQqHnN0P2qo90dZbDf2+1ww9KnMSqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqd0cNTe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EC0606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EC0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rqd0cNTe
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae3b5b1027so9860601fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:23:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134988; cv=none;
        d=google.com; s=arc-20260327;
        b=i1YAwTeShTxnIf10PKL8v/6occ2o2gkhfJ4cRLpKwnJfXtdtQoy4150msJQst6/m6K
         lTcHS6a0PUF3n4GyJx7NIBDzVLHS6JOKr3lraaZSZDXiAZi0UwerbuwmRIl9rkPIhF4f
         Q+CzIZC+BsVNKKoMXclEBN5+jAkCndwj9qmBWLUBpyW3AUwv5iEvmIJE853Sg1Fx2ew4
         jkmAuu20fdwWHnY4X25gAbPxp/JT5wmNIpMi1zUZ9OaGt0ZNJSLn325FGvrY2xMY6S6X
         AFGaIs4dyFYZPCFC08ZUndJYPi2NZfVUV4wruOAJDgpciZhI3PXljoTbl50Upnv0hb7N
         FkSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
        fh=iSjj1/Dw6N8nNu7oj9J/A50h7ruPvut2guYqLf5TRj0=;
        b=QhRLW4bqBkGTtZODbVvCiA4k7n276nQ71vBWtBGD0mT/5vYvpTitZEHh+N0b5F9xJI
         hdw5bIEYeCp+ItfsRDi0AKbpndMhZGz+VjYRDpx5uFblwA4x44B5ocMzEqtdRAf7ENEF
         cnJF24hHg5+eOTJZRG46uxHY7P0v+EJHWAzEIHLQvTUiFBDyEVMB/1mqM5x9VvyisVOC
         S4zA0PBLdITrmMgOfoHVypIsSCJ14oFPmgqfTpVo7PMHIbsQZleVvMoj7DbkYgN7asid
         qZs5Y1+6JezHrRpB/LdVHrhYKVN9N4ChouvH/KK1w+DaESReqRKKCV9hEb52xEUdWX8H
         nGOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796134988; x=1796739788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
        b=rqd0cNTe6eMJq4sQ5cRJsn6PFL1NL1ehlkZZbHe4tx70rhco7144doru4ZQFXQJ5Ik
         zHTXBstMpsqDVnumxV3htrnSDqTY+mfPShaO61Q/SFk3mos3fuwjFjHxj0BcIrXO1wHP
         0BuegTHfrbm7GFEq+EMDU7OHm45MGqVAKgjWRKZeq/KzkVNGBsuRKuad02vHyoOg3O28
         vYm78o63TTFRSnub7pDnc+xOODrLB0ZfonEI1sUGqnkKBty4KyuDcigcH1EM3Ia3Uaba
         SFl1tcLqQpJAav8AM54M+DoRKGDfa8ATqHZUHN0PwmKdpjWjuC7FydinTgvJPX19Tite
         QIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134988; x=1796739788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=250kl9Nhna2Nr4CqtBtmyEPf6yu6l/mO5+SaEg7FKtc=;
        b=15VzqgK8gf+sE2F/8MKM4K0ivXGPLWMYZGOIidNt0ESQ6mJcnf/QVgxs0NHWV81n/u
         kRLcZgPDw2xqI+VMIFWYhHZUOCqCBdG7UPFNGg1ptykGlWd3xlrTNn0PNXhFoI1eD0Bt
         gsJuXhhqd8G0BH3nreqRGU4bSul7DDFM7q1a7y1GaeBLMDKyFkQRVjYy3zvLt0ZyKvbd
         /oFYQjnCbwmyoPGO2H+B0NEFJGiZoe3SglPspAUo7eHNlVS3y2MGRA/w+R4Trc285Tno
         t8OH0p58+mTJyTb6YOL5Yx0WaZ+IZaAvoVnTo6FDT6p2aNFWJGDT2Kan2UmrVfRvSV6Y
         ALdA==
X-Forwarded-Encrypted: i=1; AL+hErHyN4Cs8McMNvPKeeZKKx51JMj7g0sNsbkxuBhi5wHDcL2KH3zK+zICH8Xq/jf3icqhAjB/bjg/2CkbBmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FDn3Bf8mHP88JWmdCXVLvbpMIMiAATT8XYo7AC5f5Q9nn5k8J
	qPpPklmo1n3ek8Yq5p489dtJCUhmAcB53bEmR6tqpDqFRihTo7+fIgdJfj+pkW93K1NmI81Dvox
	JwX4Oa+NdlMq/ZsbNNE6rovCqEiADVLaG6EJQ
X-Gm-Gg: AZFdTZe4ASIH0v8XK46l8C0RZtkPHLp1jqm84fDftUVsLqhVjkREKYGeCCo78V2A+Y6
	lf7vceLaYiXZuEU8p20Ni5qWHgNBhRTfJAQyB+SeXfjwWDFlyaTXkSP1rMx3BR1mdiadISl5YJ/
	kRCFnbH3RfJX6MuTlJ60ETjL0Qy/tIXiw9iZf9maaVttAe/UR5aNpQVOynUzd3uP7HEDVbLnJeJ
	FYDmPzLH/NAcvZ2BdCNy0j35QDjLtmqjyDcPgS8ZygM0BidsfGZ9XgEmJ0g3JTQPfq8avtRZ0uW
	xgcEOYUDcciQ2h2Hr9mNwriL7+8c5SnVm9t7ze5YZl+n08anWfhQh34lLzpbFKrbwZ7LsCOzXcG
	dWtYQEXdQE3TfW0HwZEeQ6WNzvp+08mBjdB34g1ZfmOi1xYjASnYzbDwOxlBJfwGUSVfd6dUEOB
	MLEqLXbpFqpyCi/gcAE4PcM6yU9iGui1SjeEvTCpzeZfVrNHOyxWASkocAqoXhppBFcEvKqG5TU
	OrtTxUJzXKkctPjtsgIfc0yEEh0rZdxPtqem3UtaeUcQFhSxVeqkM7eeYtr4NN3poOlkbijkeeG
	gKRi/l16I1T4eaYYIA==
X-Received: by 2002:a05:6512:6c3:b0:5c1:4a47:b86b with SMTP id
 2adb3069b0e04-5c1bc785b7amr13058441e87.3.1796134987870; Tue, 01 Dec 2026
 06:23:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121131618.909529-1-jfern@kernel.org> <DN9FXWVI8BZA.239XP1VOMW6YJ@garyguo.net>
In-Reply-To: <DN9FXWVI8BZA.239XP1VOMW6YJ@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 15:22:53 +0100
X-Gm-Features: Aa3M54oUS9zHRwM7-nbh440E5w27u5ME5A5moiiSqMUR-RmCDuKYfP17552KakA
Message-ID: <CANiq72ktP3udQxB9n4fqNqXDwAEQdgc9iwfMmo1S=rxKNSVzkg@mail.gmail.com>
Subject: Re: [PATCH] rust: rbtree: remove redundant comparison in find_best_match
To: Gary Guo <gary@garyguo.net>
Cc: Joel Fernandes <jfern@kernel.org>, linux-kernel@vger.kernel.org, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:46=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> Can you put an one line summary of the above as comment in the code?

+1, I also suggested adding a comment when I mentioned the patch to Alice.

Cheers,
Miguel
