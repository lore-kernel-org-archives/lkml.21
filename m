Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146391;
	b=wfF414tusMTDh1ll4b4PUgnGS1Z0wkV9wo6MyZaTUFIclax2aWPOudJ2SAUk/xrFtPef
	 bqKPZ4IsBn63QKFYWe901HTk5IcNzth8Gx94zLqsrELb36EwlqnqtJsutAcRrx1tO5FuO
	 WY54zB0U/uzsj4//ZnJVBuWV0mNutLpZAeEKcd76NrmVLGOdeX4Vvp+BvhKEf8ac/nIoZ
	 JWRdIwHz7HJaXGM+Kip5ifVEbKRnom/EFam4U/3cLohS+v3TqtQ+swhBvwGnJkYpijZmU
	 wQ++ODrvkJRKOQpQb/q42rWAGslngWTIv6jenQTL6efBbjuVzTNCstMj/B9RTNC/n5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
	b=2lSkt3P0KrWuxXPESYJ5bdR3YgullpRXKXPGWPNWYK2qpKSruvPz+qx8TU4rBgFjKwER
	 2XSAXNxNTAgJr0hMa7qtcBMVtpfsFLmD/UbXj4fB8irEjwiW6ocBxlzhDFkvhqHbA2qsU
	 Ikpe2NTfoCs6th12VHpdIQ7U7Qe4qpYXI0I/liuvFbE/Girr7Ua9UPbNT2knL83OFdJ8E
	 AazA45sQjmT2V/y/yaAIkLGcSE2DcXdrrLm+DZ5RPsR+n4zVcn0XGp3eZwkpaHnybAviP
	 +0DrgeUh6VCv9wlJLw1xGElueql+U1ImKC/MRlcL8095h7DMcKjFJbZ5j+6A3SXSHGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778CE606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778CE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F76io2843249
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:33:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=YfDl0USvTEn
	8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=; b=Hc5RqoEIQAwFyIT+eF9/ZpNHKn7
	ETzYFZA2Rdx5WppG3HZCtj65c2H+k3f27h1HpV6R3jwEfsc2Ucbcyg82Q0gZxzzz
	k07ald8e20YthuOlSQ/z+UEKn1u5vrFP/QOS3wy6EUIh1gfXGREEVbp4CVy1RDPF
	YieCTR7DlTvQc4fAp2YZy6Kgg1CYpMSgrmsmfW2XlxAmOs/j0FUZ6hTowYZ/KLQe
	c/fHDSlV2CJQbEPGNusdmafHVCfi8xQwFsHTsNTtR8M3oyw+ea310oWaFyexk5nX
	t9CU0wt+jv7T3vEi67zFRPpjZJs+i9yPoz/aTK2aNNvYiFPH1ywNKOEs5Dw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7u52u18r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a08903566dso8608436b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146389; cv=none;
        d=google.com; s=arc-20260327;
        b=rVIY6fHEI4Qk+ywrUk34atWVODbt0OTUnCyOhlzNRfrWkwDCnplXn/mvA7iiaHvhcs
         231BESt9/AW7QowQCeh+Ui6Kqdd6gECIul54hD6H3NsOK/ipFiNQeRwx9/i6OapdXVlf
         ZkyWRB47bKUp2usBV0MtQahiQTJWUDH4TA1FA2rQcbbO6QffqH668o4eWnzQvsTf4Urd
         a8XXh5AVBdSj7vQJ0Rq0WAVc/T5gBD8jiYKIY692e4xQbDA3JJL94ZVcHggPRFYxYCIV
         EB0kyPT089Gy/KBkIzgT8R5+RcSYQtRWdVFsntJmPWO5Jkjd54oSNnN4YH3hyFDg/SpY
         5++g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        fh=eS/Ss+DK4TXndsrJ7KyKGp5UTDkXwro5N69T052TO7A=;
        b=LTtCFr6BGk/+eVOnEJS4j30RtavraKsBKQYkXGwrDYPGSYD2sdiykA3hb3PfzoTO9t
         fPUKw1TLUiZ9wOzFhMVYXwaJklyy4AvdV34ud7xX5pOQnpEpccrnjcSbcPxurkVJZBHK
         AR16o111FhGGTywJRZMhbChX5I/i/453PPNSpwG5S4IRIFZYpaQ2UDXD1FnOGcIZZ6QS
         qXdf5NvDFQlPzsHxzNBvP67MR7Jq09L+5G2tUCE9l5qykfdhSORm+xp24m9vIoYa4ZyF
         0V6DAElMj2j7BrtC2pBIx+zgWdZTJKsG6bjmUFufTdXEZYrbikGmIVRvhndeA8qxsXj+
         JvDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146389; x=1796751189;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        b=kqpo9WUzqARXbQ69Ct99rep3gRhGfKu5GIJXK2vE/iFF0vc/5xE5YvNwNhwsxOdV1k
         hVijvPEz+zz+lDccbv15ogs37/xO31R96BAEL4muIto9yJ3Op/bxkFoesQDyjTBJRGmd
         4WxLMvphRYaF76x5AlwYPhCeJU3b0hxo31xiKzTaxVmpEPSeRgan/oo1i9PQ4WMqrQ4Z
         kfhxeliKgxsNDCUqBtNu5e9doFAyBOofJMTCWh28IS6BwiKfO5DDOuA0YU4CnEp3gwZX
         03DxsPG3hOdwabdhTc2gQsdpB6xkIATL9Fdlp5yJVtwt6xzcbtMyP61JIYEBvs76hFBG
         FhOg==
X-Forwarded-Encrypted: i=1; AL+hErEf0rZN/QccovsyRFvbj2Jt1l6AeSjxr4dlohBMf8rIu5bdeZEEJqWhdHm9oRI2QdzqugOCCAqSAG3p/5o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nHaT6OPBuM2FED3ty2bEjxGtqXZuyouMWksjg5VarLiUk2Fx6
	KTGtceOxCtd/4A0gHNIwwIs+0Lf+C7FGVQo/J4PzEAzPxIMvqMchQOTmGSyz0LGrp/zmtH4ZVv9
	ybK6Kom79Q1E8KfltLNK4bJMm9qJenxRQApi6p31E0lge7RpN8YTFDmZ/5zv59b/lVlssJv5jIs
	osaW//APjzSPMZHkfoWRiRUR68jv6VflX4T6SoLag=
X-Gm-Gg: AZFdTZcc1F8bwnaBoSCejVljf8Z9eUjQCWRHrdcaLuQiDsSqBeUttsU3+Z8etes4W8s
	vRvt3IPj/D0pMN+6RhUU9NmnXnK6ulTyjzxmBkaKlJJkARF2689QFUkM23CE7NhvJkMEEbLKEKA
	nB93Y8Y5cOdDjZH8c/PTsE1LE/kM7F7CqPCYKlo6p5GNwptcXvGF7DuRBXKBxJQLb9OWr7UDGpt
	pb68y7BNDuxAkT/GPnRjzOhdCD19yRp
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id d2e1a72fcca58-8c87c57b67dmr25887523b3a.12.1796146388961;
        Tue, 01 Dec 2026 09:33:08 -0800 (PST)
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id
 d2e1a72fcca58-8c87c57b67dmr25887502b3a.12.1796146388466; Tue, 01 Dec 2026
 09:33:08 -0800 (PST)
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
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 1 Dec 2026 09:32:57 -0800
X-Gm-Features: Aa3M54rBP9hqCqQsHgjWwXkusk_Z7mbHHNEFCyADr_EXF3VOXDGT9U5HDvfiQMg
Message-ID: <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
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
X-Proofpoint-GUID: RcBgUfv_e6Y6LT61CQ3LZPqHtq2MH0ZS
X-Proofpoint-ORIG-GUID: RcBgUfv_e6Y6LT61CQ3LZPqHtq2MH0ZS
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b0f04d5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=vlGnPyIAbr8upAzxxF0A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX9zCxzHTXM/Eb
 J3NaVVdiekzzGC32RTJiTnM3VyTkFcRaCElTyjp3KpuolwAxYu+WesTlW51wa8FrTL18q/ZTLwm
 X6udRlLAL9zQxYY/zhB9pxa2JtWlnMyH6ujCoFqdGdUoD3JshNWSpDeU6srxVN2BIJyKVUjVpaq
 84EiZodSWHyIosLK7TRr8wCyjeNYIAd8XZoL0jmzNZCxySsAMQ2pR5elJERnL+e7OCJ9ZIo2PQk
 CZW8Ob2OfWsetHiqh/sVS2kFV5JY3JADw4WvLbRbbV1G3CL2z0dYurhi7NgS/U4TvWHpilbLlgk
 rFcL41qdRgXZDAVgSG7EdoobA1JOP/u/Um/8aAzvsmCRYekFroHo/MDPuPjcASOxCCWHBtpzAHW
 tsUSrZvizJ3mcQf3yjQxMCelUlppMQbYkabVCML8ARFqJ03eJzTaTRNXyFQ+8Urgwelq2w1gkiE
 C4KEu/ktbjcHthtcAzA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX+Jym8lh5XmX/
 0Es7GHhBXBeImzF5azhB9Wid5DNw0hEeMba8w/7pe4hrvSMsMoGOSGeRgEcF3jBwZrqDsx+tC0i
 9asVQsoca+OhIfYZHdUN/ftwo4LVOdQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01

> > The kernel doesn't enforce key rotation for socket-less Rx the way it
> > does for socket associations. A tc filter which matches a SPI of one
> > generation will also match that SPI if subsequently re-used in another
> > generation. It is up to userspace to deal with this eventuality by
> > removing such rules in time. Userspace may subscribe to rotation
> > notifications for this purpose.
>
> Could you talk about the rationale here? rx-spi-alloc returns the key
> rotations, why not make the generation part of the flower match?

Thanks for taking a look. The reason for doing it this way, is to enable
hardware offload. The device can check the psp spi, psp version
(packet fields), and psp device (it won't be seeing the packet otherwise).

The rotations counter is stored on the psp device object (psd->stats).
The device would not be able to perform a check against that.

-Todd
