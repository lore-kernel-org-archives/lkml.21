Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728925;
	b=ALyQjGILhl8kQTRFHxEoCVJHWwKd4XbUFl5kTUnTSoaSHTTjcaqzh7yGKouCfi3crt5/
	 QtspzCBL1nfBIkPwd6Crz5GtJGys2DfJmB7KiwhmHjs0hSTth11iGecg5ZHAyL6stEIx7
	 pDN35a36JgT/7R3Ns8gSXXBOgB6rgc9iLY6TVRMguXa/e+Skdt9ND0Kn1QhlSl/WyJICO
	 JYKDQFCPvri89lMtBr1WG/97dolXfUcpfOlejV7y+f/WIJybjkZvYwlPk4eNv6btnCmYX
	 KljRiHgXM8GxIbICuyQTe4zj3MgdrJnVQmz5RUlTRVLRXU/GLcbHtbTGD8cOl19jsLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
	b=iViAP+UmNzTOsyQKsmpsKgNGUQevyydNVX2QVB5l4wriTa3yKj2Iod0UjBSvf1iQnXVG
	 7UY8EmgixIQ/+MZwoEeNpEDrxtL+uRxzY0ie2Z6iRKXxCWTWlxYuITp9EydY72zbUgVii
	 m7QH4aU6psJWPRtk7KqmUIvRDpdfyG1So3Go6xvWBCCaUKIgKabHJQ3P04OOQpehCi2EG
	 3rM8DYHZ+hKEHzM9hdfny3QXoZ6XOd6ItWMatlF//3LVOQhwT+3dFLgJmdl+gXxuzRBnn
	 8DuL4NyftFyJRdf3xE3uFVSH8EW01I1ulB0ge7MLL3j8YLTQ+D8WWOWAIi2j9CvKs7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3782B606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3782B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJuAh4Wq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y23t1hpe
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G1Au226115
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=; b=DJuAh4WqRFeFj19W
	uaB2VG4SlSUOnuKHHr+MzNUYtL+TQCLAixYQACnkJO7hl80JHsRS6Qc0oEGUTW/4
	Y/00BiZRMnSoeMSM5ROjia05DUhrHWQfuGjYrdpc5ROiO9X2J35yQnRpOv72jmco
	KrX39EdiKw5PK5/5zouwKdZjtcBtnidN3yOkRCUI1vNWJk2g7InAcVTCutHMF6zb
	1eCSBkAoIEnSB9yVI0U7eiorenqpYAJ8w0otUteFO32gJSCIrLKbEciwJwxPIc4f
	qUFOB6PJTXa2zrnmSGrLT0qGmE7lE4wbBz0Agbgu4fd5U0+IvtXsbTag6+4ZdPQP
	jzNbDA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygmfd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:22:04 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so857124285a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728923; cv=none;
        d=google.com; s=arc-20260327;
        b=fbQgG6HwkUPZbh0NiBv2VltFFs1KL1mFnqhHbT3hQ+vxWAGAXmDDz/ynm6kroNtYf+
         /JRCkY/ye0OpSJCVkS8i3ehx25+pApf1WPLiyGD7CVsZJEsU3SJf9SSftQnCr49PWUkw
         sSIeOwMr27KrjClbzal0uBHD/rEVCijPSgc0BDQerSIOUQuB5zTHBTrxYQEc2AT/+lRd
         EDRzgJvOlyTKkzTWnzQztu59vluQlq7YBTHEocx0S13k9tkwP3zo6ifweSPgp+zdj7w8
         X5K2sJt87CXDRT2m2M1NqGfd4UxbFaNv12LvGaRlkvEKE0WX7CwU8kNxfJ0GzO/Hd7Cw
         GwKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        fh=cPlo43+Krq3PVSgqjDi1iFhZZnHAyr1U9V2pm3eaQC4=;
        b=ifCku51+5xVuTqwIxFGSCmca1jjMp7A6412Q/tOCnTqFCRjYn/Rl4BpgYEZjiONFqA
         d7MWYOsdfqwQAbp+XXzLV8ZxjiypX/qInGcZujJvfkxJkhs0Iy3GMEzo2yZc1CLpXrsj
         RYv9t+Ocdv8BUCISa7tYxK2Bm271hfwqjv9r2VuHaHT1hMqgx4dP2YPIm+TVWYjBdOsX
         8QcLRfLH+3pOm0wUBd1NLBr5b9QsP+JvaYORQoGTrNyWQl/LpWiFjVaT5yfpp7T8cZyi
         7P2pAFE50eqc+PT1VLbMkaMhvX0h2bJAiEwSbTSncXW3BSsr/4CNe66h4G80rJIRpEcp
         1PxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728923; x=1797333723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=Y23t1hperoU8skDuJovDuDxAwYqjZ2y2xF92+ZSng8IYdIlGr7ajstTLSjHWSCwqM+
         XWp8LHZ1xn4hoRr+ehC9dfyRAQeN9EFtZN1qYgseTC/T8She8O4/VXfdyqcX0mqDehwo
         uYPCCewlhJOnfiBWBoEQCOgoAdSj/9B08TxuiayB9gu6b1+AC2K71eD1JhWRTtjbPE2O
         QgjRtoJVgfE7GOy2gxBIKf5K/OiX6tKeozJd2lq3UlN6WW/3INoaqWqcv2woExjcs3Sp
         E0Q+zWy3YSdrPhbdx1NFG8L6J1edwDkERP0TxhOzt6zVmWAY8PzshdsWBNpafii89VNz
         /+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728923; x=1797333723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwhiQzaNefEWrVedgzU/+JV2EVJ2wPTeTi7Qt+2USqU=;
        b=adVi/MrsrBnbJS5lwSFOE8nmzaoxoKQ7I8fKWacbIAtBrLkwiiWk9s4s892VkyhJx1
         7dBuwmuhNjjqyA3E7ZgjzcbZASB7YnrNwNRKq6aeevhQFqtzyOMmav0k9k/ojueYz1//
         Rguui0vmYAcp5D4ZdQerv3Fy+mOvqI76rBIzCw9NN1BhF5kB0LvufshHvxPBc+6qkuQT
         G9JfFcgyDJn7N8jq+vzRtznIiSqIY2Nu9mxAILxwXQxVo8WSiEiUv3w8AeSg+6nFSgp7
         0JwpkYDAb7AFYE7cCzVh9VTah9j2vQpfxxen3qPkX9FRsKufIrEfYUU5kz1NvW6yjhxs
         48wA==
X-Forwarded-Encrypted: i=1; AL+hErH7ZHGgUD89mawq06N1BRZ7eqyeqqwBM8Pabm8ASOSwTvJgzMnSkf7X4v/+kJNM4SwK5inii+VKUqxCsRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WWdxTeXNLH1U3dsMUQh6hpSRfOqBpb6dka+W8oT7QFAezf4Zo
	rirKEtE9t/7cK1K+Dg16FS+VbQ3aAdbf+i151W+CBK9cVXptxjqIlQaFa09uWPTX19NZY4+XaJC
	p4GHFyug3N8kGB2PXN2LWbYdYTr8z1Zzkq0uk4gF+2pnEGHtR+wGefRiFOaucR31M42WcPxV6uT
	uA4Bauc0aFGVMwa1TlMYB4LQueNXi6a3fLfVrkliAVmDFsTN3SvjMo6X4=
X-Gm-Gg: AZFdTZdJBGx9d6zz6pC4i7NmSx0jKHQeCWycDvgTUmd5kUrQk81TMXACWMqXrN3kM9h
	fT/4hcQGwbS5LgDyyaZUUykmSSa/XTmTHmyM8Xjb3bgRnXS9HJsV1HrYVK7MJJKAStUM7OVAkEn
	rKmCTMjasHuOnFJ9fkb4jWrVMa3VWfmzGSwWHEA7G5zs+M7Lebdg1y7Xx/GYuA3JPW0UrcwmGnn
	7cUO56zGzv9Fa2h7geHNFp3SQ81UutcHXBGbHQro6YoHvLJr2Qak0pfVzfj7aaT1QfiBg+0NWQ=
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id af79cd13be357-94a82e07acdmr2207667285a.49.1796728923355;
        Tue, 08 Dec 2026 03:22:03 -0800 (PST)
X-Received: by 2002:a05:620a:4143:b0:939:6dea:374d with SMTP id
 af79cd13be357-94a82e07acdmr2207662385a.49.1796728922828; Tue, 08 Dec 2026
 03:22:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205015945.1695359-1-xiaqinghuan@mail.ustc.edu.cn> <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
In-Reply-To: <20261205015945.1695359-3-xiaqinghuan@mail.ustc.edu.cn>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:21:51 +0100
X-Gm-Features: Aa3M54rvxPU0V2Eciw39cYh59R3CE5shzPDbPKrieUdx4XFORRWR3lXEtpi__8U
Message-ID: <CAFEp6-20w7jL2tsL26Z9712vHJoWeCMZMB44PZBbJ2Zu_=pTyQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] Bluetooth: hci_qca: add WCN7861
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        linux-bluetooth@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX05h57mYrT/hV
 vp4xdjFWxOVDiUtXcgjh5fs5CijVAUDWmpJsTScwYzW39xzMpzNvcHWyoc8BwycG33JdhnbL8HM
 R6wICFQUaeCSMdzkcD9Ie7muPFiI1XEtRfb+Hzdb/4zJ6At5n7rkBmk2mN2Ptexnu6jHVZNfB5s
 /Utkk1CmR+OLrLcOjX7exzffZOrsKQZfO36NL0BTTgxt/FJMi/b50AAcHKW/Izfg2N7xF9jkhVr
 HXF6grERZooeE5kmOtbgbJrmQx7f4ciDSWPlOcPgmWbggdUO6VkDUaUC7JVIG83RRuui1KwlAKK
 HS1AE3qbQc6ztIB70+M69WUdZZdfyhkAP29nXAJK0T97zco6iJ5o9Pw8GDIBcbbYd9GEg0AHIDk
 WVdrPRCOLnqHnzVKyaTqNjKMdC01fEMv4hajIe6Bb7DpuSTYjkESsvetp3oPvKfwVXm8H6swqn4
 CTTkwPkXqLSIUoH2O7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX7cmVjhDBlpkk
 tkU2XXvKcQvOUS8Yc94BsNCzcZHqelGJMGu20TVfQWRqUIsTM/KuCRqtJiiM49OIF6FA3mwcqhk
 6qsaCXW4OGHdMNsumC7Wq+XBH1qki88=
X-Proofpoint-GUID: d8ai2n3Ebw9rJ6hy9OKUv-AZPNUe0EEA
X-Proofpoint-ORIG-GUID: d8ai2n3Ebw9rJ6hy9OKUv-AZPNUe0EEA
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e85c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=GikSApBjVG7r1zl_aAEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080038

Hi Qianhu,

On Sat, Dec 5, 2026 at 2:59=E2=80=AFAM Qianhui Xu <xiaqinghuan@mail.ustc.ed=
u.cn> wrote:
>
> WCN7861 is a UART-attached controller that uses the same setup and
> firmware download sequence as the WCN7850.  It ships its own firmware
> images and PMU rails, so boards describe it with a dedicated compatible;
> without a match entry the serdev driver never probes and the controller
> stays unconfigured.
>
> Reuse qca_soc_data_wcn7850 for it.  The firmware files are taken from the
> firmware-name property in the device tree, which boards already provide,
> so no new soc_type is required here.
>
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  drivers/bluetooth/hci_qca.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index 158f294c18902..2482d9026bc4e 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -2830,6 +2830,7 @@ static const struct of_device_id qca_bluetooth_of_m=
atch[] =3D {
>         { .compatible =3D "qcom,wcn6750-bt", .data =3D &qca_soc_data_wcn6=
750},
>         { .compatible =3D "qcom,wcn6855-bt", .data =3D &qca_soc_data_wcn6=
855},
>         { .compatible =3D "qcom,wcn7850-bt", .data =3D &qca_soc_data_wcn7=
850},
> +       { .compatible =3D "qcom,wcn7861-bt", .data =3D &qca_soc_data_wcn7=
850},

Is there a reason not to use "qcom,wcn7850-bt" as fallback compatible?

>         { /* sentinel */ }
>  };
>  MODULE_DEVICE_TABLE(of, qca_bluetooth_of_match);
> --
> 2.53.0
>
>
