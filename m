Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294160;
	b=xWuFcibSQRIb/VYfCv9vCKUkNeNauY9LdHwplnGsQ8eM3akHgNiI5Jo29UF996qUtsHe
	 V+7oclUykpnHDqFCdaPgxysFYIfF2IsJFwTXav4HJupsvtor0RcsSCvDxZuWN7uq6MADJ
	 MfHZPM0GgCukGj+jbxBEoEHY50dzDSY24hZzsvLzhvnG2CY1dpDq/QqfBtARlBg5ywn0/
	 EOTVCFe4iF2C37RI3iFDkKSJYmJIHY+pzeWDYDxsKon+e9NnyidZ8dpp+mCfeFL5LbgQd
	 84SjfhM8EwxcQerhaLhr2Um/vVjgzPpRFRyi4GtzX6yDcXHi08QIL7qb4ZQK3FX3Fag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vgrWGh1Nm0gRIcOT4sVAdTnUBzOwg8lQZTXB/4Z1VMQ=;
	b=jr5VdM+s+VRuJh+rT3HEpIVrnVvh7HrvV3vSr/NbNb0V0dcWXyjhDmtIirXt/Uvglp2Y
	 s9Py35pRio2n+ZOyu72P8PleFJgBAJS1uOZEPqSmt5GDSl2JaGy0m85WCuUW1mybZl9DP
	 VfWfikO3PwlfPoKU/aNfLpKMgEfCWmnfVriXjqAuul0bc1sjpEmeJOq6flAPJDGWupEX6
	 bGOpG2gmKHWhHIyvk+PrduHKE0IbhiztJEsXZrEI9ywpkOfyTOxDYlLBUq3ULZ0fNsJ13
	 hzpqeYVqSiTbWCLP7BeLbV/JFMLnUxnBzFDOWIXpxHD9eTsv57chiGeHVrQgiTWqJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HhmE1CdL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWmjtuiK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E46606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E46606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HhmE1CdL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWmjtuiK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGBKv1683718
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vgrWGh1Nm0gRIcOT4sVAdTnUBzOwg8lQZTXB/4Z1VMQ=; b=HhmE1CdLytLZ9Hsb
	NWjZtVd7I7mWBEvx8e5l00CKHKurg19LQBFFkPK1IIWg7Am0U1czhv24OYfTwSFd
	T6z8vpN/YwJ2u0pox/fTV2a9GLX+mEJeNJr2o/umi48qPahzKxQfUZMujHT9ImRc
	xyWWZmpqi+VMg9aMfTntPDgdP9qnDbWZYnuET5eA7gHKrSw+O17+WXNkoV/reNjE
	ZjdA7aAT0ym9YJKdTTPxIfgcuKyxiIRUQNE4oZaUwjqrBt6UuLZ26J5IJkLh9nj/
	HqUfsByVxCC8NXUWI1mWuwQ9IfJDiA92PkRMKrA6QwOZEWRUHNx9Nn9MBBv4tZZi
	Fu5mgw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dur408-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:35:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0f5721453so62496355ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294158; x=1796898958; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgrWGh1Nm0gRIcOT4sVAdTnUBzOwg8lQZTXB/4Z1VMQ=;
        b=QWmjtuiK2t2n/CzZBi8Kdz0rFHDmUTYMC0R+0Gh4N2FYZTnTCf8UD190lDmUm7aesd
         8l3IWO7yDotQIIDNKW8lljk2mJ2GymEJCf9fYUh6+nnsfUCz8PQnneTh7vkgEi6wh26I
         ZZrBXEZ+2Uocebs2hWI06YRfBk9UtcR1c1ChoTR6kT8ZvXa6bXJKvoOXniuAt9Fa2jYI
         lyMQ+lXa1hibPjM1wDiRQ8FwThJK2hP6QLw91cQO3Yfpa/nDGEaFOsVfIIDgeZcIP7Al
         coy7bUAtRIL3Gl+tmcjv5e6yLk5PDveefKzl12MyYbc1phrdsSCYJLjn2t3/9hsVjfKM
         dFHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294158; x=1796898958;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgrWGh1Nm0gRIcOT4sVAdTnUBzOwg8lQZTXB/4Z1VMQ=;
        b=Lf0pnN4cQVLRA08M5O8sjZ7v+WSNJok9yPgX2zBRr9lUcYosvDgsMscZmexG25rICh
         2XyQC6DzBavpIolUOJAEDnoG7nrDYDOcCOfG3AQxHJMLd0upblRaZ8FrztlCD6O0bGjF
         HL7VNJGtNPQEmYbGJqp1Yy/oyVS0vVJZIrmtbHkqlMHV8FHihKJ4uLasEVlroJGP8M16
         CSpHTAP6wmpGoEWHkhzYT/kn5l+xolejZdoWy1aEQUDmKuLhWRDybfcMpKUcVU8JOCWj
         z/LQjEtVxe70/qTE82F5x81nDX8aDQSd6gTDV7+VYiQys2wpd/CCe0GEse8SlP+MlPFb
         qsLA==
X-Forwarded-Encrypted: i=1; AL+hErEUOv7taDFQbCOH6n+i77Yhe0rkwNdr8Bas9nvGHuborC2K9AxlZ9ADmzyn2Fee8Otb55JHEKx2VsvRUlA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xKAd43nM0s8gI7Eee284BL3j41WhKNN0J1SN0kfdNAuS9N2Ec
	LCgGZ5ufXEQYv3hZYb9JPN8iuT+aoDt9Fuf1fKjIyvEHS/LCG5k66HxwFnK4kcQiOfv6GLXOkc1
	J1MB6gWgouxciGZixnQmzsctZ7yiLvJgU0gbT8XdAYSDzcozi/zEdeiNiSvTa7VWeTbQ=
X-Gm-Gg: AZFdTZdQnX6SbUy41m28anFpfTAhDr6psxGzCdDkXDaKr406bz06ATaw3lOZ597xJMk
	53Lf/4QIulpvRABaR4908SDrd6og1t8abbLLYR9jKQJ5fjA9EzEDod9CDMOrnSIjY373XoYMpqx
	4TUjCD4Cw9h4/ysWZQd4X8p4fMHEDMUfRKgSxuC+Expxsv42c+M0aCw4iDPNB4+2GCRx3fR9m2E
	4UVMUBgXM0Y7PdWjdXTO0VP0iWvfBu82qN6xQS+z+I0KJRlkIUfOBlmdUv6sp9+0XSHSalwSwhi
	8E3Y1693vqDyZE56yc7dMc8GjKlQDM8aM0ORaOfAfJE0Fr7o5Ou4/Ub4ebeE75UZNQqN/2vCLmz
	xw8UTTPERsJFV6cEpxFiHmuQ3HAwH9MQQDC7G4VRUZOitkuKjY+7GNgvtpCOFf/5FJsxp1YZphJ
	Q2
X-Received: by 2002:a17:902:cf0a:b0:2f1:6255:589e with SMTP id d9443c01a7336-2f162555ab5mr89016985ad.27.1796294158269;
        Thu, 03 Dec 2026 02:35:58 -0800 (PST)
X-Received: by 2002:a17:902:cf0a:b0:2f1:6255:589e with SMTP id d9443c01a7336-2f162555ab5mr89016715ad.27.1796294157741;
        Thu, 03 Dec 2026 02:35:57 -0800 (PST)
Received: from [10.218.31.111] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0bc695f31sm160536525ad.49.2026.12.03.02.35.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:35:56 -0800 (PST)
Message-ID: <05aae74e-ee93-40db-91b1-a46319d0351f@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:05:51 +0530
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
Subject: Re: [PATCH 1/2] dt-bindings: mmc: sdhci-msm: Document bindings for
 Nord SDCC
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Nitin Rawat <nitin.rawat@oss.qualcomm.com>,
        Ram Gupta <ram.gupta@oss.qualcomm.com>
References: <20261102-sdcc_scmi-v1-0-244dbd893051@oss.qualcomm.com>
 <20261102-sdcc_scmi-v1-1-244dbd893051@oss.qualcomm.com>
 <20261104-sticky-perch-from-sirius-d3ebb3@quoll>
 <90ad258b-00f3-45b2-bf7d-5865a9d66258@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <90ad258b-00f3-45b2-bf7d-5865a9d66258@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: iQrt8_TAKG5qmoBKYORAzB08xOTOHWZv
X-Proofpoint-ORIG-GUID: iQrt8_TAKG5qmoBKYORAzB08xOTOHWZv
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b11460f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=P-IC7800AAAA:8 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=BntnSAYOUdLHH6-3uYwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=d3PnA9EDa4IxuAV0gXij:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXyH4UUe5dBLgg
 oLB9LzvZeKLMeC5PjTfMFLU6FAKG6ESvVmaXWluJy6TnM/IlPW275E+kYswFaua/TSDh9rX6moc
 HYfBUnLVYrb/Rak34chNPmAGi+gyVgd154/odd459bEDK03+U4Yu3B83c+OMbzu9lrS+3VHihnh
 2GhrNpX3TP5fYf8fmorGXsuubeFS7JwHvmTm2de8hQjeLmCAJYWQizakRysxWqKt4ZK+n32Vp6k
 oNeKknzCX7HnJsKhbCuVvXijH6BuYLLNGULTHpAc+/K1JT2ZCFtUFAWVRggY7jKo9qG9kaidPL/
 yPryNB+qSBvo94iHIATLvvoHOMtP+71m1rTQTueYgkLQWPZjDPByg/fWdLWJTPKQM/AUCRiTAk6
 keGok87s4stXlg0qv0eWCXRHdK4dGizIAHGnei7KJPCGv71T5LWN8INzWJ6s65krSQpCreYoLda
 ZPK1mJCmfRx2Xp6g9bg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX99wEEfI15zo4
 1OL8Dzjpj5dfhBTBmx1dT01uVQJ6oeuvfRrwpP5Q47QeRwmXfLC7jJBborZ7Tb6KTPu1rvHA4zP
 Gsv9o/ZwH8x97//zfXPMbBdsplDbI68=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042



On 11/6/2026 4:06 PM, Anjana Hari wrote:
> 
> 
> On 11/4/2026 7:28 PM, Krzysztof Kozlowski wrote:
>> On Mon, Nov 02, 2026 at 07:33:41PM +0530, Anjana Hari wrote:
>>> Add Device Tree binding for the Nord SDHCI variant of the Qualcomm
>>> sdhci-msm controller, where platform resources are managed by firmware
>>> through the SCMI power protocol rather than being directly accessible
>>> to Linux.
>>
>> A nit, subject: drop second/last, redundant "bindings". The
>> "dt-bindings" prefix is already stating that these are bindings.
>> See also:
>> https://elixir.bootlin.com/linux/v7.1-rc7/source/Documentation/ 
>> devicetree/bindings/submitting-patches.rst#L23
>>
> Acked, will address in the upcoming v2 patch.>>
>>> Unlike existing sdhci-msm variants, this binding does not require
>>> clock, interconnect, reset, or regulator properties. Instead, platform
>>> resource control is abstracted behind two logical power domains:
>>>
>>>    - "power": controls the SDCC rail power state. The kernel requests
>>>      power-on and power-off transitions via the runtime PM framework;
>>>      these are forwarded to firmware as SCMI power-state messages.
>>>
>>>    - "perf": exposes the supported clock frequencies as OPPs populated
>>>      dynamically by the SCMI perf domain driver at probe time via the
>>>      SCMI performance protocol. The driver selects operating points via
>>>      dev_pm_opp_find_freq_floor() and dev_pm_opp_set_opp().
>>>
>>> Both domains must be listed under power-domains with their names
>>> declared in power-domain-names.
>>>
>>> The compatible string "qcom,nord-sdhci" selects this variant at probe
>>> time and causes the driver to attach the two power domains via
>>> dev_pm_domain_attach_list() with PD_FLAG_DEV_LINK_ON, ensuring correct
>>> suspend/resume ordering between the SDCC controller and the firmware
>>> power domain devices.
>>
>> Do not describe driver. How is it exactly relevant here for the hardware
>> description?
>>
> Agreed, will be addressed.>>
>>> Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
>>> ---
>>>   .../devicetree/bindings/mmc/qcom,nord-sdhci.yaml   | 89 +++++++++++ 
>>> +++++++++++
>>>   1 file changed, 89 insertions(+)
>>>
>>> diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord- 
>>> sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
>>> new file mode 100644
>>> index 000000000000..c512628617b0
>>> --- /dev/null
>>> +++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
>>> @@ -0,0 +1,89 @@
>>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>>> +%YAML 1.2
>>> +---
>>> +$id: http://devicetree.org/schemas/mmc/qcom,nord-sdhci.yaml#
>>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>>> +
>>> +title: Qualcomm Nord SDHCI Controller
>>> +
>>> +maintainers:
>>> +  - Anjana Hari <anjana.hari@oss.qualcomm.com>
>>> +
>>> +description:
>>> +  SDHCI (SD Host Controller Interface) present on Qualcomm Nord SoC.
>>> +  Clock and power resources are managed by firmware through an SCMI
>>> +  server, so no clock entries are required in the device tree node.
>>> +
>>> +properties:
>>> +  compatible:
>>> +    const: qcom,nord-sdhci
>>> +
>>> +  reg:
>>> +    maxItems: 1
>>> +
>>> +  reg-names:
>>> +    items:
>>> +      - const: hc
>>
>> Where is CQHCI?
>>
SDC4 node on Nord supports only SDIO/ SD card connectivity, hence CQHCI 
is not present.
>>> +
>>> +  interrupts:
>>> +    maxItems: 2
>>> +
>>> +  interrupt-names:
>>> +    items:
>>> +      - const: hc_irq
>>> +      - const: pwr_irq
>>> +
>>> +  iommus:
>>> +    maxItems: 1
>>> +    description: phandle to the apps SMMU node with SID mask.
>>
>> Drop description
>>
>>> +
>>> +  dma-coherent: true
>>> +
>>> +  power-domains:
>>> +    maxItems: 2
>>> +
>>> +  power-domain-names:
>>> +    items:
>>> +      - const: power
>>> +      - const: perf
>>
>> Best regards,
>> Krzysztof
> 

