Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319751;
	b=pM1z7m+Aqthe7eH7StWjWahnbuTYFDXXqPa9VgKUlWQUNESv+N52VAaMuA+Wen792xsF
	 OSP5B2qMXcQa7vKpRtiF+0y/xkSWC0NeiWrY5GTo4kwUc7K2dRNIKOSeN+qCxPVhXDlcW
	 oK+IpoaKwDd5v11k+DG2fQmFoG2mfK0emXGEVhBTmGvnRV7Oa7Ray9XN0GceKnxXvfovJ
	 g3bS84FDENvXkAje4cB3R3zAwJGeJosvYs8vAhvb8ReBStsXi5FUaA8mib6ho1Zxddt5v
	 5RTGzsuPWRdU7pe2XruVJVxDIxrb/fXXGcLImfOZ4APhFaSCMfH27bjM7jmVx3i4LtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
	b=1CTxoX8r+cMJ/MEBq6AkxIALNnUTbIfbv8TRqQZvHXHU0W1z5YdXHQx733XoTo/TjIay
	 Bjew57pi9YGsMcvEa60vJY969qiRq4Wqngj4q2Fp/BnrSzI1CMM9W+w4Gyftknwp9G9bK
	 4IbEHsbIUFXuUp/OMCAPPKDOLyCdwf9qc+KQ2STcUhInjkCz7asdWtbqw7RuQQoTXJV5q
	 azxStPpPtRfvONng8S6SOao7akmlJX/6wa7BBqhAUIGqPWpP8vihZiT7yQQzTG6W5dO7Z
	 PcrOABMCdGdoKxNSJzPHC0ljd/RidOjpG38tV6VqaaPxAcZVpnqIcostOg0DdqoYFNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B355C606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B355C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FobhO1504055
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 09:42:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/JYjsgtB8L8
	sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=; b=OSYttEhtPBu+0mORXboLe/VwYbN
	DXE6yw7xO8D9/ddb70i1grk7tH6mzYfiQ3jWN/kehVOJgY4QsXwsrwi+KFLmZAoJ
	TPINRS/uwO6ilgmp8AzTkMXCZv2rGzWzhTtvbVhoDCOJB7HWEY74ZcmVZXYNYZak
	FW30EKI8fEEWtqu85JCF2TJNv/7r1/ynC3+KFD6fc8DkFjBxEQ9eh/xBzQrbvpZN
	Og/Qph0xSmXkK48lkI+9U4cIQimyijOz681rDG5FzRUpKF+eGeFYfg8lpg30aT19
	aRunnNga3Lb75+4EmYVziv0vxsIhIchAzOsf2l5EHqZfoh1zxvCiQomN65g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbae4sc3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so1385475ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319749; cv=none;
        d=google.com; s=arc-20260327;
        b=B5Tlg+lF+u85XqC5Yhpjyry6AOWXEhHQGVDkVgYe2hQhuHYSSBt2gmvnONJGRKYXfC
         mg8uyKOyVpVa2ytlUk9HN8hgIV+nfu7lgvRcOtx1E8Nyi82cAF07c02303tUO7xF7xaX
         KYXzBD+WLO0dnkpnEVeA3xQVx7c2VURBt+C/iMhxS+s7snXve1RGtF/wcIoT2rXudFoM
         dLomthBdpvugzvpAqH4+UaHN5SDH01rFrZ+tN+jPPbw9OKWGrlABlQz1ydWaHrsrJRjP
         DsqWofieB3GJlyXh8xo1kqri5yaH8JK3UR3EzLr+TIrckIxzXnoRWbTO3E+FxWnMMU8Q
         Rngw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        fh=jyNfZVnXb/9qK0YOZUVSS6dKm8G1SCLto84/J/vpTr0=;
        b=knoV+omqbsyiOOF654g3u0wJYuQZlu9JfJUt7mMQbVuYTuBUTFe7BqTrXOktIFuAxx
         bf9ZvLxAi0rVSCbs0hebtO36S2WFqcuhdXnB3eevJxepjArD3r10juF0mvJY271EScfS
         97vb0o6VpxOG3IsMePi0YyXTT+q2Smz35cZxE0dp3f+MsCpF0MLCkdXrY4RJ/Lvo+X54
         3DHvrwWRkkwZo1ggXLzKzCNeV6VfQuSi+1GtAdhyAiL1NJMeWjn9ouyejaBBBMR+kYfI
         E0pkNG8AgqkZmury9u61q1pAdgRyj3tkMGvP/tbu5O0vKt1xGo5qYNgzNrjvQh3Eypjq
         J7wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319749; x=1796924549;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        b=X1kuKBPllNlhRKYiFrcy2DplegFPqcscX0PGK9+1wSvLPSuyxsFJN6RGJFH4LUDocQ
         y+NwxeS80zz9XjmAT4TbAgUyCDaZc7KF36BbJ/uXJ21EXW0mxDSyybcTcPIk3UQ/AiJM
         wOI6o/J+ZchsyPHboexbyqq+5Q5B8R++f+/V5mLSornPA/QKe8afZ/cokenTmiR6TitJ
         FccwYblrVikJ+6eFrvKNKwzGeMRhcVAoHE0hUmN+Du/JS3fhoszg7g1Uf0NN1xuX22aA
         i4KbxJwrTheklREmVcUJHcHVLdFy2BbnFIhPq62HdVqKgD642coeN2zohtoZkZWGk0zw
         GKpQ==
X-Forwarded-Encrypted: i=1; AL+hErG4m1BhTuvGpKVcgY6mNp3/Va8zuwEXxwGkc63RFJnk8kg/I8fUJYK8VLlLPJU25PVG88JY6qHoIpUZHiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WPt5qhD3kd+TPImu8vacyOrYm8FnOyLP/vTvu/Etg8E6m5kPt
	GODl0GdXEPotjcjm5gxZIj1od8Mm9HvahDFcbrpYATeqaB5SJtxi5WJvVNWY3P+y7zuYj496r5H
	+R2gY3Lmq6gM7CtAWt3GOAy7D5E7ann5FOXjcY+sqR+PRgOmU2V9xo7parC4K24f9tDysBiqv7F
	FYNea2i1zfJCK+v36VHzHDYGir/8Rxp6eEm9OXlB0=
X-Gm-Gg: AZFdTZfpGz0au3UarB6eCFRjDeNEVKhjag8gtl1aYTUmiODRRbrcpfrqaRt+2CpaKAx
	npXyFTe5KGQFOQ0VsnbvMOgo0Ni0NySSCQJdpV6H9qTpMNPtiweSGtkHITMUfWuRoV0hE6/sLKW
	Kq7yYof6DLGYRhYtNDapiN+KGxsjSHiezLZaxwOzryfXw7SYIOhnLdREBg8zD8FruywLOMfyDht
	+h9lpZuJXjyl5zMxbXTv/yPU60Od321
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f03f11e6f1mr512741845ad.26.1796319749231;
        Thu, 03 Dec 2026 09:42:29 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id
 d9443c01a7336-2f03f11e6f1mr512741315ad.26.1796319748735; Thu, 03 Dec 2026
 09:42:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 09:42:17 -0800
X-Gm-Features: Aa3M54q_g--J6H480WA3seYmeKulgHGLCW-V3VFuVVljCdWpjJ3roA5df2MOPsk
Message-ID: <CADh2yMxyiawg8M_2UhB7fgvEvtDZVkeRth8BfvTVO3EybyKbZQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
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
X-Authority-Analysis: v=2.4 cv=EoJHPicA c=1 sm=1 tr=0 ts=6b11aa05 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=auHeJtuZcnMSZ5U2OT8A:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: l_EtH8yB7_1bt-jzs65eY-ZnOkxfe_Yu
X-Proofpoint-GUID: l_EtH8yB7_1bt-jzs65eY-ZnOkxfe_Yu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX1bvQ37BPRIjI
 3wau8cp6veCxtoZj7FyQ0Vwb1IkTRtc9mm9PtpeD+5Si1RKZbnv5Eb2vGTwbmdPix5fcBtoYSZJ
 rlirPV6YRGFbiAoopzQnc94NCOzaT2V1zUh/1ZXj7uS20bfRiFqGYpmFw8zRbVh3VpIvRSLi2Jx
 E/SoLgXwzvF/A24F2MjTExYT7h4hdffAVeCKwn64r/vYKhw/4fUzRy0xEX9SmUlaUWr5Hy22vD5
 mO06iMYBm5cv6tZzBLAJnoR5dembnwygZcCVHcG72KlhKyIGfi0/t1dh1krQROBx1odtIFSXiWU
 vG/mk75prrcd9QKtgHkxOOSc3/sEnkjREnLK0okVQ5rSq5rWhlqxVqvIw6JEkk4ey+TuvFMtUAx
 PGJ01Kp9j7OQJ23HUOD9McgPuKGGc8evOSCSccR3qgr1H08Deq2mfHNl9L9JpfX/gcobfBKuERb
 /6ztrwaWt+R0mV0QaKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX5cZI+9lrGAKb
 hIKKePFt7phUYd3hMTRUEPNB/PpgeK6j7hYgZ8svAsnxJkTUiG05Hozp7sKnJGhoXSMVtboOA+n
 O+ziGt5udAvlQsVWn/5g5KRDhTcMn5s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

> > +     if ((skb_is_gso(skb) || skb->ip_summed == CHECKSUM_PARTIAL) &&
> > +         mlx5e_psp_is_offload(skb, netdev)) {
> > +             if (skb_is_gso(skb) &&
> > +                 !(skb_shinfo(skb)->gso_type &
> > +                   (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
> > +                     features &= ~NETIF_F_GSO_MASK;
> > +             if (skb->ip_summed == CHECKSUM_PARTIAL &&
> > +                 !mlx5e_psp_l4_csum_ok(skb))
> > +                     features &= ~NETIF_F_CSUM_MASK;
> > +     }
>
> Hmm, that's a large check in the hotpath -- maybe it's cheap? So the
> cost for small UDP packets with Tx checksumming enabled and no PSP don't
> blow up.

It's cheap. For a packet without PSP, the block reads skb->ip_summed and
skb->decrypted without looking at the dst or the socket. Both are in
the same cacheline as skb->mac_header, and __dev_queue_xmit() calls
skb_reset_mac_header() at its start, which writes mac_header.

skb_is_gso() reads gso_size which was just used in
__netif_skb_features().

I measured this on CX7 with 64-byte UDP with Tx checksumming
(CHECKSUM_PARTIAL) and no PSP, with and without this series. No
measurable difference in PPS.

-Todd
