Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995686;
	b=1tizPf5rzEJ2lN1d3dXSzWHrA17q+rgxrPsIOsnXo6ILEz6EHSKfPuu+Zf2FPxoP0bMR
	 /XS+ZM6Yx2YQue9cQPYqMmtFz3YI8YUGfmtiqYstXhADTHtn9cACKFzAl6MnU2X09+5F8
	 ed8pVCfFe8TxAibdkVoLQQ9amjrBxguiHm3Jg8uOo9dfKLkd8Yh8CDkW0In2I7LsJ/gTg
	 5scFAIcWA5TupZAGoH7cuNkp5JM2clwCDINnJ7DbWWnpxd+kfIq9EN3TBFLEaeCy1Q1qr
	 NkJ61MmncpbHqtzKqvh3wOSImO3PxVul/+DMnN7ad57WuSrYvkWdpr7w6yo6C1YSwrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995686;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=;
	b=nLO1EsbktEEnWvPGWwT4Zy7bh9I/o/qNQzGSxyioqfyOSn85jSuKXSQmQKpG7xs/LYJO
	 u2ljHIKUDblDJtKAzAnktvfp7fcBs6nzXgpPImZW01mfjLhouzjNGrgX/mZj/TE+DUahC
	 jTCobb3wecOQIa3zLycDcbrxTe9KfVecWVSFPIU6rgcyaSv8HxmNancoffLt3zJ0rIQgx
	 DzgC7hToWVDl3DJrsnfSD03cArB5cTzpOhb50/JCi3z+eQl2Bt3bYFDJwK9q7wofAi35l
	 SVx8I1QCDR11XXEoVZOSS3sg3NY+p/wQOgtzEjl3EXjLaB0rTYn9SwHaUjdNpZ345sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNOXUAcL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gmqk4tB6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C27B606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C27B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nNOXUAcL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gmqk4tB6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0kI124111204
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=; b=nNOXUAcL2cQg2wJj
	GirCAesesF233G0KD/3L6x6jKRIHaUmWMARftbm7kO0HmVhl/ltHgZ2g71Yjy3yw
	HgLV4puZIV/66bzZUgZcXoEZaKGmkNe6ppJmfPPfPsSycsdcpOMRJVp11PhLs822
	AukPs45s8Ao/w4wLNG9175VUYUb0gHj5TKc1E1IosStX9bf3swAg73skBxAMfyGb
	WTn2JXdEElISiuj4hV8lhKFiF2Zg+XCzhr8Ki8A9qJUyjDsOekoD2QbjV5ffCarT
	KVJiycvCQ2Kjxy1HC/LSxOAST7T2biQba5qELNZzgrzrlC61xSik1gN/GBmCJR5K
	rpbJRg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj29g3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:14:45 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1119569a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797995684; x=1798600484; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=;
        b=Gmqk4tB6bMcaZzDwZngodg9T4g5kUidThXw1yITpScJ03TMi+/c7nW9Ku5BJEyldeD
         dHYcfD1lBIeGekWAAP/kkI91eZiEpfjwPPXGS161+2lvKGoQCTtDxawRYWuSXtLVh2ur
         gnPLJpW+OjY4Rp+gnyPKWC73wr8nXOi6dTvWYH772/v/fe7mw2A9ealJl2QKzlaCmh+q
         oZ5US6HuoGvfIE+TtUetgBvXLtFWaW+GRqspdxqtBHIez+R+F+3izaE7Al/Cf9MXcLyD
         fqxVfaWHQER07tl3DBcUp3obJ4l4seQ8db4jD71kNeVpQOhXyGfsNBYQiNOV7oNR0l6L
         uVBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995684; x=1798600484;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kDzJuBWx9kiFsKPzmIAjpTSfONhNvnucUmkMXjwDWhY=;
        b=mk76roX+5KKF7MbeGVBXEUCfDcPUxURaBw9LQkQv9Z3PeSYeT5EcjbxV5RrUvWDWVg
         6YzXKBPp0a5+06JJmWib9dYIzl/tVYvW+QB+BPPk8+490vGfZI7r9G04tvMjYpUwFjPK
         MFaD4zq9JSaYOpdRZxjC2xpCFOeqZEzadG9FnzAiyen2hFi5SjgzMGhC7K7j+peUTjE7
         1aMF9suKiU/kUHP15ED0kXFk4illnVJ5wmIBz7lDzc6eDzpbtF+J+QrPIXpdW+I5NHlV
         ADRYQQ7G9LeiheSCUubOpNSNzMZhcYuv+YUjzHlsgSyDzG/2OuHGSRlExYUWILzeKqSB
         WPJQ==
X-Forwarded-Encrypted: i=1; AL+hErH/sP7bQLzjIYM3ZtzZBo2fakYA3THz8yb5Q8Xa0RIHc0BINU6Ds40buKNedGq89QFW3XqmFzWk8fxKXqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwVgbak1qs3yMNX4c+yXK7/hWL6rhdV21Ub8JZC9FsKK1CgovB
	Z3kbfEW9pvzVDz5kTW1lzathVzGngIA5l+6y1yp/s7hYtqrB0GMgaaJLGweRrS+T0pqfc7fb2ir
	9VWpnNwqgcgfvP0beUmS+rRLgtzSyuonmQhnHXw7MsDi8dcxBZeNK8b++ViUcYyPQ/L8=
X-Gm-Gg: AZFdTZdiirt5Kthkf09+FPdtqtByFV2a9A52m/Ye2kFlGBPHMi7Sls0Tjg8zRmxuCrW
	nyZ5ZqNc10hz81HCf2JBxurEWeUsHVdnCA986XweBbQgmMuB2/t3ap1CehmC4RggpwjdBgUkPfs
	ZJHeLJ6OI9PcmAbIH3yfnq89kZVjo490WAosn+RGe+8jjTamurT9+rJ0AtaSJPn7uadUvx2kSX/
	O6cUvG1siWten0Qb8Y0i79rt0Fhl1KIlVYlVMLvi4gtILxKu1iHRY/IvfYMvMOVVltl64i/5Blz
	mkOOqYxOb4OzxhVESvbQzAZ3cOQBEtef+pca3zXG2h/BKDGbieQKo0q1k4Ou3iFTYe5GFLt0ayT
	CuD6sF8QXuHyvI1kcEuvRiWxYX7XKj9g3d7S9nfFjw/q2ZVH9OMdwZnZp7Zd4mBlywctvWjVQf3
	oegJnC7KL0JLf32eqx/TRt+w==
X-Received: by 2002:a05:6a21:e08a:b0:424:d0bf:e02d with SMTP id adf61e73a8af0-430dcb31385mr4179930637.19.1797995683932;
        Tue, 22 Dec 2026 19:14:43 -0800 (PST)
X-Received: by 2002:a05:6a21:e08a:b0:424:d0bf:e02d with SMTP id adf61e73a8af0-430dcb31385mr4179907637.19.1797995683435;
        Tue, 22 Dec 2026 19:14:43 -0800 (PST)
Received: from [192.168.55.107] ([223.196.174.143])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm10251626a12.24.2026.12.22.19.14.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 19:14:43 -0800 (PST)
Message-ID: <92dafde7-4761-4153-b7c2-734b701c9596@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 08:44:37 +0530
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
Subject: Re: [PATCH v10 3/4] PCI: dwc: Add dw_pcie_mask_msi() to mask chained
 MSI without freeing domain
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        konrad.dybcio@oss.qualcomm.com, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261221212829.GA3235269@bhelgaas>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221212829.GA3235269@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b3ca5 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=R1tN6bRAe/W5zvjsDQapNw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=JMrPHZUasLYAkcdIk2cA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: xVe-9xpyi2E-GFkf8wQ0nwpeC6DbJNvj
X-Proofpoint-ORIG-GUID: xVe-9xpyi2E-GFkf8wQ0nwpeC6DbJNvj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAxMCBTYWx0ZWRfX0eajkvDiJDWi
 GeeUMOTvs4Uu9CDF8SSWAeJYFn0kkVBq3VcNqQHdzo9QAWNXK1Upuugc54zSiOvhaaDacqCsqoN
 ApTNwZybWJlWcHPc3U8VPHmRBI+Odvw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAxMCBTYWx0ZWRfXwhDnQpvvD7rI
 q3B0QfduaPNbPUOaTd3bqbjPEAKPe5HMZ3A033kaoYMVLNiYg4e8pt/1sCI5Lh3cP8JZHleRncA
 E/MXa6K3ZoYI7P3/cL6C0HmlHBK5WohyxkeI9TnXX1KSXb/7v5BYpN6PrpP+9Si7/Tk/uMOpYX7
 /gGEcSPV7lzDeIb9g9yH5xyayQkTHB02fFvLCyohhSgDnzjYM8T4E6XKAoGOVJf+/CdIXd6X81G
 uGzeVlivZRcmbFKDQtaXKVUP7GjITU8n6gL+GBwko6NDk5xzktl9jzii6IC1fFRdBk5p9OW6Wb/
 0JEHC0ywI1GP4zYan2C3gXy1aP2Jq0TtorsuPSBWbbBNzwMj+7qGj3LOvTX4sABfXgtNojp2s6i
 DY3ywJAEX3zy0GK4lQl3+96b/uu8XyckbbautgTQhmnY2XjBe3mrhR+NsmgIstiPWKrP/sjtZZx
 InuBrWu+cBFE9QqK+7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_01,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230010



On 12/22/2026 2:58 AM, Bjorn Helgaas wrote:
> [+cc Nirmal, Jonathan]
>
> On Thu, Nov 26, 2026 at 10:47:01AM +0530, Krishna Chaitanya Chundru wrote:
>> dw_pcie_free_msi() detaches the chained MSI handler(s) and then removes
>> the MSI IRQ domain via irq_domain_remove(). That is correct for the
>> dw_pcie_host_deinit() teardown path, where PCI devices have already been
>> removed and no MSI mappings remain.
>>
>> It is not safe to call from the shutdown()/reboot path. device_shutdown()
>> does not remove PCI devices or tear down their per-device child MSI
>> domains, so endpoint drivers that do not free their MSI vectors in a
>> shutdown callback leave live MSI descriptors parented to the domain.
>> Removing the domain there orphans those descriptors and leaves dangling
>> references to freed memory: during a subsequent kexec CPU teardown, IRQ
>> migration walks irq_data->parent_data and can dereference the freed
>> msi_irq_domain.
> This sounds like a fairly generic issue, not anything qcom- or even
> DWC-specific.  There are several other drivers that implement
> .shutdown(); did you audit them for similar issues?
>
> vmd_shutdown() does call irq_domain_remove().
Yes Bjorn, we checked it, Since device_shutdown() does not remove PCI devices,
some endpoints may remain in D0 with their MSI vectors allocated. Even
endpoints transitioned to D3hot may retain their MSI mappings. Therefore,
removing the parent MSI IRQ domain during shutdown is potentially unsafe.

- Krishna Chaitanya.
>> Add dw_pcie_mask_msi(), which clears the chained handler on the MSI
>> parent interrupt line(s) via irq_set_chained_handler_and_data(). That
>> masks the line(s) at the irqchip under desc->lock while leaving the IRQ
>> domain and the downstream MSI mappings intact. disable_irq() is not used
>> here: the parent lines are chained handlers, so the standard flow-handler
>> disabled-check never runs, and on irqchips without .irq_disable (e.g.
>> GIC) a lazy disable would leave the line unmasked and a late MSI could
>> still reach dw_handle_msi_irq() and touch unclocked DBI registers.
>>
>> dw_pcie_free_msi() now reuses the helper, so it is exactly the shutdown
>> masking plus irq_domain_remove().
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  drivers/pci/controller/dwc/pcie-designware-host.c | 17 ++++++++++++++++-
>>  drivers/pci/controller/dwc/pcie-designware.h      |  4 ++++
>>  2 files changed, 20 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
>> index 0837bb9e67e0..c81424e2f95c 100644
>> --- a/drivers/pci/controller/dwc/pcie-designware-host.c
>> +++ b/drivers/pci/controller/dwc/pcie-designware-host.c
>> @@ -227,7 +227,16 @@ int dw_pcie_allocate_msi_domains(struct dw_pcie_rp *pp)
>>  }
>>  EXPORT_SYMBOL_GPL(dw_pcie_allocate_msi_domains);
>>  
>> -void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>> +/**
>> + * dw_pcie_mask_msi - Detach and mask the chained MSI parent interrupt(s)
>> + * @pp: DWC PCIe RP private data
>> + *
>> + * Detach the chained MSI handler(s), which masks the parent IRQ line(s),
>> + * while leaving the MSI domain and downstream mappings intact (unlike
>> + * dw_pcie_free_msi()). Safe for the shutdown() path, where PCI devices
>> + * and their MSI descriptors are not removed.
>> + */
>> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
>>  {
>>  	u32 ctrl;
>>  
>> @@ -235,6 +244,12 @@ void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>>  		if (pp->msi_irq[ctrl] > 0)
>>  			irq_set_chained_handler_and_data(pp->msi_irq[ctrl], NULL, NULL);
>>  	}
>> +}
>> +EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
>> +
>> +void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>> +{
>> +	dw_pcie_mask_msi(pp);
>>  
>>  	irq_domain_remove(pp->msi_irq_domain);
>>  }
>> diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
>> index f774fc6d2a24..677e5423c5e4 100644
>> --- a/drivers/pci/controller/dwc/pcie-designware.h
>> +++ b/drivers/pci/controller/dwc/pcie-designware.h
>> @@ -908,6 +908,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp);
>>  void dw_pcie_msi_init(struct dw_pcie_rp *pp);
>>  int dw_pcie_msi_host_init(struct dw_pcie_rp *pp);
>>  void dw_pcie_free_msi(struct dw_pcie_rp *pp);
>> +void dw_pcie_mask_msi(struct dw_pcie_rp *pp);
>>  int dw_pcie_setup_rc(struct dw_pcie_rp *pp);
>>  int dw_pcie_host_init(struct dw_pcie_rp *pp);
>>  void dw_pcie_host_deinit(struct dw_pcie_rp *pp);
>> @@ -938,6 +939,9 @@ static inline int dw_pcie_msi_host_init(struct dw_pcie_rp *pp)
>>  static inline void dw_pcie_free_msi(struct dw_pcie_rp *pp)
>>  { }
>>  
>> +static inline void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
>> +{ }
>> +
>>  static inline int dw_pcie_setup_rc(struct dw_pcie_rp *pp)
>>  {
>>  	return 0;
>>
>> -- 
>> 2.34.1
>>

