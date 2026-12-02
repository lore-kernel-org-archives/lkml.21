Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236209;
	b=okgZMukd2zKqAnBaLjNQz0NpWrRsC51GYlFKdaZbVj2MVQP6i8vH7efcVMSFfxcmWrkR
	 VQD+bpi0XEaH71UIye/qTqnlf6JNOZJxMYOKlwJPd0hCzm80eNhR0d/TxvYGiiwt1pHoM
	 EsWV/PQ+6FcLaPimJQ1liFTZ17N2jpAg3HL5eeff3PyQxNN7WR7pfYfwnGudnFmZy4ycS
	 f5431MOlmQBtNJQRL7gHPDxfR8COK6HSLGZYoD6+N5MwhT6pV/60wkrQOa+Yg5lIwWbIn
	 a4j2NS2vcBPKp5zqlvx5Pr7HfUGG2Y8IhRl2zZ+mJq8cQmhQJoMN9AWCVcXEz4jiU6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236209;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
	b=Y8+Es2pRB8G9IoAU8z+zshE7NJbVqZV4/r/SALith+yiFFdv3nzdvxx4ZIUAGOtGbe1y
	 8bKtUhFKaDo20bri6Sjhd4aySQIckWsKkMrMQF8BqtJkVZF9avYjHJ77+FXOjNHHIH1zS
	 OOWpLPAJv4ivDxJE+I2lpQKckVuJI3XuIGYaVl0y49v1WyAUR2SIwHkUMJhQy3rW1Sgli
	 EZ8y6nSw9Gyn7CsVRqNbM1kN7NNMNJm01VKoGU7u4If4TzYLs17MKa9j8YfvZxkim0wE+
	 zjunR5o1ytfMcKFc0Keq7ZviEI69Ztvs83xAkofg5vths+56SDdX0IVJXHC2XJEh6qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4570606A6B6
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4570606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN
Received: from pps.filterd (m0528009.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I5pcH2946067
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:30:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GMQzdwE1v37
	3nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=; b=FmziJgxNLdiqtTWRfr8wQxHhHUL
	gMX1N/AYm+J9DEUXVZo584pj4bQ69g8dAhs3yYIDXEzey5DgrzwWiLRk8LAIojOK
	Shp8DOhvMccvOW7g50PolwhcSDdNYI2awG0RIVNeC27fvI+8+RpwUAUBRGghYV3H
	2iSuIRYRjC5YyQf0+Y6gGhrU12wQO9Ih9RDWw2QygtHXOQiMc3s56VWi8eXjwCpS
	VfGTnuCiFFnSSiIvqiJbtvkHbt5yahfTEXNK7psY3tJdTAPJIo7gvNSYKyyNgq1E
	75nOjexaNeJRqpxffdD4SZiT5kT762/azMILArhoxsYlS+7aIIvRCxDiuNA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja530fcfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso10363269a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236207; cv=none;
        d=google.com; s=arc-20260327;
        b=HcJ3Lou0gjkGujj3J+/BnY18X6Ybvs1ovtsC9eO73XFGXWyaNxX2WfzeDbyFJ9O24e
         0+NwDZDDr1YYCesnb15hxbT9t2O87S/+Qg7TBte6pU8LBrmgVAZfEA7VcdjqmwsshHI+
         jcSnZc8akkD3gQjvUk3FlCa44VUhjmMLwoGgy3xWgR6iTkG9XhfGI+pGHQhNYW0FExmw
         P1MTxaO+g2Sb9bzb5coiaaTv3w01uA9HFLJcJARZH9Sa5jYvLnt5gaa4FRNfUx7wOfdA
         FHI4Y9oDXnXEemIE1LOJSIQMrn+voxAAsBqQW5q9yVsGl8bUQOGOIDsCTBjT0+bD8Xx2
         jsHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        fh=Kv6IycO9yhNxmTxu7zg7xwwby4zJGfX3A3mzsmhnfNk=;
        b=CfOZjP9hejMGA+dKZXNFfdC8I5xS6wMIdfmCNPlmkNN3pkXXTC1dg8omAY0L4QGIWY
         A5OC3rm51jMkgb19Dht7bdk+SsrUZusvgRBXdb0n/7WfSNe7dTtRAiWtPCVz4UtoqJbM
         VspIMy3Eo2lQ0yoTEQKpLBzkYXul5IYYKjLBwlqn/wvOrJ85+ARPdntas12vp3r5etH6
         lRop7YoV8S0v5pIBDq+Pi4h7p7pIerKP6JWZS+/ip5DTbo0MjFAkOnvObddaG5FRAIVc
         1L4J/skzq1i9ko6fSxwtv3DJ5mzma5wYRbm9ZPQ6Gllq9iykmfLJpBWGJhqRHrRucdhN
         Qa1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236207; x=1796841007;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        b=KeIMeoTeCLQkxvuB1CKiBo+fqmM9vWRaTZmeaW8sZ4nH+QkTArI+xkaOcGMSLxmh/P
         mghzBUGfs/yCOU+BBIrYs0oEv/tYH4lXAZzAm56kuNQ1a56jbWLNqTgLXoxfyN9piiEc
         CsRmzvz9T6qJyfoqZAr3GVu4tUa/NbhyEIdDQOLCeY02iN1D9WOXJsljpkZ3Yvn9rWlJ
         rAbP3AsVWXZIZuaF/koUwh7VmJHyLJqwg0ZBVchWlsANgtSgMgCuLFNmu/i57279EnnH
         Tp53BIKcK9cPHOm0qRXxCrxGGjYWd8cyUCRiZ6B1Yu36WxaE8RjCmp1PFzrvUtJTT+qO
         O7jA==
X-Forwarded-Encrypted: i=1; AL+hErHCoro+Ru7fEWwXTBPd0jOqugwvEzWX1xQBrw8iPh2+xV3/7wHNubGnmJyAF3IN1sIb3DPL1eJtXdBnI00=@vger.kernel.org
X-Gm-Message-State: APuU4Z94MQ7BAjN39q83TvItIKHcH7g95voRIHkwLxrOMa07SL5fkQfm
	EPN1nt80BxRYSii469OxS5D2g7IJJtctBJx3z+QRgB6JGDCHFDymflaJ3pgzimltGBMidyNUH73
	v91Os+P7qe99x8T6fWBvp4e6u59amPZlRtBr6GfZOS1ABQaD0qTA1o3KhLo3Ab10pvE89KgoxPG
	glruPjy+KSxri3LKMNJoL/cmO6En9+W/PQgZ8d3iQ=
X-Gm-Gg: AZFdTZeA6pIsilo8FH+d+oLfeyP1Vx0blA3knGD+k6SPCrOWY7zS2WX2By08Sw1LbIc
	HXl1pvX5sxaNDE622NcGt4V9Jfi1DeCgH45l55vqlpEiZmXCuC2IWL7/P3dJlQbhxhmzezgD5t1
	CVe4Hkgq5Qaxx8G4rmLckg2RVe/cqwAItUWUlu+EE+AM5i+ZkfibB6ieDrPEjaXUfyHj/sYvdMd
	VvXnGUSndS0p1PauYMkxZJQjj5bdcYy
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr39866693a91.56.1796236207202;
        Wed, 02 Dec 2026 10:30:07 -0800 (PST)
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id
 98e67ed59e1d1-3b41cb235d6mr39866637a91.56.1796236206648; Wed, 02 Dec 2026
 10:30:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 10:29:54 -0800
X-Gm-Features: Aa3M54oQw4HAXTIy3XzUz6kf4Q3Nx2R7H2uEDtdK8BAaFUz-Jf9zQxH8aY2jX_o
Message-ID: <CADh2yMyEQuGuWDm4rdgciu5jmdhg7YC59Q-yrQqEyuJKVwAd8A@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX8peRleD1bDl/
 3/VF9X7Cmp3OlVKAE4oJG93jUv+oTwqdl0pmH2Bdp7XihflwIt8abpEKfXx05eyYgynXofejyxz
 OrGcpB1opas4RmHVYZM3wCzb33JjcA+suAD21Gj+uej60Uxu+DVAlMHC4eBKYIB3xX4+j4ZJ9eC
 tY7qFJld9YUIBQX1ddBItSnVyd6sz16pM13t3QvVv8ZxzMxhLjeayQ0YkoA9Z6fBa5gnmF/rwm7
 sGg7iU/kf5Vp7vAIwTUXBNVEosqEFeyM4H03fD9tFmWm5HBnMv/xvwNFnCJf+mK1jw/cnQIxIj5
 BKtMKchh4h8eOGZmIZexWNc16jG9ta6ZOBgmDqaVHyYTS7+P0nMWyZJQoHJD6O2hzvQf4lrsVJt
 s83HvPqlQj3xJGYgXYtwcyVZhNzu6kRSHsv/QQ47+qmzWIBHWsHTc7WeETkvgHm2cnOQrpF8SLr
 Vk0lnNIXr5k/lcMMWCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX6dbNw4L0IhUz
 Zi/uZYF6Y7VnmFuqgLZywj7TNDDFFY13wknvpvBc2z+yqIDrma1Lf9eEr9wPjApY/fBYcpsB2IW
 AhNJDqagi6fUaie9j+BKeh6SViynJjk=
X-Authority-Analysis: v=2.4 cv=YMwKWhGx c=1 sm=1 tr=0 ts=6b1063b0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=U_y8lYiYyhHBU5rMqhb2:22
 a=VwQbUJbxAAAA:8 a=RUGQRKH_EixZywuEZssA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: zr9s10IsTXA5FUtqWTFRL1bKhy2DgGJC
X-Proofpoint-ORIG-GUID: zr9s10IsTXA5FUtqWTFRL1bKhy2DgGJC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01

> [Severity: Medium]
> Can a later action in the same rule move this skb to ingress with
> skb->decrypted still set?
>
> The skb then reaches TCP with decrypted set. On a kTLS socket using
> TLS_HW RX offload:
> ...
> Would the record then count as already decrypted and authenticated by
> the NIC, so software decryption and tag verification are skipped? If so,
> plaintext chosen by whoever controls the tc rule would be accepted as
> genuine TLS record data. That plaintext could be a frame built with
> AF_PACKET or rewritten with pedit.
> ...
> A later patch in the series, Documentation/networking/psp.rst, says such
> a packet is "delivered locally with skb->decrypted still set" and calls
> this unsupported. The kernel still doesn't prevent it, and the document
> doesn't cover the kTLS impact. The code is still the same at the end of
> the series.
>
> Reaching this needs all of the following:
>
>   - CAP_NET_ADMIN in the netns.
>   - A PSP association that the netns can access.
>   - PSP hardware.
>   - A kTLS HW RX socket in the same netns.

tl;dr - before this series, if an skb that originated from the network
had skb->decrypted set, then it definitely had been decrypted by the
device.

The new psp encap action sets skb->decrypted on egress, but the skb could
later be redirected to ingress.

Thus, you could now have an skb from the network which traverses
ingress -> egress -> ingress, and is delivered locally with
skb->decrypted set, but which had not, in fact, been decrypted by the
device. I reproduced this with CX7.

Note the previous discussion about egress-to-ingress redirect, here

 * https://lore.kernel.org/netdev/20261118182729.21bcf5f5@kernel.org

In this case, the concern is not about preventing cleartext leaks onto
the network (it can't cause that), but about preventing local delivery
of unauthenticated data.

I am going to address this by adding a new patch which drops packets
redirected from egress to ingress, by mirred or bpf, when a METADATA_PSP
dst is present.

-Todd

pw-bot: cr
