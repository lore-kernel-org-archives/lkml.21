Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=49.12.200.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543439;
	b=IJChvU6Wz4pmjqvxYEroJjMggSJLqhDb5VkKdvQAhTEEMgYQNwkS6/p+j60b1H3Gc0dD
	 G0Nr8GwNLglbR0mnkrDw1EPuOIcJOBmDCAYzyGQMLU4skOYVOpMVDHkDPp/whWGpVYTzw
	 xEnR8c9iY19Y/+/rqr5TLJVDTVX94ZMtv8m9NbRWgfqVx7VG+lWlqKbnfRsytA73GcZyQ
	 OVTtxEhaCrO6gwGwdroylz2/QHQkvdqD+9j6neYcqBKkgj8f/HgLbtm+DruKcN6agCHqI
	 NOR84aoH6oeZSFKndGrpRV8lBgB3gdNs4ZGbpfqwYXBEmGx6jmoA2TBH5LK+tpvnMhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543439;
	h=DMARC-Filter:Message-ID:DKIM-Signature:Date:MIME-Version:Subject:To:
	 Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Bar;
	bh=3TWhUFvmCAivhqDBERKCtFj+UdPs3r+x6z2QPswSBbQ=;
	b=VyHoSHE5wSd0cPU3pF0or28spfXYoO5ucTVojhKN8FwQ6OZvwERXKrhEvIfNsyoU05N3
	 HWqrStZUO0AJbYjvWI7/Dc3Mjp2absfNuyqdRBl5MuYS6xJbARIbquc13jCbGWt5BO86s
	 bF8MxntTq4MiPcSst9WouyuZY2NLiFrXQ4XNUh9WHv269MN+ZusLGADupS9NlmMO0GY8I
	 DOhU/c09ndmUkpnU1fKkKJbW8o5zXc1Q4uiXIUugLUmUIBp18lw5zfKgJP8zung4ZYoNi
	 rx3VWoGFeCDXkRddfaG2y6I5PkVsz5gFF/hDjHH6sr3dFdW5l4gUT12VmcRfUTOtMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rondom.de;
	spf=pass smtp.mailfrom=rondom.de;
	dkim=pass header.d=rondom.de header.i=@rondom.de header.a=rsa-sha256 header.s=dkim header.b=cbCB2hlR;
	arc=none smtp.remote-ip=49.12.200.44
Received: from non.nonmodosedetiam.net (non.nonmodosedetiam.net [49.12.200.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE2D606A323;
	Thu, 17 Dec 2026 21:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE2D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rondom.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rondom.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rondom.de header.i=@rondom.de header.a=rsa-sha256 header.s=dkim header.b=cbCB2hlR
Message-ID: <02ae1a4c-5414-40d1-a134-50c2a30782e6@rondom.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rondom.de; s=dkim;
	t=1797543429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3TWhUFvmCAivhqDBERKCtFj+UdPs3r+x6z2QPswSBbQ=;
	b=cbCB2hlRcM+xPr2w+PVcNk+yzvUiqX0WfHE0PCvexS1uvbTFitzMP6xe0v3Gdc2GvhJ3mT
	/bCDjeaqjU2/pbhYEAvmHku+bvdi4yk8zeyAjqU7Raznw6Q9HOz91+Hsq0pBordairisoW
	EdH/u9lovxOU7a+iGNlGkXIdRP31b2tl5HY5QcTetN/2JEs8ZXLZhd4sGiCwL3+Ykp+b9J
	HNMc+eSDdB/pSq11Q5Lp+leJk/UnUZkui6K5FtOL19xzQU8N/kMOnsubGlVhLwkY62ioW1
	f3CJaNJvQjgKTcakUblAnK6eD77Ju1O0W2ceA8aobDk07PsnLLiG/xPXKDuZ9w==
Authentication-Results: non.nonmodosedetiam.net;
	auth=pass smtp.mailfrom=rondom@rondom.de
Date: Thu, 17 Dec 2026 22:37:03 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v4 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>, linux-arm-kernel@lists.infradead.org,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>,
 Russell King <linux@armlinux.org.uk>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261212125311.1494299-1-wafgo01@gmail.com>
 <20261212125311.1494299-4-wafgo01@gmail.com>
Content-Language: en-US
From: Andreas Gnau <rondom@rondom.de>
In-Reply-To: <20261212125311.1494299-4-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spamd-Bar: -

On 12/12/2026 13:53, Wadim Mueller wrote:
> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
> 
> Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
> layout). The base MAC address in the CFE NVRAM is described as an NVMEM
> cell for the Ethernet controller, which will be added together with its
> binding.
> 
> CFE loads and starts the PMC firmware at 0x4000000, so this memory is
> reserved.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
> <snip>
> diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> new file mode 100644
> index 000000000000..329b79bbcb1c
> --- /dev/null
> +++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
> @@ -0,0 +1,150 @@
> +// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +/*
> + * ASUS RT-AX56U (BCM6755, BCM47622 family)
> + *
> + * Author: Wadim Mueller <wafgo01@gmail.com>
> + *
> + * Stock CFE has no PSCI, so the SoC uses brcm,bca-smp for the secondary CPUs.
> + */
> +
> +/dts-v1/;
> +
> +#include "bcm47622.dtsi"
> +
> +/ {
> +	model = "ASUS RT-AX56U";
> +	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca";
> +
Not sure what others think, but given that you followed Williams 
suggestion, wouldn't the following compatible represent things more 
accurately:

     "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622", "brcm,bcmbca"
?

 > <snip>
