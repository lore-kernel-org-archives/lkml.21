Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831145;
	b=YSm8iE6h9BbyojVJKW1kUxZJ9fNGqwIgbIwJYNG1A9yaY5NR3yiyYn4aeK077xo6yNML
	 oyMDtFXksY+3IFW9HTDIhggLiBp3tbHbWCKWycqh1WTY3R1EN6ne0RRKs9mDCU/ewuZOP
	 bUceXGVA0RVD53GqongX/jl2MN2mENJDCQKzgJGO4x6av/Gmw8ABA1QtPY7y6EwcK5Cnw
	 QktuN8iEra52tJyeuQxtGnb1u1qFDdKZbz6UnMuBfddWy5KqwPST48s4I7HfhK9lNeL0A
	 KNaurahCIGlC40Om818GTNGCaV2mTE67sNTNTvHDbI/fCQJDQZEBW1d2SYdLNZ96keg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
	b=J3f3Thg/nPWsVaGLTxJSGGHz7W6+e3L3NR+KeKUNiJjZA9sbPBW3WUn/SOvkxSwTkWez
	 9jTpkqdMlwNC4X6rQ5ZuE/8Y0dIWa6eyxkYZrqPXD1d2nwBktL+p+Aq6yF9184XkV7+4i
	 R52/8biftX2MlELnbsciOhKF+i2C9gRZgDH3ErjsySfK//CLqbKgZq4mMPlmRXbg6X7hg
	 3mNThfe1oZJ3qy0K2lTcrFvkfceaMzekGKKY+KQXvhTdX3VPe5qww/33MTO5F2z3uvHfd
	 kPehTKVVQIUvIPZjtYQkdaul6xQihf3UtFlhvGRXS1E7aXrGWPJcaZ1nNqXB5sdMbKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEB6606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XymdgO54;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MT38cNjd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FbWEF3665903
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sxTGXALZJ7JENmVnMdzvft1K
	sGl7ybtEKAf6b74A10o=; b=XymdgO54A2+aPhbf6f90dxTk4IREm5Rs+uEjKdBV
	uUDgyzx+FBjcQ/ReTCIu1JutkB6onyiYTvJgUf0rfQyMZ82t3q9MUfSz8C/2fcOF
	8b52XlamnutyPWFuPDFLUDjlIoj+jduKz9hE44RqflW2pFOUdJTEsoYupoPdfcpY
	hlQqft0S68MsXO/NB/lt3fj4dJ1Km97Umb0H20oOfOHPbOujbWL8pPMhipO756s+
	LaoO326TgrDGuk1KSGYw4WEpmR4KvA7698tzLW4AQvYWlfBtpHYITUujYAkdUnPN
	Ymv80L6Qh5KPRg+z6hUowHVoyQmsEDfQlbefPlhDbua8Eg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abg4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:45:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363b06bcb2so21893991cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831143; x=1797435943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=MT38cNjdvT6hSISAwCcRv6knB3zfd3zh6OzQ8e2dbZSGPMhFwMuxPE6Q9s7xiiBDyT
         2yclPeoPArM/6V4HdgbdocHfSuKwvfDhcw2tVU5HO8gXr3N2w+Gl0JfRTstYoVJZqvg0
         qr4P5LnPGst570oSm/lcrMKI7YKoLhC0jXVLYy7AWHH8jnDU9jbVV8pxweybIyOXZ1jS
         lSQud1xCM1yHayw7HSr5wT4DY85atMfx2Tpsqqskp/tMGwquuuQVhzxgxThDJQcaDBr2
         qaZ+A65LbG1gBOjoYbqOvTqkJSBhsw+LPIePWREix6KX52eukdzMMG/jdSFEZeDnGLc3
         mfpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831143; x=1797435943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxTGXALZJ7JENmVnMdzvft1KsGl7ybtEKAf6b74A10o=;
        b=IWTdJLmNArZNGmBcKdKSQw3QQQVDV0Y02fmn0ds5Vug9ArF+X9RfHEHnNcJm37jjY4
         ovHhqAwRWp/AC1hHzpZd76pdW69ozjRILL5cjynT966iZPXLf/RTx3c5dYHwJfq/hucv
         Y6zKlXfMJ2UdQ8G+tKFxBZuGBqQQGBf48jvH1dt1BzZhkb0pJWM5pVw/Kc62xitdEE6g
         W9yoN/PNBFzQafBN1wwIH8mZyQIO/Pfa41pMhMLoONJ84ImaxyN8JP1y4HEI4KTGuWEL
         hCVra+ps9mUiZyk2/MxOPL2XYpnVj15oi48IHrUxa6OL53Z8Q+mLUwNtI7XiglkvS00m
         Z3Ew==
X-Forwarded-Encrypted: i=1; AL+hErEIvNeH1mYreCKO/sOvfN/aN5aJ7+hBLPWIZHr4Ek4611zIInR0eUdaD51KjDQDnDVNfbHBKbCU6k4NwQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEy4/LLVP+icXNoBjYlPGL8jcO7nqtmJ+vSulVdHmKFDFhhPgW
	QX5t73a/RWuGhm6suyyDQTsB8RtCzBqzJ8h11Ku6/sW9QFyQUoMvAs1Z6PWWHUFlDRbz0sQBj//
	QELXhfPbuZjTKCgdgYTN1VWfDhugEQAipWxte8OqRkHYeqPO4sDXWv9gTbEfZReMLlD0=
X-Gm-Gg: AZFdTZd7EyTGPncvGRunIrq6QVTfwougRD1FzmcAbzMHS7KEiS5prfozNkLFenTKniI
	Q1YvTAc0fBRngYGqJvgJPnj+t9LzF9K622JJCCbTMMKd5xWK1jp1ui7ZRejL59IDS6MoqS4RPwV
	pKq6BtLaBddsLrOoyEWXq16ObXbIDVugqHPa3+5c2VrJvepSEH6/3Dz7KmQCVWhdrllrSQw8Lw/
	7tnJ+O9L5SV6dLy/jmdsoaKnBvu+iYFK5rXQV7rb2D947XipiohGzMLF5rYxguEXEa1H5VQqPmd
	Yp/oaO8osTYSZq4C1LmQpOr3QII6ubG8+HiRQpqiHq1DKXrqtE0Z7DzLdqR8iM5cJfQNUAbJ+Ui
	BWKY6Bj0/ev0UX6kJknMCx5gwn+KZJ4MmbBVHzndaubx/nAlwFmKOUge0gLa7KFAoqZV1
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41900221cf.46.1796831142483;
        Wed, 09 Dec 2026 07:45:42 -0800 (PST)
X-Received: by 2002:a05:622a:408b:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55e7da50926mr41899291cf.46.1796831141874;
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed0bfd8sm51769655e9.0.2026.12.09.07.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:45:41 -0800 (PST)
Date: Wed, 9 Dec 2026 16:45:38 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
Message-ID: <axl3oiFRf6zPAylk@mai.linaro.org>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b1977a7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=FpJZ3zaJYtZe58H0xY4A:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: udl0wvAGxFByPQE_mEAhsvHf03Vain94
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX57K7uJQ5YWtg
 l+IvVPqsgUUlo7Gz92Ljd1n4w+dfBhdoXfeyL3ePY9S2tlkGgWW6Y94VDiRFOH4fu8Zd0MX+thF
 K6iuElhBXcvq131JazjDBBDe5yLdBSi0ELDIv4F/PJDGoSoWekY4enRLfzgr3kGnS+uLSq392pr
 sTY+rYti1AqgmXTaCzo7SqCYo2e9An0gz9mdrA4JJT/r9WcPFe7dR31WtiEQw9m5TllothsXtLk
 pE4+0Uy4gy7RPhxRv74vNfRiAWwJrUWmAPwvKxfwtLvG99QsnbZEAJDGKvXRIT/Lp1Z+dhA4xAv
 X2fbb+hy6xP+aMRFn8QC5BIoLntw+ClOf6T3PBtqWimaWJX9GAfqm5ygawzy/MJcoO/ETbmIF1G
 kJGVn8GUOtehdeufpPMAAzcI1GiH+BXeGJ+w1CIRgjSEDONCzoCnqeQZEqk17nkOnYdw0/sqzro
 IH0BSWPwWQIrO+nCX6A==
X-Proofpoint-GUID: udl0wvAGxFByPQE_mEAhsvHf03Vain94
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX3QbtRKegJ0Mk
 CvttJI13Exg464ilqsquAT1C7a6i65zI+88rNW5pPvFmtMO/6QyvgkJ8S5usizT6KIFLdFbrmrS
 /RXbAKgSPfRU0A3eJilmv5Hc4nsyYNw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 01:46:21PM +0000, Stanislav Aleksandrov wrote:
> Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.
> 
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---

Applied, thanks
