Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979210;
	b=xWS2L9sK+hVH16SDtOJNlVVpFgk52vH6kyglj9sN+SJKySIwglDmizsxxRb9WMWEKUiz
	 uvnCnS6qKfkfPdFGHp+rnhjwCHnKeA15jTimwUV3msY0fh4+SHcJv/tQ5MGbX61szfuBy
	 YNANT5yh3R5h4vOoFV1k8uBpfK6jwOnt4E8LCD8eX2Jo7IdYcnHfL44X7q2lTu2lPK2Nk
	 CN45ZDKQ1C97WtC+BXWuE9EIrZBJC6k+/6KfpQh2oPbjRJ9EpPI6ifSAKarKj7rviP9II
	 WcnhdcOnglbuCA1galfIvochz6XZ8JpUVGsqSdCC//BlFC4xBGr21BSmDv7TSz6LHFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
	b=ku0Bd1ZNI+MI4+w/LE/y9SlIhgWkfVqJZBA/VwrZkzGBpJUYuLOKcVGPKL8IBHu2Q5Lv
	 eUPDj0wlF84g8mjWN2+/CyAqsp2pd7xEl7pcA/0fVgpBjSQm5WS3PoFOGjaVPnQy4Vueg
	 Rvli/CuakoFr7ujPxxEumwIK+qd4MyDqP+/6BZG0qPX0fJD9W4KZ74QjN2KewPJkv7Wpu
	 AAi+0CrXyKfPPVBVvddseiQ1ZLxQlraZwrULkdBrpGbX/60KqbqxXJgnVYrlIqUSyt5b5
	 8FVla6I/DV+aeD/BWGV6cFWGoBUfAyIxaPUkTii5SvjMn/v0kb6WcswMop7qZxhdQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCTI3UeB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDbFAReu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41C2606A685
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B41C2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nCTI3UeB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDbFAReu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8prCv904784
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=; b=nCTI3UeBuQU1Sphu
	Fsyhb41353mgeB+56+3lF87nZ6jVgJUKKo5Z/cb59kZpSflE8sFxzoPutv4/ipDr
	fOccK+do+DoFxZO5RU7k6ep2ItZXmZ5PT6eue2/1rgl1O04fxqQp0MVgVGsy3hDX
	yHOgjLy56pZ6dHMiyHbQKPaeKr8r4kMaimeNRhfg6xT2kJDdeyKE8SsAOIJ6hRJ4
	Fn3EQ5rxL1apJd264hrQnUJP4M2ZGjBnuYscmY9llSh10iydAimloDYDt/rpPHLJ
	/x96Z2BqzdLMY+DGwM5AVvnkajBvaxs5HcjEndX3mP+X9fODMvP3kYTVw9D0OskK
	X5aBIQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9nss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so2618791cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796979204; x=1797584004; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
        b=fDbFAReubrRSynUqjoA+m+lkcm2Ewdz6jk1iyKs8qM28xzmXh1Js41S/W3s+heXS4L
         NFyBhdni78aUdsy2WikMyaBc5TGYKHdecb0wsIH+XrFb9O/TdbETTd4KIB3uIxIqVlsZ
         rDwswAcCiGWFZ6ZOpaT1o7HfV6EUD3Vg2Wpg63mpjbY/v0NPvEXzs7TQRI+Uqi/yX1Xl
         UIWBP07cZDitgKRct7TFlOeWmnw3rgoO7auGhY0S4noI6HVRDYTrarWJnJAU+nUcL2vp
         dNJ1fgy0O0C0Rm709mUbMBblqEQAPhsYgPDSRWStUL72II+QdKH5PXInxhig5GnLZsaS
         +ITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979204; x=1797584004;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nC3a8IkpzTzo3e1faDVi1/BU/5s6z2OdNicZ3mdYj3M=;
        b=Le7wAVar9T62InoLVey1dHcHIjQKU8SAz4MyQhbbjiXI7aI5njHz9ho/vQd/Whb5Bu
         kqjTEeIo3bnSdvq1BJ8jWeorMl6VGqADldiWKNZ6MaOJp/ITvM2UaV+TYmc9+J20MUhY
         Nvwlg8SJTjf1yymrGkM2Jb11VY65uPGTYeWPNQS3daViIi+/4J417yE8a48DcB5m2CIB
         9D1HXJ/ch5cy5VkICKgVog0fNcs6Wo2QS9G/9CtiQPFAnedMLipTBANXUBgYI7aJ6O9c
         G37+eyfR7oEZN0djkDYDTEpLzELaOUQ583+9VVRybp4R4SOt1U5lUug01i2LuYhPbpMS
         wT2w==
X-Gm-Message-State: AB4q+uEG8430a/R5PSENQk5pPgrxcvL5zgtBTC8KT+eBItMmckDAMcIe
	0wmKjqcMeWHNh7wHZ3viWXAatQsKXYB3FW1OhchxEhnNldyr3pZs1B+xtjNI7+3ceuZvOS7mAyB
	1epoL/0D9o1Mqr90/q0Ya6S4sJu2ZwIZAeocFYIX1WchO0FZZA8JgxRP6yEn40DR6OS4=
X-Gm-Gg: AZFdTZc0wk/tMg2/J34ehM4AoMQbLjeo0XYQ0r5TWI4sShyQBi5VNuiSmXGmCoj5cZg
	VyvN/UmC63CqVfwJOhucnzAdx7fXYq4C1VGCOjCo9OuTzCkVAEsrwnygvJNc5sOUQ4K0gIGf2G9
	7d4xMKQ4rRC7fWyKFxPdGYtXLCExd9+jbLMz/QuxqKb0E3J5pgMVGdbiO2huU28S6TvPxrXS48Y
	k+FC50ZY6XjitBYWWI3wqoSREWE0l1Nk7wiqAHj8qCImi9MOhkuazHRRS6FUNyZAeog1CrqcnQf
	d+8ZeWlX2jKwRWvq14Q261prd1R7nQyaG0CEYQGy/NnNaeVBi1iYkjpbg9Gjc3ljxSGbUe8JCQN
	rzKTvyJD1QCkuAklirbd3gkr9fFH/GmvBD5iW9Z9o/3SuC8qbsRQTO0psmu6Me9APJDX67c8=
X-Received: by 2002:ad4:5cc7:0:b0:923:d3d1:5869 with SMTP id 6a1803df08f44-923ed037f94mr8137006d6.1.1796979203726;
        Fri, 11 Dec 2026 00:53:23 -0800 (PST)
X-Received: by 2002:ad4:5cc7:0:b0:923:d3d1:5869 with SMTP id 6a1803df08f44-923ed037f94mr8136706d6.1.1796979203188;
        Fri, 11 Dec 2026 00:53:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9desm526110a12.20.2026.12.11.00.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:53:22 -0800 (PST)
Message-ID: <135f86bf-aba5-4b7a-b7fe-294930227af6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:53:20 +0100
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
Subject: Re: [RESEND 1/2] remoteproc: qcom: Clear glink->node on allocation
 failure
To: Lee Jones <lee@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Uday Khare <udaykhare77@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210201321.3595380-1-lee@kernel.org>
 <20261210201321.3595380-2-lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210201321.3595380-2-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfX5R9b+LatGO09
 Xi6TYBkSZfHRpmfTALbaM8o7NhBaETMfdfIQCOUyLn6ms0RHF5BEOQDPUUFVCFL5UjwhqkMOSOE
 xZpSUCQvVvm1sju45ohRFdSvy1siV8g=
X-Proofpoint-GUID: tw5ASd13vUzGRIE-mbJ9q3sSTdpIWMZA
X-Proofpoint-ORIG-GUID: tw5ASd13vUzGRIE-mbJ9q3sSTdpIWMZA
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bba04 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HD5q0vkswUZAd0UbZG8A:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNSBTYWx0ZWRfXwYrxwbA+l8ye
 fyPyyeFRoRCmwlgGn+9TZkRjooWCcNvY1IiV8J52IKq1L9QWVXqKpeW6nMEYCjKGkGBN3MFUTJo
 YAhcitOIqFzVPv3R2tIPnElZdB6hzyqUKy1TktjO6f1s91iSe1lcUsslrJ8wcQdcmyjGeuE2fnb
 1JqlC39MXkBQRI7mk6eee4Myy/RxRYmkJddx9hvntHz+yyuK7X+bSO2VNY6fKySsuGF/qGxC4Wo
 ezbIF0ydnC9WLa8IzTD1JW7vQCHxrlReqDiIRP1UNw3GuCnytridQM9l2C4/OBNerekmVd5Df+i
 zk7kWLMLD3TBBTM8h+192O9nG5olMfXaCU54pWm2nbthnRm6luFr/IXrSGoz+zlYVsnlKIqFQyQ
 qXOvAZLvbHTwQUsID94J2H60QZBfj4ZCSiUEyZFM3XHzgVgMtvCBwo05iLOZgZ6Q2oleZslizeI
 x8ddUAKIbTPXmewA55g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110035

On 12/10/26 9:13 PM, Lee Jones wrote:
> When kstrdup_const() fails in qcom_add_glink_subdev(), the error path
> drops the device-node reference via of_node_put(glink->node) and returns
> before registering the GLINK subdevice, leaving glink->node non-NULL.
> During subsequent teardown, qcom_remove_glink_subdev() checks
> glink->node, calls rproc_remove_subdev() on an uninitialised list node
> resulting in a NULL pointer dereference, and drops the device-node
> reference a second time.
> 
> Reset glink->node to NULL when releasing the node reference so teardown
> leaves an unregistered subdevice untouched.
> 
> Fixes: 44f4911ab8e6 ("remoteproc: qcom: Fix glink->node reference leak in qcom_add_glink_subdev")
> Closes: https://sashiko.dev/#/bug/linux-eb8cc93d-8136-4bff-a5e7-3698dbe185ae
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
