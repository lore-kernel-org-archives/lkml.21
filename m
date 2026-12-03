Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334275;
	b=xRN7vShR5JFkRuIp1yVVOYO3BSlFe+Lq56nf/+QC6gPL7jKKV6TKokIJtbD+lE+HhNTO
	 7u2hHVP6PAmsHn/CXH3j6+xku9FqeuX4L8C9RutfP47Vw+2o3ZeeIGeYbExqOP4q6Tkp3
	 pQ4jTVxMVewW+mGFAk0X5p0t+L+d6hFGYkcnmGDePnRogAfY4L21pfsbs0xpsSwi21H4Y
	 0HeMUVfq0ESs3mko2/ppTs//c5D7/NJGRuFpSu04HJDoj1XieWO1pSjx++a6neFpYvgwi
	 SNCaOY/uAybMGS/2Y+CFSa1opwSDyrE1wfIz8V8b/QKZ1ta2UEF9mJAPeAfpkWqxTxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
	b=ZSrqTsQhrAQ8YNgwcKlXNPmDf5Tzls7rBFgKcff1I3l3WpAOcLBJc6LEZiOLB8XTbie8
	 Ej7XBHFneXmtmH3mZN+2huXqF2tsMHKA9+75FUUvv9m5Wc2XQZWgaEFASrOwO4yslo9RV
	 UOudyfENrrVG9FmMtiePxy95SllXDnhjHhnFvIEJZo8ZJCoiGEJuDTcCEcw6JvU0s/m/v
	 NsmTLPVYBviGVBe5RJqgUoYmaCKnHtk/Okq7d5PGy1PooqTmnaSq2RseAT1w2eX0TNHfk
	 qIbEntKgcCG+Vxc4M3mZbz5Rck85cj8L8OhTrpwGvS60CbGRKHz94hbI1NIPlrZvdvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E18606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E18606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LBs3a1923510
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:44:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ziWskGks2Ty
	HbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=; b=i9lB9qIqNS0DE3MQwT4P8FjhnMf
	ampBynH9tM/lbvt8Z5pvCmihCAHZZGvW8BiYROHd5MjyUFJxUpM8mkSTRVUt+3T1
	KTe7eaz4e73pMS4fJiKf6rwy2e6KcXk7MfRyqcAVQug0GvEfRv2QXhZdy4mV9Hzn
	ALQWJGOYCmBcGEZpyMOs0VvUGgT7y2w9UbwtgK8+63fkeu5x3En/uLmdQoSOHlb+
	e1qI0hLmW9vFLXy3AGh8IDQynhyBgwlKZVMMR5l8OcPNHmu94GFa6wkqi8+BLs7G
	0Ct/3pL6AxzLK6/zHM2cF7mFZEJpWLHy5E8ENudJjbHOrv2ZX+XUQN9NPfQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbg4a89pn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso211727a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334272; cv=none;
        d=google.com; s=arc-20260327;
        b=FOvyHtVrixbBS96YYhJiMNSTAOwTghwmfaTTKVncf0M4Aex4TTbp6CNEqj3adaJXjx
         fNLEHjtDVVR+YF/4dT7W/usfZ/P2I7F1CuM3WBfEMWd0QI7BLuChQoCW9/FU1w+Sdz9g
         KGkGjs/1IcruVUvdRuZCG8GE5yabu1rMFgz0KnBZUlvbt6V5dJdrjmIShqjAmFqfadUP
         4x4EI9EgKoy84l4NBt9CoURbMR7A5rQrhyPxk6WoG+WM3+gi5NwLgiC2Ke2LcR2pDP0f
         S2KFx3wJG65y1ZJElFGf3KAEnXcLffYyltl+FVIs+HIcys5nQHktlQKdFt43rxbbu2M/
         BZrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        fh=zmGAhDT1Ii4Lv/0owejvQvJfW5wBswEi+DuXvJKwjzk=;
        b=UlbD/ZuVu/ZkR/pacaDULXypcFKZUyAGjRSJr5k0YyPO/f4XkaG/v6UCGBmEe8zSaN
         BFYCGOjJ1ayrCFqFZOlliyn8u10BweSNcT3OwkArjkMd/QDL4pu2AQ31V6cy6vtbjRzq
         nL3vm2N9XYNBZi3/qlvxlsVqY6HdKD1mG9r5BUqvtBwy2340ENdx7dfXlgBd1saQqYGt
         WY9XPk/lpVILLcPPi7HO6CarCWcVkb2i1BlnrxHzspQ9TOmje014rcer+19QjYfpuhc9
         MoWknWgKuy8FvNyHcFtTJGtmPqFJuJMPsG6c3dmTrMwNu1wJSJ4PqvpYFHjVdvNMrOfr
         RZ4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334272; x=1796939072;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        b=wAB2A32gIxoJjoLCZjmtxfnHsvlmYwlVr7R9BeaCDCcXc4verhP4X6bX9KKIWmhHYh
         +CCWeq8T8LOlwdKJGznjVabQmGMNxOOqc26z9uWkcCBVlXK+zKEHxq8hk4c+hpjLDXqo
         Yi4rRvN7MIvsMxsFzaezpK4gPNhXM4qYqa87ybeWiEucbcRy1gVM8YfvOkGzwqFsFcYn
         MlOLRzzFfkb2aDPrzH7yHXiaPxJB5L71z7D9yIVaGBhpl0/TJGai0Z/w6+kHRfDyCoSS
         PZsCpBST7EY8jUDd6U5/bdcY6vwKmpJTNT6ucfmKtuhLWSQRMv8kgUjRTuaoDHvRArGK
         W2sw==
X-Forwarded-Encrypted: i=1; AL+hErGFd6OjlQ5VyqzfDAFkKsI/6L4/DByUiqv3mEszgG1avMOeDqzMY/LAvV2z6wSinl2HAkk4XHH6p/0Jl04=@vger.kernel.org
X-Gm-Message-State: APuU4Z81sx7OtOJ1++p5BsjWK7whKYwMJoYsaj/83OvXdA51VjN5pBca
	cCOfvlsx7R3cSHxzQ4Y6igGsAW3kdmo0BWlhcJNNYOng6sM6ux0WYT9+WxcJJvi7pmyWf2sQ3pf
	DPewjau/wKA3ERoo6It3LQZYGoozRkj9aA5ZSwXHLqjJl6+xtMtAHUENMncQXjrkDKS3aV1yA5V
	Dz8bwXJJrJZLeD4qubo7tGHKr1E9NXB6btw7nWNW4=
X-Gm-Gg: AZFdTZcC3wrtYnrQKNae/Z6iGAXZmK+S6MmTuyMwSueJWWjU5X+S5i5wlD5ZgYBcLXo
	qxGc4WahQrysNZYDf4H6rGsrHENzW4CcG1+lgTtTBUAadDVY9zfz4x+Hw8XBDe/kbYNxlzHJmtZ
	JX4yiA415it1+kHWC+EbXbqn7JBnbOPOMIzYPyO/svm/19g89Kzeb4jnhpUk3RibH8AR/2MMdOe
	yhgpfpl6Gk7/ZlxZX7dIAqCLNAh59Lr
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b41c938935mr42426169a91.37.1796334272457;
        Thu, 03 Dec 2026 13:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr42426127a91.37.1796334271948; Thu, 03 Dec 2026
 13:44:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <875wxjipfb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <875wxjipfb.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 13:44:21 -0800
X-Gm-Features: Aa3M54q_7NYNZjhoK3Q3i5z86TUPqpjUSp6HJZPLIxvRxfXl-GrrdddLQt_JfUU
Message-ID: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX4tG2jXiFv/+/
 KfCmN3pnnim9/Znqd2IcId/N8aLNDbe23rLyBhmFJW3r5kueIN1qguURVnTmGgh3GL2rMhP6x7A
 8gskUgjH0mdOeQ5ONbO25R5anYggkbE=
X-Proofpoint-ORIG-GUID: ubYE4i-VFdXX9tnWEpxJcpF9aO83KbA1
X-Authority-Analysis: v=2.4 cv=cZNHPXDM c=1 sm=1 tr=0 ts=6b11e2c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=90P11HVAEgPWT-inH5gA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX2i2s88T+3KFF
 U6r3RPfoejlWeyyEdFp+seT3gQo7CWbugIz7OjSuED+YB2sr7q43yCumnGlJGYruIJu5BZxq/oN
 bryWB9jJ0F5v58KUcEg/PmVRZfH7d9ahINld+V2Y7Zr6W9LtUGtK6gwy2JxhkqXGX67uABAcP2a
 jaaX78+i5gM4TYk1M9HV0yXICx0QHefgwqco6AMg8rGlW9xH7RuttabJHcqYOEv/Gr5klREYNQt
 r679plEe+9qAmWNdiKqKqr6Vs4JvLos/T3iB4Tl+cwpKlSwJo7QbzLXZPa4jNBIc+Xqf+/Kqsef
 Fo4SG6H+Xv/9i1hIMUT5MLsYfBz6Iw9vJOIO/0gV6ABy508xH8LpyaHJMylkSW64AgDzEThnlqU
 6qwURCpksrSRsp1ShkbUmv8TO2Czp5gpapKVTk1uNiz0G/gWkFwtqp37Ad0ud4glZTV0yx8dmsX
 N38JdRWSoUZwAg1CHbQ==
X-Proofpoint-GUID: ubYE4i-VFdXX9tnWEpxJcpF9aO83KbA1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01

> Performance thoughts. These two functions (__dev_queue_xmit and
> sk_validate_xmit_skb) are in the hotpath. The static key is globally for
> all netdevs. My worry is that packets that doesn't care about PSP has to
> touch more cachelines during ptr chasing. Cheaper, less instrusive
> (flag?) per-skb check possible? (Or proof that it doesn't matter! ;-))

Good idea. There is already a per-skb flag for this. Whenever a
METADATA_PSP dst is attached, skb->decrypted is also set. In v4
I will have the lookup test skb->decrypted before looking at the dst.
And skb->decrypted is in the same cacheline as mac_header, which
__dev_queue_xmit() always writes, so that check is cheap.

In sk_validate_xmit_skb(), only packets of a socket with its own device
offload (kTLS, PSP), or packets marked decrypted, look at their dst.

I measured this on x86_64 (AMD EPYC 9D64) with CX7. One thread
sending 64 byte non-PSP UDP packets, using perf stat on the
sending CPU. To turn the static key on, I created a psp encap action
which no filter uses, so it never runs. For the key off, I created a gact
action instead. Alternating between the two, avg instructions per
packet,

  without the series                  6768
  with v4  series, static key off     6765
  with v4  series, static key on      6771

I suppose we could add another bit, psp_decrypted, so that kTLS
does not need to look at the dst on these paths. What do you
think?

-Todd
