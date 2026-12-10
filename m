Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925627;
	b=YFLwTJh6EhcfpEOph4YY5dBIj8V+zSKiKTwtH6/NCmQ6As9sn5xb60/1Ww6gZXhlNObI
	 7ETW2jwc1yOFdBRmeFxtRTZUIFcyGI4rUc9C4BMmwq4QdcBz5dvbZYpmfvrJWLpbsZj+9
	 +f+balbuB4Tdfc1XLjJdmDmVXQZq/Lf6YiJHLdi33x9CMkklqhG8k5pOWOzd5xx2VkHCX
	 E9v1+Qk+fzy0Ta/lQjdj9bw9Qeh/4TdkbaYuMs8HzsMNme5sv49DXTT2KQaop+kd0NQlj
	 0l8RIVnvPbt9yVqa5Zj6eKH0QdZSJsi5KUdBGqQT24orAHpZIq3iCNQKlTfTmJ2Vvzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
	b=rOwGBHY074G6kIFTtBYl4O8tQCCQJJrV9+wWdusifvoUIxe1ITE/Kmf0f0iAjnkxHJzx
	 eQDZIt7uJt6papu9WvteHV9jOBnMKrwRxaeV4QP+4BW477LJL1U6z/MXx8OdI9csA4JTw
	 5QC4lrbLEkuofIi8JvaoJ5/3c+zy1uJqUxtgHDHGo6vAAQ/2fxUpZ3Z7RhdcKT1ADFnhT
	 01r2XEORNU/JX4ZnzA01ZokRoGsiIuUbH4ZEj0jh/kkAZ7xQLOsVvGnrxAk4MFNrv3taJ
	 YLCHqvsdMUbz9WhphF4xJZjbrZZSD+rnEKpi8IJ+B8L5jWdNfXGplZhn3RyK18mTteA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIfICZyW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8zrit+n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA9D606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA9D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIfICZyW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8zrit+n
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACtVuG097968
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=; b=UIfICZyWfsn7x945
	Lp+njpP2zWxTOoDOTsuumjqSgMn+tYecIoWJTmVARrJseDy/HQQ5dgx8fTXSWW5h
	b9QT7vMs7kt8m94B3Al9Win5DppS2suulz1Ds3lwg2O3WioyZ/ls8V/qgjZewaYp
	dg/tshW7OFVyBUaY8ob5ZZUv7GHLXKWXBUPPASC7/+mF1T3fYKWJqu0z1VbT+TvZ
	YxnzJrITxSmCxz6MW45ZBI0+E+ZlD8hUscy3t7D8j18tvpgS9XCD/Vp+5ZZMwISZ
	xjVkXSolzN5tVxY2t3U9id5FgUjX6E2kMZd01EoE36nP1QEynY0gf28sLRruNVDx
	7qz9/g==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngjvnn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:00:26 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddf142187aso82917a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925625; cv=none;
        d=google.com; s=arc-20260327;
        b=db1xlfuRoCeWyKnlm6Ge0MDBY+HnbFgsMvMVxJMEJXPq5bsOaff8+aWa3JE2bzXX28
         yd4awo0s2FR1vPCYlElJ/lrTlytahdYJOPCB+MrBTgzn9pkZgDm93fSEG9kTS3mqYdKN
         dqKNTAGEDABs4Rt/5Vtpu+/LZgGdbnscFpLK+/F+/hgC048lQg5OK9+KIHFKg+HxkU/5
         C/Ne/4rTcYbiuf3c9wzTU2YFTa4XJ4va5v/XKw2CbEHVH9CivSBB/0B3tRW077acv6jL
         i73jQSgHzyXErun/FLoKfyzw2GJ6U2lTxtKY1kNeeR/4nrjWL7IRLCytrio/xyHANp9N
         DSpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        fh=+o5V02CPZWI5kQ9MUKUhz+1c0/L82lD332rvske9vd8=;
        b=rvlG7EcuDdmpBIqVYiTWrcpj/hbLn4C4KlQEXrRvjhryvP1zBq9igKpqSggVgPI8/l
         2EkqAGIkkKAflSo26f7SoWB4KRw1Kk6Re8T342Bv1WKmkiwBbhT5hq8+gNKxhHt1LEeS
         FNWLUkQ0Lf6lGo1W9qG3Y4COIfIeOluHcHdb96LXV1BhCJAolNmOrmP7uqyZGPrHH7hD
         7puMLQEfazTdaehb4hcHEIaXBnnnx7e6YIDqer8jhiPf2Xh0k/k0WThixNeWGXoMoBum
         QpNSB1pTscjSImDk1U5vZeNkwMmRV9vsW22Dj72hPiuq7o/IwzlHVrLegUErrOyxbeNZ
         fZvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925625; x=1797530425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=Q8zrit+nCIKbCGpWsSyJlWoxV7aPZBokTXcTN5K95LwlX+VhTX72bJWWG5VyKKhW6g
         RBLNg5BfiPQ8pB8CeSkwiYMfLKJL763agRebOP18qrMa4FcCjSH3gd8FI8YQVD0fluhg
         kgHL6/Y29/+7j3F9KOS4b83fKVb5P151ObqbizVbN3Hr9WWq6//CUTg3VTSVhhAEymKs
         0/KZIOHz9I9PnkrrDZ3Dr27Y6invEl5HoQGihv6Coec/cqpNAoqmmlEOiA8kZfF/A+yJ
         ym8mF5wwAczF8qqumOoFZvZHUA7Rl8j1bohdY4SJc7IfH8UmckcZDy3C4QJh88MLgQcQ
         Ilyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925625; x=1797530425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=nZKqbwa6PYMLXHcxtvHvgazu7UR/pwkB2yjVvBZNthGXMALkAYlUxgspTi4F6+DkJC
         /Ck2Trv8Puz9R8Abvf9bVdRvWhoH5GLChzfDGAUd51lOmkMDJU16G9YipjMv7bCm90qu
         qNqTAJR3lFkF57G7Z1V3YpiRW9kBYEtBjLoqrGYhSr+7Ga3NJBWOLmgvdoMnDE8w24KU
         jg7iiAMWi6gZOLgAaIm6hhfnvQVC6lX3zmxn9TyKrHhPuhlPAHiAeKF/zG2czuJtMiuS
         YeleGOWxyA5wY1nNcAAO6l6QOS04/62i6ncNkj2T5z40hHSbL2iFm1zq1pdCK+Ap1lqg
         HepQ==
X-Forwarded-Encrypted: i=1; AL+hErG3VeOI9k9ycy5/C57biJmn1NmWtRHDDUAGQSSToAM8Q5U9gBdpat92FicgMFN+zdsE5ZwQNA8/HJsQHZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmnUfvMxgRa9pitqoQEQWoNBZxg+WbbvN3c2ZLqPOu9cMgdpPF
	OEM665EGWo1WjQ5ZyFU5uhF45nf/288zU0fvmTfP46QShYNSs76bu1owCbZF7e9KDd5SMBmkRYh
	SOcUBPJk72Kpamj96bH5QFf1vKAz//OwzQBimsIiYm9B6ikmRhBfEOFV8oG2xKa2ZvvgXLY7kUz
	tfUBShaM1F2aIx1jTr44Qf3+fi1YX888EkAR0t010GGw==
X-Gm-Gg: AZFdTZd9hxqO6gwommEUXDV6MysVVu9fFh2mzvb7Q2MK/N6e6n5E7Q/GVcix4+0nPqq
	CkbfjqbIocu3b0wbCC9Q7i481hJAXObxD+DApwbqnCORr+woO2Ov7jBBOnOx9bhCLJD6I+afJcT
	J9DTdYcgiiMUeWI8Efh8chKF6mrCDjei7b9ZIE9oyEVutIwMou4X75Ggl55A==
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b86f6bab5fmr5811724a91.27.1796925624815;
        Thu, 10 Dec 2026 10:00:24 -0800 (PST)
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id
 98e67ed59e1d1-3b86f6bab5fmr5811689a91.27.1796925624093; Thu, 10 Dec 2026
 10:00:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:12 +0100
X-Gm-Features: Aa3M54phwK42aBt52TYnf24CCLB14zUlu2tCCPjKDVv6z-bDR4GQu_ZEl8fBD2s
Message-ID: <CAPx+jO90n8qH01Pxn30j7cZvCD_s3F7t6TR619E0N_N0kev+mg@mail.gmail.com>
Subject: Re: [PATCH 0/3] pmdomain: rockchip: probe error clean-ups
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 9nGU2e3Zh7wpTp9pv3-afIEQOT8042Sv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX5XjyzZWBtl1C
 BwqwaZ2lf66lbXSIEf66JtU8rbbcCAo0EQNjCGMMpB3VRMp6skPei+wM7DlNHPjItat0HrttX2u
 UWpRalAkqqf+ewZS/zXPJtiV6aEj/OkKckIwp4301S3yZQFyYYS4EAi4JiGngqPM0PL5dVEN5Xg
 Hiukm1uCHbQxi94cVPPYbUAtTD5WyS2Vy3SuMvwrJR0TBZv5+wizOCJT3eB3ZcYHyq7hZiH+c68
 qx1xjHSc7OKFnFj62MRCK/2sdq+cxd9mC7JVT9ftkdVdHUMpTvKPlvCm0SuZQFqizZqLgU90olz
 yG1uF0KI+SjA32DYm8EsL2uPSJkmxeJK2dJiDUAAqzgA67UrC4j7CT5YsBpfQZOnH9uF1ZxrMtv
 sNUtY2N873Wr+rBUSNLMXDsBFlOn4dEGHAD2JR7QwyThhZmQON+0DV9x9Gvk1Aj/9MlXpkpT3CC
 G2SbxmNEVsaowOdbhsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXw21WLAO0Os5E
 jbh+n9alvbs80TipvCjuygvLU4BOvvZUsc3ObHNuP3BTOJIaTChhzSsiwQuWA7Ou9QlwUIBKTdS
 IpRRLenwokTk1fUtnL4RPhIEtsem/Zw=
X-Proofpoint-GUID: 9nGU2e3Zh7wpTp9pv3-afIEQOT8042Sv
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ae8ba cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=dM82IilDzqbesE6T6wEA:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Thu, Nov 26, 2026 at 11:01=E2=80=AFAM Arun Iyengar via B4 Relay
<devnull+aiyengar1990.gmail.com@kernel.org> wrote:
>
> Keep the error code of a pm_qos syscon lookup, use dev_err_probe() in
> the probe path, and report each domain error once.
>
> Build-tested only.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
>
> Split out of v3 of "pmdomain: rockchip: fix the probe error and
> deferral paths" [1]; its fix goes separately to the fixes branch.
>
> [1] https://lore.kernel.org/r/20261113-pmdomain-rockchip-v3-0-b7039ca30b8=
7@gmail.com
>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Changes since [1]:
> - 1/3: the pm_qos part of v3 2/3, without Fixes tags
> - 2/3: v3 3/3, also converting rockchip_pm_domain_probe()
> - 3/3: the rest of v3 2/3, on top of Yao Zi's patch in next
>
> ---
> Arun Iyengar (3):
>       pmdomain: rockchip: keep the pm_qos regmap error code
>       pmdomain: rockchip: use dev_err_probe() in the probe path
>       pmdomain: rockchip: report domain errors where they happen
>
>  drivers/pmdomain/rockchip/pm-domains.c | 122 ++++++++++++++-------------=
------
>  1 file changed, 50 insertions(+), 72 deletions(-)
> ---
> base-commit: e9a9fed57b72b811fbaf62673cf56727a3358899
> change-id: 20261126-pmdomain-rockchip-cleanup-e067a69909bc
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>
>
>

Applied for next, thanks!

Kind regards
Uffe
