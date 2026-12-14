Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265042;
	b=VHhTqirt2mAYCFhvShBBvbwMKKpMAZdWcED5NDgZVEr2YwGtCLbtKMTkQJddd6d5m8Gp
	 whUHyya5Y/ktez+eY5IOTIGPqgTlzbI3IsMq508mLnwtw60ZmnQryEqoKMpdZgtDVf4Wr
	 LDLUZcZUpH646hJzNrq4Wx+cH77rh7KpcnaZsZ29mOmbimaKefcXsidPOtD76ZOmY6/zO
	 4z2scIqTOF2AYa5SgDf7sr9m2QpEz1vSzlJD7U4g43DiCV5x0m+QDmqb03w+iTqMvvIZt
	 O5VgQynHhYWrTbWZ//OQI00k/j+RjZpC6ZW2XLUwuZpA/T3XCK/UxgmeQo0QDxawYIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
	b=2O1ddyzCqRd96+QbyjIdDP3glloEEF36QSSg9XTw+qaccG8YMGevm0SVBlJ5g8JyYhwW
	 Tb6pukzF1IFR8TGASu/bXZcIqGkA5IIGD3+WfoXVY66NG1XkEDXj4NupW9JgJpvZoqKel
	 wXN4QkvNxFUsyAOGZ30RaBzPXxlhOL9YagQEn9KT7NSdCFl7niiA9hrXEoN8ier7bcwXg
	 OzJOEqSEoJfc7tleXv2uX4VDhF8vhryWyDvW+nCNAxw7o3aOmhZWHtjnprUmjWQlwdWTT
	 bsXRwdgUKy2dvNY0MyJoB/3i6Y0BJNDpnc76kTa/G3NjzuHCPfMNVWSNz2/xiaz1TEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JI7yPCnC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYpoNSfF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222CC606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 222CC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JI7yPCnC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYpoNSfF
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBC6s1297186
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=; b=JI7yPCnCsmqTX9RM
	pJ7wwAX6Aeipak59BUP9MPFiXxmJPVHByAH1lwqePdc2AmQ314T93xPLoRp62xYy
	rI08LKdlZ6sW5r/kqFCndiz3dnKh3zSUYxctiWsnEavda/BAIMGpG3JJQeFblTcw
	xGHy4wowubf/M6zRQHl4rImAhrPB1ItDwOHZE1Dh8DFlrYqcNZnqr/W2XDh0zRBg
	X1EE4WWDyvE34iTTvG0KYml+nBo2ZYjjLg2xAVuoF1ySfIW+77V113BSkAfBavsC
	PeCo10f+7zTfp4A+f7u2ZBF6qaXU7vl0LcM/btiNPZWdMomdfLG/MRG3FYB15qAK
	qND3ug==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsk5bh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:17:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0717e54b0so34126925ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:17:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265040; cv=none;
        d=google.com; s=arc-20260327;
        b=b4XoUqBgLkXy8NV0zOc4ouvwEnZsR83u902AAH0apcKWgvwT4SOGnOMmH72HojIUM4
         uQd6NJN7VcYiPLs0rnkaBMvwzWxcEZhWRvMVnU7jtLA+SA8nmzjelRAQosbdKy1sweM1
         yDLZEooTwbrzkrb/huMFA+zrzUVNd1I2Yjxbh/V60jcgns1XwTi7AuuFSTVvq1SkC/An
         4Z55H+DBjFHosDd0t6kPoy5B1b/7HciCGbMDrHy+nywyLHp9hO/6X6cysDZxXwq4ktzy
         omFwjy6UDdH51vWm4wKu1YBpwP2z5HJ22P0bj7X970CLiJkBajKz+URSVKf70Z2/X59X
         BhCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
        fh=atPxLHiArE6JAFrJYG6I00eDtELNuntkdCiZUhyXSCs=;
        b=Av59FrSc45+iv+NlpbdVwmb4tcNXzDhOQOdvwxRVOWwWmbtuJoxpmXBSlJntbFDti5
         RbHw/gSOAe7a/8WERwqbo8aJimAmsorcuZb8AJHbFIZ+e5sWu25rrhiUZLkjHyfPni8T
         gyyswrjk51wWo8rkqNB0wB092ZHmB60CiHBSFFLwZ+IkpgSmxX7qnz5ZTVYPmyvq5gF9
         yH+ib49IpGXp4pmWogHSKMr3kZUveZBRttOsNY8SIK8f9EFaF0JyvxpOjs1d4vXlBfeJ
         mQVwqG+Vx6XuVcuknxcnLs8wh8JFI1ImQV+n5egdGgVqQsPLpmPT689W3QlfCxDh6qgR
         6R4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265040; x=1797869840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
        b=FYpoNSfF7TnOQzbPsnBn0Vc47TWozJZC63mIxTKAq6Bv1seFn0q3vMHhhkKXTwZrDz
         V9DQ+79qt1aKIe+/M+DWm4XpeQbKI+6MRy5o4WgOI8WxHl8YwFdexhpfwLa19BZFubu7
         y6T3vG7/Ng9HbdPc8mM71Fh6Uc5BFAdIDG5Mn6KeK7DaMtj89jszjBc2k2vAPVZYalFG
         SZLUK9UH6KeMjiYVd3X1ogzK7d3ir16KMxUEQKAbgYJPrQe9tVorK5hi8ft9/WYsFdFY
         BPlCxaStAGsBfUddGbdk4iRHdP8TzR9eed1pw5hKaHC9vY8YOz5Lnwz9415qmJmfsBow
         6fQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265040; x=1797869840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2TPKNsfFdrV/4Q2mmWSKUNacBmQT0jejyihAhbDQ6yY=;
        b=bUSvRkjik6TH/bvJgtM/hbucXEeJXo4Bk81AGChs+CbyzmybjSVsYTVgNoHfXCff3l
         wloUQB+QGnQ/HIaT991p+9+dR/sKXHFfesiTGVuYlTsIr8IoKe9wJ76RgsIlbL+t2RQV
         /W04zFD2/6g0ObUNBPYpImLnvUHOMCI13LfpXaIPqxgvfNC9oIuOAqa7QvEs7YMU5tD9
         /wnCjV/JZ7c6GhB2D7FSFK4+dxHa1KPtttXBtA/ABcwhxmuJ9/WJAB4ZoVOZQQcGKpcO
         UMFXZvvvjm2Ty0eG3wIMstQ7Ex1zEZ0isy4k4XWhhHw797IcGg8WrwTcu8oBJYgDkxAr
         8xZA==
X-Forwarded-Encrypted: i=1; AL+hErFvLihLAkRMoSn5ZyraF3SBX8LCIjeiRK4SQY01hPqXZHf2Ns2WwJFeWZ45cv72E/IOzNwDgd7WBhJKkas=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNEKYD1gDass7gBRPixIBrStlK8n9QYIvEsqQcCMD6veY/3u1p
	WPEdTO5HXw5lm8rIDnpSa+dQ79hjm57rEJ9s5U/2gtZi0jfhzAImROBrH31+Vq698vv3NZAXOJ+
	njgXFv1dBEQau2xfsigDwq24ikF/ldmZmbTVAtBdm9Uh5g8JD2KNZi6eH0acbYE6x4yciYfaSAa
	9cBOpPGkdZV/hkm8lqn0KT3Evb+b5jsNlUs6duxvwLhg==
X-Gm-Gg: AZFdTZf4+w8pTSWZYfjj0qYrbehiUL0soNsruTATp2pVPL+mLJ7IiX0cmtS71ufG4GG
	5ueTimWTX2k6p2gliU4uGOxj2BYvneRNCsukWcWhHybGtRcCU7firaeXtiLTVytstpWtEgMUXqC
	gBplpNUhBJiKDy+gzVCh5m1eO3YnW9MXM4S2hMTrleIQ6oFLSi9bIZfl5eAwzIS2olJkme
X-Received: by 2002:a17:902:ebc1:b0:2ef:a639:8b2e with SMTP id d9443c01a7336-2f4a92ba5b1mr54707895ad.33.1797265039894;
        Mon, 14 Dec 2026 08:17:19 -0800 (PST)
X-Received: by 2002:a17:902:ebc1:b0:2ef:a639:8b2e with SMTP id
 d9443c01a7336-2f4a92ba5b1mr54707585ad.33.1797265039343; Mon, 14 Dec 2026
 08:17:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109081813.3846-1-changhuang.liang@starfivetech.com>
In-Reply-To: <20261109081813.3846-1-changhuang.liang@starfivetech.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:08 +0100
X-Gm-Features: Aa3M54rV2p6r3TKrcj8itE-K6LaW7ducELCMIp8j9XF4E4wz-5L8ou3uMgs0wJY
Message-ID: <CAPx+jO-pFD1xVxeCDjJxpVht4K66hY=RYjfepPP-7qi+UqcCgw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] Improve eMMC performance for the StarFive JHB100 SoC
To: Changhuang Liang <changhuang.liang@starfivetech.com>
Cc: Ritesh Harjani <ritesh.list@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Shawn Lin <shawn.lin@rock-chips.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX4Fk3544vaPfJ
 4B3uqsMCdS29+qr0fsbT5a+wVySeAiGag+LKHZ55dHB/w1wdAQdvWUYsB70XLnMaj/Z32Wk9bbE
 Fp4NqpAr1+C3OSMWkq8QR3OLQYjeuvo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX5C+7js/6+pr+
 O2FFenBnxjdOCzgR5fUgHLpc9QF77YTnMBJPGseb+NZG+1cZoR47jDSbM3r9eaSisatTIDnRzO0
 WTXWWxDPjFEdl0zwVlilxwRMKq926gioghxfhvHUk6K/AluHFRVkKlfXhmvXnnqF9LS1Pu32Xl+
 nYrBz5Be5EFjMTm7S+slZCkyfydeaJDG3V/CHZBj9STZajS57e3bsyhMekkup9r5fXmC1mneH2H
 PLAuEZiGk80sLniL0c6X9iiKm7EahDnVRnU56SwcqiKjm49EfEQcAToAQ50DJxm6stcHxh+Hks+
 IWg1C9bxaArAsAanC/EQHJO4jh+KNbPyewzq6yh+esPxkBfzJCAx0PNheqUHA16MGGak9XXtr1/
 v5VFVlgEZ2l8qjH2gPdWpV/cFViCezxUkS4ksuaIa/SuH8jqZTAN4hBSGKrrR8fhhNCJ5sPqxOp
 RYylCZAOXG5t9KdlSPg==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b201690 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=Bq6zwJu1AAAA:8
 a=g4n6s_l22fGBxNAyCcgA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-ORIG-GUID: sY3l5bCW3-K-bh4WZBRgZHcBAUAyCzgI
X-Proofpoint-GUID: sY3l5bCW3-K-bh4WZBRgZHcBAUAyCzgI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064

On Mon, Nov 9, 2026 at 9:18=E2=80=AFAM Changhuang Liang
<changhuang.liang@starfivetech.com> wrote:
>
> This series implements programmable support for CIT, allowing host driver=
s to
> set the Send Status Command Idle Timer (CIT) in CQHCI_SSC1, either in
> nanoseconds or directly in internal timer clock cycles.
> Different platforms can improve MMC performance by configuring their resp=
ective
> CIT. This series has been tested on the JHB100 SoC.
>
> before:
> dd if=3D/dev/mmcblk0 of=3D/dev/null bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 9.38511 s, 89.4 MB/s
> dd if=3D/dev/zero of=3D/dev/mmcblk0 bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 12.2127 s, 68.7 MB/s
>
> after:
> dd if=3D/dev/mmcblk0 of=3D/dev/null bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 3.19472 s, 263 MB/s
> dd if=3D/dev/zero of=3D/dev/mmcblk0 bs=3D1M count=3D800
> 838860800 bytes (839 MB, 800 MiB) copied, 10.7587 s, 78.0 MB/s
>
> Changes since v2:
>
> Patch 1:
> - cqhci_set_cmd_idle_time() is removed, along with its EXPORT_SYMBOL.
> - A new internal helper, cqhci_init_cit(), computes the CIT during
>   cqhci_init(), replacing cqhci_itcf_init().
> - Replace itcf_hz with a driver-provided cit_ns field.
>
> Patch 2:
> - simply assigns cq_host->cit_ns =3D pltfm_data->cqhci_cit_ns before cqhc=
i_init().
> - dropping the post-init cqhci_set_cmd_idle_time() call and its warning p=
ath.
>
> v2: https://lore.kernel.org/all/20261104112657.110536-1-changhuang.liang@=
starfivetech.com/
> v1: https://lore.kernel.org/all/20261014121222.31385-1-changhuang.liang@s=
tarfivetech.com/
>
> Changhuang Liang (2):
>   mmc: cqhci: Add support for setting the Send Status Command Idle Timer
>   mmc: sdhci-of-dwcmshc: Set CQHCI command idle time for StarFive JHB100
>
>  drivers/mmc/host/cqhci-core.c       | 45 +++++++++++++++++++++++++++++
>  drivers/mmc/host/cqhci.h            | 13 +++++++++
>  drivers/mmc/host/sdhci-of-dwcmshc.c |  7 +++++
>  3 files changed, 65 insertions(+)
>
> --
> 2.25.1

The series applied for next, thanks!

Kind regards
Uffe
