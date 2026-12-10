Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904409;
	b=qx9cUjzAwIBvevmglQDdeOZ+QrFijBv+Z1v+SKRbWNId9Z5mY5KPN678fofpK4aqMF2C
	 SNGEnz0NO2NmCDVdjDaF91KMiDMFS7NFGyyDU+F1doFogjatEmC2k01JHHAwySjhjPko3
	 2hUf3X3n/CR50DhlTRnj8NYJBMuciZEtHZGs5hG8YKQLwE1hYTCfmt2ORX0JSjzKhXMoO
	 JzULhUEDNlVEt1revTL7E29bVyWzg2QuVHph0Vn1Y0NzbCmykPAjaEempYDb7xuQ19m9w
	 u57sPjXqz5aKgS+iH0TvP+xjZnX06IRJAvz/FC6jbi1uRqQMPlAYK0jLEJHVhrNrNFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
	b=DxsuZyFyHKeGms0bkS3OtZ9Idy0gbiY7RzBn25J7FC8GToAYsKRBX6Ns91UFr4VqqOiU
	 2344W1tc5OSYnCe/vPZm69RrQQzViFktV7eGF+hFqpNHAcRt+kdyjfJiVpucwHv/lv3WW
	 IJta2IaP89MEedxEBqh3ojeiEQD0UnaYj6GwG26955rnacYGJZ9yWb++B/KYC7ZuFOXXa
	 AF7oeaSHyrmfNkF6+xOs7blsHo442pC35gVfF589s0IKswi0+6nNSYkMIKp0YXBWkHyYl
	 hydENtezz/4sQn+Z0R36I+AaBfqx7GIKVe/tZXqj2mTZo2wBJkyBzi2nnVL1RXTbYvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8pDlIwJ;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAD3606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8pDlIwJ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so231153b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904408; x=1797509208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=M8pDlIwJlB0eMEwJ5+uqpRqzqj3dGiEgPSVGZMPkt0ixNgYErBCHT91xLkpP5sf07v
         dxBG1xbDCElIE7pq5ICEjVniwTrueXu9RZVQpnrBBnaPgTvpYVce2Wiox2/+7lQ9On1Y
         QFgLLA+L6F7WW9C7XnY9hnJtLrcuEuUHqetePDaB4ee9NtIFZkZWPXjSvSGXabvEMUOi
         E4KuZqey2ZOke630ilnUF0TJW18kcm9aSbyDOFww4dh43rc5exnZxs7YeZElnk4W+ujY
         Knv50Qtx37BpX0NrU4PTGY4MceXXsyS7Uupatdv/21RJhtHAUy91tpTWbd1BqiNIMsBX
         vgow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904408; x=1797509208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=VS5fJXDYZj0eviofiLgbLy5QWE3dZUQyoNDR5M9rI/WU75EfVhpozfiYOxmeLpEWBD
         So59yA5D+7g4UTk/HO9GHTmdjpFJU3ND1KNQnPihwBt3hXKMPcmDJpNEPRMvA7glJLXT
         w3tQTDfSZxLRVOhzz6+KyFI6IoFtRNAi8kl5G9iTi4cK0rSxGR/vCISzORMqXlQ3BUfE
         FCtL2Vh0p0NU6rHAWIldGQPkETT4hZuIdiSZqXViyn9elNmyW+JWV74ykW21KWxGdWJt
         jaXE3TQzWNA79nJ8+pmoij+aGbL+MdIon9a4+rAI4fUKIfb8yFLsIeM/H7qREbRM6lk2
         92zA==
X-Forwarded-Encrypted: i=1; AL+hErHtbo367fds0T52W6DV5WXK15JwWZgdSp++0RaV8EpK28frFrfASbVdDb/bY+kaDXQI2gNyjlFXKNvwAsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzs7TghS4VO8kbXPglOYGVoF7T9k/y40n6ZZA4pLQhO3pV0dvP
	LZrN1JJFw/vLubQnXGsDF5edbkg8Nal5i9P3eEV3oUR6wqO+89vIuAm8
X-Gm-Gg: AZFdTZdqoiSlDZFpbsPDlw0ql46ctkzzU+Qtt/tNMJAF3VKGwchEIpM/TS6UcwxRshm
	GrnRrVyzRSf/7P7X9+xwUojMr207oB47cnJ5sMh2/uavEuZ9OzQHKEP14lsWtjDDK6MwErTmvdi
	wdDsiNEugO4MaXbvraDXDoDFJMDhg3oyXCecKk80X5ogzROhDI3XIqCIHOXcrGHBWdQOtqHKOts
	5z5VfyRO4bCey9Op4L1WSGhJiIPBjI/3Gu3TNZfWU8fR1N/F79mIPZm4Z7AHfelKG7yjor5OXPC
	k1H+MBSqHwmumQtSdyKJMLt5GRSNHkqLG8rrvUUDGtlTwUAFDIf/mmf0M5gwt2ZJZxBI2HdWgGd
	BwgwhNbfoZStcC/c+k3esQ8xPyrFMmhns4IazDn2IgZeM18+aVaKNoSrMdcxDxqrIu1rT0obRUp
	ys4VuOXGaC0Enx+rINY+Q/aBhwuZhM49oveC+CjJPvftstNysPF8TDFLwxvPlcaXmSr7QtwZJce
	gQQTBZ/6Q/E7AHz9Q1czBGNApl9ZbrI8saivQQ+o2eHUhN05cx7GVTd2cxU3v/YA7j6e+zQS8Q0
	qdh4azV7glbjJFIFKQTAoefo5ipobMZlRnregAleAKwOyBZSxzYMwE2DXy1HmxiP2qb2b0HnnfW
	Qa7MraI5AFkaxYLT/9H8Qcm3RKplQxbWFA+xuMnhPYE3mzfb+4Gmo
X-Received: by 2002:a05:6a00:2ea7:b0:8e3:8df6:2d86 with SMTP id d2e1a72fcca58-8e4fb4c04e0mr6372036b3a.6.1796904408129;
        Thu, 10 Dec 2026 04:06:48 -0800 (PST)
Received: from [192.168.10.194] (M014010134098.v4.enabler.ne.jp. [14.10.134.98])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm1832968b3a.17.2026.12.10.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:06:47 -0800 (PST)
Message-ID: <acd10066-fc1c-4095-838d-f31f5b74eb9e@gmail.com>
Date: Thu, 10 Dec 2026 21:06:42 +0900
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
Subject: Re: [PATCH RFC v3 10/13] mmc: sdhci-at550: add SiRF AT550
 programmed-I/O host driver
To: Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Arnd Bergmann <arnd@arndb.de>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
References: <20261127-at550-rfc-v1-v3-0-f2221008912b@gmail.com>
 <20261127-at550-rfc-v1-v3-10-f2221008912b@gmail.com>
 <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Language: en-US
From: Yogo Yoneda <yogo.0917.sabu@gmail.com>
In-Reply-To: <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Adrian,

thanks for the review.

On 03/12/2026 ..., Adrian Hunter wrote:
 >> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address 
equivalence. */
 >
 > What has it got to do with PCI?

Nothing, the comment was wrong. For v4 I've rewritten it to say only why
DMA is not used: I have not verified yet at which addresses the
controller sees system memory, so the driver uses PIO for now.

 >> +    .quirks2 = SDHCI_QUIRK2_NO_1_8_V,
 >
 > But you are already using "no-1-8-v" property

Right, sdhci_get_property() already turns that into
SDHCI_QUIRK2_NO_1_8_V. As whether the IO lines can do 1.8 V is a board
property, I've dropped the quirk from the driver and kept no-1-8-v in the
board devicetree.

Thanks,
Yuugo

On 2026/12/03 17:16, Adrian Hunter wrote:
> On 27/11/2026 12:13, Yuugo Yoneda via B4 Relay wrote:
>> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>>
>> Add a platform SDHCI host driver for the SiRF AT550 using programmed
>> I/O, as CPU-to-controller DMA address translation is not yet validated.
>>
>> Use sdhci_pltfm_init() with default platform ops and
>> sdhci_pltfm_remove(), leaving bus width, clock limits, and
>> card-discovery constraints to the device tree.
>>
>> Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>> ---
>>   MAINTAINERS                    |  1 +
>>   drivers/mmc/host/Kconfig       | 10 +++++++++
>>   drivers/mmc/host/Makefile      |  2 ++
>>   drivers/mmc/host/sdhci-at550.c | 50 ++++++++++++++++++++++++++++++++++++++++++
>>   4 files changed, 63 insertions(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 1164152dc..9d02a79a2 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -25858,6 +25858,7 @@ F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
>>   F:	drivers/clocksource/timer-at550.c
>>   F:	drivers/input/touchscreen/at550-ts.c
>>   F:	drivers/irqchip/irq-at550.c
>> +F:	drivers/mmc/host/sdhci-at550.c
>>   
>>   SIS 190 ETHERNET DRIVER
>>   M:	Francois Romieu <romieu@fr.zoreil.com>
>> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
>> index 79bfc425e..72e7c279a 100644
>> --- a/drivers/mmc/host/Kconfig
>> +++ b/drivers/mmc/host/Kconfig
>> @@ -1125,3 +1125,13 @@ config MMC_LITEX
>>   	  module will be called litex_mmc.
>>   
>>   	  If unsure, say N.
>> +
>> +config MMC_SDHCI_AT550
>> +	tristate "SiRF AT550 SDHCI host"
>> +	depends on MMC_SDHCI_PLTFM && OF
>> +	help
>> +	  Say Y to enable the AT550 removable SD host using programmed I/O.
>> +	  Firmware must configure the peripheral clock and pin multiplexing.
>> +	  DMA address translation is not supported by this initial driver.
>> +	  Card discovery and bus frequency are configured by the device tree.
>> +	  To build as a module, choose M; it will be called sdhci-at550.
>> diff --git a/drivers/mmc/host/Makefile b/drivers/mmc/host/Makefile
>> index fd043afab..6f7b0dd14 100644
>> --- a/drivers/mmc/host/Makefile
>> +++ b/drivers/mmc/host/Makefile
>> @@ -115,3 +115,5 @@ endif
>>   
>>   obj-$(CONFIG_MMC_SDHCI_XENON)	+= sdhci-xenon-driver.o
>>   sdhci-xenon-driver-y		+= sdhci-xenon.o sdhci-xenon-phy.o
>> +
>> +obj-$(CONFIG_MMC_SDHCI_AT550) += sdhci-at550.o
>> diff --git a/drivers/mmc/host/sdhci-at550.c b/drivers/mmc/host/sdhci-at550.c
>> new file mode 100644
>> index 000000000..c1f7399ad
>> --- /dev/null
>> +++ b/drivers/mmc/host/sdhci-at550.c
>> @@ -0,0 +1,50 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address equivalence. */
> What has it got to do with PCI?
>
>> +#include <linux/mmc/host.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +
>> +#include "sdhci-pltfm.h"
>> +
>> +static const struct sdhci_pltfm_data at550_sdhci_data = {
>> +	.quirks = SDHCI_QUIRK_BROKEN_DMA | SDHCI_QUIRK_BROKEN_ADMA,
>> +	.quirks2 = SDHCI_QUIRK2_NO_1_8_V,
> But you are already using "no-1-8-v" property
>
>> +};
>> +
>> +static int at550_sdhci_probe(struct platform_device *pdev)
>> +{
>> +	struct sdhci_host *host;
>> +	int ret;
>> +
>> +	host = sdhci_pltfm_init(pdev, &at550_sdhci_data, 0);
>> +	if (IS_ERR(host))
>> +		return PTR_ERR(host);
>> +
>> +	ret = mmc_of_parse(host->mmc);
>> +	if (ret)
>> +		return ret;
>> +
>> +	sdhci_get_property(pdev);
>> +
>> +	return sdhci_add_host(host);
>> +}
>> +
>> +static const struct of_device_id at550_sdhci_of_match[] = {
>> +	{ .compatible = "sirf,at550-sdhci" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(of, at550_sdhci_of_match);
>> +
>> +static struct platform_driver at550_sdhci_driver = {
>> +	.probe = at550_sdhci_probe,
>> +	.remove = sdhci_pltfm_remove,
>> +	.driver = {
>> +		.name = "sdhci-at550",
>> +		.of_match_table = at550_sdhci_of_match,
>> +		.pm = &sdhci_pltfm_pmops,
>> +	},
>> +};
>> +module_platform_driver(at550_sdhci_driver);
>> +
>> +MODULE_DESCRIPTION("SiRF AT550 SDHCI PIO host");
>> +MODULE_LICENSE("GPL");
>>
