Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593215;
	b=42OecBvwk0Xm7Nkv3MeDOfsRnAx+btb+ZgC2LYvhlJucqvRTO4Jf0mWkVI6v/NDe29zJ
	 iOS4GTt8PpG/4yAJSIPO8cG0aKUCLNs5AFAiyJJmcyWegiACwJQXePW1P6IRJNj39en0R
	 cWMu/xZc265eIu3UJt8M5vgt5Uw8C94mX+VMdcYRosk1+4ZCFii1OGEkJ65qEWA/PqFav
	 JJGMXZb3xLOaX2a0RVoTRL64otEPSGpnlx5v55nRCvF42lHTgCr/TMVeYOMNKSqoYCfuj
	 WJq4Lh+m8u0mz4s218QtZkbx5pVtaSBtS+GEu81pxZyQMwu4xz/2sH+3cuqeq3/NYEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NgV8Kg0UmREPNSQuqbvkafOM3Jgq1fqRtZmELKXT49o=;
	b=vGJt2Y8ln1ruPisDe26dCzgleU4CBvo/wlWNl2h8iJ2zKQRD7GmPfQEK0S0zG1ayfiRx
	 4VGYiyaLOviDWAWVzzdubuDvR+4WZjmp6tvFP3hDVazSE5AhVHvlohCN6Viam9Yyngjjv
	 4RueurQHbySYJzQA3VNwg0fE3Za2tcyrp+Hg5QldfmKREgGPAdWgQNXQ6MoMd352BMPlV
	 1T28vIz20oAem4wCoNTsbnO2cBu1CTgbKrACDuAqUTy9paCE35U/b1Fj/Lrq6WhqXJnVD
	 rux6U0KZTqPwl93hW4i1Pa2/i7dTCtTpn1TlK8Mv7OjJMgTb8IeRyw1mOYoX8eJxQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rff84PyX;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798D9606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rff84PyX
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f547eb30e1so26165265ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798593215; x=1799198015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NgV8Kg0UmREPNSQuqbvkafOM3Jgq1fqRtZmELKXT49o=;
        b=Rff84PyXaoDqyF5YWrVk2LvAzBwxqI5utI+sx4taD6Hji/ABHHxK7+2YyKmFI6BTJz
         PSRiCTlJmxaCPI0sf6bks0bqTCFF1CmvbAf26Za5O20gwAFGBkQuzzrz0Ye7TVjiW42U
         Mgin1hpGzaUdXcJ2ml4riqL2aXPfMA/c9BXvJn0uKM0km6xHMJgc5dn/hdvyEA2VALiO
         VQ+shZkozjUawUOzp1ai+dKYXGvT0ol+aWPRCHiZoc3WyT8/oY3qhoVi18cIU4o4x3uV
         Lu5sjcb0ns1QoOWZBDyk8GOb55VpsBTFSh9r9eSLvUGphgWv2ePdDPVDoj0hEdoNPqNO
         N8Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593215; x=1799198015;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgV8Kg0UmREPNSQuqbvkafOM3Jgq1fqRtZmELKXT49o=;
        b=h3pFtFzY6AdVadwgrDQG1d8ezIQTS8EpqPK/5Qi4m+aLCW/vdAXPSaAjXcL3feTBhf
         +IWgwSpFwIuuRVYggEAl1Z5y1i2i1rW7pgl/RwN0BtPY+s9UBcVXvnNZ8bFVrHeO7pdF
         +eH2lcMEwdRizkWUPv6te49DBHJ7GfL3FJ/+qJusE++Sg7XgNUit36p9+JzWsjyn7Ts0
         L2Bhi0zmTCBxkmhZyRueHwCq95G1Zj58x7sun6lvceOzGlCvIYcleca/ufZvd3TQPa/6
         O6a7elJd2X2Rn903KLUuPODV164FOwbxsfQrJobl04pLVOWE6j/bLzNGKvOdbl+WwJ/r
         SyJQ==
X-Forwarded-Encrypted: i=1; AL+hErEn7MIfVmBgtdaJ9obs+S7KQjfAAOxjUUhOYCZzftNtoK08z2gd5deVPPt9DDNLO/7SygJb0ZpmEIdBBRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsd5QHHrxFeIQoTR8tnELGwaq5cW1ZJ1xo15ZHp7AH/CTWjhEp
	VAzPrsSc4FcQqCkAYfRGHak7MUYqV0N3r3V8wIKrbXpvNGf/W2pbqhjh
X-Gm-Gg: AZFdTZch/WkiyjAp0JkrHJtbmog2X+1G8cFmEHpf6G4ezZECzdiBd5cqews0ECEYOKe
	TwHPaxzlLs9m0DYFUEXrnGCvp8HMdqBFVpu5nNqo5huC0oztII+njAAkbpfOcytWd7i/Lvi/r6H
	GiX7jJ0yLsQYvHMbbd770VHjJ+cloBZYcJTaY89i8K7D5yd+8viXxyL9JSbnumIm41ZZPKm8yAy
	lLJTdRv03TQjI08LVUls3HTPMG5tnFhLvpnFRnyUZfoWeyoE8z5ra8QqHySyAmRHlkiGI1Euy97
	ssnekRfgpEzgbMbqipWxIGE78XPRhVk32ScUL9A6eUNH/aLilDckw9bnSPZiCzBKAc8bcxBFuoc
	OaCtBzRYkhjWZ/NRjZ0QgS3uJ4PLyuJqZekG1ZweGMz1EJ8H5Jd03RZ2o7Wn+/r0g4xi8eMSM7t
	EWY2d6UcXvv0AT9g/xa+lcfo657c0+2iL7Jhy6mxweGsiSA5KHs7e+283sdAokli8tciwM2O9sn
	ESb+89c9hzG9ku74zb2N+Q7/0UtHD07CH8uKEdxiX2tReYz1E/L6Q/ud7lVWMIw9gg+sI01Hbpt
	e2h2FISHVqCFfcjrlgax0pUwL54LjfaJb6CTZJXLWBNvgo7EQXapITxMx2sNCQ3xt2Yyf3031pk
	dNk3vVe0=
X-Received: by 2002:a17:902:f64c:b0:2f7:645d:d0d4 with SMTP id d9443c01a7336-2f772384645mr189915355ad.61.1798593214685;
        Tue, 29 Dec 2026 17:13:34 -0800 (PST)
Received: from [198.18.0.1] ([203.175.14.54])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b814c1e4sm112103785ad.65.2026.12.29.17.13.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 17:13:34 -0800 (PST)
Message-ID: <c1e12c48-f913-441c-9651-d452de250031@gmail.com>
Date: Wed, 30 Dec 2026 09:13:29 +0800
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
Subject: Re: [PATCH] PCI: dwc-plat: Drop the unused platform_get_irq() code
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 Pratyush Anand <pratyush.anand@gmail.com>,
 Joao Pinto <Joao.Pinto@synopsys.com>
References: <20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com>
From: =?UTF-8?B?6LCi5oGp5rO9?= <enzexie86@gmail.com>
In-Reply-To: <20261224080623.21783-1-manivannan.sadhasivam@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/24 16:06, Manivannan Sadhasivam 写道:
>  From the initial commit onwards, this driver never used the IRQ index 1
> obtained via 'platform_get_irq(pdev, 1)'. It earlier used IRQ index 0, the
> 'msi' SPI interrupt, but that code got moved to the DWC core with commit
> 5bcb1757e637 ("PCI: dwc: Move MSI interrupt setup into DWC common code").
> Also, the DT binding for this platform mandates a minimum of only one IRQ
> ('msi'). So this code breaks the platforms that supply only one 'msi' IRQ
> like the ARM64 FPGA platform mentioned in the bug report, with the error
> below:
>
>    dw-pcie: error -ENXIO: IRQ index 1 not found
>
> Drop this unused code so the driver conforms to the binding.
>
> Fixes: 5a3aa2a8fae4 ("PCI: designware: Add driver for prototyping kits based on ARC SDP")
> Reported-by: Enze Xie <enzexie86@gmail.com>
> Closes: https://lore.kernel.org/linux-pci/d1676e34-1c4a-4b10-92af-a98f2d9c6279@gmail.com
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Cc: stable@vger.kernel.org
> ---
>   drivers/pci/controller/dwc/pcie-designware-plat.c | 4 ----
>   1 file changed, 4 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pcie-designware-plat.c b/drivers/pci/controller/dwc/pcie-designware-plat.c
> index 14d94e761229..64fc554b0ddc 100644
> --- a/drivers/pci/controller/dwc/pcie-designware-plat.c
> +++ b/drivers/pci/controller/dwc/pcie-designware-plat.c
> @@ -74,10 +74,6 @@ static int dw_plat_add_pcie_port(struct dw_plat_pcie *dw_plat_pcie,
>   	struct device *dev = &pdev->dev;
>   	int ret;
>   
> -	pp->irq = platform_get_irq(pdev, 1);
> -	if (pp->irq < 0)
> -		return pp->irq;
> -
>   	pp->num_vectors = MAX_MSI_IRQS;
>   	pp->ops = &dw_plat_pcie_host_ops;
>   

Hi Mani,

Thanks for the fix!

I tested this patch on our ARM64 FPGA platform running
Linux v6.18.8 with the following DT configuration:

     interrupts = <GIC_SPI 31 IRQ_TYPE_EDGE_RISING>;
     interrupt-names = "msi";

With this patch applied, the PCIe RC probes successfully
with a single MSI interrupt, and the endpoint is enumerated
correctly.

I also verified that MSI-X interrupts and network traffic
work as expected with a PCIe Ethernet adapter.

Tested-by: Enze Xie <enzexie86@gmail.com>

Thanks,
Enze

