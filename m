Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428840;
	b=GTZvtf7fGpNNmWA+uvC8Lrzy+TpRsoAT/0RUrj+E5TkfFMEKwrOXGl+MqBgmqb1wpULW
	 It7/R3uLTtEf2E4gooQTAlVfSoxir/R9nfZmFSw48ypVsimrMGLQCojMbF8Wd32galRrI
	 37YZRfxCsvCW/ULOLRISucLESpmDAZjE+iyK5oGlY1e5eakiLpEx12I6owZ7rUPOj1MuT
	 8V7V6DemzyhsJuJt1gj/WR6vhBCkiAPxuaKR+KDTrtSNobr4cw5mtHuwenVnQLvlwy2Ud
	 SPilS7od7Dt1v+gKAcOWaVqt0xRMQYNRfdeFnGGfb8JXdL+UbQAWbElpJK6jxi40sPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428840;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bxHANR0vN0VdcIbrg47GPiGEsqQ70g6K3WVNKEr/9Go=;
	b=1d3E/zI0DZzEty3O8B4iIk6NwDLHSoRiWP08Qx5czpj0Xr7CvbQLHmEPqS58nMrpkg5e
	 8b/8PD0SdY50tF5fwRuD/oi8sv1wBDPTlxcDtLRapeEOPzW0014XRXY3wLttkK7sm/76D
	 ZWih3GpKpC6mFOsovDmxM+NEOWpAkdHEHbZMhjIfpSdDuRJjtdFDHJwS0IjbOP81O+vvO
	 OBg/yWN+dyseyb1nYh0lwHZ4GycwUwDJ6TF/H9pWHudO4ZZTodWzmkiwsHjkmJSgMESb1
	 +WdirUNGzdxKAiYs/5TCv2KdHTDsGL/sX1PoYYkjCsyQw1SDs9mHipXb1i7TQgZniQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b="cHs//EbC";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C0laJMmy;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98C4606A336
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E98C4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=cHs//EbC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C0laJMmy
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0EC0A1400167
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 19:00:38 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 19:00:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796428837; x=1796515237; bh=bxHANR0vN0
	VdcIbrg47GPiGEsqQ70g6K3WVNKEr/9Go=; b=cHs//EbCIrpyF3xpCumudLWU1o
	otaK7kVwLoH63Hd4hxFHOLmZgbvcFgBTjMKuId6AUuchmGsBSLVVdjNfF6XF63wm
	DUjwUY1Dqa2mBhmwOrdOSQpkXdCOojRoh48uNB+xLqJ2d+RCwKNFC1Xvysp+vafx
	eYvIpxMdqoRy9iuxUBPPf1tij5Uv4AF4/3szQRDbO3xI57+H1xX+Pof7inp7lkKA
	NAjYNIxJt/Uf8+STDp3mJGGhlczvqqs4i6sUK6+v55kItFPbmW6aAzk1WPnROXyh
	xLCzpJ7wTp+TiuHSI6x2a7edzeEDnH2IH4OWi5HeUNOMLgoKWeNcb0ktgokg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796428837; x=1796515237; bh=bxHANR0vN0VdcIbrg47GPiGEsqQ70g6K3WV
	NKEr/9Go=; b=C0laJMmyeeVAF7Oqs9AzOPfL6O+b1cFnsyITnsQnvqXetWmoqc+
	dX8bNgHF20vc60f7C77NeSzZPSpBpmZBOJNwvIUk/9r3O3hUMZsl2ZlWWebxqsj0
	lwiyHc/3GsjTBg7pCOaFn8Ft7CaE4R6sOsGclgaoUgXjBSvaPyiT6yuYxF2A4+d8
	EVmKNpkEghWJYF0XBaEok4tqS/aGDxHOz+0Q108aJyUaeniHWNPvYp8YmJpDw5f4
	AUFFoy2W/dl3VfKa1Tid6Dm7uoSdg1fJxVwBjAFl2Ddn2IkbnjygIWLaZWNdrsg8
	yWhbsNjVZsfpGroXHqDM0Q5rdlQwzK094WQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796428837; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:DPuzo3JtCj4SZSTyBFooPc2oA3m/idG7DLGQgEHhVlfU7FU
	9H0pd4Mw3Ct/HIjvT45qchmf89KYNfyvy+EtOfMhWNvrWUUH6vq4zCQmbl9EtG1n
	lsDxVaamVTUboR+SeWvjEOFLKlSumpvUr15Syw1abBbLAQhYK7fTDY9xr6D8v3Ey
	/lVxKkAg5zL78IfVF/O05lxfDwpKaGhG4Ao+9DGsaPOVer2rlO3nMtxhjvB6rKoW
	/N7NOJjN+T9BjOBj0KcQWIbOUvf7LM05dcV6m/4FS6cyK0YrQXky0NveBBayE51M
	ERtz+tynE+uV4hFyZZnZeUbzoBel9GLL1OVZncA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:37monzJZLTCRnvC7NQMvTK+qSz8qxI3eWJlg1JCs9LM=:ObOfYD9ph1pVNVNaBV0hzEdkNh8NWIuq4j0yvuGnr5E=;
X-ME-Sender: <xms:JVQTa0b2rUjqV-wDw7U8QVgPb1WFjddtniUoCfLBxgmmc9p0L1s70A>
    <xme:JVQTa-3jQxXVfWGL3Ae0_HqQyppEfRvJ3QAaot8MWik630CUp2PbRPULt6WxBpOa-
    CkGDLcSdJfhAwHiFAOLhCKKhdbmkWQadosp3i7RCINsMYxyIj0>
X-ME-Received: <xmr:JVQTawD_VUUIK8W6mKo29qxC8yhiP3f7HZqjkF-FT9kVDDcq26EVNVvED3Hh>
X-ME-Proxy-Cause: dmFkZTGWZCPJkt9gP9jqiu81x+Po3OeaN7ScDrNu7+Q8F0J9KUfrLVUuDpGzT8rFBkkJDv
    S+A+iwmfBfVkGVnxEP9L9ym/XTentUYEMlg5B7M6juafM3dQ/STB29yuIstuAkpUh15yTV
    agv9SciNUZfOgSTeRqFUX234CbiN4lvGX7NDBt8sNLop2WXx7RxpUF/jfy5/K93xaRXcNC
    NsQl/1z/eKFZjtAHw84RD/vS70Cg8c9NUYfenJKgM1H9pn3oLgYEUWpUcrRe3F/CEaTPmP
    ztBOvwQ+oURXRPMh/cBa+CBsNZ85wz+tQvSPBRcxDP2Jk2c9cNxNYF+DCBuXbRSwv3wUnf
    34o2Y1V656hYKGn+thGsHSnYSwCERsZw1jhODykM5AB3hrqajcjOxXoI4E3ol0FT5g0w13
    A71jc3AmgEQoN8NhZwcpYM1H5liQ0Z09lhN4oQgE+jNCZXMXoYx/CQ+crC1RvVSK+d6tPh
    m60f+B7A02Zx2UMsbgmz3aVVMShyAKMzKNsHRytUXb1JeYRe7gM2m7GVf+HzOcj6ARMZuv
    wvr4zhQm4ZxJHbR1j3vGm/3cDGRxAeyy2C8cqFjAdQVe3Qza3KUKWpoz4UJwAz3+fb7H8L
    VT7DVVhFD7C0olBSHvmlR6vffyKk1HFWl0CTUabFxqa2Lf+lkrc1SFsY1LHA
X-ME-Proxy: <xmx:JVQTay8GYhCuqgcmHhBl7TTQgKIT8o6Wd5XuDjM5LJonlceGDj2I2g>
    <xmx:JVQTazVMguGHytOMfWO242rK9wmdx1c_I5x7YsrstayxTpV4zjYekQ>
    <xmx:JVQTazLgX6IIFljZe95pXMh5pIs0t-yeUbIyyPhx7wKXUmzxsrCJdw>
    <xmx:JVQTa_BrAmtNylj3fhm65k89wypgSxow-BSO8hs5d8QZjD3Aca3SPg>
    <xmx:JVQTaw5LEzJaMtRTcau29tAGS5x0VU_H9kvMwKy4mOs8f8cYW_Y5SL3A>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 19:00:36 -0500 (EST)
Date: Sat, 5 Dec 2026 09:00:34 +0900
From: Greg KH <greg@kroah.com>
To: Mark Brown <broonie@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: Re: linux-next: manual merge of the char-misc tree with the
 char-misc.current tree
Message-ID: <2026120525-underdog-arrest-56ae@gregkh>
References: <axLkdm9ApyCL0Rfd@sirena.org.uk>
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
In-Reply-To: <axLkdm9ApyCL0Rfd@sirena.org.uk>

On Fri, Dec 04, 2026 at 04:04:06PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the char-misc tree got a conflict in:
> 
>   drivers/nvmem/core.c
> 
> between commit:
> 
>   cd6984bf99b34 ("nvmem: exclude disconnected providers from callback admission")
> 
> from the char-misc.current tree and commit:
> 
>   ed86af5dba81f ("nvmem: don't use devres in subsystem code")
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
> diff --cc drivers/nvmem/core.c
> index fe9b8a3a5ea02,cce0348650852..0000000000000
> --- a/drivers/nvmem/core.c
> +++ b/drivers/nvmem/core.c
> @@@ -1115,6 -1113,8 +1143,7 @@@ void nvmem_unregister(struct nvmem_devi
>   
>   	nvmem_sysfs_remove_compat(nvmem);
>   	nvmem_destroy_layout(nvmem);
> + 	nvmem_sysfs_remove_cells(nvmem);
>  -	kfree(ops);
>   
>   	device_unregister(&nvmem->dev);
>   }

thanks for the heads up!
