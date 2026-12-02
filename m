Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238987;
	b=ca4x6P0yL39priMsEAALA673gdQKYSLdptcd+CtG2a/vWQpT2PifAiedUjyRRR7vJpYN
	 6vAsQ/ZScNq1+M7NrExoU8YJb/yOC43dZCRwoGWV204GJyYE682sM84rQZUDJ9PGJkiDY
	 ySvq53V/OlX9v+2cibNLEOc+kQfDIGbAezc1DabUUTq9JsD7TRTHhj8dNm7RzLCMpcZsQ
	 nh5cuq1uSFGYYjrV7x7y51RohW0PTp6S+oMVb+4CYjiUvYdIhxaSP0xmH2z5uLyi4VA78
	 6PMeQOY3TI6g3LNm/GULFLs+jlW6Wq1QzCBHzcvBs9wrV7MqiUhaKfKU1IzOvwnJ59w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
	b=cn3kt5X7LUsV3jOqwocrf0zoJ1U642hGzPpA7oN27tX/ehJ3Q4+/matz+06e0eYt+Djh
	 LAPwzlyGweLbcJz22eYgy2zDPMpyu+kEqver6A71N0eZFPbFZeqgWtmOsBuxwE8i9xkEe
	 QJBRZObP238xO+uC7iufwdgEhVI8XF7zI1JydJEtQGa3h/kWzxWwwzAdXReVwd2LSjR9r
	 OmZHDhnN+nsxr7jM6S00LbqupbqxtuLU8RzGEz9+TVUBS+V26y0G2K7YxTh7ONU79qU0v
	 zPVIEMf9Za0t8oEZi15Y5XXfvhO9P0DuQiKLPz7L+cbm5NDMP6hQ3PtpzvSvZ0Oz6Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CC5606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CC5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItaRG358693
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:16:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=iFM3oeIY4P1
	tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=; b=FvtYGbaXM7JPfTMCPI988OmpPh/
	6U5BbR01w52gNwzrR4jtpfJchvpLxt2ILasOOp6D4inBl6HD71RQf+sgMVDr/Xtr
	PXwCTG0IwfyokPO77HkD1POQNJ49kruRQm+496/sB6RJNf3tYbINwL1vNKNR4I50
	oMkxPGA33lgnwYHBRByBPT8zZ+AutSkOpmBSncfUY7pbZnwNN53de4omjdaxd7xO
	SLnmEl+YWc7kTzETtSbwazNjgIVGTBF14ASITSlsPrGdBdTlQYGqTTf1DfO3mCNA
	M5xZBZgHdc2cpVlaCK1g1FZpn+/4yeFsj8clTFijO1/2stU5hRKRT5lNHlQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by m0001303.ppops.net (PPS) with ESMTPS id 4j9s4v5j6b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:16:26 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b7614e9762so9563614b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:16:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238985; cv=none;
        d=google.com; s=arc-20260327;
        b=KTIt0e2tzBS+xKOeVSlLH5wvukb/JVzGOl0BaS3wpyLqw/lublXFntqJlJ/IiurIXw
         S/w//ieczDk91raa32WLhrNruiIUvMUhXdOZJxXkeAplf8UhjbRCcxi+4Rv5WA91mg6t
         tHB3+g/uur7+RqKfEJ8/uYdM7/xy8OZLDeK2E0Egk6sNuBcAbRnPhhPXdvE7/8CZz080
         5IwjnfJoR1+8YLW9cKdBxw0i7Zb/usf3ZeFORoBx6admPoJ9RqXKphZ/CzLl6Gf/Obc1
         W1CAh/a80tA+qlel8pmeTbbuyW4jGQmng38Ocl6+TNkIC9Tr5xdxwQbbOnl7zOwPNn5k
         q0fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        fh=9bl9pfgUUwRjAKq8uSx1Cc4EvDTMHjuf7eC+X2Won80=;
        b=sD1V3PphNXyi7FoaET9qNZG9CU1YUfMmoCHeiIAVt1pZ6hT0tmvDcswWeydcCeKAsc
         eFiFrjvALCPxxk73UbapDArarJeN/KWK/45fdlDD5+RSXhxGLhgv2Ol+dZgv1NxvTaFz
         ytgeDqq3tiahZYOmeUFlqFiZDXPwQT/V0ley+l8nLAXnd4AutQHPPdzIdNvYQCBtgy9b
         GI26zS+tTVLAPrYap99IORbYsmixMvToGMMPLWvFeKGKAome6tf4RHGfLV4ldj0YOydq
         Q72t0sFvYQjRxrCIsOvVhq8g9ZE8/mjitil4K1R3fs7tuh756koDxVKrRikZ4c4/T5zh
         aoyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238985; x=1796843785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        b=bJ16RLfgZJxVpEX4gy4OGrTXzD7B7+oeuUaSrYEHeL+a6kjHyOuRbjec/M3P/PpoFS
         ZmMjTpw6IxJTzm2SekKqrprXWus+XSXjED2IyHVUFr56uFyOnv37RkFyadH7SUXA0Jyo
         cfAfc74aS+na4yQlVcj6fuJ2asL3M7BvhZL+7iYpr/WmeIRB29ZZu4qdifRfgIIMpjhL
         CeC4sTvSk/qDqwWDg0nWHjZKorJVh2Wmz/R6n7bGddugPlcEjaaUNvEGFk1zSoybWTJ0
         eBL3uYWEICfI7rygP1R3XisQ/zaGakqRS5vOOxJdLPREeFv1+6CBu7kkTpJPwmS8bDwU
         3FNA==
X-Forwarded-Encrypted: i=1; AL+hErGmaMIpAztlrkyUfNi6m7hH6WOcMVxmu/lnwneI/LgKhAJUU3QJuXA7TTgXZ7+HxCyLCDxYuR7GR5Ufgm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+1WCo8bdFeU9yGjIpDorPZttLZbAzu2h3k9mymIV1ZP33t6IZ
	C6PnjXHo1wMf4hA/iGxVQnnViAoOfxrucS+MV5oF7k7Glft0IguEs1J0dkl5GofPpx5pAzQSi84
	01jUYCkiY3xHoy7ONbme7qhewlcLzYgd363YykIAIjMyJPzZyrwgkQnG1qDOCqr3h+Kv6ePhBx9
	xxCgBRy2dAKid+DQlBPyhb8FSaX6wSp8VJdKUx8G4=
X-Gm-Gg: AZFdTZfn0BwIQc/0mVpnUWKb3SOfsMlwf3KvrCxBNoPz0PiEja/HLgKNdCu9/zhRaPe
	UXqRD07g8Xwt/UYH/49SeN55QhY2bRieAcrMfi5h5QSsmFlsoPYHszCPFfDE/UTs0kyoFifqxKd
	Xwd+YZmEveu4U8jeeSLAMOvyRQIwhZIjRibMT/v4dt9kLvHpKMOcpCRMzZ7UeTfdcU8ohcNZGP1
	BrdSmBn15p1wMMo8iyBvE7czi/83mA2
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr39415924637.60.1796238984982;
        Wed, 02 Dec 2026 11:16:24 -0800 (PST)
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id
 adf61e73a8af0-4014d964b2amr39415881637.60.1796238984466; Wed, 02 Dec 2026
 11:16:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-5-toddfreed@meta.com>
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us> <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
 <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:16:12 -0800
X-Gm-Features: Aa3M54r5u5UHk9a2X0-zwb039Bq18dboqISzthpaiIHkijEuM1DiLMAUoNkLwIg
Message-ID: <CADh2yMzHgbR5SoOKs+xJ2kgw_9MB5aFhJnhWrF+idaEK+LY0Wg@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/12] psp: add support for socket-less psp associations
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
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
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-ORIG-GUID: E1_RM42jDTP02lzj7I2zUOouj_ofmP7y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX9OT31AzN5/EQ
 rFaTv7uU0gWaWDkEJWP58SwwGmtAGT/gV1PgX6T8pTSWcqREb003eNHzMkSG7a5XPUzIGADxI/F
 bsC6fX050IsAzHdyVtmsak5/m7E5N9bGbwKrsa/63sOWBLVbhDHuO2fsmKh8W0vjHPEBUf9YNLp
 4hL3jAgOld0ewF+ZoDYULV4+Mf6lQsa2gxBSfKPsNWS62Qr1VjkkV8Ftjnr6NZ3VNaXTrofI79z
 IvmOpTV9k/JJDyPDzwW/p2LYuRB4jOCBLcdx28pc+SI5Ctq9kWD/dso/YFP1o9ogX9pDwVRK+DA
 EaVQnp7d6EqqKN/OGqJUd9IubRpqCa7ZCR3zuB8hLlni+KyjnYVxP6Uax0m6vLqPNtJU2ge9eQ7
 RMD24ORBDwbUPq3KROb5MPIcWJecDJuQiyYPZtwqt7dHhIatye8vT9EY65SucXk351RdPpweScz
 9iOPxGgiieIo5Mje+rQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX0vTIdt5grYTq
 BsBKf/Rlh2W+APvTk+pLeSoVRVKHbTeSLl/dUd01nnZ8nDb8HLPNfdKMdBU7ExrGFhzcLJmtLhn
 h3WQkxhbFr9I5rTdnuwrLVgRnyPXbJc=
X-Authority-Analysis: v=2.4 cv=c+w+0h9l c=1 sm=1 tr=0 ts=6b106e8a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=k5Gl4aezDf-GuBWZa-sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: E1_RM42jDTP02lzj7I2zUOouj_ofmP7y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> I was thinking of the generation as part of the rule's lifetime. Could
> flower remember the generation returned by rx-spi-alloc and still
> program just the SPI match on the PSP device?
>
> The rule would stay valid through the first rotation. On the second
> rotation, could the PSP core and the driver make sure the old rule is
> inactive in hardware before the device can hand out that SPI again? That
> would keep the generation check out of the packet path and avoid the
> window where userspace is reacting to a rotation but the stale rule can
> already match a new owner's packets.
>
> Is there a hardware or ordering constraint that makes that difficult?

We had some previous discussion on this topic in v1,

https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

Originally I had rx-spi-alloc allocate an rx assoc object, similar to
tx assoc. In that model, the rx assoc would contain psp spi, version,
device, and generation. A psp decap rule would make reference to
an rx assoc object, from which it would source those fields, instead
of flower matches. And that would allow the kernel to take action
on key rotation events and deactivate or delete rules which had
become stale.

I do think that's doable. Daniel suggested to keep that complexity
out of the kernel and make it the job of userspace to delete rules
before two rotations take place. That has some merit, too. At the
end of the day userspace is controlling the key rotation cadence.

Either approach is going to work for me.

-Todd
