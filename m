Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002894;
	b=fFkkEbtR7lTYw2yht/0zvjQrQq+jraryUUqcDdSR/Vmct691KouyvjgcK80i81NKHsf4
	 lm57TfY9IpDrXHsCrNMuMi9L3W2PY8vwXWjpcGRrrfK/RI5agcefQJi8AnPaqjoX4vaMm
	 DLgWBqBe/iCAIK9HTrmiSYNUHBgmmDKivHgLwx9SYStwmNSlcVrUfMwJ9i97mLQPj63XC
	 HASkA14m8cOrS+r32VPYAMsqINX5PoNS4SGSbV/vebUEBA7DEjYicM14jTaLF0d6OcDEM
	 2hoQuTpp97X5J1BJo0JAfrrY0SmDCADtK6vMUPzdYU+pP6HhCjkc1EU5Bd9Xe3mkK3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
	b=KxTNX+lChA2bWsFETHErFe7WKgmY3anRwhPly3dyoXtoqk55lOy/G42p0W9WoYcFruN3
	 XmvjsRpglYUIZ7MWAnulJjJ51sKP6m8Z8gk7bqQgeTqfxrN3Naac0XA3H0/eTYtZ93kGb
	 yWrNXIyS+XSFqBzs/qGr4RS6pA3iFKgGa6g5tA5CED3CnGRB/HKuObl06fmWsIpprXWVF
	 nJoeB3JKdiHEast0H3Ymf9pihvoC1Kvp3p+RTCffT6VSyxKAKp0mK45z3Kjweq+DT3NB7
	 Fwhx5fuqlvZ7AwvkWUyLJd3erXg8TWzJKdxiTmVboZi++koOxMw6EWmDhsogK7nQ+zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCoNT9S1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208E5606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 208E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NhaYkisf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCoNT9S1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvKaV3192384
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:28:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=; b=NhaYkisfzeozA8Hu
	SN3unmoJxicj2orAGU1IYH4FZhvl5oWSXMgGq4/nbpv7SGIieamsTslGBgQApfIa
	ZAlMH7NzZkJBptW7gYuP5Y9MugfeXuNqBb5MkGFz8gxT5T4+yjKfuYTcS3gnP1bC
	niolimUpYsSz9zw6kkCZEYxsxo+yQBdSMmfluNYj2i3JEO1Tm3HzdFMfBixG8ixQ
	cpbNPWhBW3qA/7So1qFxsHVErE1Q+tM9dCQYzkF7poGuVYO4h3DAM+YJkfpHfHj3
	DcBfAXwk6M0NoJNY7dpCpiK87kCWFFTYI734x3HoNGjocxVI/9t2C+Y9Bdhg2cvl
	84f9kA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbay7y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:28:13 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e93ada888so616480241.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:28:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002892; cv=none;
        d=google.com; s=arc-20260327;
        b=KCAmzOdV4USuqxX7Fi+Sx8R5fNPkiyV5kGDiLM1nrEiI9J8KH7mV2iIX50JLxHjwQZ
         4vfdA5NHLFLofDYTMI76T1ktVuG3PLFELZDUy6XQHucInB3nYPDRTrDrcObxHuFVavWs
         c6+VVtn8mWhoJeYm4p2FoCE69gfzhZKhwrGPutehB6/nE3EB+/n8G/R7HXEq+SxvF8Ja
         dPGtOyNnNRuD/pST9BMuG5FAaHHUbVzS3Asj+Bdo7Z9As7vqVM8cpsYBIvq8d8454Zf+
         KHlbqWIdqvH62wLhEIIrgKNJePUNKSWaYKomIP7aOUU03zFNCYbGj9sxSNXqF1ihx5tB
         QpXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        fh=a16YzdS6ioNrnyDuE6Y2ljZXeczhFZfexO3fWUjoDJI=;
        b=EGVf4BpmUQVmPvIjgrxZdPmsUe/KoQTVWZ6XRyJ2R3W58rFtMNa9E6G90Zy0+rQpyE
         RLyoadZplUJVv05tAKsp6hyLdSeil+pmMCdbtduKA9OiZWeGwNyOo6CRyf5CsMm9aoVp
         UqvebQBqQ8G4NTWgw2Q5VC/x5vImuJjXuZeD+VrV1MM4iXFWTKpulUS88TdilXmh9UMV
         tZmFwJNBLhSS8nRpBKrQlCWlAnUC4OAIX003h1FbKWonWMf4Q+UzAdzl0LzdlLf1bRtA
         A+kEaNpZDKvwhNBniElgz10ngNWZhW0cTEL0IjCafBgFFhfu5Pv8RA+JHvFFOrEQKERf
         ZY2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002892; x=1797607692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=FCoNT9S1mt24NWsxHP9dboVR8FbraDs6f0AoC99kxyIarx791IzN+JYmVwV33GWqvQ
         uFKCc4OWiCHXFc67CQjI0IBx6NT2hOFIbT0qlk48qIYiT6qvbi9OE4/pJYkfhMReVtXU
         Zm+e7stkNRs5viPVQtjNiBKQQtol+6xqFplbdyGOJJZIelr+CW4/4PgOO8qhkT6TjN31
         E+Fe5x8FzjnaoCPMs4PD5EWIIuwxaa9ksmv2n+Nudaw+nZAhqQSMhQdHj9Qh/hfJNgsb
         QCW9V9NqSZH2p37K1ywa8XOwzgUJVY9PavoygTGHOGJqMpgKwdZjRc4ckl8cQYhYW+Sm
         NJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002892; x=1797607692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjn2recrM7QjqJjS96XqV7tYKbIE59OrfG6NqzUGZMI=;
        b=UwfXwMPe+Aw056FFidrimhNGohjaLhjfwD7uQKwnUDaqf04U/HeHoUDYJL1KUZI+41
         PDin3Ai/z9g5Z2hpg6xicN7un9BfqwRKnccJijCMxcxUBP2jjp2uppoFDw4G5YNyBSNc
         KYZVji4J6wpj9LMzlVwRSO68AxJ+w+RbE0m/w8DX255Cp0l3QKTJ29sNOdj49VliYxP3
         UXnrZVDgfdx4QkngBao2suuQF8QJWrLWHo3BR3YOe/Q1LHtWl7LYMLHK0M8mYMcwxk5s
         JvRUOqLzpdu9JSdhHRHGRADoiwUJ2TVrqiae4wgwCjpi5lrJuBhObuCG3vsQeQEahfYH
         FqSw==
X-Forwarded-Encrypted: i=1; AL+hErHuY/lqW/WjQEbeUyq1J7VpT17askGdg1TNJZSXJ/IebEw+JzS0oPoDJ5+irsDFypGlfsZxylf4yvHIxVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBKyPM5Yr3nlaccu6CTZ1RXNMKDO8r12GYUd9H956U6u1TzSUn
	sxuJimE16ZLAlaIDDV5/pp7UL/tEtffB6TdfL1bf82cpwDYoPO6BNmG39JpgXwHzoUBWdLDSEAK
	2fNKxh9JhncYB6Kc+l3UWu7/ZUrP4BY28YrcuEOoUKK7l/OHruCMyL01z4XODMZZOmDvTOuCIqM
	fbHe/s7r9nTds2LyYKZBO5i6RTwqqt6t/2JEhs2tZsGw==
X-Gm-Gg: AZFdTZcKCQuRhr+cY0VL0sW1E5YpBbYHWZjWGd2Ogw2iMerwNFB96hOZIWxuSsiZbN1
	o7meR6X/ewPzElZ0A4pYjoIzaElUzrSpIAcLUPNAqiaZBDdUuMRjP57Ot5gOzX6Mxr25m6OsXMX
	O10Y43nJ//eDwc4IHIpLgw7LT/1pQLu3OgT8rKRn1eA8HhzI93wy6a7L2iFAPOzcS9lvoZ
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id ada2fe7eead31-7db77cd686fmr1311170137.19.1797002892255;
        Fri, 11 Dec 2026 07:28:12 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7db:14ec:f6f3 with SMTP id
 ada2fe7eead31-7db77cd686fmr1311150137.19.1797002891747; Fri, 11 Dec 2026
 07:28:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:56 +0100
X-Gm-Features: Aa3M54rU9voWVRueHWhllGub2vdE7fzGEoxUUy7POY8KH9oJ-Smfcnna0RI7ye8
Message-ID: <CAPx+jO8=DHkrvJ=k=7K3tGYHkZdBye8p4u8ENs530Rzp7KuD9w@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: mediatek: Add support for MT8196 Ethernet domains
To: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
        kernel@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXyfRHoY7mafnT
 BOGjN8BE4fUPiBwKWihc+3kl4z7rSnLAw4iOEkeTPuA17b/lQzALZg/vNkXHhnKT3OUEiYwx2OA
 2KPfhWVYni2z36OYS9fMgC/TTfJKLEk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX+DPCJmSydmwg
 UCvJfuoy1hLNrUB1gcETVnjEdqYamDFxhaNJCZHlP5w3jAhZBkakRyYEw1npayOqdxKFbpcvg+K
 P+C4vfY88rWzN5g6IWRrpoTBoyGzVfgWgbNP6yKRTk2E66IZevV8ATdvEW8RKQpW/5IxDMMre3P
 ANxSR1iMTuJrG3x8BseOcmppkOw7NOWkXZBFXq6fGQ8CtHm0bYzDjzCq0uwV04kciNLsnpbAYvz
 VxZxNBBUi+cDo+WrZuPest7ZKr1i/QkzWqtj2xkRltIxIErlkM/ywOy15grC++ejNCtaZQ1122D
 85YXig9ODat557Koowl7iFykodfDh1yJecTzoC0VT91xXUxX+8MSQ6IMVqaRdsAy3F6wRB2gVVM
 6nEQikl34K5YWrNZLWXtU5asFYALS149a2Bjsxf82x+mIl1fEhzBXfsP7GxToksKYGGetMjPHRW
 AePYQ52NIH7D+/Cc1JA==
X-Proofpoint-ORIG-GUID: baIQV67C80TWz9lvWf2zwdbNR6n4R3gA
X-Proofpoint-GUID: baIQV67C80TWz9lvWf2zwdbNR6n4R3gA
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c168d cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=QX4gbG5DAAAA:8 a=eerWtSv1X-ZjWBu8iXQA:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 3:37=E2=80=AFPM Arnaud Ferraris
<arnaud.ferraris@collabora.com> wrote:
>
> Add support for the Ethernet-related power domains of the MT8196 SoC.
> Those control the Ethernet MAC and both HSGMII PHY IPs.
>
> Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
> ---
> Arnaud Ferraris (2):
>       dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
>       pmdomain: mediatek: Add support for MT8196 Ethernet domains
>
>  drivers/pmdomain/mediatek/mt8196-pm-domains.h     | 58 +++++++++++++++++=
++++++
>  include/dt-bindings/power/mediatek,mt8196-power.h |  3 ++
>  2 files changed, 61 insertions(+)
> ---
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> change-id: 20261203-mt8196-net-pmdomain-acd08dabce15
>
> Best regards,
> --
> Arnaud Ferraris <arnaud.ferraris@collabora.com>
>

Applied for next, thanks!

Kind regards
Uffe
