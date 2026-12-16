Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435129;
	b=CNrj2ZztSuWqOC+yIX+WHuFZO8/QCSjJrmzSfJS+Q408ytlxHqwdyiFrP2icxmMh2g2v
	 KKyFbeizIShdeoTBsgLOi2cdajjmcRpCFYQsywKCG/uoJQTWV3GGy/LrWx1Pzx7kzfY8c
	 f267Ef2KJ3l581An57LQFg8v/xkr46KzSjk8YLXFtBTsmWcT1EXH1DduG5I0mHdNpp6cQ
	 Gk5coGOkaCvWAW7fKaXtg0wP7sII0RA31f3TNin0XUNQCmpFR2slAUNhHuuXbBSOol3M/
	 /yByCqJi8jJSOYAyv1HhlJSeIg620FbJtCXGJ3MCRnAQ2YvChokin5SWvQ73YVH6rkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
	b=2WrNanD9BsQ9i+LBXwmzzf8X0jIPi0O+g0gw03GopJ4cJi46awl6JCSvVc7y98vxNf+E
	 FDvn8FgD4HOdNLWtGG2NjEspDR9CDLRq1zO9N30DeFct5FFYLYGO2QsIP/1LCZM8eoiXa
	 AmOYpIb/GV5t5R32whLzWFGZHqivIHCfPcGHwcVVlZeASUpzv3+6nElZKvOOOwHZ3Fz/M
	 KHlvl3zw/cGBE4WXLvEsMS+Xt+P7PZ0S/lOHzuKCObypa06UJeQchwABdq+5V9Li/nh3o
	 z+UxflR4k7kG2ldNdcBeLCf5wWfkK2QTcWd5Qrh8pao38vRYNE8ZH3NJjy5QY4MgHqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X/sl9cew";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bqa6DRoS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75247606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75247606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X/sl9cew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bqa6DRoS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavE3102036
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:32:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=; b=X/sl9cew6o+4USjT
	vEU16SDV2Nxlw/WMpMfbEjLfqNzYVhbMqrMrpKs3uJBodCRlw5F0wYMECnD753D6
	02SvcB5akXFIninftt8EnQUOuQL61Oe39TWDvFf/edLUilcOjb9a29nMqna2QSZN
	Awp9ZlRE0/B/EbIGaelH5j0+3MvRstn+mVXpw/vMxjOizRKzc0HHuaSTir/mGbl0
	INYsQIOGaZq0q27r7nfkA+8fnBwIbBfyEdsy5EoYKWzI3y6dsujA2RD8HPcG2uo3
	u9DOGPek4uwWQFQYS+OCnjUlEkRZ03+e4OKybQT7YTm4yGFLIWOlSfa68nW7SdVR
	CDXE8A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscss255-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:32:08 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso1526675ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:32:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435128; cv=none;
        d=google.com; s=arc-20260327;
        b=blvKCz5REGm0kLZrwK1LnB8SEds+tOw0od1k5fFwFPBRNRHNE3Yi4jASkpTRJ07+2p
         SM8MistzTbWT+DZtAO9c4cUUteNxSE8yx4tluBawXE1yUMcW4HkZZalywbEgJiustzuF
         ly6PH47friMULMk6ZdRa8JucAMuhpvBvowBVXF7jrA83bA2oecYGI53zO0Pn5KS3qj3H
         RC4wL0h53ppJ9XuQY3GBNt3DVBm+Ql0TVozozQ7PtJhD+fKqgKSaGCnzxQCBSQI0RNZh
         /nn9NiDixRQu2JAsK/uDLoMpBLw2PFKQsVaxwnVFSa/tU8eY5ewttr+SNltdiUYm4euD
         qZyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        fh=ou5VPk7EZAUmsAWWzfMvCv7k9qcjpB88M9PNpLWAWvc=;
        b=WvEVunfVWZOFV98Wi2SzqCZ8q0HXDApWiFOHM0Ox1+s4yhV4rL6VA9q89kLEUoMmRB
         YCzEHrsIW8LhoWZAEGO+Ro3jxFjI7mzMiZyErVH2NfS0ovGrc6tZSspANDcbuQ22lnrP
         GHMtjOJ/C1Ei7Lz6GfNe+ynvzgOlRmDxbKHXWmIXHSOtIAdBrolnSgYCKefb9J5QBzQL
         dfaynt2u/eJXoLq4cqekzczMYUYOjtJmNjqYaR2PLyZ/oQKQUNCqZX9EfBv22SsjzFJo
         hic5phNLNGxDRskx/qYyhgg3W9z1/MT+q77xxx52HampNXzYWgPuvL1yuyclXlrnuP35
         mcyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435128; x=1798039928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=Bqa6DRoSVjVlcs9lbnvgLe4spVf4JBry5nONcdW/UfjdZ69ZbjKhE1r+Rek4wkV2Ab
         kZUvSjXN0/X9S6aWXF3GGvazseCsJIUlQeR+C4nGgc6l4WMqDwtv/zTzAVEju8EwuMRd
         SDKXRmkLu/djDO0nVIddDkZhSWZ7inxX8sFF/E8pmJV+wEBOQe0B/+Hxlq45oLE5Jdmj
         adYGp5oYRu/qOeq0ARa4ODYfdgRyT7ALdnWB0k/haX5PwxZhoukH/13fKog3wnJI0ycK
         hWU5N+KwuieffSg1/324oZhX6RiXgeNrlVcsgd5EQmAAz3gp7aOMsUXJ5ffDOigsBTll
         ZNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435128; x=1798039928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=QuWdensuSP6eL/GVVbf4v4INwakp9LE/kp/GTfR7F8zjVfxH8fvgMMGy5MSlIcSNvw
         qS6uXooWQsLZ+gnZnR3eChLkJm9B5+MOeoKgSCP2zQAeCQ7WXK2Mg6AnVg4yTMSLGSuY
         eUjw6Arw8KEik4TrpyAJ6KcCI1x7n/oBfNcPtWVdz6k+lngS8FtBQvnjzx4QotttBUdN
         +jr5CBAuRp2mUpszOD5iJ6hG0lOj3zcYmAhZsfpxIlmb9Ej+JnMlrmfZqo3xrnx7LVe6
         pvgeqkcUYCbHD8glbJr/08UwMngor3cFcdw+XzzSI+2pOX8vVlxtzGnFfKnyk/BJp33P
         pZtA==
X-Forwarded-Encrypted: i=1; AL+hErGrLLdnpXqXZEHTBCwhMdMNJkKJn7iWIUm+U2XlAjgPgGeJkWEF7rFnuoYFZjCWGWEdqyTKP5wiI0hHIOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5T1Pw++XIIqRGMTiUyqQraoTUuL8pmdPbekReeFD2xUgEpd8g
	lIhsfH4c2e06X7j8jDC7WWDUTWXqVoFcNe2Du2Vy3tt5/2Y33bQixqQnheHfpWwSRl/WpXZxoU+
	ap04gNybnjmmVMGs6vNMr1YymjAkm9v4slKdypFk9mCiV9pQJyxOMjkFkr9AN+RPR39/zX+AMnq
	Mk21iJC2JMJ4Pzu26ZMDO85I3FycjkyVTsoCk2NL3M7g==
X-Gm-Gg: AZFdTZezKHISsObcVZxo/lmKHZULQxN9LPzuUDZKcFvCgtJvJ8nVhMn+cHUdzTPhCEK
	fHVTS7+S5Lx8Bl/4x3PFriwQ2ikdbSXCigtdViDn8F7B5naifIFsEjknTSMJRIbCiDuvO07A4ff
	g2ksYvxWf1+2Cy3yKR5OAJI3sZIXuJ73jIhDpF8zv+DxeRgUV4N0rZ0u2990Uk4DlC7V3b
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f51f23cff3mr25083055ad.41.1797435127886;
        Wed, 16 Dec 2026 07:32:07 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id
 d9443c01a7336-2f51f23cff3mr25082665ad.41.1797435127382; Wed, 16 Dec 2026
 07:32:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:31:55 +0100
X-Gm-Features: Aa3M54oNUyuHPAwsOPY7eygA1I4_fzuMCvzyFgQh5vxzs-HKhkmfX4wSQWjDmOM
Message-ID: <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22aef8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=OQqmx2codgoiUXTpA70A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 2-fqkhnNjlpTIVs6G6RVwwts8ExDydS2
X-Proofpoint-ORIG-GUID: 2-fqkhnNjlpTIVs6G6RVwwts8ExDydS2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXxBM499tepuho
 2CKOtZqoHaDCK6PTINIU6wEJ5hTxD4twlltqrurcHVCJ5P29jVXKvAupoHe+AGCo9HKDDsv7h9K
 tAWH6eX+Oqe3J5dQ994aPUATCFjnRKCt+eTKal1W9boEeuqT6LLl0Qu5rgYDaC1oPewciLXS0ZR
 NEKkJB7KKsXM50wV/bZsS/xgN1z1WjAeF3+S2YrT8M/f+7EC5f7pmpFz3LPRklTeKnt4a4BJoZl
 RbhSmr0hB7kjI2y3Tyj5g8FIBsgl1VZW3d/Oycw27LG28AeYuF6euWnZYx2tglhl3u91DaA/ObT
 2mohvZ9vdfv42BATt1tZEjntDjf4VZToLd8N2juwc01TarK2nvknwy7jtqLLrak/JdsWoq6UhE1
 VozFI2IkcBdB8WHF1doIxair2FXYVyms0PLaNo47eTBlmZkSi+na4l/qbRh5WMLTjy40I6jmDgh
 vWuEaOxr++FPkUHxKjw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX+nyvoDywf1SM
 VxzkeVmjNWNB8gWWA6/Pi3ilSbpmppFH6kYuaEX+JdzvFyqvOjGYvDX0VVJFayQsxdSFgcCdfqX
 RlPnmd0+02RFrWCo2lIp+vZ/qomGnmQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061

On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> While working on fine grained sync_state support for genpd I stumbled ove=
r a
> couple of related problems around how the driver core manages the devices=
 and
> the corresponding lists for sync_state. This series addresses there probl=
ems.
>
> More details are available in the commit messages.
>
> Kind regards
> Ulf Hansson
>
>
> Ulf Hansson (2):
>   driver core: Fix race between sync_list flush and driver cleanup
>   driver core: Fix use-after-free for devs in the deferred_sync list
>
>  drivers/base/core.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
>
> --
> 2.43.0

Danilo, would it be possible to pick this for v7.5? There is no need
to queue this for fixes for v7.4 in my opinion.

Sashiko suggested updating the fixes tag to 26e77708fdc2 ("driver
core: Allow device link operations inside sync_state()"). Feel free to
do that when/if applying.

Kind regards
Uffe
