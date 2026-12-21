Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830138;
	b=aCIuQaBVdOj/A4Mb2RwkqupoD07DCk/n7JmAGDKKcpBcSeL75ZTl+xxY+Y2YAWuitj7w
	 Sn9zKNpq1qqPwSsSz6zNzVk3uEZpXF551lLtFznveA4KCNdUds113BtU+EH7DIR61yNMJ
	 0vAo2HE0jHIXxBzXx71uVt5TgUdhzd1wGxz+nz9oorfGZ7VFe02HjLKPA+fCb/jshiwEd
	 Jec3LNU2B9safucsU+RGbtImEkcVDJV44OI/3/g/ikb67zBlU80O1Gsre2Kd0F1wpAYoa
	 2BaGZaC8ypmq1O5aInqNAaMA7OfgPiWE4BJoaY+w+DujKz7loDkgIt6WqDP0xtEt2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
	b=DNbBo2UdfQKO42SxdNOI3NHwMfrbq6EYLbTuSdS/MjanMb6aTlylE3DJ1w+Be1Kez7w6
	 M6Ry2Xtoj1r9/eaCVAItktf4Qu4Tu5cREH5didU7fhGk8u6wy2AiOtNdpLnhxmCXpZvry
	 391Yslu7iNK2G1agtOQV55+k7Ctj0zoWWI1qTTl5sj5SCqhSDkmK4KhnPuCyV/uZQVt/L
	 bUlycHufTwZaqv9CK0XtYFyxN5bgBPMM/pyIYFnJM3+lXy4d+TGjS2b+5urZ01d1IQIQZ
	 TIZKa356/rdE80g9Xe/GJr0mO/5FcQ3gNkOxYSpbOzNN1gPtgqGHcfkVWlYEenvbrTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57BB606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57BB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ikUFmVXp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEpwDETC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aw7x3351994
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=; b=ikUFmVXpKQND5Qq1
	N5j3E4Z8hp01PUMYvE0DsxSffF1zWBYTcUj5uKsMIDtTd2Ld9xFBE7mrkz7eIRhQ
	yHv6FtMYquVhuYN6MRiqQU+jjzG77IOGZuKWTV4gv4eapCx2xl5Cer2UvoCZwMAT
	RPxnRnwAHWuDMe3i+e2qXM1mfpBkqX9zZRnaEyyNp9ZcRcXKvDGcVBWgSB4V3uBj
	FQis4ZkTFpmj4fpe9S33RxZ80XBMFo8OpjDcXAzE7hcHmu3SILD3nUhtBm4g29Dc
	VaatOvcdZiXWLR5MkinxeaId7tY7KTpv8h7O4TgA4rPkE3PqaZcgsUlaNoGK3aaj
	BVV0Wg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umrau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:15:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so2881033a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797830136; x=1798434936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=iEpwDETClt9QVSssKyPLSjVkbGClIIPjBMTp4BhqTDoGbCaeHSlHyUHkzzgZel5MV1
         ek7C5YidVU3gGAWIMvB2tAf8w2BWCh2OEVMY/X/2RT3EEnaYqZZQfhIl4O8Q97DhfqTs
         rXu2+VZqWBReNmw9/odlFEpFxSudN8TC2OrfKQLHOgSDnHuNDK3XedJmzoLkN4NFm/eX
         tVDZpydm6OyGGEFZ0LS71NN6InhMtQLopNUiPNMmuRyFVCQXfIDzJJ7jvvDEGT/3Qz66
         CKQYHQHoLHENq+WH6ZBi3CYF6u1wi5X+DSFMDlSxqHPjatSyN9xisRfYNswK+AE0TWdN
         lJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830136; x=1798434936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KT01AQE/dpB7KbiCazZclTltDvAlBfHLdYRtFLhFGy0=;
        b=Ew0+KohJli+njo0mdUHBb9OD/+VQuyZOeq+LBewq0SaHCEwgML625NPkFzcWPFWBr1
         Bl+tZsrTHGJAMT+aZqYljweAlI6a9N0FA3k2pjT85KnBxid6VtnYyerEfc9MWw2hPE+z
         DMhkpMW2ljcew+mt+CosIbCUKB7camZkKBTDafQ02Ozr0lvlOPD1DECKme75W9gh8/5s
         DEaYRqqZAEY1KgH2WMErNSUplz3JWlxW8pKcZ7XuNyCTg/uqR+0f69HK2figVDgyfPoP
         yuKKx+PI4B6k8FKVwwRoEvR1ivtR/JMzjS1+09ZPaMVlhjmdebvxapYfUHLCn79aaQ7a
         8uqA==
X-Forwarded-Encrypted: i=1; AL+hErHcdCaqVUd08ug/qMJjDN9DQq/K5jYm+9W6NqpW+GqUMnMdMaQ8qX9bTPP15DD7XfzCITIfz5FUWaFwtvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdOFPl/tEVGL2OILtQTM7vTHkRwhe1apXPPwHC5cy6YM1t79bk
	LpVxUl4WbqxGSdcJ2WdcAcBYlEjqaCHIiYc7ze6+Y9IVpwIf3ZFUk1xblVdreUCRNUaXveTC8N+
	wp2iu6SkF/Zf9RgvTqM3nXyRUIZtH4ifH7AhVzGEqswmm11bTCEVw3UTb/prtoIZ0cR0=
X-Gm-Gg: AZFdTZfgRuGCyGFP6tKCU/nsCXDzzcqb7sR+G3/vYcxr7epbkDfbius6doWHJ2jnL+t
	/LOCRnB/Ai0BMGs2YUjSLx7cX/+XfAqCffj4ZlhKN3b5HGDEbBOONDTlkHCXvCq0eCWcRC9lPql
	wFu6tTZA2NmJKkiZoH/qLRVQaK3zmEsG5amxtvGyC1l6sppFlApIwRK3LIGiV136D3T4diaQAQR
	iPogLMKzvsCRTQM8AX2Z63nD50iZDOSnYtPvoHBhiDhY7Gzy54BHakGXTwIRFd1T0G9h3OV1v7e
	DLxC4IbHz7H2fsCXAQRP43YXyGIjM3e9CaiIhLpxk+28IrSqp4yBOp0vYqqeG8ID8fQYJJkdvMb
	O1PfW422rwhx21Rivlc8X+LyLDdLrDFagY36ginCNrcfTz8h8Ej+fWLvBJ7ttNjj4rjFgzsghHs
	Icb8e7tCucpNwgEyt9nX9pRCrcZ+egZV/UcS7xbHKaAYmpDmDj
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160524a91.17.1797830135288;
        Sun, 20 Dec 2026 21:15:35 -0800 (PST)
X-Received: by 2002:a17:90b:5251:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b9b690046dmr4160510a91.17.1797830134768;
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Received: from [10.133.33.172] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm9210294a91.1.2026.12.20.21.15.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 21:15:34 -0800 (PST)
Message-ID: <443adcfd-28a7-44d7-b7a3-0bc57ec7cf3a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:15:28 +0800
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
 <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfXyXfmy6NPOMbk
 wbcUMlltmS6C2oVE9sKj5VUMe7uAnlRUuJMN3LudYOGxYDARNiRTdxsn1ZQQtBPzUDWWq6uNHAr
 tWGYrVs1rPs+MVBPLJrZ9JSLHvHOfGeVgYdUyCRWbW+10hxyXz6UdZvwfeAReB/n69O/jBbvgUb
 ZYOnrr/tm5Zxhxc6U+PlqWLpLZUic0mj0kESCOWrH8x0VTJa2lthqXLDcyfqHYtN1JQOYCL6yrP
 FdFuWb3wCr+gr7zlCny0fcQz3ErttXAmPQfACIpSa92wPHSehmD9jdicvN2Jb5CvRhRjjoLmeSm
 R8nzZLVfKho2NTGMZ7dy7pGebJS5HRlJJKQFvMFGq+xCJjd9DpwCHw41OtoHaju44jNLAXExMnp
 mzQblnBn0MRkJyyITp9GQcWh6nfH+LZ68vC+x/BnGvD/d0CGXiHRVd0AD/qLC9DnZokgmpTsyiG
 aPWXyFfoicQY+OycSkQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNCBTYWx0ZWRfXwhJ2s//3XGCR
 ck0M2+EIniwI4EzMtL+fWrLUhJXOQY4QPx5HYCY0tt0gnvfbgQdnDtRTwuELhErgLcGXBxTYjem
 joJRLEcxlPZtmZtx7YuzSA0j6eJlRGU=
X-Proofpoint-ORIG-GUID: brTEsAI3-XJKAtq9aTncGop7IdrmvNhD
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28b5f8 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=le7G2npM_9UIWpD_OBcA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: brTEsAI3-XJKAtq9aTncGop7IdrmvNhD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210014



On 12/18/2026 9:25 PM, Konrad Dybcio wrote:
> On 11/16/26 11:19 AM, Luo Jie wrote:
>> NSS clock controller provides the clocks and resets to the networking
>> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
>> the integrated EPHY.
>>
>> Note that the CMN PLL output clock names are reversed with respect to the
>> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
>> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
>> Documentation is added in the DTS file to call this out and avoid
>> confusion.
> 
> But is that a SoC-level confusion, i.e. are the internal connections
> mislabeled, or is that just a mistake in the Linux driver?
> 
> Konrad

It is at the SoC level, not a driver mistake. The CMN PLL clock IDs
(IPQ5210_NSS_CLK, IPQ5210_PPE_CLK) follow the names of the CMN PLL's
output divider registers in the hardware documentation. On IPQ5210,
the SoC integration routes these two outputs crossed: the CMN PLL "PPE"
output feeds the NSS clock input of the NSS hardware block, and the
CMN PLL "NSS" output feeds its PPE clock input.

This cross-connection only exists on IPQ5210. It is corrected on later
SoCs such as IPQ9650.
