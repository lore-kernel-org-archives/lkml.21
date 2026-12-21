Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833035;
	b=oVn6qXYbu2kRmZfm8JPDnDn33o8rQSqhXtS/DbO1p+nO+ON8yaunSATwBldp2Bo+WJ8d
	 ZCeqwXfXUy8Hyoh8uCxJX/KhGwEwnayt6/OMbzPYcGqrFySJiPE018lI0oQmgIlyO26Rw
	 Bl1HfBSPx0Yys6RTpd37tr8c0Z9xNnk6Z45KaIOr8ae9tjBgVNh/y8kIEMzOuSP+KrG7r
	 gKXb/kDUyoZ2KGY30mIyLvIZ5LSG4GT02d7SLvhbTKpC386iaZvO7PFWxzmVOfw9MwzTg
	 TjpWqgcXoE3Sfst+y1T9Gs7HRB8G+lxM9sv/nFcrdoQcrx5jtNRmOaJiEr971BBssVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
	b=cg8qiA17VqDRHK8opMjQocYE77jBWv9vPrbqenT9MRACCWMbVX1Sf48oxkYY56U89IOL
	 9xHonwres5vorFI8CkrDoIrWne14kyXotUYbDzcZDTbfokOk+bcVpYqF6kB2EYe+GPsK4
	 jJDvdFrT3D+7I9JHjxjnITVhEI8Tu730fAzUYisOsLuEl7BbKACFoiBjI0EwmDYiYpz7r
	 NoH7iM/7xD8ROV35VzxyIBP8/+x3toCD256Z2IICdP76PaJU2d8M/w6I2e7R+I9hMgvZ5
	 OQ93ask9qrUjDYFzXgYgciCDRp/hjEr4w64nQ7Ag2/TEOhEctz7yJ0Y4DAhUV4a4yYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S60V/ey7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80F8606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80F8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S60V/ey7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4af4p951543
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=; b=dnQ087wmpKpBi4oX
	bEmvnb2PbaWYJ8sxps7qKGRW294naqbrUOa6+niJXN6HvbPINoJFoYwov9PB/Yrx
	X1z18mJSbgIA1CbGp0TVJuG99VZCXsdAC7t7Gg8GcW1JLwyEooing6H3Pku6Vxo5
	eQjgfTX1wDLPNIJB9lYJTMxh164spW8kYdFeCH+aNiuWerUP8VTmZmmBy6SlZkeX
	sXIFmyuXl+m9up/DEGCatdLQGMcqvWD7scwAbK7lfZO1Uci5LLewrXPg7qpDmZbo
	jMkcUzZYVKvXIcg/Yd/OTBeGzemE9UFOHZHGd539tVgtUO68itzwWExyLH9BptlO
	NREEow==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mrfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f238eedbceso2313255b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833032; x=1798437832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=S60V/ey7NoaPe7lrFzIQe5rgN6E+izzg+Q9JRgR+DGoLYzrpsn72FscGmzMj617fGI
         mDVysY/hRN8C+8s6V3jLFVmcQdeI3VSsYQd2tp/aqk/y/q19asC4iHAM34sYEvRmD5pp
         MKjOdF9rnt2uCLsmwPW3gQDZ2Z7u2QIfyTO8eZxlOqGrOalDfq938Nrxh8LuEA9gMde7
         NrdHaBNBHwsTwJ8uQZluNOpfsKdypWqN0Xr0Mkov1fvM3Uq34GbtdLpaxXptUI9FCBho
         GlFvcohOIa0wHsgy5F4jIByHfmU2dNhCCEOFX5a0uzTADUkxuU3KoNi2G3r9kJOxso3a
         vYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833032; x=1798437832;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=TpIP5fRH2LEI9QHLSJEt1RUv7qdIGl3sE8S9UiPXTS85QUqCRQsZenZQLxMRejUGBI
         jz3Uakur32bh3on6uKC2i56A9O0iz5V9AmTrbzBS2YKgnIVe3OipQBl0y3DU+EwB0zuY
         geVK+TNFzdsCBKSfG7LUrNWR+5mev5NCMhpuln1Tc8X131A1lRJ9lN3HpzyGdOtuEkYb
         ewZI8cBxJQiMZC+msJX6Z04Sr3YeC02JMUqhaHyc431h2qYjk/Q6j4AX3GT0FkA88sE3
         Dv72EGiH8AVOu5YR3gRhubSXQfz0gXsOWxSkkWtPcH+sLE+ia2PCyRZ4NXiIFxNr+1yk
         eoNw==
X-Forwarded-Encrypted: i=1; AL+hErGpzhYNQWiNQz6nGGahWFIS2BzwN8jfPlfvZwl5C3IHaD/ERdV4AyvgxZgydxEZuxMYhOCtVivVEJc3WH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0r1h5Ka3K0/OQggily+6oKU1rbfbvusQrds18jlSHogH4jVxN
	jWbMr09o1SWBDhhYQMdcZEtmxUsBLxaETUsSqQ1s6qUI9mnLI1rMB4NvGX2gdCnnB2tEnRcyhol
	PEoZ9WGvMvKZhi8j9O90UvgJM7FgiwyTPOO/mcEj4IJK37UO9lDlTmrPnSi7SFcJXIRc=
X-Gm-Gg: AZFdTZeZmlynTbSt0bxGshR7p7Mz8gFiw9fPWVRLKMoyyqZSOYArbwWSTjDWUgAAYTK
	joTKq2mcIvbNIe0q0F+xj0M5V56Cuq0aLGhxKa67zIfvqp0W6Ifyc3oJGJQj+mUvqDy3u8Tg/g9
	voHA9k63LVVYFMWKi0VT3FyvJajAbNiV5dJRmM3Pp5v9p5fL4c3P9R/3ZQCtNgOpbu/4jgTiL1n
	YQCfFanmWRpiE08cqFaOxbKw2vIvKjG5dnQAqlgxnqoxjFEaA5H78azVY5Ux1ppOXKSR5njgSkt
	BZrueKS6yl98OjSW6gK7BUvAgxnInVdoHukxwIob5d/QO4/AAPyBjPvtvuqhfbcgdI8Jsa2vyGR
	OrqEb+fQt8XVi5o84vgyZu493RvJjxFN/vlDTCtYIJmxz6op1fVobWjT9zaRMV0UJp5NP4kqOeS
	0O//WVjuVAhw4=
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233667b3a.59.1797833032487;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233647b3a.59.1797833032089;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4479132b3a.55.2026.12.20.22.03.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:03:51 -0800 (PST)
Message-ID: <45f09d1c-b9c3-461b-8f6e-695857e256d4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:33:43 +0530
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
 <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Nl_V8lFmDIQXzq40JOlAIt5FqqMWL-uY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfXxCjuA+qDfSFe
 WjfW/hwOcJ8ob5M8WFB0dho82ALiDTmXl1FPs2jvpgxQLQXU4B99BDg85Fr7mHX7fNFnlJndMUU
 mzhmXSUniq3gzPv8SMAC6Lj1Kcn3GYI=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b28c149 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=tBlJTpjxwcjxoTm78QsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: Nl_V8lFmDIQXzq40JOlAIt5FqqMWL-uY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX9MxTHDRpJ5WJ
 8oL9VB7zK+RKB2fejSYaGWViXg0StrJcsMxxFfWOMBpAQqXcf4S5vgCHDWJiKZIT3GJ5fGxsRV9
 4W7PHfuFjZ3mHkillYm/aS8tVIlbSyncvDO4G7ljA/MngTFF/7OofPV1Ies3nwBM2Se6Hvz5S+F
 oRAvFa5ZZ2BiEpW+nBvVC8EydNtL4CxBPFHLasFj0J4A85hO6IEQecxxRKX4aDXDba2lEVnfy8n
 +VUwZUgnaZ2n8oaU64sq+Ljf57J7qWSya+nYCBrjH7mp+w6U/ywiYdDHpasrCapUvr+Y9IQlS8R
 Zb9pjqJnEgL8Nx/N6AF8yiBjKpy5IgGPFxhU1caPQPEO3A4jJbobW8NJ6effNzN2+Qrb6nwKjsE
 +eUTEU6roDNufnbogxC2q3RaGW7VZ4xH9BzqzEiVxva2x9VKx1sxBRzqNmJTIsN5MJLjO6j+ERG
 79jr1GQprXd9ANddpbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210016



On 12/2/2026 5:48 PM, Konrad Dybcio wrote:
> On 12/2/26 1:15 PM, Konrad Dybcio wrote:
>> On 11/23/26 8:51 PM, Taniya Das wrote:
>>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> --- a/drivers/clk/qcom/gcc-shikra.c
>>> +++ b/drivers/clk/qcom/gcc-shikra.c
>>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>>  	},
>>>  };
>>>  
>>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>>> +	.reg = 0x20028,
>>> +	.shift = 0,
>>> +	.width = 4,
>>
>> My robot found out that on shikra, the register reference claims the
>> field is only 2 bits wide
> 
> And on talos
Yes, my bad, will fix it on both Talos and Shikra.

-- 
Thanks,
Taniya Das

