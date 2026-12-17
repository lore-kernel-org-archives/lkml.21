Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519220;
	b=WR3rz6bXFnrIW318ErJsuLOdx10BnIINBzagObLsgjIjLmGwCC68D5N1kI+w2CS6zCVv
	 N+qHJn9IdJvz6q9HNe2kE5o1COwSYwTlVi3O2DSACn4B14D1W+tt1XnoqWOP5I6Y03sMB
	 4PL11LDnuTbLn1bm4CytvaBPleWKJdBo9aNK2yj1PjHfR5jVHyqHadh59ojoy/+FQ3B2Q
	 Ul1hsSRRxc7euSoEXz22+N6Qwru8GYcrpHjQmVG99XC7Xnb0gV7zE06uwE9EHyA7gWAbg
	 W05b1ncz0nmLCwh93mHvsFfSnF7NJzkXTH69WaiLdyVaCr8X0CdH2c9vMpCXLFhRrCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519220;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IOpp1EtK3BpnH6HjsJvZ+ljiiOGdhNauBffx8/OCU0w=;
	b=tbTCNxnDMLB58gQkEa8WwiCESl8HYym0bT8BRARzccuQQ5XDsNtNEqZiiZECtW+Butui
	 E7DziZrwHsqL829yBoxt6xcBBqUaxdeaUZOF2w8dp4EMmKeCIA3mnwmqnwivlVNAFbP6S
	 a9cekrljjOkhje9+6OAdT29DgNhHV37JX3yBptfy6PQREhZw31aU//wEx99aRlzeTlZYg
	 Mmz+gyKJj+utitv/BfHYhzmF0jwNIhKz3HS4QgYoFA63NQN0jr3A53dUNuHUwBulPCzsg
	 3MvPmMS972JX5o37PVEuKt4xapaNSTykb9da/d/K+cAJ2YDZPo1bEkboKB4+cxVfEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR4C1lEj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3A7606A31D;
	Thu, 17 Dec 2026 14:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR4C1lEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257101F00936;
	Thu, 17 Dec 2026 14:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519220;
	bh=IOpp1EtK3BpnH6HjsJvZ+ljiiOGdhNauBffx8/OCU0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WR4C1lEjaMi6yJ9QYB5oTYdwm5xYbWlAqBZZMTCC8/XAooJDAmlpKc0/c5z+KEos2
	 gQBX4gsB1+X56kCcCeP5k67fJ8LgvOBAMdlvZXw2BKd7G1muIk0nsxgop7seKBA+8G
	 BkuZJ6HdUKV4hCCiFfQ18SRVPaQyAfOnYj8U166+ejmYdqIxHFItzp5w013kvxALYW
	 3wZQ2+o1S3mm9Zwa1GPy/iNixIgCgdWbZsg4TCHknSiQO/PPvucWHrWiNsPcU4gHc1
	 rOI8eaxsRf4pORvnOOZ639oqdtyXBmQsNrW6/YWsiZrVjp8AWNzR+gWuEOfGelFynP
	 x7gWtJo7PsRBA==
Date: Thu, 17 Dec 2026 08:53:36 -0600
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayP3NfYn3FkaBLPr@zenbook>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <94a186ba-748e-4956-b60d-fc0c552148f5@kernel.org>
 <ayJj2uBsgEmGMKYB@QCOM-aGQu4IUr3Y>
 <6cd551a6-080f-42f8-950f-19076a405585@kernel.org>
 <ayKA_1-zCMHNL8PP@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <ayKA_1-zCMHNL8PP@QCOM-aGQu4IUr3Y>

On Wed, Dec 16, 2026 at 08:15:59PM +0800, Shawn Guo wrote:
> On Wed, Dec 16, 2026 at 11:43:10AM +0100, Krzysztof Kozlowski wrote:
> > On 16/12/2026 11:11, Shawn Guo wrote:
> > > On Wed, Dec 16, 2026 at 09:34:28AM +0100, Krzysztof Kozlowski wrote:
> > >> On 11/12/2026 08:43, Shawn Guo wrote:
> > >>> +/dts-v1/;
> > >>> +/plugin/;
> > >>> +
> > >>> +&remoteproc_adsp {
> > >>> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> > >>> +};
> > >>> +
> > >>> +&remoteproc_cdsp0 {
> > >>> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> > >>> +};
> > >>> +
> > >>> +&remoteproc_cdsp1 {
> > >>> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> > >>> +};
> > >>
> > >> I don't understand what does this overlay represent.
> > > 
> > > To boot Linux at EL2 on SKU-AA (full version), we apply nord-el2.dtso
> > > to add SMMU mapping for those remoteprocs. To do the same boot on SKU-AD,
> > > we cannot apply this full version overlay but a reduced one with SMMU
> > > mapping for remoteprocs present on SKU-AD only.
> > > 
> > 
> > Ah, my bad, I missed the el2 suffix. It's obvious now, but then
> > follow-up, why can't we apply existing Nord overlay?
> 
> Because the existing overlay has fragments that target device nodes
> which have been deleted by SKU-AD DTSI, e.g. cdsp2/3.

Is there any particular reason for deleting the nodes, rather than just
disabling them?

Regards,
Bjorn

> So fdtoverlay
> fails to apply the overlay with FDT_ERR_NOTFOUND.
> 
>   Failed to apply 'arch/arm64/boot/dts/qcom/nord-el2.dtbo': FDT_ERR_NOTFOUND
> 
> Shawn
