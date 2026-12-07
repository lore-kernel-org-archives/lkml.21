Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669069;
	b=fNbm9aW+oah0CqBch1rb+BdW6duD17fE5FrzyKWY6z1kDBb4qL/TpvydoaGRdUWHwdLg
	 U1v/jCmPLBcLEzmFKWAzCUhIEwffqgpeekiqYqu5SVs4I7Hx6VxpmZ4Cucr/98pyM/Hdo
	 bEEwdBXXOu02IBSS5lso6ptP5TmUvqN38xSjzL99omEwKoUUD7b1mue4g8M9FjsSrMYeN
	 THvXXsI4UON8EHcROEOpbsZfQMyYZ6UTQLtJ/b2IEl1QFSHaWCQI98Z666/23YUARdQiH
	 +j3mwibb6MxkXezecQfXkPFMQH7hNF/huSVa82p8o1qfn9tXtyj6jhbkxmFCikuacHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	b=0FzOpsawNgaUBLGb3hlrdyqs0jovrcU4XcXvA6iR/uzG6NqI6GeqK+osR1XIDEB/FKY+
	 hupc1g8+ETzhEsqUl78iK/4oWy/yA8E3TVlqwlvM2FQ3bOfNmAiRhuayLzpvJUWnkvPCz
	 53jZeG6VPGgImHwgbuZ1UeaUk6he6wzDrDttdiwF9cVqqxlUd1HbQR+iDlJSrueuOJmfZ
	 9dBvqjxu6A91odNsQc6ALXaOinrJ2OtVfhD8eL2DTwkWgtWNbXLmUCcZBXNjNxcVbtkZe
	 sSYrm4ZQz98cd6Qalg0oRG0bHgu2PzudgYID/84E/q51nRut9amtKeLXhkCvyT6YRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3372E606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3372E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVTgi062431
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh240r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:44:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso525624885a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669067; x=1797273867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=Mox9mlTSaGGlqdDY2eR5G5LaffgsPQK3SBh2424bMJyRtXwRJwyNEBsSRbz4VwG3pE
         YhwPRrFarH4K3IYLJXnN8WVaDY4w6v4E9qg/7QyZS6+d+zhni+ZIV719aGTlHk/x0WzW
         683uoaYiaqR7b8s7T5Ycikr0En7hVbLkqD/zLzTjQgln1ZVpQkSjV1m/ufWeXAAuqzqq
         IUYpQaIZ730SDYLos84SHQ91Fnnu1aD4FKr7cIqHZnPyENKZSQGqyD/MYjUbMV249nW4
         KBhJgqemVGEnOZzLm0D2X0H0Yg6WHxB/U3IFf9Jk2D1CBEP+DrytqkPsVLYFIJ8/iDx5
         xyXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669067; x=1797273867;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=1zIISl+cTDjxz+jvEaLET15K64k5hGsrhD2MzP1InK6dIpTTl+hrxH5gikdGlWUxcJ
         ct0V0v9zpX8OW92wydnO2lDpRMlbfHN3NyfIjFpCPxbHdakeGD3cl+al/EAdGlgps6yD
         v/KcmXOCmUo2gmuLfXJzMOMYtCjXNw4XRkRP6fbsNcBvEhDzpLEgKqX/2MWQWSj8VKq3
         Oej0/WCHCnTzMvdPWrazUFfixXN0hYKl/zrjNc7rhbIws1M2xhuVMt+lzEtyyDExW7x7
         bnXS7hCnt33+XhIekAsOkPtF6NP80rWPza5PsOzDDXXDyTELUx4QO/Sq9Zm70adIHBdY
         7EVw==
X-Forwarded-Encrypted: i=1; AL+hErGuJW8awtZ3D0WrWBmlxk1xh4RXuXoiJP9dPDKCkw0Jb/HeNlqFLMqy5FjpJqllxPKPcnfM46CRuHm9pOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z94R1J2Umaruc40QrLdhl0qvpbjjVUbipOXqkDtpo04C0pI1eET
	D3JG1gYs9bR6n1Te39Yfx9leAJhI4Mqam3nFhYaPnWroX/s/7ptgvk32XYeZLj7B1bHc52hKpeO
	6LrdwhaebLE5REF2eSv0q6ocQhV7eueK5fqPbHUhtUEMdsRtR9qKGM/2gTOKzQtKRGjg=
X-Gm-Gg: AZFdTZcqv2IiDgAADJHiqhuM4cvo8458zcKwTa0ljjSTZ2c2H1kXLaOivEm/PiSDW12
	YRz07wS6lWTuWeSpflnx8tnMA1nwLIO6eIuDKlGH3GV8IzNGXkqDAJ3tru4AkZDFrV3NAxihtO9
	Dbt4lZtt9SixAdpQ0SwNvo4DWWHB+Gg69EfNHX8+cK+ZSsvEjGqVSCFkZXAU8FNEPh3G7mHnIhl
	FaQujFR/ec4F9mjkbMDRsZW7oLplYY/JM495kD+yCuQhx+64kNofCnh5KZv+mqRO5k92MjBJxwM
	fXpfrjVYdWqyau6TgvfXBuXgA6XJY8UbuiFU54dRPrh8pTzvoS3N37q66eiImY9Lkj6MBQS9fDa
	WlzmLosSrJ/spYZxANaSQK2/Q+xsgqJhvhee7Fr/eQPF1guIetS6cAa8/jHzMrJ3ZWhszs5x4E1
	w5EE7Uln8m5ONVTsXi7Upn204YQ0YIxp4G1s5yF9Dp9hYGS54qa1BTF+CAZQSdjV/MsPwsXPtyC
	Yy4k4fAJA7ROrlcpmuDTWmC5Vp/gSLMh9h9Zf6j2A==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690787385a.45.1796669067329;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NlFQ9c8iBqsKj6omLM5VVfvLiNH-df71
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfXxQ44glnlKKU2
 psxtyLWGxhl1UV0hPX0C47mZUtLNuT9k6Uh2fBJJoicRY+2fObwAz7vYrJ75rFZecsnUDGQp7Ey
 6iSdJ8RGBrDUfc/aw0obdYceADzrbos=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16fe8c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX+AKZ3YW/I9hI
 NTH7Nph8Kgx6iSzlItWfeeI4pDTB4GOqSIcuIEbGruKx/6x13Jmz3oDxGfHDlt3pQtoQegsCrdV
 nOmZmYs8xcQ8rMTc/N3kYuyWgGhwi1x6DIXl40c+HffK+gnh1dgXPDcZOqbWiA52oO+19iz0j8j
 /yWJslCSR9eGSJ9g7v0AM0NxaJj+qguliRDf051jcox8p3dScbIg5ola05eXcAjzBQDK2dmGemg
 4DTaFIZrKdRR4is9YTpLwYNmlwM6NjCXrxrat9B5JhIlZr6QPi0IHa9QcXlreYg/jnyVF7UbYvs
 t5C2X6GlRYvPJy6n72cL8DavmnjadWz03zeTmLVFs3ZBxE5SR+FJetdViST7R50vNLCA6Ws6z9T
 54o7ijqJuKrBFQF8zCXYho7JRvYxGDD97NBTzg4seMHdyHyOKZsg5mR08qN7zzZLQ7vQsN8HvUC
 oCE8biqqcDzWYphFmBg==
X-Proofpoint-ORIG-GUID: NlFQ9c8iBqsKj6omLM5VVfvLiNH-df71
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans

