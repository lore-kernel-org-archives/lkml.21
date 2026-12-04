Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396229;
	b=n4uQNYOMQKHHmMgmyKHW82ux822ReP5/L0OCdH4ipcnbOcDtO3gGw4wOpLDepsB7VFXp
	 YgKqk9rXUPqea2BDrWHOPWkFu6I8fZS7zJbY9Q2Ejb2JwlyMUIue/AU5hhLIwXH3lENQ1
	 Mxma606szrJ1rc9DuAOQOz3d3/prkdzLJ9U+nYNa3I0cavD2wjVuIc8iTvdexKoUjpVmH
	 RVjURgy2Se6cxyWXJqI+NiIyDGeOYSfEuJfpGuT2z6Gd0OutZxXXRMmZOeR4vMdaLKI02
	 PC1WUlOck3zrLPrvi3dcNyrl5ZJJeVCG/M+YicUKgEadqbiS2BS7TRLI9kbdyNPp1Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396229;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5qrttvcxnckYT6W/9+zd48NRVKEEHM3ZSzsPRiFEViA=;
	b=LWu4v7VcF8RAZiCew4GTcZUDR0CcvAobljG2UN18UIR1IXehZxXJJH11N56hIVB94+Dl
	 33hJZYmOxIUsQTyPLOOVe8XZLhYIaS739nuadCJV0ZsTsJVcwR0+XFIsr63fNgpMWgAa+
	 RhivVJovQp5wb+VNzkvHLqhf2xfLzMoa481kllS2Ceh/WxR9M7+U/q9VyqqxTZv0/6vzo
	 aDwliFMSNvBCBmwEbCSN8hck6aVWXjQo1PCexM9dMBGwcOFTUGFyEX327pBAzgl7AqiG4
	 jUy3hW+hUUXhSoYdtnYlTYM2IrZDLiTVg3por6LpO4iff95v5dTDmEaJCiocgm4E1oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="uiWnPu6/";
	arc=none smtp.remote-ip=91.218.175.71
Received: from mta0.migadu.com (out-71.mta0.migadu.com [91.218.175.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58433606A692
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58433606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uiWnPu6/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7wxoQOrcbYufVPrEZ3eLtNmHZ7sefa7dN5CF0Y6N3ZI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796396224; v=1; x=1797001024;
 b=uiWnPu6/p9gJ3dwbqFi7Kp3sVIi3phw+YKTpHAF5h/y1ZLv58l5NYc2vFbP4T+qux2lzjHKm
 BkQQ0cDNps0g/9uIbC/af/n36qF4szCBakxPUMwAD1RyH56iFK2o7ExTm1MiJkAdHBMFyouC3YK
 MznQDLtvD4Ph8c+Fl80Yq9pA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fb8099c699a7548d;
	Fri, 04 Dec 2026 14:57:04 +0000
X-Mizu-Trace-ID: fb8099c699a7548d
X-Migadu-Flow: FLOW_OUT
Message-ID: <185f1d2a-fdf8-44f5-95b4-148dade83930@linux.dev>
Date: Fri, 4 Dec 2026 20:26:48 +0530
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
Subject: Re: [PATCH 11/14] acpi: disable battery and adapter for x86 apple
 machines
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-gpio@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org,
 linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
 linux-security-module@vger.kernel.org
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
 <axLJYvPr8XmszLZg@ashevche-desk.local>
Content-Language: en-US
From: Aditya Garg <aditya.garg@linux.dev>
In-Reply-To: <axLJYvPr8XmszLZg@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 04-Dec-26 07:38 PM, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 08:12:51AM -0500, Atharva Tiwari wrote:
>> When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
>> and the ACPI battery and adapter drivers, since macsmc-power
>> now provides them. This avoids duplicate devices.
> 
> ...
> 
>> +	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
>> +			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
>> +		return -ENODEV;
> 
> 
> This is a hack. And it's even indented wrongly.

Do you have a better idea to avoid using duplicate devices?
> 
> ...
> 
>> @@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
>>  					acpi_battery_add(sbs, id);
>>  		}
>>  	}
>> -
>>  	if (!sbs->manager_present)
>>  		acpi_battery_add(sbs, 0);
> 
> What the heck is this?
> 
> ...
> 
> Please, read what you is about to send,
> 

