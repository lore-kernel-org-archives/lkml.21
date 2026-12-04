Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423693;
	b=BDIOQWHV4YIKrze3TWDVrj2TX1xSpRRccE1b0edbBdMqVtfW3X6eiEj9ZbwITUz2jXSn
	 Pf1LerSHy0df/lYDUlSjJCweurTkfvVX88vqYaObTFKDUDeGzcbrROpMKSN9k6BYGYdQp
	 MaR0bcKi5JwW6Df8uHjvmS+gQqy1i53FVhBY3kISH/9ewS5Dr0/CVzX0J0Luo2RiTlF8Y
	 qYBoOXLGIt73hU3zNoPWgQEkQhelzNrhdUdeekDgL2LLaes9lFkUInba5RbthgBJdDfy6
	 4Zc5AZLquWLJVlCiqYNABtwLihqLJC3fl8XfitA5GuxgTZ/YTUkU3dhu7kLCMIGeOuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
	b=zguh1aZPOOCC1wA0TF7wckmJ4OCMgolAZUVJqsl7FgXSXHnltz2pSUid4gkO4I9JKyag
	 t/1Fa37xArh5S2KzFqRL1sZT4hHRujYZjXAU4lbnKBphsV5IEP4GNfNLRCQljBxL7G//C
	 JxVidUK6GWqIrLeT05y5MWbsVfK9q5MDX7sp7A7OrABrmETSxBXLamcdB/zOfV0PE3yNB
	 B+wGV87e0ZH+iuR5oetFS5KwC8sowhve7kVad/L+k1ezI7H+ZzvXobVzdctZYfhEjNEeA
	 F6fJqz4fZCb28jQynth0IP+KTTAZssOQgWVCmYljCjmJKAmmH0SobW732db/jVAhIpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D71606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D71606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LeihZ156719
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 14:34:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/Mc
	QKiHCk=; b=WAAu9X0h1SLmDDHBTwQgWnn6VLCHvTHR6XgTr4UtHwSRmPOeZYwBD
	cmOiBeIlWyXU5VsJyakVqjoWTzCi/c+/FEUTSl7uLIzmvxM6zReCAzkWUwE/q+15
	07qCZwMbnWNjByK/+6xRfGD8XoaGROo4oHoaDTFK+L18ICIbXxGoWScc71+xdzsW
	ChyK8YZYS1e3WMHYe2DmxbOHe1jHMzmXaHv3Tu8KnXGz2NgmQ/OydFbxOMUA1wi2
	sHyJQd1Woe0iCcPMZag9Mp/GG5qhcI7w8hjs9XUzgqGuqHhf6Rvyny1zpJDnQkau
	k/LPv58bdV2OI615TvUQL679W7Yy/+vPA==
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tpscb7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:34:50 -0800 (PST)
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b793871dcso1621222eaf.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:34:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423690; cv=none;
        d=google.com; s=arc-20260327;
        b=lydqz8l/60vB++JTtWoGgr43RMXpffYWRdAn45OvxBc1kVAL8NusmZmIcjuE3SDGqN
         /T/NzckO7+lsyGQYnstAUklabUMZqE2Qtnitd5vhMT6qrCFgvLFVW+/1wQml3iLa7Inq
         HxQaMH4b6GBHuFU3XEiH7G3BkJ0BtjF4j/OwJ/eBP1Sv6FCSn5zLKSxkZ37m+ChOsANW
         TFvvJBHEmPB5EUFdCl0CBGCgFdKVRRk5MTht9f3LZ2EF0+W/PNKX1NpjIRqUcxDE0ThS
         v59GJiHW/uJGdX5eNuLwP459KKqyMksjrH0XpBGUjpPn4bYAseNVwwKXSPpVZq/eZ2KT
         Dqmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        fh=wBKDVTPVwSMl+V10sNk69Ce0pYusvxZXN+iNMtWAAfA=;
        b=MPlwRRTCQxw60xQuPxu0c2Xg697MD93ugKZ3Kcmptn/zd6p6CEm8Oh1dkcV6hvIUYx
         X987J8XfBOFTYwAm8RHPkUCnYFn7Wk0d8283F70nRi4x3ZfPU8S/9Vcx+Tu5OB+8nYYA
         ZiqKPssj1UgpJ9RlwwBV+ws2Xyr7X8XXMawD+oSRm5GwC6RAY4l5sIOcA86otQEtf5EJ
         ZoEpguStzOO0vLPWCG+uEQK0LIBguzbuesI0EKXAyjdse8sUW0Jtnp5wb/NOvKuPbQfe
         Blpwb5WwUFgM1kmo3Iig260KO5pL9VycKzCvm6TV66OAlO/N39fXHpdgowxVm6eNNG/4
         TuNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423690; x=1797028490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        b=YbMcJqz1PZni7AK8Qdh1dPJEa4JnfYbQTJjZygXx9bOYsFPM/9I6KQBmIERLVkEmJF
         zo3T8vJ2hiV+LqsFodWI2EFbJH5zpgjU8Vbxsgqg/kx+ZxQaF267n0mB9OTef/JYEr8t
         GWiH4yIVAN+em0bg36M0tYzjnTruBUqEWCNzTkZOPcxTqhPktaDtS7ld9IQ0XD68fLQu
         rVjOcL0iBcNz1Dndddo4zHr4MhVInFThmyH+feG3YuectNs5SQ3UTlU67CyH3Cl275d+
         qO2tXv2h8th9lpVs82T4KYva6J4zJVeJLEeGI6OQWWFMVVCTFn10NogTQny7Vw8wWu+5
         aXtQ==
X-Forwarded-Encrypted: i=1; AL+hErGeDqjqQzZo+pDWVjPbnx5vzh3xKo/Haso2VNUi1xF045Rd8R81v0vVQoQ56hm7T/w+vmnLHYnwxhwTYwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qntN/RuF6fSlHwOJzq8IPS4WrJpCLMZggyrCYYES+UdqmG+Y9
	7ERxMYh29VJ/v6/BJQ/J28/EWG5nNtdS8BbwYb6e8ZY1ZubqxlQmjbCUiZl9RmaiIVDmFTP7aVq
	wvnfjTReYCUs+Wr6oHwP+pmigW+HJIVJFS0CIs0nxy7dDHgFeJItJCN8BI+Dmoz105i66PDxEcy
	JOWcEujucxabkOknrGMTm5ToDkAF9E+6sD8PD2kJQ=
X-Gm-Gg: AZFdTZeSCkw45qYDn+sNjqKbUfABsQwO5y7sM5OwnxFQo6hIw7Z2kE1M3eZT+qXDzI5
	zdEYYor2Y3EaBPlj8DMRFeoT+abLJ7O1uf9ci+RJPYReAQGEdbhw40rMX/jg2ODHUrnqkiu12fA
	b5mBMNAxQSa6itjL0GsShH5Zr6P8hMSMRiHG2b0YoYv+LpIoNEB7mcgUUYamOynRruswUoAj0p
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id 006d021491bc7-71bf208751dmr2472326eaf.35.1796423690372;
        Fri, 04 Dec 2026 14:34:50 -0800 (PST)
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id
 006d021491bc7-71bf208751dmr2472305eaf.35.1796423689907; Fri, 04 Dec 2026
 14:34:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-10-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-10-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Fri, 4 Dec 2026 14:34:39 -0800
X-Gm-Features: Aa3M54o6VJKQJP5HjuxSPdkdWaLAKIfPR9t0c7N3ScWmijNKpVaVVRie363XQNE
Message-ID: <CAOqJK24sBsJTVd2d+dkKnJM6UJcUhWCFLqoPcenxNGDa2No5EA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 09/15] eth: fbnic: Receive into XDP-only
 memory providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Magnus Karlsson <magnus.karlsson@intel.com>,
        Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
        Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        netdev@vger.kernel.org, bpf@vger.kernel.org,
        Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
        Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
        kernel-team@meta.com,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ut3DBdfLKdn57o5uw7BQx8c6M3KmFHIZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfXwiPzAlPAMpja
 G0N/i7RiNa8TgzFl2wm+GCfrksSk/z+8HNoVcwLgNuygzvMN5TFoXy0IAmUFl269kYabMfKydhS
 hkFENfA68GzHtCx3SRKb0+2dm/ZUmcc=
X-Authority-Analysis: v=2.4 cv=MtzHeGae c=1 sm=1 tr=0 ts=6b13400b cx=c_pps
 a=lVi5GcDxkcJcfCmEjVJoaw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=FOH2dFAWAAAA:8 a=HabI2mT8BcBX9wMcOLMA:9 a=QEXdDO2ut3YA:10
 a=rBiNkAWo9uy_4UTK5NWh:22
X-Proofpoint-ORIG-GUID: ut3DBdfLKdn57o5uw7BQx8c6M3KmFHIZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX6O1wJE9yJOvP
 3mF4D23U9TikvOnSCZuSgVcxre7ANILS4k79kwxb/47WWd1wBFF78skLmFJYQ+y7Orry11zGO+H
 kB53f9wA1CnImfapG6RsbgiwOP47QTiPWv9R1hvPy8T1NlQEv0/6+QCQDVck466Hu5B02PsQz+6
 RRKirboC5ommsebIJsZvtGFhUp9DsKwaX11lOiuDyfTJh32Jm2lKiWG5EihzAwFzGuJz+hyUc6u
 IaGoj5LN1b3tKxtnqep4fLagm9TH13IwQaFG8cG0FLpLH8ivLA1lfbUGSd6Rd2zlkzdvuqPmBXl
 Puo+4Q3+i5380eX6NrgZmNIVqlu2+V/tcuKFh/kWyZtOxDsekdBHdGgha21n8DGxqwQftS4DdVa
 tMb3SbmCNWo3AJttKktD18ug3SpNu1OntGe00XUAoeiviN0XAPKZVjpMOmNCf3QV6NGIAMX17Ff
 pRDV2xXzCZcvq9/YQEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

On Fri,  4 Dec 2026 17:27:14 +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> fbnic still handles RX heads by page address, so an XDP-only provider
> cannot back its RX pool.

[...]

> +static bool fbnic_has_xdp_only_mp(struct net_device *netdev)
> +{
> +     unsigned int i;
> +
> +     for (i =3D 0; i < netdev->real_num_rx_queues; i++)
> +             if (netif_rxq_has_xdp_only_mp(netdev, i))
> +                     return true;
> +     return false;
> +}

Not a blocker: net/core/dev.c already has this loop as the static
dev_has_xdp_only_mp function. Exporting it next to the
netif_rxq_has_xdp_only_mp function would save drivers a copy.

The rest looks good to me. Heads go back by netmem through pkt->head.
The rings are filled and drained only while the NAPI is disabled, and
the FBNIC_INTR_SET write in the open and restart paths runs the NAPI
once after the queue starts, as PP_FLAG_ALLOW_XDP_ONLY_NETMEM asks.
The fbnic_pkt_tx function still finds the head with virt_to_page, which
is safe only because the core turns XDP_TX of XDP-only buffers into
XDP_DROP.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
