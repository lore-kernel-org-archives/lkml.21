Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055323;
	b=5aRWqbn/iGOU2SGCUdMWqXXKZbf9YsxWP1cbtG3Z5aKZbcx2KUunZhkPNiXaMpS3we+i
	 LXGdUF+7jnPUX4yPnAVAsFgnCr9VoIYp/xlWTvE1Xmnj13+149wyXMuImtfXcbNfU1d9w
	 8AO9yTE4qjVDjh2cJUwn44UwMzuUBhY+wTBnVFkosro0FV/NfBzoKXV2xy42IYPJJb9jW
	 WnSLulQ7rx53weNtWtLpm5nB/o/thPvGp/f54tKKXt/ZWlReKnSzusbxMlSU5eaXe9u+F
	 eGNgP6zATVYKl8ZJiZEgv3Gdn5oUdsYGqSjbTpr4Ca8tOtvyLolweAsBG0+mU0kfAaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
	b=0u10pJFgPveJshblEtPqepzZUU8OrzZLfM80LCuhZBQDCafdHKfm0Jr8H7Mm5SJwF0XS
	 uayXTfr8Macxf1q020nglt+oUJHacBiu3wb63zoGoMftsnOOdzuXu0JY/HytFWTDurB4g
	 Y1+5xx95hSKrzV9T5qWyL9Xh0o5h66sPxlr2ktPNwfUKrHJWGcsgq3+zq5jYMHm7zIwPe
	 vgtqRbw+Ior9azPT81iQSQ+t7qoudSJsmOFbSk0hqnH+X27YMbJcEUjmvdMlIK0p+VUdY
	 OExiZ719nGNYi95CzuHaGWkJA3GOqqni2kJOCEhSstfmQ419+4AhZWWJJ9Fm0HfZQog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MVfA4iMG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgEWBpGf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9DBB606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9DBB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MVfA4iMG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgEWBpGf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjur12696828
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=; b=MVfA4iMGenLYwhAI
	DxrVVUThgDgY8kx4ba60P2wLP4hs+CU98uxXqYGbYwXJdvw4vClzdb0BRyckuJWJ
	amPKwGBf34d8qdVYHY0qqnilfCeS64Efkg71SwSuri4IENVx8lCva2NbLDfPNmhH
	l6aUIN7zMiEvs41ZEHM60njab/A+By5Yff3llFFO0U4v6woANpX2DIqfbEbmCZcR
	yH9QrZPQ5geWbQZFQT+Rfm6V26yHBQ9sUbK/v18j2m4P0+En/HVuKwz3j2y+TFyy
	QRBpGiMYlv/iWTQRCvSGudlt1FB2jHrzEIaUaY8XK5L7z14cu5WfyTICRsnc6x6/
	0uJyKg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793het7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:21 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso82542715ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055320; cv=none;
        d=google.com; s=arc-20260327;
        b=nugf1qAexpkGozldwZidk8TO5zQKWrrigtvARCQyKb0Q2W0hW3i7hZsLfzbbODF9sI
         ksvwyW4Br5r0jNch6vEc4edKE0uTJcw8h5L1QdpsYhii7PU3vAex2CxdaxfiRdJAGvR8
         YcI0dB/j9jsT/7Z3sMKDvgXTRF6S0ABdYzGpoIaGUEyAVYkRLiJieiqQibXkIQPBuM75
         E3LgHXakitEd89+tOQFjupZhfqEIMdXht6TuInwA2y4T0z58wH8o4ml66IhQNBDFcY8h
         CwGnjZz/tOUe6AfYeEk4/lkU3iNe1PJ2ljjLYjzC8Xo/FFxPTNRaI2FNpCi/oE0jRvO7
         ibiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
        fh=WxXpAgsWexX95JPxud88uRqwEJrOnkQafPcZfo3X6nU=;
        b=gwlGR7w9i0/nxPbeSF+sMbhkmEo+YnCCTzFIfqTTwLtLDxRBz9ocxlZGWsRRbqG3Td
         uSKgH+m6LxcvdgXmuM7uqcB/nQhhhZo/urdsZDetymvaJFJlTPvrZC542JRtkEGx+2bo
         X8nnZi40LE6qdUAauHpaiASe/+MNIClVWA3htI1A++fvZoIuREtG0hnagEqHnRhD1POY
         tOV/VbiG6tlMa90xK+SLBk0xmvB2PTlbjUG5nFA1iQTm4PkFjyUIbfhkVZ8Z9B4Tq8uw
         W5cIEFreeTfBGCkOZ3g37BnYWV0whB4Ux3DrBe/6bXAnoWY2NVOTeZNby3cyEbwnmdH9
         xQMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055320; x=1796660120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
        b=AgEWBpGfUiWv2Vr+ZjjRGfQ+ePA1Sft8IA9BQtZoen0Z64DDZ84Gx9HcPU0Z/ZAU82
         d1l27MSYJISF6oFn5BpWHfDz3VfvjPnH8YmZ/g8puol4y8E01Kr2CuH4bIyqU2qA6Wh8
         URLc9UPSbF85mN8NWN3l+0vG9Cqet6Rhidxuo7EaZd/aa+peRqaEUFJor1eat3xLXApy
         vfAPq/JS4FdkBs2ORsuxOi9zqOq1Vpc75N6CZp9Aw9y1fPaSdgIuegcx3R/SPbOhcgaL
         96en1J6yqX+7TSiZEtJ9M1N2K3JaTPmkXne2pPV0hK6YnSf78E4Hr84nywKZxxPz+BxU
         CTag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055320; x=1796660120;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3YI9k+WEb4iHyr+uDdx/Xe7sIwJx2m78dBtf+92Vjo=;
        b=qpr8dvqSX2KvHpC7LJsUPuu2mqE6JjoWDR6n3Opiuf7WQEAckTosf79mahVz62PXrx
         m+W+w/TqsAmspPqYwa+6dwZeDR7TmyFvmH2yQrKY/JL/qFBDogd66HfEB/+27Oe1cZmX
         K/SOO7RKqz7f8f4wKJ/ttirkjWyRPOsBhNA6fgVKVKU9x+5RcSnGxjQZ1J1bPsS8VMwC
         FDp/j5pBq63Hpl78LPBRrWy5ZZ+WQWSCaiXW9n3NnnwgrrVJrheBIL30Nd0Co/uABeY3
         fjiOhk0VyAs8g/fRAh7PJRZByxgbu7On1Kntiux5q0NCDM1ur3OYqblUJriydMW0bvsV
         jRlQ==
X-Forwarded-Encrypted: i=1; AL+hErF3XjFEHYle/uQ5/uvpesTtvtOhKqHodZaglt3EKtIrCD3m2wqn29llUz/evybva5xQy2I8yj/6mVnGcWk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vQkrJo1wFwilDCqugaLWKSzJJwpfjnLLeh2mNtaHA2RRX7gsi
	dSbGHONL26U8vMFMrgAtKEdtmb7bQWRIErRJrNPYMWyINrMMp8NGSkAyVRPeeUd40RThIhYnxSi
	8b+lfubImSt7UFEE6Cs3DItvL41MxcCn92KDZ4dwDKh01s8V/qxW1AtcYIDmhiACBYWYpWbPI83
	Q6ueP3jIcvoaVffTMI36vSGt7yvrLqNirsc9n7JPZ/wg==
X-Gm-Gg: AZFdTZec5gLkoF5ixE05p24PRAvPpTBslOWISmIgTPnWa9niSxkJhhQn7M6ZF1vfNZ1
	j7hVCZJ27A0OFROLh0GtKThqkRKsrDV4hZltr2RrCjFUtP3bh4cgwqYvKbK9Em3BOF4omjc3fFN
	sI+It6+Gb2SQFqNNDvO9yOMbSf9fKrw2MNZNMoqrxpYmQbnCIPWNNGGmmOZA==
X-Received: by 2002:a17:902:fc4b:b0:2e9:4b65:369f with SMTP id d9443c01a7336-2f03f1ba464mr304186335ad.34.1796055320278;
        Mon, 30 Nov 2026 08:15:20 -0800 (PST)
X-Received: by 2002:a17:902:fc4b:b0:2e9:4b65:369f with SMTP id
 d9443c01a7336-2f03f1ba464mr304186045ad.34.1796055319654; Mon, 30 Nov 2026
 08:15:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111120759.100830-1-michael.haener@siemens.com>
In-Reply-To: <20261111120759.100830-1-michael.haener@siemens.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:07 +0100
X-Gm-Features: Aa3M54oqA1kGDrULZPRaFb3uoKvRBkouzAwAZYq6O8NARifjK1haLFkbJc27LYM
Message-ID: <CAPx+jO_KCQutNC7wj5a4ZKtqmA6BKTYhzD3_s1p7a8Q=aVKPWg@mail.gmail.com>
Subject: Re: [PATCH 0/2] mmc: speed up secure erase on ISSI IS22TF128G eMMC
To: Michael Haener <michael.haener@siemens.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Avri Altman <avri.altman@sandisk.com>,
        Luke Wang <ziniu.wang_1@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX7kjlv5tCOrSa
 qHSfnLn1GfawFP1bEnq/2aPraDf25cQqNZh3EkpQ/zZ4WAlIu4GFsGnv0ShPUvov41HySNECb4p
 cS6fBc3F5nTF4Z7DAc0XeaEB/radsyE=
X-Proofpoint-ORIG-GUID: Yx38wH_ByX3f6-UjvIi2u_U-2mqnQxED
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX7OPHc0vHFJLq
 7G9d1MNQoBv7HALhoOFKDnoab+Pqjecw1nSNvW0EDrsqfs5clEe8U5xdhZr0rbxbPI9LuAhciAY
 96fTZ3Cb78W70I7dL6BYIj08awSJ29O5e1nKnz0DRZLngzU7cEkUwej3tPVc3wfDVFR+kYGHWSR
 c2jTlsXKqk1UPaPx6jIy8sEKYgJWkJUybn8I8ZcSoF8VTxViiipyZ2xyxDatWDW5eOuJhaoNrlr
 v78s2jqtdYYr+CPJF4dfhM7PywDsBl011Y4ewvCNiezIm47OaeRW5eJinK42yqbY9/1ZyV4kbLQ
 v/Xe34pz914BGSbOpTjaWOL2xO6HfB7HN/pw+TNTYJ31krKS5vFG0agstK+h8UdHRl9X1kUXQ64
 la3evgGg3oG6yod4519OItB8Eq+CUzi6LuexwWSVFsbZr+YIgd29H4DdB5S59KUFJZiYcvTMKcG
 X5jnJnN0dGq90i858+A==
X-Proofpoint-GUID: Yx38wH_ByX3f6-UjvIi2u_U-2mqnQxED
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0da119 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=a_U1oVfrAAAA:8 a=sGQeBPIyqo1rP9gAvdgA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Wed, Nov 11, 2026 at 1:09=E2=80=AFPM Michael Haener
<michael.haener@siemens.com> wrote:
>
> Secure erasing a 33.5GiB partition on an ISSI IS22TF128G eMMC (NXP
> i.MX8, sdhci-esdhc-imx) takes 5-7 hours, because the request is split
> into roughly 10000 max_discard sized secure erase commands, each with a
> large fixed overhead.
>
> Patch 1 adds the card to MMC_QUIRK_FIXED_SECURE_ERASE_TRIM_TIME, which
> brings the same operation down to about 6 minutes. It is tagged for
> stable.
>
> Patch 2 is hardening for the quirk: with qty no longer bound by
> max_busy_timeout, the 32-bit erase timeout calculation can overflow for
> cards with large ERASE_TIMEOUT_MULT * SEC_ERASE_MULT. None of the
> currently quirked cards reach that limit (the ISSI card is at about
> half of it), so it is not tagged for stable.

Even if we don't have a card at this point that needs patch2, I think
it's better to tag them both for stable.

Otherwise we would need to keep track of this, when there is another
quirk added for another card in the future.

>
> Michael Haener (2):
>   mmc: add ISSI IS22TF128G to fixed secure erase time quirk
>   mmc: core: saturate erase timeout instead of overflowing
>
>  drivers/mmc/core/card.h   |  1 +
>  drivers/mmc/core/core.c   | 19 ++++++++++++++-----
>  drivers/mmc/core/quirks.h |  9 +++++++++
>  3 files changed, 24 insertions(+), 5 deletions(-)
>
> --
> 2.56.0
>

The above said, both patches applied for fixes and by adding a stable
for patch2, thanks!

Kind regards
Uffe
