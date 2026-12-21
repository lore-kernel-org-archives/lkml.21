Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857347;
	b=cJXEyOHEMD3y38uEB43vMDdkyazdpG1zUYFt5iwxGRh00ahJ8oUCyubEnXrFLtp4jDSM
	 54qkrFb1xRXTFFy7iS1fI2MqnDcyxZXJ3/3Lajols2pkGffVF80Anm6j+2juF1ZzeGZ3N
	 BOdMmYYSpvYksqTydkExbSlPe2yH6dRqHcOQhhWtSxR3BxF/p1DQCtXl53vdU1KuOhJIp
	 Ze1XJmcwec6XMWbodHDJa6DW1X7lPAtsdI39j1suPTXUySIk7bExl05MPfvjetIlRqu6O
	 3u+eISphZIaz3qn4irNiPyM9AsjraH9ccC4tXbPiaP3oT2oCnohqvPF3ij8Dv1pRZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857347;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
	b=itDWk4FYsZ8WJICukoKv6iO8Uyf3yq2G97+Rhd90/GxrLDSYX/lLOCUu3sfxrfxgDT3k
	 bq+Uy63OYcDmCM6YIG7bw3s4HVvkv/SO2XFp6NGLitBtO02cfyWIosvaGsy/PHXPQZgzY
	 Asrj7+iqywS8kXAEKAgxL6QotasjerpdDWUJeuGE5N6eDFVGRWPP15dTxa6bMiGQ5QM5P
	 YWLvbDzio+d3kg7XXevvgNLXacUWDcjiD3NMxJq8KjdeuQ4fi/7x6QhRBO0QgFCxoTE7v
	 p60dcIEKLI7dIQbzLpomQbLxhlTYQ5zg6d/BcqvNq1m98xHhihhbOi/qExJq2c/J/KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn+MMDSO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpR95lxb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74FD606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A74FD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn+MMDSO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OpR95lxb
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUqUa344863
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=; b=Yn+MMDSOt5bYClp8
	r8d2cx8O8XN+ERcPlTHvU33lGsyNPVE6Yvxns1chQ1AhEVTpfcxbo+WMvF/OD5b7
	O/CZJaFRtEWeo7vlZ+G0dLv2ManwndIHgK2ifIW2OMQdfde8KKlphM4xOMxus87e
	9hMHsVceoGQ92YJkvf5UV7+fxRZWkopIJ4/dKMzCvVccDk5Cb9wagXTUc+WqH6sE
	7sU9Ev2YY4kn4NyKpW1F2LTkFg5jcHg8RgltKJ5U72H35mnqtps5Yss8IHrmMUKj
	ToB/Z04EMXYUOMdlMlS5u5NuieS83K5j/4iytH51TOae3jne2psCMXRv/thUgTJt
	FpxENw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0c05-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:49:05 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-953bed2266cso31126685a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857345; x=1798462145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
        b=OpR95lxb/GX4AZfbtXs3w6M559HD5cmeGcdqw8SvUZiYz53+As/ifu8O7Ym8heVqPk
         zFIE1w8qHymMLFoFkoZNH+VJQX1L/h1CviqoSDw3BxGvZjok93NlXFB+RahjN7E96S9N
         lH2kShiq7m8SyW/zNKDe9pXHpTVcNzBj0ZAhbIKff07yzcuLEV1Wh1eQvmqQCuUBI+KV
         CAzpYo0vmCsxsD9ldNa7oc7OOtkt+/YcN/yK4gZqCMN1tIxkO9uWJetA75AO+XEJvxcE
         zH5yPL59NM1MkjxPcvhzK/PE/K8m4/gMJjAX4ZsdRX72Mq6f50VjKa+ndvKGRcv81Ce4
         hXDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857345; x=1798462145;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtaAg/TqZIgNjvV+NiheyFmPsCpb7RW84pEJmD4LYBc=;
        b=Yiik2Z3IzJjKZI4qxNA5c7B1e2VpKh44E90+FIejQnrqS2ycZaMUU3Ixdh/P3VIUGh
         9FFBXe0ydZ4G4JprWuk/eLdPikmwag5jxB2CUQO0RnSpsJ1QYNS8Z1HeHjDIuNU0Smeu
         FXSCNMOY1wNuPUnsPhbUZPpiYE3dhVJOcqXSomOQyn5nfQXBtlfvXSY0E4zHAK0etyrR
         rEfCA6WU5I+oFspMF1l7BQLQrngCE4E5OMLcGgKziMqVuaG5MOFYxNFXQVwWnigPJSl2
         2pcjALhuUq1zlpTdtiJWO9DdAMmbhLHSRAQGSXedqINuLmJNlB1nd7gXofAunq7SwjZX
         cEaw==
X-Forwarded-Encrypted: i=1; AL+hErF2zfSRT7vU21LBVJiJrBoLHF/klvVAi6tKq679V1HnZvxpHT+FBwmC3eEcTfx9R/sFzU2MZzzKazocBes=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQRkFngXcBgUtPvmG09XbPE6GKhqiM5miMpSDFAbdDgPAToB/A
	q2qTqD05DEhsS04NtoDya1zD502JZ4EqmV2RoywcaqE7ZYo8erV4Z9z8ALpdkXyD33bSlie54dP
	s+k9exHmq71hBNemu8A6OCM4odNUGeue2nhmDB78yupdxBASTG9hNxTe/PHmveKsfbkk=
X-Gm-Gg: AZFdTZehpHQbFFmF9j2JXs7u6BEBxdaF9EHYMBwAI8Sbdlkdr4kNdCtVA5xaEo5tYyA
	Q+mdX/caJAc1CITUusvwUn/NlaXKK0yWRKgJe9ak4loYQTbo68HhzLZVtTds4jia0zIdcJuC88w
	TqP99AK1Rp92zSUj2N0ay2fGxweaoJoAS+kbqWknC3z4jJKUClZkKJpnJqwXA9lA9Omd/REbl3q
	VFCK/bndnYr5f/jc7D4lwz516SDx/GVk3yZmr3RWuaMuZnGwvyRJCRD5WC1PyZ/a+j5KYhbSkCz
	svuCfHGCK5A+zAC3De5MAoEAR2tSiu6XZErm1cufrp8PCC08BTX6WWGznu+sFPon1ZgHFL37HOO
	p/Pl1mr05iUv7XMcjYB7CxqNDWHiWbFS/frZuFEw17lVn3Ug1WZpMzsJRq+P+HB9KGOuw0KNawt
	ZtidtCpg==
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr1180839885a.6.1797857344807;
        Mon, 21 Dec 2026 04:49:04 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:94a:fdd6:11c0 with SMTP id af79cd13be357-951df04c60dmr1180833485a.6.1797857344223;
        Mon, 21 Dec 2026 04:49:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm171862966b.17.2026.12.21.04.49.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:03 -0800 (PST)
Message-ID: <0d50b692-b558-414b-90bd-c91538eb6302@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:00 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable UFS
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-2-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-2-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX0OV8FLZmp/ym
 jE+JneZgOKal1xElkcQ3DZGFh+drd4EqLSE0HwNtXEQVOiUckQ8+4KOhUq6+yMw/mLCAk5KZ1hA
 2uw43mt5Mj3kEUlpwmx+y4GCrPQBReTJss8mz35h1gOx8SM/Y0IthD64oWaZGzd7XBFB+SpEQ4Z
 shg8e5vi3kTBVI/3uebEeKOrTlH/NJI9Md0IPl4UdrJtbaOB5sWIeEA05vWxSODMprzp+dURvEn
 XVWTjLO7SIHJgtx7hoRJvU+mKbg0xIB5JfWjt1ftvfnhQ6sBrK2fM45yIRrZPTojzq3slUHvNVx
 yjUwHDPC4NXArWjhf0u+AtgPJZbRfHmerIOPR/q/cLW/txDir1xgD7HBuGKij8GY/0hSzln/7uQ
 OeO7Cm6W6zpvVZjRgu1IR+0ZyV/QPwTt9/9jVRSa7KSJtY6b+6AJ3+yRag2SeZwDDdJtMaytnqC
 umZVKJQYRs1SPVxkezg==
X-Proofpoint-ORIG-GUID: l7Kb07a2W3Y7fVh4TGuiMBu7syDCGFYX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5jS8oyuaAseq
 hficNEetdRAiNzIVeSekvphiygHvk7AzwqrRI0h7mLyPgvsQyuP17RFrSCfqrLQs6O2ClFojt1a
 ZvgDJ5uokGrdS4ZRqrwQT/3QEMgKiIA=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b292041 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=TEyR6e_Qo5Gj9iczsxYA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: l7Kb07a2W3Y7fVh4TGuiMBu7syDCGFYX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the UFS host and PHY so that Linux can access the internal
> storage of the Xperia 1 V. Connect the active-low reset to GPIO 210
> and describe the supplies, including L3G for the reference clock as
> on the SM8550 QRD.
> 
> The Sony device tree on the XQ-DQ72 limits both RX and TX to HS-G4.
> Use the common gear limit to match that configuration.
> 
> OpenAI Codex helped port the DTS changes and draft this message.

This paragraph should go under the --- line, so that it's not
part of the git log

for the change:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
