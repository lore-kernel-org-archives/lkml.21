Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028018;
	b=RPIKAaTLoYKKWFHriVun1gTC1b8HC4ri1sIYQWpb+BGXV+Q+le7VyBxetV82LTlFGWBY
	 /zdEw6woxgX74mUVvby4vpkvKuLhgxo5TeS6w//7vUfsm17J6v5bEnpzCxK8J+G8zL9qE
	 488faG8qp7Oq4zJQ8OmfTG/A4GijPDDQQqSuIaAcGTNfisy2QG4sYWrBW8WkhTpWrw5iW
	 aonXaJsmEgIl8D9kFiJNRSY1nWR4M0MKq8Nn3ink20Sli4u1jW9ejX56WJqMSGNZp8pPm
	 FrBNlr1hgR1Yyaet5l8t489TVWBQJEv3sM4bHoRzXysJ83kJ4ZnOA/9/MsWNuPp8V/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028018;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
	b=tfYfSUkHxEHDeyTbZfeivpjY2RkMl3q6aD/DgaqowQ+Czy/F8LU43dnPoM/vS+a7kwY6
	 hTcPq/vMNzoHbx0D8l7KDe/06t15VzeE1tDc4gjlXtz9TymZmeRwIkj3b7foVq1Itv1oX
	 wtGv0l1B1aDRURxcWDHPMr3UzRJodoc3sOwZVh56wRa2rcdokw8qFkgIJGIwxyRzTI7bn
	 po6npfmaXu5doEu6Zg3HgwVTcvk8Vrmav/K7sIBFpvLVvJNWiHQTfyXLlo8PHCPaUYyo8
	 Mu0kVUbkGt4I09SPXJR9TXvVgsc4CBr7MoNpQ1A/mVCV0kiSHylhjfS8DGDcFgyuAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C799606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C799606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU8RbZM2138298
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=; b=bQOlEoy2klWIOKsd
	bVVRjwvL9Xeew0KgEznX86oo3m6sjG0MejDlMvdmGV3q9/uBwF1rQXeaAfsjyiZu
	q1LWyN/Lk7ZbzsvoAT9ljOp5JjK8xtFF70CpZdU4+gXcffWD4ZvqK0t5OUfZ4xH6
	sjbaKDoE/NLpE0rpy+PM1olMpf+vDaT/LwEBOJxDfhmKvfM1TgEQNkLC8AwhE+fZ
	boMh50AzhFxCmitovUaoJhntPQl30WPQYrnB+jCWpixpxOGC+Fs34Edicu1GU7mz
	rPqOHkfIudy/VWRzBbKj3rhWxoF+HayXOAuUlgMBxQN4843LY2rgapj6A0qnYwyJ
	xx+mcA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndr1qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so15004551cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028015; x=1796632815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=bPCq5MpLXlDKYeSi6/HtTO3qRKjXBnOGhrO644IpSdvk/a441DIkL75z4AmFdxqvFl
         o02OnC5lDllRtgEvuhlxQ97U3pLzJHzBoV1E/IYCCgSyjRSVypE4B+c1CqAv/x3i8R1q
         KTqCzfWtHY4RfhuD9vOy/SpmoJlzRZAqYZRngcSYwDihsv+J+FzwPIyC11Jh0l3Sl3Jp
         NtaX4t/+ud5IXCa+XT4wgKRkDzjQuzexxF62J/kFyKc53ESR0gfN959+owoRgvgvy6Lp
         hVTzfcVNSS0rkS3f+6q98KMMQEpJtGHKxEtN0pI6/Jg/t+wvWenZmooUlbDIRpp/uDRR
         LPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028015; x=1796632815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=j20OxNZscQg34MkxzxSKZqNSjwO3i0igN6DLedAg85UkPWKXP/2HzaAFr0mDsrniYl
         wsdiHy5t1Y8h0fpWldkrod5nuP2Sa8cprxt64h8O3qx5eMXsk7kEYgTNai/VwY5qfRm+
         u3Ps8/zKPPXxvNSWA0KsmMPVGJFiGEQnzwwIV+bi630Q4gM2RgWm9g3oXkd5AtdHeA4G
         +YnGCSsEDP+OQK33AGhVuD8krZpD3WLiL+a5zsQAVAKL6339CCTToLps0XwCQpjvrQWS
         Q3lOBSpgM16xTviRtLR8dKtMGSCQxYwL/ul4sjdDc+Z4xK3SjRyPMAThWGS0i/HNBQWr
         NaWA==
X-Forwarded-Encrypted: i=1; AL+hErF+5jNY1CbQ5HDl6HUxNO57MUDbEc/mJHgOT6eBsOLUctnSrSXOTuZ2N/WxrIKILahn3g0Al2ZQC/O9X5A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NQbCLd39/sXToD1I83m08YgoyJ8I3y8gyGuxnG8aLLG5Hdpb2
	O+yNlFB//xbU1p32/Z2sOIdUiIPYaIKU/GqZBr1Z9glX24gIWaU4a8ORZkfpDqbc8TzyJaiiyJ3
	NSQcdcG7T7+5zlCaLEBVvpEEthZYX8Q1mu6Kh83X+aWGxoQTpuRC3U9Rh5sx9pcfX62k=
X-Gm-Gg: AZFdTZfso2+XA/RpVHqNUcImSrmTdIQEJBoSfHHpY4bxZvko17+Xc5FfLt2ZVrLhwT0
	OW1APptnFpWBoHCVobLpq6NpZd25nC2qDlae2O+UUjOBSjAvXJ9FxhKMedQpIqmWJ5Ba4kx8D8Z
	/xvxxNfGzNAD8+EEfTQE6D54k2Ga2X8/hSOmJfD3TcCreJxCrgYfhUQVKa4QLlPWzum4P+fL2U6
	gYkO3xwYBa+q9Hex+bmgAKFQ+sTRyJGRSw71D4pwuI5ry4pZfQ2BuKvX54Hg9ebyTgo8tXJyjs2
	orNjgZlM7oUHPefMcDKXHAuEP7Qrc6wBE2qb4oRP6cZfoM8Hx/7+GrESGxrgKWucZ3nGKEBT2KQ
	TULUO4gO5aTiFYS2G/Dpy3LoRvWAGsdgPh76KUUwhrna9TMPrVLqLJY7rvhhQSTIgc8BAj5M=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978961cf.0.1796028015310;
        Mon, 30 Nov 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978291cf.0.1796028014776;
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1129622166b.80.2026.11.30.00.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Message-ID: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:40:08 +0100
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
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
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
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d3670 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=s1-vNi7zKW0dCdZMMZgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: MPCDOMmLXBjwDNbn3-_h3_-11G0am10g
X-Proofpoint-ORIG-GUID: MPCDOMmLXBjwDNbn3-_h3_-11G0am10g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXxQCJh5KK2mm7
 wVQ/UCFPsd1LUuptJdIss5fxjU0ypAqoshTb4ELdzUvOYwzZqwi1H3jooytde354I/JqPN1fu3o
 kcYlCX6U5VOvsCnz7BFRZWr9I0SOY0s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXzb4lT11zc63y
 8yxDaGRyfxhYSw0HeZY9QZ13xrRC1YHEujCnRxp92ImsNXjRh4HEMah2A2T+blk0wunLYoNtAK5
 fHEIOqotMw4M2ciGWO8IbNFF3blqSL7t7VjID+gMDSmstJvw9C3kfkcd4wlQLRQX4mOmwiJjgRG
 0SUgOnqq7XgvpCRiVyJJHzZfNxykCed0fwwImp/cpA6N371SaAUUgUaVudf5iKPePHgC/Em97aB
 a+ckg3Cdr9c/odwYpDh6OZeCw5zlF0Z3fXtvfFnrMaJOffCZ/CjyaaN7ADZVAK89Ri1oY9k/Rv+
 e5mexVE6RHFktIabe4qOwEG5hhHyCN2GaVIP3gLwopHde5A52dSI7avY/NJ4gvS0M0jN7LymjuB
 8TKS8GVMbQQFvdmTyG4/GEsNGkMk3PvqUYwV1857s17KkNhFpF7/8GRPRkS11T7z1vJaSOljlAJ
 sG/+59c3UdD2MgUTixg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034

On 11/28/26 12:14 AM, Stanislav Aleksandrov wrote:
> On Fri, Nov 27, 2026 at 02:58:40PM +0100, Konrad Dybcio wrote:
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the review.
> 
> I've implemented support for almost all of the hardware in my
> local branch and I have found that the headset exists in multiple
> revisions.
> 
> So, I'd like to make a split:
> 
> rename: halliday-samsung-xrvst2.dts -> halliday-samsung-xrvst2.dtsi
> add: halliday-samsung-xrvst2-rev22.dts
> add: halliday-samsung-xrvst2-rev25.dts
> 
> The .dts files will initially contain only compatibles.
> The real differences between the revisions are the DMIC drive
> strength, the display panels and their supply voltage, so the files
> will be 'empty' until I send my sound and display series.
> 
> Is it OK if I send the split in a v4, or is it better
> to do it in a follow-up?

Do we know if all of these revisions shipped in production?

Konrad
