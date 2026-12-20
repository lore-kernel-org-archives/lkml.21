Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751541;
	b=29KKEqRbmgmwYu1yBFpz9ME5rXCLM73KvwSLL0FXayIa8vNyi8ZDudb98eqhOB5Ftla/
	 6U76xRe6Hbg9d42bDztLboQbJL+XtqEBTrhR7ymmA2Zh/XKV7vVIfTsx9lots4Dg1F8tj
	 WNGJUy2W3P8oFI73ScDniPXu434vaQIbcew7eTR/TIUDdlnMpdEcis1V7xl68JXPXYHQr
	 FisP/yh+W82R/niega1+EAOP6sKzHUTtu/cimrQh0iiyJq48KehLq6vlTysKj2D+K1p2z
	 znq0TpIEAU0W+InIgGXoJfRyJlxJLF0NuEC+9fF4G3HRoQdaJKZ91edN4ilZ4OjJVFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
	b=rEB1rnXRktBhCEDrW22v+9xscfaH91RZGTExAMgTMjQepqUnlXjkDuhHc6kLBB2cVsuO
	 4zBhFZWwHbZZ0LWKktkUoGchtrA6d64IDPkSjmAHvOcPPCvlL3TgIFBAAbbGRMXARMstA
	 Ww9Hxtz2wtEBp5p2lFKDuYM0vjVH8uxP/2lehFOsljKoQyjLM5zXpjXfP7sZQg9pEs4eX
	 +i3Ftx8dkYDcuu6U9SYBNHYY4d+d+QVPg+0YPugcDzIu2p72VZ66uUyeD5bp68P0439wy
	 6rgd3GdAbrG0oIH9qq77MrXpbYOu2y7QpObUIZlmT7squzHB9SXDhB+NiXlXmTTtoRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C999606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C999606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b7caa9f752so8867737b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:25:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751540; cv=none;
        d=google.com; s=arc-20260327;
        b=Ds9CjTuuE1POQTRNzi5wJUqpJABkj2uYs9lzDtNBHt4jtgte0DbSbZQyRDTrr/baiR
         l5qjpaKS05b71257YMMwOiybGLOCTIHFOSP5Xt/4AWecNCClYHAuprVr3EUdN+j8yT35
         fZK7lSj8IdS62e0HrYM9eiCAEAfu2MeDhQT3qc/2UVng3xRUiQgl9jMMplunKzEhoCF0
         J6VxzTcTn85kOPy2a1/oziZTKKYbsRMOQ6OzSh/jKiGGZQd7By2LbA22i2X1ciOLK+al
         6Ia10tNRV/C4lASaApptwesmit32pTCw4IEvurLht/lb/51nW2RpZrqjl3lkvJSMbCne
         igVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        fh=aQ9ouOYDtK3pT1ZBaez7dmkC+M08wbsytZvw3B05pAY=;
        b=BVezmz3rE6nnD399tNPsVVHA1HzdaGtUqitiXVnNeWe5yaSs6lg7Br5IP550KQuaiO
         8GEiGjx0ucOCiYnWsFj6Ps79pQpiQ81/qE+s/WjvhlDq7B67Ve0FgdjFyTN3pStjBMpC
         BQzJMaU1L8sk0EGovE9LE7d3kLkER0U5WyAYcQbs7IvlGNWOAwVi2m0dB5yRIA2JQIen
         o+1PCDwbHyrehx/gXTWkOQ2HCC6H3fJSNE0reJSenVvOfOXujZ3D15LHeOOGsziKp8k4
         IxLkPm1/HFsi8fhiF+cZlHWqn/sd8WohGIucx5exe2QjA707adiDZDCmS06BD78gyI1a
         0hKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751540; x=1798356340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=hop9iWqbvxSy8aAT5S3HSpYtEhEqPHrHsjo3LqZMxxT5qSw9OjPLDs5T+Uya1SVnBw
         U6RjVhUPAOzvyvcVWAqn+nd/wuiQs28Qf2QZzkdMfDeQFbz8en7pn5uxdhvQgRuCEpcE
         mbqmVYIqQ19APdxbiGIgy181VjKq/BSynLhjRAadFW+d4rkPRzP4z20GzXPDmUr2P1li
         9K6JMrc3olUGnxbC0M/eqnGzD9zyI1HnaMTSvgs8zXITgFAOaDbf+2mI0CIVjODk7Lvl
         UzKIJW6ygJ5uPBMu4uRQN7hE/lGWSkk5BOgAvLD4hzi1l2FaNtr50W+ms5Ci6myca30q
         DJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751540; x=1798356340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=Qzmz2B2y0CaC3pGdwaunKks4JXMx5ZixiNjD8BVJicC1IGWdcDGAWtCq11tHdodVOK
         D5MkFof2nwjD4OFyC2ExGgn6Vr/rSj9fNVJu0oKAk11HzrusiG9h9opnFBnt/ThhwEhZ
         S67FOTw3vZ95R7nLwuOxezLnIeb0zooAbYr5SmOMg0ljHzTZVZCkGLNxp1hsNbguBUNU
         x4gTZ1L9Rw3LpkPtqvSR0Heafqabzl+yX4CatImHIQw/VGGLEA+9ivNwutbxs+03fGoN
         AR9VQ9ohV85zhiArcWWmObFRZM9Gx29tl23VK2JqyJXSBHTOG+wLwSCM24Nr1/Q98489
         vQaQ==
X-Forwarded-Encrypted: i=1; AL+hErHqv0/d5YRVeZAHR5TeATEw73Dw4Vqx66UYqhfEvqP2kj7C09Nnyj7N2doq8UcLQ0B5e0mVJU8gTmKRpPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uERpVaAY33HfJhJRGWANFoPKcYo4EG6faWZNLH3Awb6xeVff9OA
	XSrj4cw/7OJ7TSbJHD+VuHgstDRypkc3pOWtSDaWDrWfLYnAU8OhBeO1pQKpR8i12v/oxv3vZFg
	DuiBO9mraF1Llf/rvr5sqvOX/vcvG/9c=
X-Gm-Gg: AZFdTZdX7IgDgUheMZwyEnVIzKkWMXlDiqteoU1r1PpqsHtMBuYjay2KYEzQIfZ97zg
	5fyo550NIfQKshleVp647gaPK0vjJaO4K7fuUmZBQxMEigPZY3t6Ib97pRe1slJkSBWtCST0/I8
	c+BRzTxngiNDaygAoLv7XUpf/ccHbov8VGWKLQT11AEyLHg7BqdEVF9WRGf2sm6l67GGU+xp5W2
	6cdLcQtXJq6A1zXQhWUzg7sL7WpReeViXutbRUkirb5AdWpfrPFCH7wyF19xNlAcdhgNCAUQsHn
	Lp4POQGb9IQ5sWOsUybPCJr5xTrLincCXcSL1xTjxlMHsRkO+zGrxSt5T4yTsH8N/cEadX9G+RD
	v+c4lDRO6WPHt7k1D9F5hzJ+ao5Njm63knJZ4G/2mTLFLQi5C9/dy+1EOKkI=
X-Received: by 2002:a05:690c:79c:b0:8b1:2db3:b845 with SMTP id
 00721157ae682-8b8e4d863famr11272187b3.14.1797751540475; Sat, 19 Dec 2026
 23:25:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
 <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
In-Reply-To: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:29 +0800
X-Gm-Features: Aa3M54rmnZ8yFHf0nFYhCAv2u55WZZbQCcyGSllp90Z2hIPcHkc0ZdWr33TwLnU
Message-ID: <CAAwbnpeUyHWccPLsRFZP2XEWLU_v7qnqLu+-MpUmxxzGFh+6NA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
