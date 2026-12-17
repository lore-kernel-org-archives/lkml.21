Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513927;
	b=VsYYxcWni7dC8nx0765+MnNN1DyxGFzVxNIvVMHLnehirurdIgt+RaMHrA6iNr3YE42x
	 ZKYOHlLgx+u+DZCMEUKvhDV75Iqn/ZrYjQhj+6oCpCwVvR6/P3/kp8TadVxsBYucdPCbs
	 7X/Gs/WjWqmdC76KaWFJpRBadbiYzVWQEkisJ7zWUizvr4nEklHgoKQUt33UddfdDKzQG
	 u2oWUXSUGgYAzLkGYXhE9YcWIQIAji39F5L0gTRvNUfvZfEauSxIuf4RrfygfFZOxgY/f
	 Zh7lMXpSXhoBgPXto5aYGBIcQc8Gba3Ttc9nfcEy/2qCt95vCWFX+Jg7PR+pw16YH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
	b=Xb7I8Rte6kI4uxFpIAjbZgbXXlSeQh/YloorcMZ+nSelyjwm0fR9InxKBSwgutbUQTtQ
	 fENoiMzkQFFJjDO5J0jDadPgrU/LBsfQDec/ChJJjdV+tCMELqCUP0w6viNoctYEps2Xn
	 ZRFHBvEnj8neLvK8PMYkD5nMMLOQkSOFBsI8dqhuzgA6uWSWSsfFbdiHvAmqLSOoSacLV
	 YLkh9xRUfvAU2X/TXLgqVPM83uouphG4St0EWHYQud8HreQ+0tMDZ6ntYtHqOT7jIga8B
	 iru5uVvI8TeyEHUmTw3SJIAq7kgWE+tuQbwzJxCBWjzxeaL+Vr5c2TmKXvD+X1SBv9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMzfQ94J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X7Xp/Z6E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2B7606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C2B7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMzfQ94J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7Xp/Z6E
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTRA109753
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:25:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VqXHkRPDw/mMznIfr2ZqkrqD
	ZrzwgV3klEMxTwDf2CY=; b=mMzfQ94JmOdr12pSBTie1qRHCNopQ8X6aEUBo7h9
	sXnaYOCOQ44SvdOMqziHZAgSjtLdZurUP8ujsDDr5WM/osHfkOb5fTUHRWsOQ8yx
	n860MqBN567F/OBPor7ky8GLwuFxCMMa4fblUHs6yPy9yiX52sXPzZ0bPSaU/rww
	C/jROwIFcVCoxgzdLzYZY5Rjt+7TquO4Se/rjACoH/E+/XMo6qrKsGulJHK9asFC
	uWocVOViJzeQoqf/qlZKyLmh4m3NXYcDSGZZ8uN/vcbpXbFK5+wu1VN3nt1Z2sZ3
	JF3c0Im1qNOHGcU388ZY8IGLj1v2Yj6eULwUX9EDpeXOwQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0hxh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:25:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso186246585a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797513926; x=1798118726; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
        b=X7Xp/Z6E8flvojkVlYZLSe8QQWdX0SysVRWiUYMrhBncHYkM1ds/MMsVsN4lWA4j1u
         gw+Gt/Mj99WnX+cFMxKGMZdvBXpJvKzm/0x1o4X7rqaXcz/OMF7Il2idVviiBLUsl3o3
         RMR4Bn9TLYTK6wAptium6Gcf2jM2cA1Kmy/TclBFUfcnxgX2WJqVdfMJf9VDrXFgqWij
         7qPxIqmjlQeEYV9kUuENdCroVBYD8UX1NBb40hGzMo9fUtsfcDR9vdsjxcD6Icxo2Gxy
         yNy1DRCJGBMTOpVKH+aupg5MpQTgteaOYCpAPMnLSZi+KK5jDGbXxS/OJ7pE/2VIUeNE
         Txag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513926; x=1798118726;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqXHkRPDw/mMznIfr2ZqkrqDZrzwgV3klEMxTwDf2CY=;
        b=F6Yl1mxRplo6HH7aNuE0tSzL74DGtDX9IyYw7hl7c7KheAbQ9+Xh+F+9vFDNH/YFaG
         01Ib9FkRGFBWBX+XfuTSZIHuCkMlxgpCa8Q44q2aGbvp+nttdZhq77Snap9fTSFfP7j1
         T1Ys4phwJdIrYC6uVHyUsdwMIBNWbdx72nTYM4GfT3PmEZRRyWYKgU80a1CieCnYoFh6
         FhkKnDgr8/6AWoaIOS23p1dHNBRgyJ//ovnxA1GL3+WqzD+kZpXkXr0+TheoFJXFwsNl
         MP74kL6PNKqIbqHg2eP9WOaut1vRjnxfG0sXpjE04UFiRuc0pK+Y0GV+FQDJq9Odez+Q
         +maQ==
X-Forwarded-Encrypted: i=1; AL+hErE/OYjyCtGCQ9HfDRol6RO0nqHiR6LNNGJWxq0JZbe45TktOkzVv4FhfMfss3X+ZUAQyzYzmh4OLrXh1YU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+nBHtOC5vdTv6hcwuAn6xRqDUR1hKdslNG3R++oaykXGWoBUv
	zbsS3Aj+y7rM0DgIocP7oMpcpoesVcnLc015upCWRuJFJ1liTduyrvfmt2y+bdDRIgVuWfhSEGa
	XAlpDodhYnuoV2d9ACwTBGolIwFLkDe0Z/KS/TW2ADbv3089szh51moJuDYWtHJuLPtc=
X-Gm-Gg: AZFdTZft0WTa3JR5T87ezmvf6zkkm75AtTh/qcNJMhjQLRIZp+lrKGbX1pVAdizF/e+
	HEZCSqtjlxoODMF253GAZbtowsdaFhRPfjGHyuosw3Iy+QFQ0bPLN86cMJIdRHnl2zcXPo08fUm
	JIbkvx/ceGqwjQQ/jLrTf7JKoXygivFN1WAI6WqWHME8HiUJHvkSyrcQwmCaDboGbxvRDBlkXBF
	LHej0ZuoO1+gm2NfzGJeeptiPnRy2Q+MvWZlBileVX0KEYDnNWdPfdogB0EaYsgTJ0KrWCpum2u
	xwNPJdQ5oI4TeFU3NgmdNrBAXBtH4JiwgkDVYgQTvuiXPB1U+oIlQMT5uwuDrWn0r7zxISA0bK0
	5DHh82NMpWqx43vVWTODGi1njxAL2K5TjwCmFFdJP406lu/FFi5QH+WGFN8Kth9d50AOtrrupd7
	It
X-Received: by 2002:a05:620a:7109:b0:94a:847f:86a0 with SMTP id af79cd13be357-94f11b00778mr311393085a.17.1797513925590;
        Thu, 17 Dec 2026 05:25:25 -0800 (PST)
X-Received: by 2002:a05:620a:7109:b0:94a:847f:86a0 with SMTP id af79cd13be357-94f11b00778mr311386485a.17.1797513924967;
        Thu, 17 Dec 2026 05:25:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm306021145e9.15.2026.12.17.05.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:25:24 -0800 (PST)
Date: Thu, 17 Dec 2026 15:25:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
Message-ID: <cowfjj6fqsbsgn2clpslgjorgask4fmt6rhwmhmlx47ekqgrwv@6adokmpdoakz>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
 <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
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
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
X-Proofpoint-ORIG-GUID: Mx0pnz5fZFxsasrv-gYYqYkWZAtC2Mx4
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23e2c6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VmbudxjlqgfMiwqeeWUA:9 a=CjuIK1q_8ugA:10
 a=3Q3lADbaBCgA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: Mx0pnz5fZFxsasrv-gYYqYkWZAtC2Mx4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX5qyDqGghlMHO
 8rdqvCGrH/fxVez3NXR9nMmJkBdnU6L2DCMyjO9igesxLkwqt1yABKP7OPIV8FWx5jkCSRYgZHF
 jlI1Ab/yaXaPb/AVoDTeUnrGJdsj5n2p+nONxEal/8/QD4Ozs95i1GECBSQ0h+WuopSiqv/lTnN
 S5NW9BkX+sMCPZGt+qZOHRIhUKsYXpCnnv/YMhlefGAIF8J0M9klXdNZLY7e0KV6Bn4J5YAla+a
 ijf8iAwEUjrpEMxtCob6L/w6+PbK552LTFOWcCBgFideDwO+vY/Am/OsOqxdGq7w7pwZ/WPd8Bd
 BCZ3H8GIRK4CeAmwxQmsj9az2uGEs6MzgU7zDO4dqIQDwhzI3H9gcDTRS0dDYPO2iak4cjeKXGV
 g4ed+N4SvrCNSAea67nxQsQVeacfzS5HM53P+P8iTUiCK6UcR5mIKpptigyIN4A1G8u7U4cPPRb
 18JK58I3FtlzIU1faTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MyBTYWx0ZWRfX1GWjAh1+LiEI
 Wt5uuvG7V58KHWsZKUutV/zAVd/ynLpYeZrC+DTC0kBJYsiqjPRB1pxejkB3KbqF+87e6VbJFLM
 Qs6cSgtrTdBh7v7aVQL+3NPtzeF3p5c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170053

On 26-12-17 10:37:47, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
