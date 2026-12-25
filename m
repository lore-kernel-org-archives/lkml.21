Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169200;
	b=CscoxN5fJ/LCfHnG530I8cvsiS2amfr1lEgqfq5naU9H8SVRFNxp4JrSbFPScqLvXwKU
	 JXkDbWhc8PYD74RiM9T7VXdVCefVpt/Km5Fur4DyxPGKx6QIQLbkaMBm4evr752zkDqqH
	 PgzzckTo+zU+PZjiqS5NEC8hoF6tICraGB4DoYeF9YQ1EPSIs/FlimBz/MwIQx0UhTy45
	 6YDqOSzH+zOfHkCZ9ACo5z+ns3B/8RwN6ew91yMftdtz6JlTKisVWrNc69GixD3dUwoaa
	 hmDmTE3HE6NEA03XybAYxh5m5bwtodEZP1sQmuFVISjdzf6GbBbhvbl6Z6GPGze6IXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ObN5yuDZ8IVOehr5qe6r6I+YNKYzY9bHbAXJJ3HjHiU=;
	b=rBsZfyJUobnJMAZgGx3hgsU0QzLcKpvUkzdSlI1Bhwf3+mrA9o0X0HIyj00i1OVPE0tQ
	 xE+ZbTUb+1CizNG+t34J9dVmqpWmXwJD9gtzYMV81OZVm3WcsO/vCxPMBTUT9xr7eHmLv
	 KG9QIg0iTjyiE2KdUz83NofhXKhn3a1T+mRqkSZZhr0qpNdHbgAo7cy0LGqheMtLeOhNy
	 DTJgypMt5C0w3dB80sNg6PR3I94YB1iN2tj2zHcRdplXcmGCYuW2vsveoNQN16kxkOh2+
	 LaIfgdgt7Am9m7F1DYZ+OWVILNNnaoY8l3MSKQhd6NEEybcH4XCFk3UY/JgLaUiVyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjfHDxPn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CE7+gVIQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D8F606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D8F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjfHDxPn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CE7+gVIQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0R8x81993635
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ObN5yuDZ8IVOehr5qe6r6I+Y
	NKYzY9bHbAXJJ3HjHiU=; b=gjfHDxPn1B5TRSFYA9CnrX0unUhw8h7A4gqyp3p5
	hGGZVOz0XhXTgBG0Gn0f9t3SZULQa8e2nR6LHvbARNmcOWoiIXi+tn9ePP5mPvix
	4pyHDaeG7/RJpxRTj0eDlViQrOx/vezYSnZVbiYN9mfOOlJ+Euh1hQcrK9tjCHdN
	abMx1XP6jWxBuuZgf5mrToyDLG3Q5WwzK0qda28p9HOrH40uK4J06fSp+48NVZ26
	mMPyFRIV2wwfcrVMOKAA3KLJ264kvlNOqhBOEq1V/4M2X2zitgKXQ7V6ehbiTAfo
	dwC3Q4Cept3dY4NN/1SYeccYUkMzbw8Vga5hIAwhhZgujQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00sba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:26:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aae88a7b5so10493768eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798169192; x=1798773992; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ObN5yuDZ8IVOehr5qe6r6I+YNKYzY9bHbAXJJ3HjHiU=;
        b=CE7+gVIQgYCmPMEb0qmB2gNZOV6snIWnU2ZlGkX2QFttiUyxHlp2v8+1cvMyK2G6q8
         jBXESDiNlQEP9NFSxz05sZFjmp1ZbwlFzPrkvORR5WuWmlfcC6jyeR45fRX1HGGcEYpL
         hvJMXn+miQYWi2PtK9h2wdnHJce28eRPjgPVYRENmCR3Eb0eqiBaGEGKOMcg86mEEDsl
         /tW2Yy9Ycgc46KgSNnSOcueCJdbvVEmq4E2he65Hl5iPnVXBSUGtS1qtmyPr7b25eZdo
         KRZrx4pj68L73Zg3G51U+2gaQNAyFmzUiKDFq+0ya01nrMbzDH3BdBG1Fv+aSgI2wQAf
         umuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798169192; x=1798773992;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObN5yuDZ8IVOehr5qe6r6I+YNKYzY9bHbAXJJ3HjHiU=;
        b=Naw8R0gj3vcH5aIaPWzimL7yrovV5zSEog4TLqEimtIE2+YQa9nmoEwVZG9MuV/KlL
         V5PjAFTuR5MORYzvcb/6dpvi2qOvDvL7u/17d04M1R3ZL2SYinKOOAzyYPUFtsFf8cOs
         Ccb1dwbEnMgtrQx250QAbdRE1Jg76df8ZYC1EghnWYkfwglqQEb2taw8y0vSG2z7EMM6
         yqh/3tNALWukQVlO/TX2ixqFgbgTld0f683fUTlZpQVkxEwDbLswIoM7VpydaOaRlw5L
         yER7ehGQPXHjevBOyR9QOo2RzxTYgXfQyTlkVLDp+vrmjh7RUkNibJ9voTGEgwln1OTz
         sqsQ==
X-Forwarded-Encrypted: i=1; AL+hErEPTe3eik1TDY3gOXFpqhNYrPMYjWC++hZjIeKS5kY+7RcQ/Y4SxY2lZhafnbjGVr3doXarpo5FtNHbgoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMi4lLQ8Xf9PkZspPKj3e9fPDBGVZ1OULSXOkN23Y2R6KXjAaA
	7P1jy6HP1qzbbJ9lZ1n2ta5YdnSFNxT5oxhdsGorG1b/i5Ezpxfs3NGflvj5P8tYOPKBPGNf2Gq
	U6BChm7UxQwb17Petx/PM8laOf7kx4iczcVOfk87PscUgmyUOMX2L9hoJVdhG1jr6yBM=
X-Gm-Gg: AZFdTZcHNJBrpQFsRrStnzFz4GN5/XPC62rtN5QOTidS0VU6RiaRimvlTyb1E35UUgl
	Q6jAxudUmHoSY7e2ol+l6emeniY9jsm44buutsKHg2sixJEewQ/MInCgxpJu2LAxpTEiLdMLV9Q
	wXmLDFjxN79BgaSNS3kYU00W7RPhcrVe6mF73Q6558McheWUQBw8J3+iKtQ9C7fztXHcAt/efgS
	GkRFPxD1v6OHEtclmScT5HbEN4U/ZtC9pc2oT9o70mquY543GSQUMnjjGflGbL2b4dti+g6oJA1
	HC1FfcYvqbTQqVz4kRnXspw182bc16hcBakaOHpliEJ00HbGJAm5fT8L5HtQ7mNulp6JxqJ+nNH
	PAEaGPuUSdeb3qNfXUr7MN2L4vW4+ZhiF53ah780G109C3ebR89ogmfJhO3sKmaPPKHT8ORhxWa
	PNZTTRasLDh1F+YqKv7Bm4ao09gQ==
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr15173836eec.15.1798169191722;
        Thu, 24 Dec 2026 19:26:31 -0800 (PST)
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr15173812eec.15.1798169191204;
        Thu, 24 Dec 2026 19:26:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm52930304c88.9.2026.12.24.19.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:26:30 -0800 (PST)
Date: Fri, 25 Dec 2026 11:26:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <ay3iYd5qrYZN6iWh@QCOM-aGQu4IUr3Y>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
 <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
 <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
 <ayxzwjDX3_o5HUJD@QCOM-aGQu4IUr3Y>
 <4738a6ae-22c6-4535-b772-ad2829418726@lunn.ch>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4738a6ae-22c6-4535-b772-ad2829418726@lunn.ch>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxMyBTYWx0ZWRfX+P+hwZxLHOqK
 Nf5FweIcLCStKWJ1OZEKnS/yRVjHOPWEGRW41HZWSeTx8DbV/nAS6pNwNzNpa7r7fSRhhgHI/af
 0RrixuALlgXiEpsKRPq2yq8izE8qMGEYUnMti1yKuHyiOf2fHkJqqVX/40LYTMpnZakyp4t5xrL
 Zj69UcdRWNNOtTNoKpDFs1fGOUFDeNSQWv2nRbwvTKo8YF575b9sSSCZuep11neJifAaVvUk8XM
 72hCKLxJniKMOQN1j80/9ZYOEpMNS19Q0nyuR7WuigBJ9VQlwHH5whxx3e43hkpm0ASbMrAhWvY
 TsWikBz2fTEqr9jjcgJVvGZOA12yYGGcnslT8gWo6n/0KG/LOifmiMZK08Wow9+6L0TSUvlPSmK
 hIES1weiKo5d+bUK2jpIKqLybvPBqHpiOqU+I/CWG59RhTnRIpOTFaAbvZfegQjPKSlFT3qFlYN
 C2t+1tgHPdkXzHr8n2Q==
X-Proofpoint-GUID: BrD3hssn9fq7peSs9mCmirajQAJGtr2d
X-Proofpoint-ORIG-GUID: BrD3hssn9fq7peSs9mCmirajQAJGtr2d
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2de268 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=js-9Txstot-ozs2gNR4A:9 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxMyBTYWx0ZWRfX5lb1g2tNWUcM
 9SXstFkkByvgUUQJuZRC6UmY/cH4JINiOSnfHq4RHRq3cwEaIkfAGy1oB0XQkHHiK+n+kQpzjEs
 IDSQaz4AlyyR8y6M5CE6fDeZwISFPyc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250013

On Thu, Dec 24, 2026 at 10:01:22AM +0100, Andrew Lunn wrote:
> > Out of curiosity, has a generic fallback in phylib ever been considered,
> > e.g. a driver flag that says "this PHY has C45 MMDs, use the C45 abilities
> > read even if found via C22"? Or is per-driver get_features() the preferred
> > way?
> 
> A C45 PHY which is discovered by C22 is a bit of a hole in the current
> design. The PHY driver can happily use C45 accesses, it knows they
> exist, but the core thinks the device is a C22 device and limits its
> accesses to just C22, except of probing for EEE via C45.
> 
> There is also a mixup between C22/C45/C45overC22 bus transactions, and
> the two different address spaces, C22 registers and C45
> registers. phydev->is_c45 represents both. It really should be at
> least two different flags. The PHY driver can then say it has C45
> registers, allowing the core to then probe them, independent of how it
> accesses them. But the conversion is not simple, and nobody has taken
> it on yet.

Thanks for the input, Andrew! I would give it try by starting from some
RFC patches.

Shawn
