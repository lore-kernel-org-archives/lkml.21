Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121306;
	b=j/dUVT0fzvoo4ZrAy/ppuGaZ/j4ksrVDSghbuUrQjyScBZqt48gtXHOr5hkZPC0mHg3P
	 pJ9ZMBGrnZfOu+vnZ4/DSVGx8AsY0ta2nawlkCarCvjn8T8WIkVqvyHMrjY/zSILtOTrM
	 914FZ1O3Z7Wm24cJUeLJbF7nv2AwBRvSga0LD2BTsI4+v1U0jWe/IWch4waKaFIgbi9Th
	 J9qf2jRrzzUteVf9uqc9PaLbwwVDX4HOQ1FJTmxxfdUadaky0VAgiZngdamM/yHywcwFV
	 0Z+N2uE6JxFNmicw6bgNeyipG8YiyTV4y3xS73e3oZ4UmSdOJgzM+B709mij1I4PbZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
	b=o9ILj5uvaBjebMxBL8VW9333NKF71RltpqvY7JsjkYdWU4L2UQLFapKzV+bHK+sY/CKS
	 vaxT0Vz5Kh0S2+/tmj2+g0vav2etvemyuO4EvWgCdz+fXta74mfMXX/y09ltz99qaNQwG
	 NaDDx4O33+pnVEHJvg/Gh1W03A8oExPUu8kSBuHBJD8hAIfHvrqCT4DlXsewI8CpdhR7K
	 G/7/T1/NAUpg0+hSuqrv7+ubTkmD1pVgqtVl4pDUtUE0hDEkMwwjQpKdv2txcQRyuUbMR
	 MX2OoDnTWMzYZN4pLFzyrOYXnTsE69l4W5rwFoZfA6/Ee4+7P2Gh7Qk4JeBpNWRMixQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249B9606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249B9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AuMU2xov;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLh7n+eH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3roF538145
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:08:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PRK3mmVUUS/znVl/waWgxjmI
	9h7/B/YbSd3390pSIc4=; b=AuMU2xovzJw8v4ZkEbj7ZWbPVWOzUz+enmKoKGOa
	JSkTs3Z7y26loVnT0wGdIWcqD7SNxcG3Xa+igccsuIgeNkDT9bBt3rZeoCXTGlNn
	ekolobsTTC0HVWoPan76f6V7xpiw51sHyWrPct0Y1O2o+qs7f8auo3IO51YbFvxm
	xjyNABWEtlZ6C/c04nft65JVCnyJ2LA+WBIs1v99hQrF1GXekl9Ox0YHR6iBnS0k
	3mRzm1yWchAbZYcZFOrxqmBXiCE2BDw+wVkxR7MB+qXdLv7u6t6oFT89768IAqqK
	D6VOhZ5hSa7l9C3zvn6rQhDTEtsuHY0X744bQIgZ8AjvBg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcv04h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:08:24 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a370e77cebso1596860241.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121303; x=1798726103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=BLh7n+eH8/04MwBeVxKxYOcucNamqoKzHZnuAe2OeRszR2u6HTXA8Ai/Jhu8Ih/rTr
         vBa6A6AVHfDGQtB1/bZnQMc3SgWpqZzTCsJy+InAAIOXWJyQ2k7RmCn+A6MtkP7Kjr7G
         /SaJOTYXuG64e++gLKREmvRugKxAS7uZoy2rWR5HnXQK31askeSlrlcFbX8Rk4a6Dsw8
         clqatmn3Baexpel4F1xKFIsc4BSjxM1ai/A1QwJ4m00yaFCZFivH20yWrqGnTb6Bz9dq
         PQh4KAzC1rCjhLq8GTAPmiJLODNL95m5c39qZ2IVgquV4a3KTKSoRJoB1GKn1eKBk+qS
         bFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121303; x=1798726103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRK3mmVUUS/znVl/waWgxjmI9h7/B/YbSd3390pSIc4=;
        b=XpQIIbSB/xgxhuZqGya2cc2r34P75AL56+OTRlzwuG4jfe7Hu3a28LOyPcgF1iqR+1
         RRg2lEUps+bOLBuuM2/iZBU0qllONyrEX66j1k0WOfwgut1qD/x1UnhItQy2sf//6RvM
         sHHaE2hlCy7RCbonIyGJ8loLCw5/CvJADc8xB7jZzH0oAM85ZvjiVLSke/bkGAYgeDoK
         AIRopENVrsE4B4Qf9fdEBq2wRrAOmsa1WyK6ltxWDwA5voYOepVwvzOYa73p0K7P+xfc
         EYNZMuXSJnpWa1n4AYyUUEaihGDAdX6U8/Cm7RbPCxVnREPs8DuAtzd3viSrdIkPOcj5
         1nfQ==
X-Forwarded-Encrypted: i=1; AL+hErGlT1Hwx6BwZMtMSTfjW+1HzQoDX+V97JVFM993BjdLzfB35f/npKpqk1q1WnH1OZJlj1kCm44mtCIopps=@vger.kernel.org
X-Gm-Message-State: AB4q+uELaCbhlhyoez0ieq6f9SpD08JbE6blEhpW6ZJNd9XJs47xU8eU
	ZDezHkulBDR1v1uz6U/aVhFzRflIl6x7Am88FFULoxLz4UcLn2JSTicqjWCxdefcrM6KPa7IXRF
	aI5NU4Wvls6ni7EKIKzYJiVdY2Ku4UoOQhdWMGvUtppR4/NZUAPQHTVjg4yrMKDTBv/c=
X-Gm-Gg: AZFdTZd/lMot5m32Ae0HOmulK81EW3TyCm3cJfCblGYJYyHEMQqdvN4maM5w3KNXuK6
	zDN/K3kL1CDD8epshJom2RaubuU6n/wwhUHpfZKIyErkij/MLZBa/WsbmyMbDCKGDVH7la8GKjc
	wUXDM5rOWcPQNK6hVjbMixrFkcEHor0HtFkbkctAfB+JXqqXHao12dfr0VQK21ougkxyiDw0qCi
	jCfifWWpq3gIOZtwNOjdCy3cwacEZ2DZp0l3cJGbklLs/3H1sFyjOAjNlOgvg+vwpFlzf4pSuEQ
	MaNU3HbXSw1vu/8OzWeI4LCBYOdDZEjLtQ4uNGynHY0sfQCTRyzAPySd/h+fVld0NN/D20H9Q+M
	dQATvUWQwK+SPYA4aTKmBLITFiuyld1ufZ9VDinKJisTL+0ysW1O3QuDslU4Bvn31bdcppn/Y0a
	Q+
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688741137.15.1798121303152;
        Thu, 24 Dec 2026 06:08:23 -0800 (PST)
X-Received: by 2002:a05:6102:80a3:b0:7dd:7533:4e97 with SMTP id ada2fe7eead31-7ddc0010fa2mr3688705137.15.1798121302585;
        Thu, 24 Dec 2026 06:08:22 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm450144785e9.0.2026.12.24.06.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:21 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:20 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 21/23] arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
Message-ID: <oe2fdsmxoj7lr4bmjers536g7qgvtjyzq3kmqwp4rhz5qjv7zu@sto26y5vk2vz>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
 <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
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
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-21-a07210023c55@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX/z65DKrY2IgM
 HwYeuvjBmZVOA0NCIk4cgkUhbmZV8sxKSA8QRPDOtBmLE6SJ/ScxkpEo3+LYpINZnvuQQO/R0cc
 BDCrP/rKv3yoSqTAsiaCQcna+LWkYaY=
X-Proofpoint-ORIG-GUID: H4Xsm12IAgp0IzFc7I74fpbyuPyjwbRv
X-Proofpoint-GUID: H4Xsm12IAgp0IzFc7I74fpbyuPyjwbRv
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2d2758 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=nzNRRroh5qzJuoHScxYA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXxP5I0Dm5CIBp
 L5kirXVuc74wErV226gdWou8yhOV2R2aqsc2EaCMu7KVu4Sm3jIIauD8u+UiqB009VOI3+lEGlR
 im0C4agRU7NirKFSYlU1aB5AauwrKow9OXNvhBem8Y82LQhT06B++sC7vK6If03HZ1BNhSHBQ5N
 3SLFIUdwDIL9dbiivTzCIjpZ2OuVabvBDeYMTyHqvLTQhMU476vW1KGGqZWlygVH9oYIuhwe76k
 PZoMHa8DTAXL0BPqV4SxkZ5a+xdPZ39RwwwSKIV3Rz2PCfFpo8rRjd6d696UOwBaFixmtcktdEv
 RvAHFXhFyODKcMbZSTGCv0m23R0YzB9RYPNStIwCqgWIYxDw6CwvfGg5dRNIU0fxFE6tmQf5zay
 0hunCV8zVVve2OfZ1XUE87GaqrU1WamwHZ9aynE+IjpFJiRhwEbaKrXrzOxV3q/Dr1+Ku1IizDp
 aMmufFsX3RlilIixTdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-02 17:59:53, Wenmeng Liu wrote:
> The Eliza MTP carries two PM8010 PMICs (IDs "m" and "n") that supply the
> camera rails. Add the pm8010-eliza.dtsi describing both PMICs and their
> thermal zones, and instantiate their RPMh regulators on the MTP.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
