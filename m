Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345706;
	b=sDx3HiI8epxHtQAvdN0R6ESrqaDGeEPFqPhDWJ7zhF9JtSTkueCELAqGoCbXO7rJt6sN
	 ZPYfUMzK4gmupEPTYLfBUXG8iqhtTfnLM1X1/k1BjbY7kcw2914c+rmgh4v5vKeKr9lCT
	 HHchC6Vcail+ZOSira5u9xaqGaWyeSbQNEq8rGIBTfR+Eisd07nThXaxhYYuRSnmkmlL7
	 +e2v9euDHRqooAAikpLCN9opNWlYRfdfSk76rF79y4oAzu6EYlRFvQhsvxzFp3Uif7bpk
	 4g5A+N+3NtrcRXDd08Cjc+Os3IB2nV39SJIVwL5BtdKKSJkhs10oCN09NZgDh+tSNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345706;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Xr69791lYzoMS4VJ+ShfRVip0riXvgsuRCRyUh50KoY=;
	b=XTvUKH2CITKi3R5C927gJ2d2bF/uPjWzkqWEXeo04sqh6EmF1fLcMYffyProiuKTgSuh
	 lENaBJxu85+fqMQ4YkGRZvUJAQu9lzL3PRa0Pogzkx8TlA5LA/qNKpguj/8ey84bVc2gv
	 kXTIAXX1jnon16JXV7IMbRBLactWBq7yn2bRCcQCJsqlq6PUsCP/sQuNFcV8pHWlgcG4y
	 2dcJQJfd0xRY0wN/6pUwCtVm/yGoMM7kDyvBB7sL1HQjTHTEbGzLJDDw1sCMBQaBid4QT
	 qVOHL/wx2eeDqsKJtMU4WqgC4HtzTi3yQTRW2SzAr15JdZTWwHZr5Ln9entNL7YyZXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ayiLswFV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v0BEDyUD;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE10606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ayiLswFV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v0BEDyUD
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 7D02B1D00063
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:41:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 15 Dec 2026 09:41:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797345703; x=1797432103; bh=Xr69791lYz
	oMS4VJ+ShfRVip0riXvgsuRCRyUh50KoY=; b=ayiLswFVKeopAoeYbuVQ8t2Ado
	we6Kg4fb6TiUo4t/an94fM27OhhRiupPOYFrrNNjknKGsAGbzC4wA9eI9TKicLkY
	npZ9/D2Oj+b7H019rDTNoj272jH3dOlJWLF0GE2Bwh3QgR1oY0bzGaaJtX+h87PM
	kLDdkhOlzryX3ECVevlcjK54oZKkCtyIIG9m9S2IDIbFcZLz3GNKhSJVWfZFAYJP
	I5YIGSnvBSmizNNR7SPuIi3R7V6pFG5Gj1IL4S0fzOPMvblFijKwAeKCxa68oAJJ
	+cUvoZeyDLE63kTA1pIznzIHBlM6wWwEjnEqqcZ3E/qbUYft94C8tZPJaVpg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797345703; x=1797432103; bh=Xr69791lYzoMS4VJ+ShfRVip0riXvgsuRCR
	yUh50KoY=; b=v0BEDyUDZBdc2WIP1IDs3jFyPqvlKSTN9F64YNl2UhWjXj6Ehno
	ZmPeis0NB40wwrb70ruZgBv4tpTTrI+7ulsBIgCFTgUZKh3tWyYtPsbTrCx5yoNs
	hnhLRvZa/EtCctj/8WMrc7UcFv/URlFd3l/yBMThg/zjbaKUzsWxHz/1tSIBOAfa
	/cmVg7jDfiZQAORT7G8HvAZkdLZ7qpZ5ikuaydapBSjEDQipoolmBYOXWDFgwedw
	1G7scx9f8L6fu92gKLaFiIAfjQRTSgFNr5JApdOkE369MXqbopZhFQvvbuyLAXcv
	kcXi3FGo+bluBaiW9FqI4J6KM4lp1D5hSEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797345703; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:msUiKikb+b0lu3YiLMwa1kukBaqikBVbYlDpYLWZbqo8KwK
	kZGvKG4+V+CXI1zYvhm2Z4Sqvp231o7K0KnFf1jZwwiX8hp202hzCt91wC8EhzgZ
	D6JBkdLd8+WVzs/VkB60lbauF7lehwnXoA7F5LMS0yBleHQ8IkFpdQbexLpXBbFI
	po8MV9PBAIq4SCYazlqqbPLHoFDkwpS5Y2FgvFknAd2hOWyopa+ACBkw2Na4G5+q
	COuamO5+X3f/A1el+dQ9lSWWIOoDQox//tcA9iqqEmHp3dW0EHjMi/1vrrA+UNBm
	+qL1hNfaykeWFQ52KfwqtP5AejUwNsrBfuC80zA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Uj9bXL/n2Sdz8sYWZmxknTdoktKdz4VRFhplmlJ0/68=:uvWgBEjHPZxBJHkYiBGmvPxmKsHg7GuHKAFTR1eXcp8=;
X-ME-Sender: <xms:p1Eha-ynsGdVYBYbnulMtS3z9gOvpS0PGUF4E5nXF9dyMVoz-Q5nGg>
    <xme:p1Eha4zFKzJA9427dkMPDC7FV2IrF81oQyiM8hMGjrWN90C0ap_-7ZZezbchRCXTX
    58ec584-iT1fbl6xhmvqqP9rayzx6HojoNSclBd6E1W7Df_lDw>
X-ME-Received: <xmr:p1Eha3IAK6uRNTcKKMj94zZTQdTPYKww9KPeKj8EtwmJJiZl1xOVK9YZS97LRy2u-CJAOPRb-UaWajU15f5o69y1>
X-ME-Proxy-Cause: dmFkZTEJuPZ1PNHJl3md2chPlE7hPHCiVjUK43n1cAF5TskF+UlasBjZNljUFTUgPp5RmM
    R4Bgr3AXDf6hfJCU7Cg1EFLpAJFrSU10uUHZtO0AL5RnarrR3J3rHHhJt98DR1r6oSr2h3
    oskcwTZmNuq7CAKkhf6GeoicPquFD21XEc2SXq2A25wG5+mhEWj8b1AmyyifLJnUmsnUKP
    3ITMkitqNDfn+81FBhozYlLBrPSlo7XuvE5xwsyjg8+x45sr4TNaVdXE7IhFQh904vcaFE
    vQIfSR/DJSYMpDVcPqLp70mYFXcL2IglG3ZFUCJy2jMNY5mL8hxD7iHoLOBEdSwWQkbxeE
    HNfxBq9m6XEIRcqbntJpkU7J0qY3bx03zCvkKxhATUlj7HiyleDHyb566CtkNs2QL0F5bb
    JKhcsi2a3FGKsBMgq1dhbBJ0AXNlLvvoPdmb22z9D2LNIcF8KCfHlgnRinxdIJ8xMW+hcj
    44mOSYl7jGfZuR1Grjed+0K3dtgeW/tiLwTv4qNf4B0//0/s/U0rWeh7h17LP0qSRO9pF3
    0KkTdZOtPfcnXmv72o4kgAyAf6Nw2YIu/4Z/dQpNtF/SlkDB+LTt2ZoK2YEaCeNtPkfwU6
    9u15M68AppqfTH279N2blpkaWyExbLOWh8liqPAFhibwEmiTUPTE47d1kbig
X-ME-Proxy: <xmx:p1Eha0joM5qDSAfwciuUAwWnZUHrspvEw4jD1K8kgi_KRPKGCPWeeQ>
    <xmx:p1Eha4PUKa26ls8Wa3Qdnf6FvULHkIBmo6OOgt3B9MoJe0ErwqCquQ>
    <xmx:p1Eha_6ruQ4SJU6Vtw2I3ywaHDSnIQlMEQnyUX9AXXPdNB-Xr4sHLA>
    <xmx:p1Eha_l0acatw0Jflgi_HK0wDexYiypXtC_dVM_DL1tAOvECkjk6sg>
    <xmx:p1EhayJKBU5EWr7-_4NPkrHMQ64360pNLmCa57FjchyWW0pt7a5_WviS>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 09:41:42 -0500 (EST)
Date: Tue, 15 Dec 2026 15:29:16 +0100
From: Greg KH <greg@kroah.com>
To: Mark Brown <broonie@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Dinh Nguyen <dinguyen@kernel.org>,
	Hang Suan Wang <hang.suan.wang@altera.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: Re: linux-next: manual merge of the char-misc tree with the scmi tree
Message-ID: <2026121508-cruelly-chariot-1330@gregkh>
References: <ayFKZwM0qZipfsL2@sirena.org.uk>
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
In-Reply-To: <ayFKZwM0qZipfsL2@sirena.org.uk>

On Tue, Dec 15, 2026 at 02:10:47PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the char-misc tree got a conflict in:
> 
>   drivers/firmware/Makefile
> 
> between commit:
> 
>   49c49ca0c4d02 ("firmware: arm: Group interface drivers under arm/")
> 
> from the scmi tree and commit:
> 
>   582960514c4db ("firmware: socfpga-fcs: add Altera SoCFPGA FCS driver with SDOS feature")
> 
> from the char-misc tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> diff --cc drivers/firmware/Makefile
> index 926855c83f3f5,d52cb48c9f386..0000000000000
> --- a/drivers/firmware/Makefile
> +++ b/drivers/firmware/Makefile
> @@@ -2,6 -2,11 +2,8 @@@
>   #
>   # Makefile for the linux kernel.
>   #
> + obj-$(CONFIG_ALTERA_SOCFPGA_FCS) += altera-fcs.o
> + altera-fcs-y := socfpga-fcs.o socfpga-fcs-core.o
>  -obj-$(CONFIG_ARM_SCPI_PROTOCOL)	+= arm_scpi.o
>  -obj-$(CONFIG_ARM_SDE_INTERFACE)	+= arm_sdei.o
>  -obj-$(CONFIG_ARM_SDEI_NMI)	+= arm_sdei_nmi.o
>   obj-$(CONFIG_DMI)		+= dmi_scan.o
>   obj-$(CONFIG_DMI_SYSFS)		+= dmi-sysfs.o
>   obj-$(CONFIG_EDD)		+= edd.o



Looks good to me, thanks,

greg k-h
