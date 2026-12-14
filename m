Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240912;
	b=WNT93qfq3wUbMsO37bZhpq6uizxHVJNReeMoOTp3q4TBnSKFqtbAvgeHH95MQiNFJRcN
	 SOe+9SzW418kYTBY1tmHE96i4SvobmtnE04WDVu/QjA2mqEXgtL4qE8ufulxbe3TYb8D8
	 u3KRmVERXLYLfXw4ugjBTOibjtL9JmaV8r2xQwXBP7kgdp0eYmvwKm3QFSqt11jW5tzFE
	 Fqgo4W/XVNfqjhhwot4Q6HOjFRGCWCW81MbeuT5iu0J4M9z45R5EjAoyHLveb54EA3PIM
	 4Tv7L+bRGW9p/CycJU1bJ2qoBO1KG02V4rzx1C0zio/hWBZeB9VMcVxVfle4PZlyNKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
	b=D0rXX6VGrbLmKAy4AIUFitua7LZQK+yxQMKk9KVKa+6xkw7Aa/KGvEaONBEqQ2JHfs+n
	 DIVNBokP0+fIDwQBdqE6BoAsQBjvYuoCrQ0U/u5CNfRKssgs8zAUZhgCKPlzdZpCtN6o2
	 5GH2fdqWQzXzOjYvCwkz5oMxfCpxLMIN0HdH4OuMyjmfScLPN49cDOf5J6+QPsg4mJWSf
	 /S16Oj9wq1d4fcR17y3fWVTnC9FhfECeunRXPlmL73LT40844ycmxBk7AWx5kb8Zjt6lU
	 xcsKiswN/p9sxehc244M9WXQm9L8pl4PL8hcJw0Oz2SKxMXo0gKJ9xyiVzXHhkBTurA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/bfHGnf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGZedNKw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22359606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22359606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/bfHGnf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGZedNKw
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Bids1569314
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=; b=T/bfHGnfaAua8WY3
	wsVRdNXqWCclegnsKlwFRZbSQ6pfWPcWbvgLYAVJSwRolDn5tTWKdJqYWvztGYz2
	RNdConY+C+XN2kT8pv9yCe9h0XpCQKOxPreHw5aSTJTfWFGLAVQtJ/n/k05UkhfQ
	18yHeQCcywk+Yg1ya9bPqhdfi8l01yPgLi1sXagBP+yukyYxU1NRAX8Y5wrbEVAO
	v1zzaWOfyn62kPBlsyrP1mTYyq746RjwKP4prCHb/uoUaetPpikLH5Kye/6GmfbZ
	Z8XxO5O6IN+Mw97/OCu/d3+UgU23VdLlvDtVwVFey+pe2dEwrzkbkARXlf5I39rc
	ZdZA0g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0atw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:35:10 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so557107585a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797240909; cv=none;
        d=google.com; s=arc-20260327;
        b=eWFci6i+iQOba4fIuYLX2HH/Q69DNx2K+2z1VL8mzcDNfd74SSPnB9SHsPSr3RvjOR
         R50oz6snic6kzSL8lhcIsrqxS2IUusvOaxDpc6DX7tK5p6nFiRrzQdNGy2wNS+B4xOOi
         xBnvshRI4+fmhF+XctJ6Cbp49gADuRsvooNsJIEmB8vHYIOOlfkBvqpOJA4wEqZXjpxx
         gxngrj00j5RZym+dg8D0eUev1HQ5NnXJUb9QHLjQ3eoYQUo+WABSjLGcrM/vk4ukudsW
         SRYNg1HFgcD7/VVVzisUwGiJhbN5tIuuAuFG+LHdj2tulsIwYS94YkFeIC5b6VJLl1Hc
         GSaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        fh=sSKPb4RxJL2sIjUBxUgIQYfIA2kYvYs9r3+HQqvdL+Q=;
        b=jGg7xNTdeOAF/3ozLo+F3hmW+fOn8Y8re4cjWy53pjlbUyBszqBaWpzYD7GRudfdXp
         iVDsijDfLTvaeF+piql9ElJC88Mxh+PJbd5vyE0znXzbqnGXldAs89kovM60dcf4a423
         mGyz95t+435UX1yPepNn56FTrDhrZp/56+fB4I1rs/mDdMBbMOx7zpmw+DsefPv81kEa
         PFgUdbUl8jNzBvpbXqoFVhAsC38USs9gfVM42OOkgmYX52g7Dj1kGOJZGXGxsbEnGGqb
         xkh8377aJ2+7SA+gupl8XVr9VCIdqHmuPrcmJ8Cs2KnFYaR9yMWg4lsyQnQglnFXO70s
         FPBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240909; x=1797845709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        b=KGZedNKwuhYgxx6YMt7HEKec38QRlopZwBdErADdBL5fXKVqnGZJFSkbfql8VZWdFp
         dhsxAPS79kzWT9sbYYbNTz/ssLu9GAyU2mg4C4c9IxTVYfnnlOvOSbK3VSUIfQuDzQnl
         pL3feY0p7Eni+IBKzkRLnehTqpZtU8q+RUIvI3rFEhCvYmW1RnnhgrHFnUdFjyTJI2J2
         1FgspKsW3zRdm9HhtdwR+j37Zx9y5B84OAKVrBgVZogcEGg6CyS3CjPRc9lHUuZ02y9/
         DMjkjUdyDHPGWkfWZLXsIMHx6dD3QanShPCDa68V+heFGhGUgwTXT2UtTWGwntCSbbbH
         Fe6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240909; x=1797845709;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJ5LIW7WhbfwEY0hH5+mtjLminFcMXxH9sXVJ829ODA=;
        b=KMtTn8PlsA6aeZWtaA/nyW/BMNlFOhTEzlU0fTQTFWcp/n/1QAuLjgsPKdR2CKNSTS
         p8cqA1WDB0jgWQm/o2QkwodqnLsbo9pqBGubPkkFJriAvJX5Sl1wHXNETdpZgGA/Vw4Y
         UvmR6pvE/8d0erKYpq0PUjBNiwOcoBXpFCqxNvLpIo4S0FW87vpCBb5wQ3oatjsNiaP4
         0GehbH/5hBMstJ9aOHhETcH++Qud1QSvMEew9A4lvG+2H3xH9xARcmQESpA8HeMJYyid
         qiC7DVuYI6RqvotSX5eFZREfNITFQesNXYJ+uYJrofoZw/B/BMdCCeL6//jpDkWq7Cky
         sJEg==
X-Forwarded-Encrypted: i=1; AL+hErEyxawYmWNlNgC6QBXe32uvk5xFm5A5AHQrQWRzhShb230xwanzI7iLZE2rv8EnJ7aUwkltDEXC301hPxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA8SNgPvA0q8QlFRsHLyR+VyujZaxHdkMshKS56W2PQBg9cfQ1
	lTgoL9OPUoEzeiqOD5F5+50Se9+JtqCIFBVJ49QJWNrhAd4MdpbEQMJeZkJykm2lfDTqWjxjvaG
	RD9lgd+Q/+DGONwHlMbYoFXLVGPQTqfp0jpiaU4sNU+NLSqRdqvsvlOmhg15SgcOueYEytNAlO7
	9hNDxFD6pkV04cKJr9BTI5cvPfoA2h1fkvbkVGNpfbLw==
X-Gm-Gg: AZFdTZet+tSzzakGNiH0XOnuv0ui5xIPvcCltEN0zfe++59wD97OcBhtlSiwldYfz9V
	NRjTy8d5qzTsG2X3mzVrDnfBBjQC2nHa2LqADfznoL+JqQVBPlthQYrKZi8Z3gUY16Y3KVpB0ZF
	RvAlB9D8CjRhcUw28E7+1RbgmLsXOIJRoxb73yzAthJ0yhNGpUvCDwhlysqxs3KEpK83DgvEoZ5
	pb1L4tuZyBvx4TiJjDgHx+mpfh/BgAqZVo0mJWVG5CYWlTTmOtf0rBENWz3ev12fA+L4VK7yP+W
	Hj+IvfAGYlEQ0y0RlR8pl1TnFr+D9JMrHTAsvag=
X-Received: by 2002:a05:620a:370c:b0:949:78c0:e186 with SMTP id af79cd13be357-94b0030b03emr1212732485a.25.1797240908985;
        Mon, 14 Dec 2026 01:35:08 -0800 (PST)
X-Received: by 2002:a05:620a:370c:b0:949:78c0:e186 with SMTP id
 af79cd13be357-94b0030b03emr1212729185a.25.1797240908437; Mon, 14 Dec 2026
 01:35:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
In-Reply-To: <20261213-camss-clk-bulk-pm-v1-1-97b87738f212@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:34:57 +0100
X-Gm-Features: Aa3M54qpYDGP-ts71KH7m9Bxa4CDy-28HQrO-uCM3lCYBANbfQXdwusRFYUYYH0
Message-ID: <CAFEp6-3-Ldb6RGSDhYCNCZNVhZBaj5ze+Zu1Opz93PxpKawVNg@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Manage shared PM clocks with clk_bulk
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: KW9xw3aNgXtBWhFqKp0p10kynAXRUXKz
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fb84e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=fqbsm8DkluLp54hRO2IA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: KW9xw3aNgXtBWhFqKp0p10kynAXRUXKz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX0Y9w/++YjDfF
 +u2ssaPBxyWGnNk+Zu4F/yF8JY7q77OMK3IamqE3PYF1stTD3zWdSQa5QOihSjZlA6EMMxsNWU3
 Lo6/YqZEOYWUA1eo6wGqGUx2915CsJILNl6rxV9wTVBwNOazneEQTAhpMT+6HJP/Kco62XlsPCK
 QzB+dI+7yPNGPo4ubeetQNfzm+weY8Nrb5SvylyiuLf1L8WgeS2clTUeQ359qnd2+1RWYt7Xe2d
 ddwJ91khAg8cJpMFCyryV8aNZQZHf6rROZauEImSpW8GvVhlXoF9/SvB2ySZ34K8DgxW0D6c4+v
 ZFcs+A+Mpl9wJSk42FoiIzhJjiQMImh5bIzHcOZPJur+CrVLDWY84XMmsPWhneTB1o6GECuUNaY
 /buB+5+s1PuecyWYjByCwliu1UJ1zw+fJ/Ad4l683oWK2Uh3F5rhp/Ng4mUrXOF9+UNYDT2wvnO
 7DU7X2R1tFT3UrUbuJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX+Usc1lYeQWRg
 hINTzm9wH+MoLNn1pk2qdvr1gfCY4d9uMFzD/HG+mwBAxVe1qQYGgK2srGCo4dvD2zSp6aGxYnJ
 lr2wGDqSDqr5UmhwM0m0LBSf284PeQQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037

Hi Lorenzo,

On Sun, Dec 13, 2026 at 11:59=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> Commit e4a73365ec8c ("media: qcom: camss: Add PM clock support and
> integrate with runtime PM") registered shared CAMSS clocks via pm_clk.
> Because pm_clk_add() prepares branch clocks at probe time and
> pm_clk_suspend() only calls clk_disable(), the shared camera AHB clocks
> stay prepared while CAMSS is idle or suspended.
>
> On Qualcomm RPMh platforms (such as Kaanapali and SM8750), keeping these
> clocks prepared pins parent RPMh oscillator clocks (bi_tcxo) requested
> across s2idle and blocks XO shutdown and deep sleep states.
>
> Replace pm_clk with clk_bulk_prepare_enable() and
> clk_bulk_disable_unprepare() in camss_runtime_resume() and
> camss_runtime_suspend(), with a devm cleanup action and a
> devm_clk_bulk_get_enable() fallback when CONFIG_PM is disabled. Also roll
> back previously configured interconnect paths and disable the shared
> clocks if icc_set_bw() fails in camss_runtime_resume().

This means pm_clk is useless on qualcomm platform, instead I would
prefer to help me on the following:
https://lore.kernel.org/all/20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcom=
m.com/

Can you test and review the change?

Regards,
Loic

>
> Fixes: e4a73365ec8c ("media: qcom: camss: Add PM clock support and integr=
ate with runtime PM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---
> Tooling note: AI assistance was used during audit and patch drafting; all
> changes, build checks, and runtime s2idle verification on OnePlus Pad 3
> (SM8750) were reviewed and verified by me.
> ---
>  drivers/media/platform/qcom/camss/camss.c | 69 ++++++++++++++++++-------=
------
>  drivers/media/platform/qcom/camss/camss.h |  5 +++
>  2 files changed, 45 insertions(+), 29 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada..18c8fa66d 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -18,7 +18,6 @@
>  #include <linux/of_graph.h>
>  #include <linux/pm_runtime.h>
>  #include <linux/pm_domain.h>
> -#include <linux/pm_clock.h>
>  #include <linux/slab.h>
>  #include <linux/videodev2.h>
>
> @@ -5970,38 +5969,51 @@ static void camss_genpd_cleanup(struct camss *cam=
ss)
>         dev_pm_domain_detach(camss->genpd, true);
>  }
>
> +static void camss_disable_pm_clks(void *data)
> +{
> +       struct camss *camss =3D data;
> +
> +       if (!camss->pm_clks_on)
> +               return;
> +
> +       clk_bulk_disable_unprepare(camss->num_pm_clks, camss->pm_clks);
> +       camss->pm_clks_on =3D false;
> +}
> +
>  /*
> - * camss_init_pm_clks - set up shared CAMSS clocks
> - *
> - * Clocks listed in res->pm_clks are shared across all CAMSS sub-devices
> - * (e.g. top_ahb, axi).
> + * pm_clk_add() prepares branch clocks at probe time, which keeps parent=
 RPMh
> + * oscillator clocks (such as bi_tcxo) requested even while CAMSS is idl=
e.
> + * Manage the shared clocks with clk_bulk so prepare/unprepare tracks ru=
ntime PM.
>   */
>  static int camss_init_pm_clks(struct camss *camss)
>  {
>         struct device *dev =3D camss->dev;
> -       unsigned int i;
> +       const char * const *names =3D camss->res->pm_clks;
> +       unsigned int i, count =3D 0;
>         int ret;
>
> -       if (!camss->res->pm_clks[0])
> +       while (count < CAMSS_RES_MAX && names[count])
> +               count++;
> +       if (!count)
>                 return 0;
>
> -       if (IS_ENABLED(CONFIG_PM_CLK)) {
> -               ret =3D devm_pm_clk_create(dev);
> -               if (ret)
> -                       return ret;
> -       }
> +       camss->pm_clks =3D devm_kzalloc_objs(dev, *camss->pm_clks, count)=
;
> +       if (!camss->pm_clks)
> +               return -ENOMEM;
>
> -       for (i =3D 0; i < CAMSS_RES_MAX && camss->res->pm_clks[i]; i++) {
> -               if (IS_ENABLED(CONFIG_PM_CLK))
> -                       ret =3D pm_clk_add(dev, camss->res->pm_clks[i]);
> -               else
> -                       ret =3D PTR_ERR_OR_ZERO(devm_clk_get_enabled(dev,=
 camss->res->pm_clks[i]));
> -               if (ret)
> -                       return dev_err_probe(dev, ret, "failed to set up =
pm clock %s\n",
> -                                            camss->res->pm_clks[i]);
> -       }
> +       for (i =3D 0; i < count; i++)
> +               camss->pm_clks[i].id =3D names[i];
>
> -       return 0;
> +       if (!IS_ENABLED(CONFIG_PM))
> +               return devm_clk_bulk_get_enable(dev, count, camss->pm_clk=
s);
> +
> +       ret =3D devm_clk_bulk_get(dev, count, camss->pm_clks);
> +       if (ret)
> +               return dev_err_probe(dev, ret, "failed to get shared cloc=
ks\n");
> +
> +       camss->num_pm_clks =3D count;
> +
> +       return devm_add_action_or_reset(dev, camss_disable_pm_clks, camss=
);
>  }
>
>  /*
> @@ -6500,12 +6512,9 @@ static int __maybe_unused camss_runtime_suspend(st=
ruct device *dev)
>         }
>
>         cpu_latency_qos_remove_request(&camss->cpu_latency);
> +       camss_disable_pm_clks(camss);
>
> -#if IS_ENABLED(CONFIG_PM_CLK)
> -       return pm_clk_suspend(dev);
> -#else
>         return 0;
> -#endif
>  }
>
>  static int __maybe_unused camss_runtime_resume(struct device *dev)
> @@ -6515,11 +6524,10 @@ static int __maybe_unused camss_runtime_resume(st=
ruct device *dev)
>         int i;
>         int ret;
>
> -#if IS_ENABLED(CONFIG_PM_CLK)
> -       ret =3D pm_clk_resume(dev);
> +       ret =3D clk_bulk_prepare_enable(camss->num_pm_clks, camss->pm_clk=
s);
>         if (ret)
>                 return ret;
> -#endif
> +       camss->pm_clks_on =3D camss->num_pm_clks !=3D 0;
>
>         cpu_latency_qos_add_request(&camss->cpu_latency,
>                                     CAMSS_CPU_LATENCY_US);
> @@ -6529,7 +6537,10 @@ static int __maybe_unused camss_runtime_resume(str=
uct device *dev)
>                                  icc_res[i].icc_bw_tbl.avg,
>                                  icc_res[i].icc_bw_tbl.peak);
>                 if (ret) {
> +                       while (i > 0)
> +                               icc_set_bw(camss->icc_path[--i], 0, 0);
>                         cpu_latency_qos_remove_request(&camss->cpu_latenc=
y);
> +                       camss_disable_pm_clks(camss);
>                         return ret;
>                 }
>         }
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839..a3a4ccff2 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -26,6 +26,8 @@
>  #include "camss-vfe.h"
>  #include "camss-format.h"
>
> +struct clk_bulk_data;
> +
>  #define to_camss(ptr_module)   \
>         container_of(ptr_module, struct camss, ptr_module)
>
> @@ -126,6 +128,9 @@ struct camss_resources {
>  };
>
>  struct camss {
> +       struct clk_bulk_data *pm_clks;
> +       unsigned int num_pm_clks;
> +       bool pm_clks_on;
>         struct v4l2_device v4l2_dev;
>         struct v4l2_async_notifier notifier;
>         struct media_device media_dev;
>
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261213-camss-clk-bulk-pm-0561d2efdf9e
>
> Best regards,
> --
> Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
>
