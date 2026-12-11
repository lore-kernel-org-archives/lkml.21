Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000653;
	b=SQ/Xh889V8z/QlDcUrI0JH//VrJfNf1aOb+ymFb+FkR6jSADzTaH1CTdVIbjkhjGviCl
	 6WCWruG5IRYf6lx1o0Di5NBwPrBvERmbB8yeeZTT6Hrs85PjyM0n3jyzzR9ysPHUBrztM
	 e5WlgZf6oJhfuTAtqE5DSFEK0qE5KzXCapcb4rzOmjnW3kMm5c6Sll7tr/wE5IfCcNoEG
	 24HWqkz+yoO76ZPL5UmKbBSgY/DCvbb0QffLZuCluSolwyzKqshUFqgwBCrsEVJQSvrJo
	 /6bHNbFSSJUj5un1zJEGsgoJx1+7wY8X5P+jY2l4Yym7nNn+0rDHnD8m/oDfUekKuDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000653;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tndgd4lRA8StbO2t0xtV4f/FqGZtlNIibIjqRzqq0Jg=;
	b=Jdt4qveTf12dZCjDpFWTpaMoGkG5GC+rbRe9q9CVtPH/fx5hvhnPW3MaM6fQjN1NC/Af
	 6N8siQZXa5cRIZMk9o0AV7ohUYtv8TguQulr7FcRprMdgeOMzEdr/S2lL9CYrkeri1cHk
	 cBOMZYMCUbwAybD1MprqIsWezD2wsxdCArTMLDHcTMubnaCdD6qf32+GtL/OyJkSBTAaA
	 QkwNaimeRY8XT32faJi1Redq+ckPLgh0sm3VgTt544URCvyN/HuHIXe6f4xQUbrpE58w2
	 oY9CvuZw5Y1z0H1702qnG7buwMgbwy43SHfNCaA3vMCQ3lqsHU92nU2XmQ8pbqDKBdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHc9I5bG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 40ABF606A31D;
	Fri, 11 Dec 2026 14:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bHc9I5bG
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id E52E11F01563;
	Fri, 11 Dec 2026 14:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000652;
	bh=tndgd4lRA8StbO2t0xtV4f/FqGZtlNIibIjqRzqq0Jg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bHc9I5bGhpFkkfjY7ooi5ZGNkxqR141BJVXyp0/3IAIckxfDzZ/Lev4S04J66eVvo
	 W0J61VyAN9bxLNdaNo8gPpAbjbDzCPNyQ2/2tbZECNc/rZH4Mu50t72Kna0Y34m2Io
	 XLFA9Mqvdb6htHjPuuXpXR5Bt5avedAMtdzX0KLZ7nB/3DRsJNzBGK4CcPW1NGQ62J
	 qhOcMCpklET90LkxtM1mlLSvVlmxHTGbLnxGCwaCj1WrOOiLMDH2s5MhxqxyxL1bkQ
	 4V7rKPAeq73h+ly/4/4P/BlChy0dzNvFJh/G+5QHQdp95zKUeNYgj42f3Dk6ep1aZt
	 1Gj7BaSI1KTtQ==
Date: Fri, 11 Dec 2026 15:50:49 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Yadu M G <yadu.mg@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/6] arm64: dts: qcom: add devicetree for the Seca
 Embedded variant
Message-ID: <asv5xgr7x4x4jk2jrka63igw5ynznfc5wmpelzcqmkuu5dtslp@ttnlmvsu6kna>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-5-43d1951f68e7@oss.qualcomm.com>
 <82341f93-575f-4d81-ae06-8e6578e32740@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <82341f93-575f-4d81-ae06-8e6578e32740@oss.qualcomm.com>

On Fri, Dec 11, 2026 at 02:53:56PM +0100, Konrad Dybcio wrote:
> On 12/2/26 4:27 PM, Bartosz Golaszewski wrote:
> > Unlike the GearVM variant, Seca Embedded variant has platform resources
> > (clocks, regulators, powerdomains, pins, etc.) directly controlled by
> > the operating system. Add a separate dtsi file extending the existing
> > top-level seca.dtsi with nodes representing these peripherals as well as
> > describing how they are wired up with the already defined components.
> > 
> > Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +&qupv3_0 {
> > +	clocks = <&nwgcc NW_GCC_QUPV3_WRAP0_M_AHB_CLK>,
> > +		 <&nwgcc NW_GCC_QUPV3_WRAP0_S_AHB_CLK>;
> > +	clock-names = "m-ahb",
> > +		      "s-ahb";
> > +
> > +	interconnects = <&clk_virt MASTER_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS
> > +			 &clk_virt SLAVE_QUP_CORE_0 QCOM_ICC_TAG_ALWAYS>;
> > +	interconnect-names = "qup-core";
> > +
> > +	iommus = <&apps_smmu_0 0x1400 0x0>;
> > +	/* SE DMA coherency is not proven with Linux owning the SMMU */
> > +	/delete-property/ dma-coherent;
> 
> Just see if it kabooms?
>

I'll prove it shortly. :)

Bart

> [...]
> 
> 
> 
> > +&tlmm {
> > +	qup_i2c0_default: qup-i2c0-default-state {
> > +		pins = "gpio111", "gpio112";
> 
> Please sort by pin idx
> 
> Konrad
