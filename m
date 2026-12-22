Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797960557;
	b=sbZi4kYROmJZNTEObZJyK1TyxqamRlr1ILjZLJbt2gsY5ksd5DS0E/d7EpNA77S8Jr5u
	 Ee0px3PitAxCUdvjBQatz/HgK4aj0aRnQ6sYgyOhS6XJeLNJPCDSka236TPG4CeKdAjhV
	 YxPMNqGn4MXDezpj6/P6utpwBJOZ1mwCw4z8l+sOTHbxzWJXWH4gogqvoyh7o/JXtP/PC
	 wHSDhwTBt0Qxz3mOoQAKbJiUEh5jZiZ8x13UQG5a0p5uAisScqkOJPziUzVWMAHRd7i7T
	 yka8+tsFK6YgFax3GH34+mJoKbR441yeB2vc63FCf2/HVHLwUn9aJ3vO102G7W9+ElA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
	b=zOSKDU+Zl08Ua0pFEW15HUCIfhhy/K3KbCG5uWPBF+t0EpROLoeyBYf8Z+nE6mAuHZ4n
	 ONQ0fvaUidVOARB8/kWYTQvzsh6lYyWs8erl6KFK+EwaA188Y4H+ZT2SYzVlmoRqDJpVr
	 yOXTIVwzaxrt9mGUfhS+6/6YDG2HhDtsY+fVtUYT3D+EHk3wA2sEU4HfhKTZ514k9XG+M
	 ZtWMJv2iPkRPcpb89dvXV2uzhFVa0hr/P+86U/4dIfOXFu/74p/QHW3nIBroejLI+Olwb
	 Ws1qn+mwBYSsI7P7x/x1DZpzlbdBYkDfMyzV8KPzZ/waPuBnJJH8oiXjzfM/NGYAx9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYL36kvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.75
Received: from mail-lr2-f11.google.com (mail-lr2-f11.google.com [74.125.230.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24714606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24714606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYL36kvK
Received: by mail-lr2-f11.google.com with SMTP id 38308e7fff4ca-3bcfb148b82so5798291fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:29:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797960555; cv=none;
        d=google.com; s=arc-20260327;
        b=mE17sCO5JTJY92yb8ObB6ZVx+OCD0+UQEePueBJV+nM1M/XHayfSa7Qc+wBt3sUV/2
         5YapYRQ0ip/IY3pn9NmykM4K1v5s2MmSRSq49Wb8GH+MyeKneFdyYGal1ylRsJJqh94W
         JqCoQQUSQuY2vG6wbgUx/SmVZI4TRjy0a998Wcqsn/qUWBGSQ6/1Rn5DyXCW1xfOjKF9
         9BP+iZiq9vW+pc4z7IF1AxrKB04A6y7R6NtdO28Gz8GcC1JETpnfNP6e7WpR1EBA4apu
         izV1M3zWPxfBk7gmhR3KOzHx+R5+dIm6o3BQeH8aPykST0Dk3fOIgxsmZSDCuPnTtSP3
         cNTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
        fh=DdDEwq8oJ2KeFJcsBVtC7BQc57P2NDvCEywvbhz64Mc=;
        b=b+HuaDDj0i/UZqhVirZxiS6fT26NkBCemAkNCbJzNPyvqiefOFS/xU1IZUqm+60zSY
         3qNwlSgeeoBl1g1wlOSKb7Bf5CBeTMsRh7QF8sWm3DtfKDyFQA1+Si6rhm6uTmHBTSKx
         deIWn5CZpVpXqaKL6tfB2HBUA0nyVOehkWp9BHOXDxPJ0QYNN0XJTokUTyiDJTROhMbG
         Rp1iwL+PZxuV8/pQZCeBALkE15NqyZANTfLRF4axVQ2VFFsT35a7GG2YtPgZ9OVP7igw
         0N1oyybY7Eylim2HtMOcfd4/Ixo5TGVDXBOC9rUOM2UuDSpvnLOMR2UzYWNQWvFUsQ/c
         dIeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960555; x=1798565355; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
        b=uYL36kvKhwNsgKPTXHzp8Wx6YYWqduCxHNXaa6UnUWRXObXtgMFMzknN06OEQi4BT0
         XOKVs/FId5sUYqxln2pDIAY/xukqA9kh4+e31WfqpVAKPr74w4SOI3SnWQjgiFda6zCM
         nNbysXTFowDU9Db4QCkNZ7hc/uDVtaQUoFCLKY/bhqxIfqjxvSijEG39nO78Lgg1EgkC
         40GCef1yyHTgFHduNEBHMnbIHaL5/VoUC3aywmyOzKIWgaQHxtqSoUl5Js+mYlfJvNuA
         19Ga6EFKtWxxMyOgRxebB2pZyQCld87wv4c1gKnlmk4scU4fH1Qge2Eg4WieLTKgRKGi
         WBoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960555; x=1798565355;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/nZJr6cHqVNdkXqYWXvRLHbc6F/ABYsNydQrPV72gvE=;
        b=XV/CP1lT68EbwZpKPSkfY01neE+0+0EVvqVz8F8uRSWjkm+us2hb1BF8e7I+957hAJ
         cmv26UcbTvqrjmaSiYWpLlVEqj3jtKQVyl+pR+kXlPY60Fb2Vtv1Q2o+tZ/A8CGdRFDS
         ImSzMNVneKPFYXpPuowiMDbOMONvA6rYW8oAtufb7UPH5K0uevDkOZ0LqseAb7x6S8Hr
         85bnfp6y9+7LTGZ0IMsFNW4ZO+LJ4/ebkuVXA1I0YoXl7xbMxfcQKSnFad5vtvP/GqpH
         psa+65auPtmrvKp08layIJDiVVBoQDpsu84jT8/d9Ok8FzB77MPWJLApteR1WaDVTKXB
         /gWQ==
X-Forwarded-Encrypted: i=1; AL+hErGDjLPua9J+9nud+M4E3zHKB1b7T+QTKAv+ayWAEq4r4/uiJy3x20+CphKUoUrSOhMUvDVwS9wAWRdekj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5VURrnVkRh96j6X/E1avGK8xVmR9TOGpp2po47HnhJ1jzoFgT
	nVD/HV/uy6XB9PLweZctc8fAkPz0AzGnYoGzUu9hO0MAdF504ZwE7KtvCdNkjHdNTelQFDzGaHO
	GN644gb4KwFN0P65YplHXhALooghm1GlmmtIM39YZd0YS
X-Gm-Gg: AZFdTZew9O4E85UV9fVJZ322IQXvqYBLbFOeB1aNgy+5r5vZtmO2zxEb6SDYvp+zIlg
	LD4R38TuZIgbB8DPqbDxikMXjFG0dyGryiIrAJQh7hY/V2blBr3B+PfKez3A0I0hPUM/izpPzgR
	Em5vXC5gsycpltMWRKlC5RKHxRKG5A1tN22hHOdp3BKY6r/xLeXXAy7ls8as9RkBmu8T0ZZNJGB
	Al7oermdVfbeYjjILIjVi62Qo5uzdUxNqGej+4Yhl6m6NHSEahr7i7FK3SE5B5z46C3EZafesFi
	IIZVEEdkNnoV607XB+d3K3XZENICIJ79AWujhgAGkUv/y70xIMJjytYkoi5iyJxNM9yaEYcLGr5
	fPyD8ODjuceueMtmFWtM/0tGMBdb1W/cIxX0x1ufWOHIGQ41p5jUsvO35BWG5+kI2KZxzmuUFrL
	Fgw4QwtVQrxkrF8LN9QsZ5fSnoZ73L57kZ8ez4ivfxtZ2a
X-Received: by 2002:ac2:4bca:0:b0:5c5:3c5b:2a67 with SMTP id
 2adb3069b0e04-5c5a3d32400mr676022e87.52.1797960554928; Tue, 22 Dec 2026
 09:29:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222023407.41401-1-langerseth15@gmail.com> <20261222170241.GA3243299@ax162>
In-Reply-To: <20261222170241.GA3243299@ax162>
From: Seth <langerseth15@gmail.com>
Date: Tue, 22 Dec 2026 11:28:57 -0600
X-Gm-Features: Aa3M54r36ZXvtE9Mfu9HA9S9EXah2om-nEpvOVonfzIA2KPyE5S5FbT6MIdVsj0
Message-ID: <CAAY2dPnmPEUNg1kh5b=jDiDe+hEhwC-kraNekMLwTK+B18Dyyw@mail.gmail.com>
Subject: Re: [PATCH] kbuild: quote variable expansions in scripts/build-version
To: Nathan Chancellor <nathan@kernel.org>
Cc: nsc@kernel.org, masahiroy@kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Nathan,

> .version is fully controlled by this script, which
> ensures .version is always just a number.

That's a fair point. I viewed this patch as serving two
purposes: handling unexpected input and defensively quoting
the variable expansions. Together I thought they provided
enough value to justify the change.

Given that .version is controlled by the script, I understand
why this may not be worth changing in practice. I'll defer
to your judgement on that.

I'd be happy to look into documenting KBUILD_BUILD_VERSION
to help clarify the intended behavior.

Much appreciated,
Seth
