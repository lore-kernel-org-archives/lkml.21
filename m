Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684198;
	b=drON2CXBEWBL16Ez60zBGgojrssHSpVpYVXqnLVfo86f6IsmToipZrT6kDkv1nNab/77
	 260sTy8bXQwHwMa+YiJVat9OlEw3/Udi8cWxz6R23AF4rtqgvsyeviHFAKfdamixFMPLD
	 JBkgDcI2jM0lvspDbJQSESsCfkJWLq3tO5cqe9wdd3Ao12AELNfh5ey19OdLGD8mVhOxu
	 xB0yz21duegPeaZ+gKQ41K43DO1uJECO+XfvcEcUFh15dU7qJa+xCiqbdQTJs/Z1oEYDc
	 iu3R02BZ3jueoFKai8AtTurHZn80cLHNjZHe/JScoa6kgwQ17qWBGB0kdPQ6bMYcT0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6zN0n/8=;
	b=k0LtMVvK2yUbdn1VO+oPXRP5tq6y7oDnfDtVxgO/s/PlFkgybyQkW8v9zBFx2ceZ9Kqx
	 65JymfwMFSH8jJCRkvYoQ0iy7a3ZlHj5lFYWEI7XAFzAQbtWQVsaT6PRbS6+dxc3qLNa/
	 bJ3vpAQs+KofdLQLde8nSCWeMPL9TYElOCfDpq8lfNW43xCAnNnSBBBNYA987Wltinh5B
	 U/CvGIBAcQprQNSTj8ufKX6fyMQUJw6GuXBbMP0EYvFneuqTJI3lO28w58HV0N2zzFbqi
	 w8yPqO2XhlMffn0M2Hn/KUNagUKIrKw6yWMi2DfLjjGwAx+IYddvN69WsPTtIkZH10g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BBE606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWFC6847448
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 14:56:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6
	zN0n/8=; b=SjFCX9jZ2P/i/s08BSz7J2dw3y8T4UMDmWVOqf9YHF6UHv2V/yyxe
	i8gsVadm/7IGDSEnyyWQErCUtk1+0boVUbzgO6JD5QGigc2x4QbR0Ik5URhwcL1a
	GF+T6325QczccG3JTMI8M8uCeRn+qVbNE4oPAltNyiz4M4Y9Z54nTfgQcWggLhpt
	kd2X4OjcbayDm5m+TPjlAHqQEnmA35kL6fyh5G4cI8ygannkWTphrKWDME8jq8pL
	6aduhkiWmiZhczkIOwFLPlXXN630jq64UcC6rUO1rOgwTIjmi+fYmgXuaojQo0IA
	oiUobTpsdsSw9G4wilEshWv7SQ0LBuCug==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd58a9bj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso4193168b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684197; cv=none;
        d=google.com; s=arc-20260327;
        b=kkRcSgev1wUUosw1hLgKx5Q8o26N5L40eKeeL3JISaOEijAlxi7F9UBUgWTjRlAWMv
         VQrzPL+IP9V8aXJBWx5FMaY8eyLw9EFTSiz0D8g4zAGTg4qGj3a2MfOZg/ktn9bVoLKb
         MK0OZqUartv+rkjqHdNpTNSuROy1AJ1gHFD9Xbo5vW1++kX2AM1TvCNR0CTubs50Ksgq
         kzuK84VryOBvCUinitiUVSeAvmrJ4kqr8+58P+/vTzj7aeuH4HJROb9IT6hj5eBdLpiE
         4khuD0+4jMaIlDCgajWnjlD5fCqz+qd9I5uT5QQkyoVwl7U3BLP9UsqDrzQY/Mq5xVht
         Lc0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        fh=JR9+nlSYja2PBR74eDT9jJ7gquLxID/LONRdsO0HJws=;
        b=Q8zTdHyFYhNkrFuXA2qUCDViJvr0McUYlM7MnvbZqZqfohgokmBjMdbtBXBXFAnJGw
         F1jc7D0g9YMAC39vbo2L67OCJcqRUDE6WjhGd3H/1pGywEyhXMutr6rsc+RVHuJa/GL4
         7Z4cHtbjgrqibP0Ry9PgtDVsEFQSgd9Kyy91zgPktfiv5tlZJ25+Vk9l9NwobLH6CaG3
         fEj/TtOjRrq2i4AepWp1a/EYQcZmLQWqdzLmWE6KbLuPcyyIGbinf77a2FezemeHZOvK
         salWJPE0U7/eBseWw/0M9a33t1KEsK3quSRctYnWhXQJe8XjKRCt6PYDjhFCDN18ppT+
         Gjtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684197; x=1797288997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        b=PGe4IXbAU7u4D35Cr7pnv1+IOoJ31UKe7qWmSFJwzua/G0is3zGgvdNXmqfQEgtOL7
         5aneAWqoSUgKOTqoD+9d1n0IOaIFE8OLz8bV/erKa0UUegxYMI0OGtonZ5w0OIQm8W0w
         hrKbauLROGZEoop/m3x4817qQthSDmawqUXW1aXYCHCE8GPXtMSaVhBy/G5DNBXODeCU
         z8bymJUjfU643UjTtLIiDqedmwXy/EozI8eAGMgumbmKNHZaX0oMmbwT5UjkGCrC/2Or
         s0rzXBIXgtROfNBh/WeQ+pXxyJwkQsbHOWedxWLfY5JkeNr6S7kut681LU/sLwWNqhp5
         +3Kg==
X-Forwarded-Encrypted: i=1; AL+hErEPs/tXWVX21y9Gn5URuV9SzmzXWz/n+qjYCfkTWcsrzlnsJbpsr2ah03tm0uVQMJO8PmwxHTbZqv69bFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4uWQUaI3XDWS7x5WY+qkTtDXNhPEGxXbzUMNzg72nWudZFgCi
	UaAkYKjMSerGRandCss+MV5r/uEak5m5xOJEbALSuEJMOWEn6rScAwA3eU6I9CRk9289W/ouwlM
	v/Fhg5DKXSgWGDWIQpEz+5Vc79LRw9QTWXAIZzzkHop9Z8jCjibnqYI20gEg/J/X5eU+LeZh5cC
	hNfVjR4XvdT2zLZdJEc/BVZEAoVBT3XxxCEuCGW1fsnG1nocKQLw==
X-Gm-Gg: AZFdTZdEX46GoGnAvySQy+STNk9ns7rCYLhSauYj9Vy/BXun8bHTSHlQQPHjfZcjq8g
	5mS/2EcYUkxvN3UOQx839mwwg+2yMgWwr0J/bxZGWMylL8x/RVL41m/I9t5kpdyVyVQi24fW0R0
	mHBItN54m4fUXRvncuO9TG9RDVZn7tUNqgUTOG4+OoXtrnqSpTBnldt8daZ2qmrnesNTqKtP6NZ
	xNNye24wJB88syOisOwYZLAeiCCSMuZVMPSvqpGkof3J+0SvyQ=
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id d9443c01a7336-2f1b9e6802fmr109070265ad.6.1796684196729;
        Mon, 07 Dec 2026 14:56:36 -0800 (PST)
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id
 d9443c01a7336-2f1b9e6802fmr109069865ad.6.1796684196292; Mon, 07 Dec 2026
 14:56:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
 <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org> <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
 <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
In-Reply-To: <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:56:25 -0800
X-Gm-Features: Aa3M54qv8aplSWCNPNLZES5mfAlqe7aIWlzsMpXNJMaYc84lTQ0As3qqcAuZNzU
Message-ID: <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfXx6bV2a37yd3i
 rJPGlNixXnu6y7lWcQwXLew1z+SOHk2RBMwvcGwt/RmJT0Plj/w8VrvzCg0vYwmENSDjU3F4JA3
 2MpD2uJXok55qOacdCINsuQiWg6C2OIQg7TIjcnAaTDiHBwMuCUC6sCLEaPoAqVA7ysggxL8qI/
 7II5ndyrNeFsJ+2QOHaQ4EZhkERZoB3oMoMX2tJy4jccK/0nQDi2eJ1DbCmPSGtJ6sC0Yy9pkdv
 jFKEJFpC2TAOBs5a3QAzIzKpYCwalsdiehRHeCJPafU1ixQmbFVJKxdxrRcRD57aoKL3GJJlann
 Ni/iboG/2FCBXafFOMEbZa7ut7SX+OOXDlxh8req9kURKSBAAPdLaD1S0Fhgt7PY+p20kUvcr0Z
 bx4i3JZ1LP4YzkeLkOerFE2S0frjLz7S9XYjIogzoj4o+0YwxGyBs0nhZU3EMLkM6LNzBktkcf8
 nt61MOqe27iJvYQxL6Q==
X-Proofpoint-ORIG-GUID: vkpAuuAWg4hG2LD2pO8yUpZ0PyJqC37f
X-Proofpoint-GUID: vkpAuuAWg4hG2LD2pO8yUpZ0PyJqC37f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfX7RiHGZJhRZIX
 uXBDcyXTfwUUk1VNVVDiYnW0wrTphjKiroX8bVUS8aGGy0cLlmMDJWWffa+rT4erGGoNXJDAPvZ
 dyuXs6r05IN9Tyv7vhHtHcvw3HU8P9Q=
X-Authority-Analysis: v=2.4 cv=A5f5rKWG c=1 sm=1 tr=0 ts=6b1739a5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=-InJXcIRDh0R8VYYLBoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

v4 is posted:

 https://lore.kernel.org/netdev/20261207224731.1740952-1-toddfreed@meta.com

Matthieu, the tc uAPI is the same in v4, so the iproute2 series doesn't
change: the patches you re-applied on Dec 4 are still the ones to use.

Alexandre, please go ahead.

-Todd

On Fri, Dec 4, 2026 at 10:17=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> >
> Hi Alexandre,
>
> On 03/12/2026 20:46, Alexandre Cassen wrote:
> > I propose to prioritize Todd series over mine, so I will wait.
>
> Thank you!
>
> I just re-applied Todd's iproute2 patches.
>
> > Todd: push yours and ping me when I can send a new version of mine.
>
> And me as well, so I can update iproute2 in time.
>
> > Matthieu: Does the history on my patchset will be preserved ? (I am
> > terribly scared about Sashiko boy :)). Will I be able to just sent a v4
> > and the rest will reference it ?
>
> Sorry, I'm not sure to understand the question. The mailing list will
> still contain your patches, and the links will be preserved if that's
> what you are worried about.
>
> For Sashiko, I see that you are replying "same as on vX": don't hesitate
> to add something in the body of the commit message (e.g. it's OK to do X
> because Y) if that can be helpful to other devs/reviewers, or in the
> note section (under '---') and addressed to Sashiko.
>
> Cheers,
> Matt
