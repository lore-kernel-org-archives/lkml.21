Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811251;
	b=rKexYQhGSGltsUhszQ0JQ0UEDC//R6UJOiFUu2ktcmPa/4Qu1Dy9qj2i9bsmnuArg7qn
	 UNCCJFzpbA6Hy6ubM+W1zbgzg9qL8WGDKf7gtGV1Tc7qRqFAVevZQ1eIEQSP1BywWNz/K
	 c3brrlS8skiDbzf/4YCWgLJStCJp4Y/26w2xbwQU/lMCvZcBukPOW+XyqfM/nuYJ7YeAE
	 IJ+kKowqy2ibGr3UJMxBcPVEPezfbWhKyihWhBt6Y6QVjHeIFRuLTCevOLEkCowu024gV
	 9vWbwOB4WVw+WuPlnAIeol034ferS17mZupTqwt+px65qJiwa2nZK70UleL/cewIODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
	b=Rj4RT+GXrv1rkIFAB18SZAJ3r/o4f0s7rGxo1oy8ftTcjk/ovSmjmIoTD0NGMwRMZjCD
	 wtyfWYIcCKG1iWLbb2Gled9tNIeYKitmkNOCj2z39CLUzmGLueiOegeX9eQhU8rKH45en
	 o7bg3kSwXdLj0U6I5Ax6I13IIQND/JbSfpw06aR7wpD6GtKCu+Nt3npq000zBVE7GnTWO
	 IjcFtUZlRVHpaiaB6tQBuLY5+vY6jdwCi2+C90UTit/8XseIqwyxFExbHm8I9o+A8G9Jw
	 Jmj9JYBX+RtfpdCW2MwPILk9KCbCBNqW8F08pNex1MVvntTyFQ2LMoQNpIkohFJ+nKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Op3MBllA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLoKI1TT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C51606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C51606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Op3MBllA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLoKI1TT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aAWE031057
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:14:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=; b=Op3MBllAV99I2SRG
	P8r/S1R7F62WXlsRkBRhpm8KIWoAhxUXVlN4VBZkstLRDH1mX24UlVV5rtpLnCMV
	9uEZYyyxGu4Xz8MYjwYD1Mu/NczewwRr4FT0HzO8VYCVJSWV5GA8SrxfyWno36Cx
	q0pmb7XtiovJZwEIZDLrVYVe22E69Kkjyx6gGhye/sM4crFCUzEdYkgp8t23tsGU
	zV0i1gmUdwUyDzxEPmCaSelvzowsJA1dGoZ283Vjk736XZVDYQtSHrT56iClGuaG
	ZEOjyR1ecWTd02FnJuaXHjtaNN0XLJc32TdAxiT8oqufeF9Kw0aFZ7cRZ8kW23X9
	cHHbTw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv356h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:14:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1551561cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796811248; x=1797416048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
        b=VLoKI1TTK2T9LKc+vMvCi0NoLMTF8FANUZtWZAzK9Ck8q2KPrAky3PsbZZgrx5JUQ/
         Tn2ZHJJtqcxD8cVdnk3nA3HJFrPbhVzP4YwudCUhW1Qsjkt38bOCXtJPyRSS3505zXn5
         cwZYuxjC560lNukV3zPxEJZkOVH6pW64INFVNFVQQW5ABkXuWVqoVhuiVnXtJQSGNcaW
         guDMzrpEE6mrX/dXJAwxz3ykxJcUZiKb03AXt8NPgamfwRiK2DVxIXis57W2XVqT1YbF
         ABe58Rt6h5qGfuX8z46SNcIX/nt8z3Z2HOC8b0/Ou9PtpfEl0QThbUZNi/U5XrkzajVy
         K7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811248; x=1797416048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNJ3j8x/vZylNdfM4cZSTtzhysvEG5LY8Em2749bhis=;
        b=BBpfGMXwTtaHP2MP84ZlwJbN4AOWqfqNzPss2I1llR5DhSjx3E/j3FvrDEUHm21JZ3
         xUs87uuIDZh0w2qRfoItI1CA5X/hUdXaaL0IvugYdwYOiaRI8Hq1ayP7FkkYiJgyoNxs
         SCUacwxFjJvYuGRWXtCTy3JDgJNWVYeZj+qKYltE5GK69ztf6RDQGU3tpAj9QtyO3iHo
         3mfTlbSt+zAqmOkpAy1+2YFaLDEyJgbQgIEgwM76/Irym7InS7aoibMlvNWW/pioyznr
         kYiZRGVkFsBw/CtACCWth6AtqMp2YdFDm+say0Byqv3FeXeFiBQYerSVcetJ/1xwIFkB
         R+pw==
X-Forwarded-Encrypted: i=1; AL+hErFWKMtDO8cdC9rW45w28qepVi3JFiiGSsonBbx6uKMREiofruLRnEz/WtuAOty3yDUR2GEM7LiVUKUeoqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3Lb2mokkBcNCVF1q9kWuKEudS8wFosoVikbxe1mk4cwqP2dFo
	2D122uPE8wXdeZUx85g9t22J9miX0TgAHR3/jJrIUgX7dKhmC6ZKeHLI5QGCcgeocNlPNRxbWl9
	K8ENgY1D9VhjuHL+utLUqh3203nDAKWQ+va0vKKFlUwMC1mBold1MBuGulohIVOaOorAldp4ztu
	M=
X-Gm-Gg: AZFdTZei6RoXe199nNrKJvVT2NqihjI8gGkyS4Nd5CEItFvGzSLJaNUelLbxV2v/Dd7
	XT7TquJ2qd73lYNHV3173cj6OenlrQ0F9gMDWc38ucywjbNmt3FIVijNP3H16siXGIjLth9vK+J
	n7+Etc8DFk6iuR3D+XFhGtV2BUT5egA4uBi8SKuhBMZa7OM2zjhndb5F2xJpUvev9U/yjnff/Y1
	s4K22OppA169+/XBmREoGiMfadxdFvuPiQJQsfURdR09yUDnO/X+O0/DK9mrpkP8SHA8+HBF67C
	EYWVQTHjJmmEe/DnA1UIhwpZsP2ZLsm7+tgh1kDWUe41iEgtuLIAQsNlCTJWSZ8ls9UQmR5CLoO
	1DVFpXRKDHEXm7dw9p9K/3cNMiu1dKMhCUrew6A0zpA6YKE5WUkfkorbaxd94GVPMsyjtOQ==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr8592821cf.0.1796811248333;
        Wed, 09 Dec 2026 02:14:08 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr8592481cf.0.1796811247875;
        Wed, 09 Dec 2026 02:14:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm65418266b.35.2026.12.09.02.14.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:14:07 -0800 (PST)
Message-ID: <227f4e89-ff10-4575-a629-351aecd62b38@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:14:05 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] usb: misc: qcom_eud: set the TCSR check register
 before enabling on QCM2290
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
        Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-usb@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261124-qcm2290-eud-v3-0-4f31aef8c1c3@oss.qualcomm.com>
 <20261124-qcm2290-eud-v3-2-4f31aef8c1c3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-qcm2290-eud-v3-2-4f31aef8c1c3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: wosq4Xn-DDsl-uQjzG5W8SjGPO3SYQEz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfXx/FfxyJkHi5X
 zWhlof+yU/DhopaOBc2Sh1Mtk9Gi2aH3fZBgsoYYWPIqxxxvqyMsM0RIcyBWz81gvWO5YjNC+9E
 /8ASOOe9E42T/pjy6ztXOmQxM4ybleluf4mDFtNOouIaJ76xMAdGonUdvDjz6RcdvrZNR4if8Fw
 7F5QUHvxnDj39+TlVLktlFl9Otl/dKv85BQSo7deMzXIr+gEEezgZIMOXr+ruMAkIwcfGFS6tVu
 IaWOBQF51adf8NPbxp/jIjsJGJX3NlTH+ddYU0iwTXZ6ulw2dxvl/qrwHWjszjfumB9UqekQ0Jd
 habqxdZKrOYC/jcSb3kH91rG3lt1/a7WKQ0vCqCMy9XlfrdBB9hD/UmxhRnc2wHTXTwBGMFNhp7
 LCiNX4DbGoDc/1x+/WnzJK+emTaUevmkg2MegKyLJBCaQ9YKyjN/L2KmTr/YBaSYTqt2pPkEzs3
 Ogizm8Ag1R2xzn6c2Fw==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1929f1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=hA1Jhnw9w4DzUfLgYGgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: wosq4Xn-DDsl-uQjzG5W8SjGPO3SYQEz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNyBTYWx0ZWRfX7f+iIyanU3a7
 JJlAHvegkNDpvSj32JeI4SayfmXu59ejQ+Y9Yptw8ckCImotdgtEHM35Fo3LGaTXPbV8hYcDahH
 nWQo8pFQnw8JOUAvhBQF3cdC5+lk3TU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090037

On 11/24/26 6:46 PM, Igor Opaniuk wrote:
> On QCM2290 the EUD mode manager ignores EUD_EN2 unless the TCSR
> register TCSR_APSS_SPARE_REG1 is set first. Without it EUD_EN2 is
> accepted, the driver reports success, and the EUD stays in bypass.
> 
> The boot firmware sets that register itself (TCSR_APSS_SPARE_REG1 = 1,
> then EUD_EN2 = 1), but only when the device's debug policy asks for the
> EUD.
> 
> Take the register from the optional "qcom,tcsr-reg" property and write
> it through qcom_scm_io_writel(), like EUD_EN2:
> 
> - on enable, set it right before EUD_EN2, and clear it again if EUD_EN2
>   is refused;
> - on disable, clear it after EUD_EN2.

I'm not sure if we need to clear it at all, but might as well

[...]

> +	/*
> +	 * On QCM2290 the boot firmware sets the TCSR check register before
> +	 * EUD_EN2; without it the mode manager ignores the enable.
> +	 */

I think this comment is unnecessary for the driver and the mention
of the boot firmware is only confusing - it sets it that way because
it's needed and so do we here



> +	if (priv->tcsr_check) {
> +		ret = qcom_scm_io_writel(priv->tcsr_check, 1);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	ret = qcom_scm_io_writel(priv->mode_mgr + EUD_REG_EUD_EN2, 1);
> -	if (ret)
> +	if (ret) {
> +		/* The enable was refused: do not leave the check register set */

This is also a bit claude-y

> +		if (priv->tcsr_check)
> +			qcom_scm_io_writel(priv->tcsr_check, 0);
>  		return ret;
> +	}
>  
>  	writel(EUD_ENABLE, priv->base + EUD_REG_CSR_EUD_EN);
>  	writel(EUD_INT_VBUS | EUD_INT_SAFE_MODE,
> @@ -65,6 +81,9 @@ static int disable_eud(struct eud_chip *priv)
>  	if (ret)
>  		return ret;
>  
> +	if (priv->tcsr_check)
> +		qcom_scm_io_writel(priv->tcsr_check, 0);

Let's check the return value here

Konrad
