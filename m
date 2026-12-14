Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284856;
	b=Ki9r/SGToN+CpphWKWOk1DQE2D8dal8gPRKNDLYMtD1YY79VZy8lgw++uhbcqX5yPFFO
	 frh4Xa1/UVeHL45jCi2c33VwnewlWpZ+OtNeRp8B/A6jmQqHf4yu0TeU8o9vptWmGR4Ld
	 fAv1FvqImWTkrXgjcay1Qj+wLUS7kqqNr/+KafZIn7vY7ivX8gx6JDPMc6sx8hXsGlOcr
	 G2lQSjhzlhnNlAcezuhf1yNKhNPgEF6HbeTfQ4Is/OHgkX8o7S8L56vqgdDXDpPIdPUNe
	 Os4i0NMqNp4qEa8u5s5B0F91MtuEvp6HPJsAsBvcb33mh8xv3vo3nZas5geKLr5y/rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284856;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
	b=V5uWFRqxGWRmAeeAeV+/Nv5l+GwduTdX51UwwMgwDuCpNAxljn9j2nbtkVL2mjrLpZm/
	 QpjmcqXZrLuX8qbYNjvgT/Jk38eMrnS0ZpOr5OEmzaK8VaFfIwqOf6iZ053YslT2ybeeM
	 m+hpsP2tA5MeZg+NJ1n0RxDwyYYoioqzB3OQQOMbfDPv2h60DdOMOZoY/uvpY5aUY74rU
	 i34svfLQljztTVn73fD1kWsEUuP9zS1cqjfQS3X7vKxDDYP9siZ4sxrDceVo94jld27ME
	 Yy2JAJF4WQhDl+CPuFkr+jkkb170eL9MeynhWVd0YrDb4CreRtUo5aXP7oQNiGgDZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097D2606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097D2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDzq7tYT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ffj+CrzO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9Lj62003773
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FpgnWrPkL+ZrXfvfPNaajnar
	wHXvVewom3D/Z1FZV/k=; b=FDzq7tYTiwMDxZCnmcldg97UzkEqdBttGwfM89vV
	9QKvnvjQjqM6uoxZQnwNv+3AI+LcRH9A/AOKao65kSehfSbZHLqUAhtATnqEJQ9F
	q9qKDfhNfcrDUQQ6FJdrNrt5LNsIWVEm3EEhF3UJj50SzX0xrdRVzflnvQUzRgJo
	dLZI2Xu1j7vnZ8TB4F9s0ax2KmaBmTNIX3QnTnpbkedo1hhQbh7qUYMeX6KcEuPu
	yIcoQKXkUizXPDWoO5MGl9Agxiltj/hJvslxyJzNkkPIra7S2nR+ydwNgjAvlcRv
	EO15uovY5AkbEEQOCYYAxzqqZcHojlLwk7k6mF76GUA97Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpk3uf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:47:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8213ca4so144361cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797284854; x=1797889654; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=ffj+CrzOuBxSfIM6uCMiUEIZXdWomn2AkrHog+HZIJS6fCh/7CxLDgQrBFSqtds670
         B5cex/2MqORxcfA2XdJPU3DRCi6mHW7DeTdt9t5LO5eq3BrGyRNnSxL0wQ/hI8SmOs1X
         dXsmmyUHxVwSzgL3P3MP7shVA5qZjHVCoySpUeA63jM3EkHX1PuEqDTIAYvUSpnOS2WI
         KTr50w49c/iv1kFGGNtCdW799EN8zwRIvycQsfJO2fNMVoW5TA1+Um9/qLR4MgwAmeoZ
         6pZ1mhgV7VErPx+9s59YDiUk+YfpPJvvIys3h9kIi361yDhR+Qv4KfCpoRC+4kcPiB5v
         Fjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284854; x=1797889654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpgnWrPkL+ZrXfvfPNaajnarwHXvVewom3D/Z1FZV/k=;
        b=m5CEA2e5elY+OW44W7JB9G7C8uikjivIDD8hFFtVPHB2Mt0Ua7QVQItHYCtaCoXhIW
         dJZp/7GvvjCWOV6se4i/qlFCVZM0oueiiLjg7xDhLD0NlsZIQygeik3Tuuk3c4glro4r
         h4IqV5X1QDl3FBd4vXMKXlaApeVooqcIbn0vf8b3xHoDztLYO9lK95VACUY2DH7xtfwW
         0bS3kkQsKeZSsU1Ai2rGZsIi9taADdBb2pjq6wFNwRNh08C+GI5i19Iz+ydAZxVIazE1
         LQa1mwXS5iKA+ZcNri1Qrtyh2NR6N/AHlAzZcuHxTMi4dyOWy9leBeMlUp0JCU0gxQMl
         MosA==
X-Forwarded-Encrypted: i=1; AL+hErEAlmPLV3bddH7KVwJWNQGf/84IK1xnxcf4uqXcUajDO5mGfaHCF98hi367Zoavu++ymTfEXzgEiAULMNE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+MUKS5XtYCZnzcjsUdsKh9upu2HorNLxmsR5wzRS1S7BLbgXL
	vW0xooQn7qTaloz1amgnJDFRFzPfJUPgBahZdiUwVBv7xzpU87D6aye/Wf2OhbARAP3giAflh8O
	/RABhb7VDXEh9NEsovMtOfaou8oBV7Etoqj7DHpHTNZBYF+75hMm5e+XlwzN7QaLq2kE=
X-Gm-Gg: AZFdTZcxePlHgVZqdNBwK3xpPnljobR65PmbCD9pjTvW94n+i9oxP7LqkGA59hBtfJe
	WcR33OlDm6OeB58QC0ZIKucsbSqDNO+erSewSTUOy2nV+h10nVYj9vBUVe2oHklyZofv09OeZGj
	fZQm23jD2tOGu+TQu2vJOTM6LGW6mC9X6+MQDu4U2flqo+dLAoUJSeNMjOdDWwSUrJIp9+XcOKG
	CoklrALSOSwIxEfaxMz4sih2SGDBSYh+u9U5GM0EGioiv4fUgEMOjLz8lxUEp3Y2gmteft+7hOO
	UShK8fqiFXPFVMNgHBNprsDpESXeUF/YAOFEIygRiRA2msCwRcgCVbFnbuMh8UOw5/+pBz0fXIi
	UwiBKF7X0hKRsqbUOf5Nwq0QzFm9tOwBtSBOzjEJQei1+tdkcTCA3qu9Swjdn7K0+Y3YptAtB
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668541cf.68.1797284853866;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
X-Received: by 2002:a05:622a:1a8d:b0:55d:2f53:4e7e with SMTP id d75a77b69052e-55eab5df90bmr134668081cf.68.1797284853231;
        Mon, 14 Dec 2026 13:47:33 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm1518935e9.13.2026.12.14.13.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:47:32 -0800 (PST)
Date: Mon, 14 Dec 2026 23:47:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
Message-ID: <wznsbx5rpqyidsnfespfkhrbmwcgu2jdrfqskathrlx66dkunl@m5kducjqfpg6>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
 <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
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
In-Reply-To: <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX1Ich2ja7WGOc
 VLRMwlPTJx3guECkWiOwnl87WvqpeFdrOpU9ZcQhabs7PRYjT9J8oQk1Wbe+MXc6bYKR638Tu3H
 heTYxEMGt2U7i+Iva71PyXueiIhXbyolEw6F6DJOgiOYWLlIBNKNcKX7ORWnNV7vSUyLrcyxfZE
 zVGDDQY4Ej8Q0051d4BuszJx84MqeAcYW7pOyb3katQ+HYYSQ8v0wKalOhjTNMZ0iG1scGAByhP
 bX+ij1osRItJVr/eSACE9BwYRM5ciBuJ3Hmb1ilU/l9yKvd0sB0iV0BRhrijrxCn5K1yje7WkvL
 zhVawGgIZozvGVulV7xYHQcpGIDsyFpEdbUGCajWS4Uct51AfdF+FH1xKKySxV0u2YpE7DN6M8V
 EWSjIrhCNWzzVlQYq5FTu9xuYrdW91Ffflolgw9PAroxwiyqJq7PLTDwoqMkR0FkGfJrHW/i6K7
 yGiWHVmNUWtZy35q7cA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2063f6 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RG3RvxeOf2Uf9bMwX_8A:9
 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: ybfUUX5O6LHp_ZngCht2QuelnU-vTea4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4NiBTYWx0ZWRfX1oIEelPDdEBW
 m3CLKYunrs3uiK24j92N61tVAKJFAratZ6sMm89JL9muwJJGCBgtb3hKXCYAurBhdzRD9tQcHmM
 Cfy1G8qFYLsduZwt1bKXgAFdwUuGq5M=
X-Proofpoint-GUID: ybfUUX5O6LHp_ZngCht2QuelnU-vTea4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140086

On 26-12-14 15:33:11, Konrad Dybcio wrote:
> On 12/7/26 1:12 PM, Abel Vesa wrote:
> > The alpha value of the Zonda and Regera PLLs is a signed fraction.
> > clk_zonda_pll_set_rate() accounts for that by programming L one higher
> > whenever the alpha value has its MSB set, but both PLL types use
> > clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> > For such a configuration, the rate reported to the clock framework, and
> > so to all the children of the PLL, is higher than the actual one by the
> > parent rate.
> > 
> > Add a recalc_rate operation for these PLLs that takes the sign of the
> > alpha value into account. Use the alpha width of the PLL to find the
> > sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> > alpha value, which share the Zonda ops.
> > 
> > Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> > Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> > Cc: stable@vger.kernel.org
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> > Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > ---
> > Tested on the X1E80100 CRD, which boots without new warnings, but does
> > not exercise this change: the registers of gpu_cc_pll0 read as zero
> > while the GX domain is off, so its rate is reported as 0 either way.
> 
> You should be able to test that on an x13s if you have one
> (camcc pll2)

Already tried.

The OV5675 uses mclk at 19.2 MHz, which comes straight from TCXO.

For camcc pll2 to be used, it would need a different sensor.
