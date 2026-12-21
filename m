Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824726;
	b=PoD/RlJe3TsMrDL5NMyfcd/mtNuX1Vc0I5B3aeTfg0jLTEX4PTwRz//PLG5/SzjwjpTb
	 mFpg5+PdvW0wI/yDmZU70rGrIeC6EK2J28xZw4vmg3K9jU8AKmQmM3cLrZ75RA8DXbssC
	 SuhDWX4+y9AL3geD4+gTaGP2WWJCO2/8lO3n07tX/ri/msnAHU/SC/RwM3LEME3tlQxvi
	 fxeQnfOTF3KtInxXS2imwqe6/s98C/zBkacImjZ2JpUbD4GjzWYg1qxfxTdn/TDa9ugFA
	 W+MGHeZyDsyWLqKM5XYJn7ad266DSoVym28JJJy37w3WXVmeTyq0Co38iWI2kzgpuVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
	b=ar8VqF8906MTusmmLBkNFkoaIJdi8o5pIjkhIx6SgaJ0WDc7cWehmNi+zcQkxPzyjVpI
	 C5gxAv3G70Wq0NFXHt7W+5beZfJEY1scogxWd4XQk1xNcqIooYiEfCywCDTrU4qNwwp2v
	 LpZx0rcumK6KK+oHIK4hkKoieGVXroQ2jOpr0ax9QxR9C6X+ezOD0wEg5mcdFV9SHrqnH
	 k15WbROQV3XU31IMwv8HOZyxPZld6BPzssuttMNveXGA/OLqN8EtL9nXf81wG0YnxRZ2Y
	 cHg5p8udx4NqnRQcn9ehf5Xs4s+ex6rX7iM1Fw9/VNyXdnczGmsPpk46vow/Y1ET7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDopOeKo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210C9606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210C9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDopOeKo
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vCEV2655450
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=; b=C11+I7Qt8lrrHpQl
	0E8YC27fGOVfUWS8dK1cXcFdVRJzgETcuX//xvyduAAIUaygwP8nfadml84ERafY
	f0JKy6lrg3tTeHf3EUp1AV4lV8UrjN3ORg2zkJVT/LrBbzUxkFNRl+c4glQI4BNP
	WtN/EIh3Hwkp7TGYIyHechlvYOMg0uouzqLDaH0r/2w4AXmKUKA8/qJtq1SYokNd
	JK95d9f3vNrEnn0SxbhW9ryDYjkLwPGqj9cLaJyoZFqGOYqSs3/6GnPOdoZyjx2Q
	1WdmghplFUtkLrYXN4RucsX07yyVo3TSI/PqS5+JN8Wh4cXNcLY+hKCvIYKLHkUl
	6e3WTg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymjyb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:45:23 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f229e13935so2549308b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797824723; x=1798429523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=FDopOeKocZkqLjlq619WUlnqKIUiSQy885Jnh9ZOPQntzqztNh3uOHfuh1Z8LWUfpQ
         2UEePHk2JbHACa4Lg5J9QnGwNtyEkUkLKJx/yDlgQnUJPCsQvlsCHJGhl6JgUfALEGAH
         +cMR8Y4p2LUzn9i11AM6w0hewrsjYhwyYEhxLRX1y2Od+q5U66HEp4kZN+QaK6EhcjbT
         rwfcDgsxWiETxfo80Eg8l0P6TIDhR0a0Ye+h99LC8nUlbjo7v1Vd4B6A1ZII2amiamJK
         EEy2SYFR9inR6P31XC6Vt988q+LTYoNGB1tVC5e7N49DyqDAk7DST86kTQyEwDJgvV05
         YtaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824723; x=1798429523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=Jo6XD+ZAtErCGVKFXtJSRJDdNNF0ZDYrefnvL7HxY5QttCWEguT7of5tYqc4285YiX
         Z68dTyd5MTBwS59EhmUGSlOQvKEBz0fVYMIVTZk5Jsm1GEKoVaqWshAOuWaw/QuQcXRe
         POCVL4qa1yUhToYAKbAA8E+Rl8Ll6hVvHc6x32wSEwKbgytYIlk6ruJxtTw8cpanj6Ww
         lQuZd7bUxPxX8grSAIiJl0zGeITLt/w+xRkIjfHbWAs3n/KrbWb41ylEu9lkWnxKp3ev
         CzKnmkEj/66yxsnG6HhAJwcTFL+xlDwRGo98Q7B5gwt4D8OISIBTvwm+XDn1EXKhJzxy
         xZKQ==
X-Forwarded-Encrypted: i=1; AL+hErGdicx4Ip9eVnePOg2C8knHScm7saKMve1B7d3auiOxBdEnRa5ZY8OcWOWqy3IQ0XQC7bgAdgxlZO6N7+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1QlOHAb0VeglU0jI/dndfQzvUQ3CnhyBqBiEETngms6tWFKfj
	rIhy83BMoF1OzEkub7H+KowmfugN0dEloX48syjqU5oaGXkn2r80hNvrikIm7trp6puk03sQ6F1
	a3xXBk+mdUnEOwkox2Y5NDdNLFMtferfGzIIYN96J4ySZR7gX7wWq/x/Q8vO4bwOO4ZU=
X-Gm-Gg: AZFdTZcvCiQBXfLBfbLA50ZMVG88knx62A8jFDzE4+MgE3vCEV7NIJtFziizwMdN7Lc
	Nlr1Vry/wHdt1FHLEEAb9iG6Hvm9v5DbU0isi1Bxda+qPfpxOHspdS2R/FKCRkL5vuJZXC3DdwG
	kU/BQ2qqYF2aNju7QPBt2iQW9Tn3z76YlvzaxVBUmLAEcy2B20Z+9qChIbIAHByUwHpNPyXBqqm
	l5lt+oWhvSi4iWyIqe+etebNBnVFgUN6iwo63SQFwk/5n7RC5jutjITSdFUSjFAuyjXo9/ZCTbf
	2eMrUuTSwEnX/NiPDJheCZqFd+crwpznVfw2JWzfdAOtJcdJjMYJv1Ap/Os6sXFv8CS0/krWpua
	cRlgUNFBTmHr4IyiFb96cMUqx+25nWRy/2J6X2FIVpIGWAhTVXrSNcWQTh1GeN9S3aMdmgsCYgv
	SPzk+fmwBbM/uvd32sDg==
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802204a91.20.1797824722602;
        Sun, 20 Dec 2026 19:45:22 -0800 (PST)
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802177a91.20.1797824721987;
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm8924183a91.7.2026.12.20.19.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Message-ID: <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:15:15 +0530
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
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX8gGBKaouefLI
 pZwXyDskiyWaaG/AMTY0l9iDdE0tziHT4aZKBCUAE973B0MOrgoQPqMyWC5VeILxlLGJKTGECqD
 oUNuclDVFEdQP8QvEMxY3O82h1S0WzQ=
X-Proofpoint-GUID: _FoYcGwaR4GH2b6u1_jlDw8s_JdEsSjX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX/naRx5UXCvfF
 hI/KS8na0KtS2HfftC1R31t1tUrsSIVLdOJry/DiPnycOlCkgiQvFp6rKUd+Nii6SVueT58n94B
 uDcEYtiqSsDHAp8DvVVMbSqxsuuILOSKdW1iF/6wiawRHD+aLH6qzEgrqq6D8kOEggt2O3jmdS3
 ktbzjR/AHbZA5/AxV0N31fzYGdiS67sbPPJi0FA71+FE9Zpp279Y7GModSJa3tj4q5agdBTZ4tA
 dNsoBbNut5MRFbV3qOz66bHg1VNtPfmBojOFYbdTlV8hwglF5mgW5nrNaig68kMOhdv5mMC1cR8
 aEfPHZ5oHr0pFMRxk+SgBjv9q2ZBV/36twli7TOYbwkWHbcUTxDuood+JzAqpptDJN8OzrzsNLg
 rZA8hKCEYA5N+BuLnOFhDt2bNoGfT8fh43TWXdEy3zQO8FUF2el75iY0gCjNxZcdEPlekGkLOSU
 w9blQBSOLuxcf+hyGsA==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28a0d3 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=YG64nluAAAAA:20 a=VwQbUJbxAAAA:8 a=_5xAYZxb5ROwfIj3SJkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: _FoYcGwaR4GH2b6u1_jlDw8s_JdEsSjX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210010



On 12/19/2026 11:59 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> The driver leaves N_FTS, the number of Fast Training Sequences the Root
> Port needs to get out of L0s, at the hardware default of 44.  On
> ODROID-HC4 (SM1, ASM1061 SATA behind the port, 5 GT/s x1) the link then
> drops when ASPM L0s and L1 are both on: rebinding ahci, which resets the
> SATA ports, loses the ASM1061 after 2 to 17 rounds, until it gets PERST#.
> Since v6.18 the ASPM core turns both states on by default on devicetree
> platforms if both ends of the link support them.
>
> More FTS make the loss rarer: it came in rounds 6 and 11 with 128, in
> round 101 with 192, and not at all in 1700 rounds with 255.  Set 255, the
> maximum, as pcie-dw-rockchip does.
>
> 255 FTS take about 2 us at 5 GT/s, but the Root Port advertises an L0s
> exit latency of 512 ns to 1 us.  Advertise 2 us to 4 us, which is what
> the RK3568 Root Port reports, so that the ASPM core leaves L0s off for an
> endpoint that accepts less.  The ASM1061 accepts at most 1 us, so
> ODROID-HC4 now runs with L1 only.
>
> Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")
> Cc: stable@vger.kernel.org # 6.18.x
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
> This is the N_FTS change that the cover letter of the meson PCIe suspend
> series v3 mentions; it does not depend on that series.
>
> The 1700 rounds with 255 were run with L0s on and the old latency.  With
> this patch L0s stays off on ODROID-HC4: 200 rebinds, then 3 s2idle, 5
> suspend-to-RAM and 3 hibernation cycles (on top of the suspend series),
> no loss and no error in AER.
>
> With L0s on, the Root Port logged a Replay Timer Timeout in every round I
> checked, with N_FTS 44, 128, 192 and 255, and with 255 mostly a replay
> number rollover too; with L1 alone there was none.  I do not know which
> end of the link is at fault.
>
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this patch.
>
> Yue, which N_FTS does Amlogic recommend for this controller?
I would suggest to use devicetree[1] to pass this information for the platform
you are using seeing the issue instead of hard cording in the driver.

[1] dt-schema/dtschema/schemas/pci/pci-bus-common.yaml at main ·
devicetree-org/dt-schema
<https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/pci/pci-bus-common.yaml#L131>

- Krishna Chaitanya.
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index fcfdd032d925..37d3a6780b93 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -287,6 +287,22 @@ static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
>  	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
>  }
>  
> +static void meson_set_l0s_exit_latency(struct meson_pcie *mp)
> +{
> +	struct dw_pcie *pci = &mp->pci;
> +	u8 offset = dw_pcie_get_pcie_cap(pci);
> +	u32 val;
> +
> +	dw_pcie_dbi_ro_wr_en(pci);
> +
> +	/* 2us to 4us: 255 FTS take 2us at 5 GT/s */
> +	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_LNKCAP);
> +	FIELD_MODIFY(PCI_EXP_LNKCAP_L0SEL, &val, 0x6);
> +	dw_pcie_writel_dbi(pci, offset + PCI_EXP_LNKCAP, val);
> +
> +	dw_pcie_dbi_ro_wr_dis(pci);
> +}
> +
>  static int meson_pcie_start_link(struct dw_pcie *pci)
>  {
>  	struct meson_pcie *mp = to_meson_pcie(pci);
> @@ -346,6 +362,7 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>  	pp->bridge->ops = &meson_pci_ops;
>  
>  	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
> +	meson_set_l0s_exit_latency(mp);
>  
>  	return 0;
>  }
> @@ -373,6 +390,9 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci = &mp->pci;
>  	pci->dev = dev;
>  	pci->ops = &dw_pcie_ops;
> +	/* With the default N_FTS of 44 the link can drop with L0s and L1 on */
> +	pci->n_fts[0] = 255; /* Gen1 */
> +	pci->n_fts[1] = 255; /* Gen2 */
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
>
> ---
> base-commit: 42afe1f0e3020f9235be74e308c649a25470ac51
> change-id: 20261219-b4-pci-meson-n-fts-b9ea367e8569
>
> Best regards,

