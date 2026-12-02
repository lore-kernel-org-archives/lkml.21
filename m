Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208409;
	b=sKkWZYyHEvf4gwSXaT7+Zp3y7kNQ7RRe0goGIAshmugDSRObakxz3N7HSV6dj4DrH4OQ
	 OygSHuGDBafIxLlQqp4Jt/sacKkP+rIDM6xnc22SpE7kzdYuR9PBSThojdgls2nFLWKyz
	 2Mpv3LRcs7+SUVas4nHVF9SYmR0EHVIOuN4MrsMqyQAOL+Y53OS9g4jpOmrl3vFpVvYbZ
	 DXbpwUANt8TZqJsq9pTKiONzw4cTwabropI8DB0fpFBhBjioDWc8/3T9K9upL5bj+kqb6
	 QioierD0AkZuCfSGd1Qrp5PrmismSNqM9XQdztAfxrnL1qS6cCZkyNajEsv+nzRkS8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
	b=S1R4hL5ePmSr2Je561zQz2s8tYLK+alVpx4eu8pR3DPx3ZPARWDb1mIQVkfr7HsfhcSm
	 2jSTy3B/0ev/RpXOc6mefjfEuu5Auqci63HSGvtHGzle6gWhkrIsGegYPSEke9ylmOqnd
	 79Quax5mi15WdBgtdzRSKinHPz58iLu51NxpKIAj6zvNokGm1kKQZI0ItfUVrRDbLt8n5
	 ioOq17BpoutEQEFz1D8ZNJHJ39AQRIykKKyrPm58Gx1N3aDrF3k2xxDwOcZn95OezwOsc
	 /Rc6vIaYWaFGf8iy9sP4MDx6Q/dfVRtpCA1ho5NHLWiok7VqzrJWaRaHeoIlgnKWFQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BN/rUIZr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0694606A683
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0694606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OsgQ4lkg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BN/rUIZr
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p0BS267771
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:46:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=; b=OsgQ4lkgu3JqderD
	hvsmiT4u9e7OLNkZHrv24HsgFhFrt+mXDO5fRD3wN0tyA+0qkFjjyUo3tL7bGds2
	5nPb4fUbaMZOF+B0jbbDwizyL9V7PJM8bMGyg3yz2QIs7Pxz9KJPbBghPMUNKq4k
	JKAK/M5Z7mCtsdsPDgrPyqRIi9ISn4JEWGQHMF8ZvCUTiGgWRLdWdd+sd/3cscjs
	6rsU9q6cVHRbdsT0tRBF5jkN/+RNkpRaseqgy35/XfQ1yQZrlVezqjCjETwXCnh5
	bPO+za2HvVMdBByAxbOtwE8QrTv/uY5+Vmfeql1eC5ctY3RLqq5IZ1dZGAAMqw/v
	k5SH6g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3kak-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:46:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so1772209385a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:46:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796208407; cv=none;
        d=google.com; s=arc-20260327;
        b=HNvwrP8ech1ljl0uZxVzDhENjU/8IXtlWOzidj8pwU/f+gI8UyG9Q69KKVf+LZ5GHm
         7CxOx6YrPi5EK5SaTo9ra4bxPIC9+yR0oLtREyW41sLD3q8KjdkjPnryLaJrfh7V59RW
         ETY0ObaWVwvjFqAvvI9Twq8B/An4U5/VsGWPeknYPfwywxGLwH5hZqCJjXSr4mnyKQTD
         SBPw9lZk4wHB6H1JbxNFRrqjI9aH7BCTsCykiAezDOGKwcPY9SoRvI4oEm3Gqo8lXTSf
         MfdfPWHmavvfhYFSOSIR5UVFPubF28S1S6f0SE6yMA6wmbZTWBfOWsVYTKd0H8UoVE7p
         bllQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        fh=8+koWtsXwu53oS5uDKCKef27Fhc6BqVSqv6nKIkVMvc=;
        b=rjSOE+9jYQLLVv/dOPrrQQOWLMN6Y2vidafvsWlgmjKbvanmFJ0oIb5w0hT6yciEM6
         o0FvFPA0ZB3o8sxtWXKDks1IqPCg3u7khlm18auuEuGEfq57xTYGBvX4ffpjyy6Kt1oG
         6ucMCsMIVlvEoVncH3Et6LfMoHsPCCV95ZFctdM3vZIqauaCQet06/2qGbV0z7vU7DPa
         MjDF7oeYevuOVHMbeL+UBAaHeSiLOyya+Rigf5UA3U3hQLib6h/tNcUAU1iWfj9ttGht
         IDmNvc8FOJRvWQQU96UyyOv0wTt50+jkoc4LZYSLwS6wqAGrJAo20O1lEUopriHJ6rNq
         bwCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208407; x=1796813207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=BN/rUIZrbCTX6qmYLS9UfrnPtacyL3NprRL6QYLEYwoXQwlOor1HaM4YQMfEq+3Wdr
         IJ1LeCY/RqdfS7pIXK1pPLSFSd7j5LRxtuTdZ+dOpOg+/v6dIhQ1j9yrg5RGsJjlsdxb
         v8TBNN8LelBGzM2YKNkJ35fKPdcZ7Q84I21kiKqNlcTVBBDE2rkAj0JyT8m1EcIZwnlE
         RWWiRX/wvIF/zAxQSn+6lt1SYefhq7OMDjt/2sQHKACWyuCuSNBSVpCV39V0OayfsqOn
         DfIL4btqLE24aYfVl8aG84PW1PnCCZN9nYzCI3T9NJL+kpECrCQeBaIoX5hxR+Yz+3Z9
         sncA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208407; x=1796813207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hZ51BwF2rniMquxLOTscGHW2ceIeqI3dQOlUJXuur0=;
        b=VK0lPtxTHPWtUxE/FOES8Vdx+ViXcLksLaZpg8hRy3WBULHWapr3ubzWTPOlM4XYOH
         lJg7CZCRTREVnMNDwa6fLT0mkMRj13fMLHGoAlMwX8LecL4Cpi8qey8Y4+wIoNuq7xhc
         WwHv/EW1Qz4I7tvD4TsWj2uBXMyoeZRHtp+RhKPbL7W3o7O+/yq+lIN0W4qxdDySk60z
         Fc9i49s5CViYu9gO5JMGPCugsFB3Xxl35LkdYqBpLTCIl4if/DBaI32KYLTJ/Umqdt7Z
         2Lh1uEjc4+WGeBhvNnEXCSSXWhckq8QvLn1zmyONlxvmtQX0Ivjk/LUQMwGP8dj+2DXU
         XbKA==
X-Forwarded-Encrypted: i=1; AL+hErHNP9/0+KrDHYIkWP0+MwMWylH5MvPfrzHV+vbA6L/5Ui2c5c6n1PfCvKhWhu8dCj3qKgqrRT/g76O2wdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8uYS5axkJ3N/se5nCaax8DQoM3EkqgQ56JqwkcmST/Xhv3pKZk
	AVly4RIjzx1pxgM6PtoZ99H5T5iWTE7aAVtbT6F7vFNGlrr4E4KpFA+EeOcD75vEl4c06VjPpcH
	ka0DZAV+9iOvNll8JVo7FVzSs8vs/Pd2R13y2gR2cePFyN/sT3/0yDXSARNAWC8KndsuJhECvqM
	4fp/uIKhSEXb/Y9aSoLXj+x0hIvxUYW3sgZNk5579swg==
X-Gm-Gg: AZFdTZcxpFhhWGY3dYeiQF5uU687Oa65dVK//9AgLpIZSLcRFiJUUVFyaOAtKNrKrsp
	eGBRpZjti+Cg5R5kCrNNQPljERwtH4fyMDVSL2iksyAfVc01D5RTQgfJvxo88vfBufvjhM8/s57
	7U0pqQv8ghJpy5LKP4ufYggdJjKlkO+XYnRFntWm2yWLXQKgjG6QDmWNURQRFKatCApHKd4jO/c
	5rbsxJmExlg90e6k53WH+CRPw80VUh44hRyze1hSlpQLvFJVPBT/EgA4N71kSVebhopJbTojAw=
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id af79cd13be357-949ba823485mr6501268685a.8.1796208406915;
        Wed, 02 Dec 2026 02:46:46 -0800 (PST)
X-Received: by 2002:a05:620a:6c15:b0:946:c54c:f8be with SMTP id
 af79cd13be357-949ba823485mr6501265285a.8.1796208406459; Wed, 02 Dec 2026
 02:46:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:46:35 +0100
X-Gm-Features: Aa3M54oBSTQQHlSecIDnOh3kMOEPDG_91iKWtSYX6TPPIm3rG_pKzQcfCoXTfvk
Message-ID: <CAFEp6-1Jfw4OKAYoYmoXe_RcMkgrA4tTdJbJU83H1BxMJu+CjA@mail.gmail.com>
Subject: Re: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX0J6XsWTpmlqg
 qqxl4mn4RO7CXg2hK/lRy08k6ywPrKBArMrJoh+swDD3njdQh32EKEpDedJbKOPVGKMh0678xRU
 zdVKDluyPOehuk1yT+tu1tI7R3eCJy4=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0ff717 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8
 a=uNJOEc8VL5cz-77KbgoA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: VflNJ9jIo6RLZfo1dMT1DD76IYLk2jtO
X-Proofpoint-ORIG-GUID: VflNJ9jIo6RLZfo1dMT1DD76IYLk2jtO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX6emED1LmUtJ+
 Qx5KEBA0JCiJK/cmzqrMCOBpU3Nd+mwVFj5HXG5G/cUnS5NTX+83P60ks00wrV2o21NJTdBohsD
 SK6y05TsgYFeV1cUmZKvQ/j+ZyiGsD1nrkU0p0e8Q7BpcDIGr5k0dHYKQciKi05H7OHF+3HGRzP
 /nEPyxjV3tmUKFuHmyUrH5Rkx4cqNPpcIdG2RBQACMr6cE9mU/yoMY+0XasL1VF01gBbmrkU6I7
 3FU/O77Yih81yOO8zRVkEkOM1b+0MWdrXpHrNSHCrpGbyxcTPUTFQGk2fooWaKpH2dXObCBKEDA
 8nW9OYq5dCOrE/yAJyZyfLK78os00oXFllr381kyJB7J+dVW9uQ/K8LnA4QQwf9tz7gX8dBs4pR
 73X1T7WQ3GIXSyrwVrwz/xM6oH7mf3Os7OGDw2FCQ4W5DaxPAmXb8L+5o/zU2NTXg90W+2nDwzX
 VgzAM4OV6r5GyuqvjGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

Hi Wenmeng,

On Wed, Dec 2, 2026 at 11:00=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>
> Add support for SM8750 in the camss driver. Add high level resource
> information along with the bus bandwidth votes. Module level detailed
> resource information will be enumerated in the following patches of the
> series.

Why not fully describe the device here? It looks like this patch
introduces a non-working device.


>
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
>  drivers/media/platform/qcom/camss/camss.h |  1 +
>  2 files changed, 24 insertions(+)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af4478556=
33e5dd46a39de9c 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[=
] =3D {
>         },
>  };
>
> +static const struct resources_icc icc_res_sm8750[] =3D {
> +       {
> +               .name =3D "ahb",
> +               .icc_bw_tbl.avg =3D 150000,
> +               .icc_bw_tbl.peak =3D 300000,
> +       },
> +       /* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
> +       {
> +               .name =3D "hf_mnoc",
> +               .icc_bw_tbl.avg =3D 471860,
> +               .icc_bw_tbl.peak =3D 925857,
> +       },
> +};
> +
>  static const struct camss_subdev_resources csiphy_res_x1e80100[] =3D {
>         /* CSIPHY0 */
>         {
> @@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resourc=
es =3D {
>         .vfe_num =3D ARRAY_SIZE(vfe_res_sm8650),
>  };
>
> +static const struct camss_resources sm8750_resources =3D {
> +       .version =3D CAMSS_8750,
> +       .pd_name =3D "top",
> +       .icc_res =3D icc_res_sm8750,
> +       .icc_path_num =3D ARRAY_SIZE(icc_res_sm8750),
> +       .csiphy_num =3D 6,
> +};
> +
>  static const struct camss_resources x1e80100_resources =3D {
>         .version =3D CAMSS_X1E80100,
>         .pd_name =3D "top",
> @@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] =
=3D {
>         { .compatible =3D "qcom,sm8250-camss", .data =3D &sm8250_resource=
s },
>         { .compatible =3D "qcom,sm8550-camss", .data =3D &sm8550_resource=
s },
>         { .compatible =3D "qcom,sm8650-camss", .data =3D &sm8650_resource=
s },
> +       { .compatible =3D "qcom,sm8750-camss", .data =3D &sm8750_resource=
s },
>         { .compatible =3D "qcom,x1e80100-camss", .data =3D &x1e80100_reso=
urces },
>         { .compatible =3D "qcom,x1p42100-camss", .data =3D &x1p42100_reso=
urces },
>         { .compatible =3D "qcom,glymur-camss", .data =3D &x1e80100_resour=
ces },
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aa=
a16ae154ae99e94 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -96,6 +96,7 @@ enum camss_version {
>         CAMSS_845,
>         CAMSS_8550,
>         CAMSS_8650,
> +       CAMSS_8750,
>         CAMSS_8775P,
>         CAMSS_KAANAPALI,
>         CAMSS_X1E80100,
>
> --
> 2.34.1
>
