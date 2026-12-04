Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398164;
	b=o5hYwG6vDQ8NKA4a2O6TtaTY5P3tHpTb/tC6KnAxTYT6l9UBHDgrfanPf+T1opuSMfTd
	 0eZBT026XzrfEInYXXwZqUT3SVPkl0RxBG0pTPbTGnlEhiCCAJ2vKtKIjmrh/ZEc9oneT
	 mLfdZgtgMA6tJX71jkQA2jXIVUPN79taqTMfNYolEnQ3DXT/fOf4/+de6/sxliaJSZnvx
	 +iqCAdOzvHX+e69K4o43YiecRzEBNmHcvGuXbFSa4SoJ80otWFyGkmRqdWQ1yzHURKSUS
	 O761CW/tn/+5yn/w8xGgD66bsYFEAHn6hdKVhOxc3JnIcO+DgkraAZbzk7I5mQglIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398164;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=a7uxaNWy+eOP2ip/k35DvpPmovY252MxGfku3elxnSI=;
	b=SNM9lfqQ2l/EAgdIkElTK6sWYluRCd/1JTDY6CA285cHJsMzki+5hmKxIlifCm8KZuG9
	 kO4338RGlYephx6Hr3g9ZFxNxJ1Xwveu53qqOHxrppfaEyaBBVuD7+OA0HqbHl8O8XN8a
	 lKVzjMzunKmVhFDlQIM1WFHgqhbHW1sHGVpney5k24lQlORxppiHOezgwV9rAXD9IV8TG
	 LYRndv1akrWgI5zriC4QDn2eWBaLBc8c7OoAQgWyPhP8FobWULvED5iodc8H+gHZdYx9C
	 3I34RJLKuPwRuUD7iYlHRpjJ2/FBhiAntfnuNNYDsDrE67mBN+B16zm23pCnakdTT9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=f2P6zHz2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FA6d1V5B;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D7C606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D7C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=f2P6zHz2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FA6d1V5B
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A54317A0150
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:29:23 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 10:29:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796398153;
	 x=1796484553; bh=a7uxaNWy+eOP2ip/k35DvpPmovY252MxGfku3elxnSI=; b=
	f2P6zHz2Ff93DAJfJMdqAxJVNTYmCB798I+M+Yq6MydhzTr7jskpkQbLW02KiGfv
	jLzdq+Bb8lElP5Mj80xoHLWCILWMYdUuTw1lt/H1FDyTSsVrqXFk+3j3sckEDT4r
	5EwTpnu1A9obKAV7PPnHGb+xwQ6UCgURN0X7xdQObY8ZY1y55+HD2w5XsT6MhOCd
	dvVhi3R6wzs4ewxU/qLOAu+ndzT2/HMNKPfkAV3zU92jBopoccUoauN4imw9lIKT
	mDmnbSsIddB9yzcki07/2FOCpa3CW2lOBXm18NOxTWSHZcJ2z8BI4JOdgx3Fv263
	ejcegBiDqJpcDaMcdwlSKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796398153; x=
	1796484553; bh=a7uxaNWy+eOP2ip/k35DvpPmovY252MxGfku3elxnSI=; b=F
	A6d1V5BkCLSUd4mHFyW5XXO/SbQBuna0Hfier51Q++AzEL6Rp1/tWocA5371ZqJQ
	yshl0rVD+2MtCGm4T7Mcn4oYR/3n99bF3Gbnmq8LxF4n3VuBmXyPsQ8iZRrJy6fa
	PlctLy9i+1dhTlMZ231IaViEph+H6NwXw86kXmBf4ISH9RqMeXB5MLHqbbmFU7Qx
	G499dXgFudBermJc5Rr91nhxVrqTYjvheK7fT2qYYsEXFHs+svpCnON0j3ipTnM+
	fnPNIGnDec2iP1B3UgNZCb43piNyDmo8+7i0h6LgacuiuIawx7YKWkyEb3aHjZ4c
	3WJ0z16SpwbiYWiWiHXNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796398153; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:pxwxtD+uW5o60yd8SOYsCBWbAokyDcAGJlOKUo+YMrFNaOa
	F7i2J4drsJdY+QzPYRvBN3fpLXwfPKwfA/wilBT/vTohd6boiNvkkluHqvZNBjJ8
	YavUBWsrs5Ah5FBdwcJKG1n98oAqhMUZiaa/63VSfYlXz7sdHz4aNomJFU44Dwxz
	nh5V5Dcs7t23vTly/uC2jdDBBU21gbfB2E0kJWhaMk6Km9hlwAo+fWcQJ9eLUWw0
	a7gWpNibiJDNJRwEXp+Qrs/9TZKPfOQivYZCPYBe5k5D1+QYlpi/dMRX2C6S9RkH
	W6oPuM1oLem0fhAf0lwqTvNAEgX/pA01zSYXRcA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m8yOqn6whhiwuffxuO9252Jdl+Rc+/GFJIvJLXC3pcM=:qrRIUelZv5JjtcBLGC2Av5g31T44+JmXs0FVqH6tM+8=;
X-ME-Sender: <xms:RNwSa_8qWhapkZHSZXz242BFJM6ZTqKXKxjb-MhajhNrnTh9VjVzlw>
    <xme:RNwSa2g8qCdhp5SVbsJouqvJUcM3QDczgvSTw29dTISt-_dkcO64Rv3wKktr3jSvH
    3HR-3h8y-C_VlMSMZReJPfXSxl_NhQ2x3bhmogvApijyWD4gMcVK-O7>
X-ME-Proxy-Cause: dmFkZTG4Aalr/FPjehTOrA/JJ05kUizlbZrUTttsjtyycusOWozqUaSUwDyc2kayHOMAYo
    gtYmF1mVelH6GVL7qeS+HGR/QH9x5AueCOdEuhIXQCpcfbfs1Jfdj/D1r61nfBSc3MXYql
    gT7YU2cPAjHtKpCc+sg+73o+WPdFCyJH7bkQP6yfUI0uUTz6wxpskWEvAxhEPjdVUiNcDw
    7nZNIwvNN3hU/qiq6xZJoWsoGPeuwI7gLcqMWENCXDC6nbqb8thuWbshyxxmQXkwa46R1h
    I4Z7fpRzJgFyCpdgi72TlTd2cINyo/FvEB+nXI1s2enDfN7OPB+tT8YdwC2iu1YBHR+SLq
    3HOvlpIQO+zi+7b6LeK5I4ljGgkTVvGK+R7GWUFXAZz0ha+Z2Axytf8kdKqNNmzLjfge2D
    2NtCAn+VgdsegQHEpZuB0FDKmjvx2pfQQjDvbOiDKqh4D5tdSxTDqYJxPW2hUdZpv9QFS0
    16+hEJcF7ry3BiUNVim0O/NJsysytDkw4JorXDftdrT/H79ZW8OYB/mlWYbtKqpfhavDhf
    QocPVv9ClPmNk3ndGgirtrCb1txWNWPG89XcCq+P/zdRicvGiXELV9TLUXM8/lDYZfE7iC
    bI3c4pvO3TWD1BexDAI4Fl4ImE6NGK4U2GNytEcnbjct4JAmclGW2CHSLmdQ
X-ME-Proxy: <xmx:RtwSa-0ftArz2qwPkWQ41HjhwD1bVvjelF8wlK2XcVR2UJUHZxmsaw>
    <xmx:RtwSa7xegnqYtJGgjPEBOl8u84DNiZmsxOqbKrlc93di9fdzUS1lnQ>
    <xmx:RtwSa9jwrrQfJQRw5qcIWa8p5Mn0LGWzfydioiaYoaat988A0X28ng>
    <xmx:RtwSa6w3Jw9GoNvAgp8gEZLdbBJOLMMO5xM0AjHYHBMj_PZPepuRMw>
    <xmx:SdwSa2ow2U525wpQojIsZKUuA0XeLy87s1bjJD-2szJoBeWjdKtK2BHi>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 257E732A0099; Fri,  4 Dec 2026 10:29:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIl51u1AkR0c
Date: Fri, 04 Dec 2026 16:28:27 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Sven Schnelle" <svens@linux.ibm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Joerg Roedel" <joro@8bytes.org>,
 "Will Deacon" <will@kernel.org>
Cc: "Robin Murphy" <robin.murphy@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Hendrik Brueckner" <brueckner@linux.ibm.com>,
 "Ulrich Weigand" <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
Message-Id: <bd827cbb-534a-4c5a-b4da-d6e126510700@app.fastmail.com>
In-Reply-To: <20261204144529.960326-4-svens@linux.ibm.com>
References: <20261204144529.960326-1-svens@linux.ibm.com>
 <20261204144529.960326-4-svens@linux.ibm.com>
Subject: Re: [PATCH 3/3] drivers: firmware: add ARM on s390 accelerator driver
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 15:45, Sven Schnelle wrote:
> s390 support for ARM guests supports hardware acceleration for
> crypto and other functions. This is implemented by providing a special
> memory region that can be accessed via st64bv0. To allow userspace to
> utilize this functionality, add a driver to map the accelerator memory
> region into the userspace process. Note that the misc device files
> are created with permission 0666 so all userspace processes can use
> the driver without additional configuration.
>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>

Hi Sven,

I noticed a few details:

> +config PLATFORM_ACCEL
> +	tristate "Acceleration driver for arm64"
> +	depends on ARM64
> +	select IOMMU_SVA

CONFIG_IOMMU_SVA depends on CONFIG_IOMMU_SUPPORT, so you need to
make this

      depends on IOMMU_SUPPORT

Ideally it would also be 'depends on ARM64 || COMPILE_TEST' to
give it build test coverage on other architectures, but only
if you can easily make it compile portably.

> +static int platform_accel_mmap(struct file *filep, struct 
> vm_area_struct *vma)

Lorenzo has been going through device drivers to convert the .mmap()
callback to .mmap_prepare(), see https://lore.kernel.org/all/?q=mmap_prepare
for recent patches. It's probably best to do the same thing here.

> +static int platform_accel_probe(struct platform_device *pdev)
> +{
> +	struct platform_accel *dev;
> +	int err;
> +
> +	if (!system_supports_ls64_accdata())
> +		return -ENODEV;

I think the system_supports_ls64_accdata() call is the only compile time
dependency on my "arm64: dynamically enable st64bv0 for SVA" patch,  but it's
not actually a runtime dependency as the hypervisor platform should
only provide the device if it can be used, and the failure mode should
still be fine, as userspace should probably check the hwcap as well.

If you take out this call or open-code the check for ARM64_HAS_LS64_ACCDATA,
the series can be merged independently through another tree.

> +      dev_info(&pdev->dev, "mmio at %pR\n", r);

I'd drop this from the production version, as working drivers are
supposed to be quiet.

> +#if IS_ENABLED(CONFIG_ACPI)
> +static const struct acpi_device_id platform_accel_acpi_match[] = {
> +	{ "IBM077A", (kernel_ulong_t)&platform_accel_dev_cpacf },
> +	{ "IBM077B", (kernel_ulong_t)&platform_accel_dev_dfltcc },
> +	{},
> +};
> +MODULE_DEVICE_TABLE(acpi, platform_accel_acpi_match);
> +#endif

No need for the #if check here

> +#if IS_ENABLED(CONFIG_ACPI)
> +		.acpi_match_table = ACPI_PTR(platform_accel_acpi_match),
> +#endif

or the ACPI_PTR() here, which just duplicates the #if check.
I would just always leave the .acpi_match_table entry and waste
a few bytes of .rodata in favor of readability.

      Arnd
