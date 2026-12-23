Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042103;
	b=pbIgLLHYWbS+jtrBXZ69Fzqv99ctp+17B0caxnS6BbJHoR7a1vCA41HgbiqW1O9oN4Vu
	 hGOuHkL/HuS7BB4LqPpBJDmcNAraetdbPe1uhAUmJJSTudR+D0m2dBqkoOfSts7xK8UVn
	 8RqYwbGnw5sD39jf+Ej61uSDivhnIYzlJZV/3qiYZj7Xu7Gr4+27lLFUnIFVrsYlMtSLb
	 qRgRzPfD3Jdr6HPYPHdWDQ4HvyaKpIonQgy1fp97qi5QD4BzQHSPYhMhLXs8YcFy3NtvT
	 yjpgEPAPbG//+AcQgTBfepj4ihv+xBiMaqYmfwtShakjqI0CPk9x27Knk11vGahhvtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042103;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=OHQ8pb62uN79FPWnGG7lCrMREz0jyMGhzqFrQ4Z1pN4=;
	b=cnW3UECRZqboGAeQFgVL24ExvJIL/syv8M1TApfcMfpcQw9LUVKOybnS4MhHhKPkNLze
	 UIX5Fpxv5f1dCxTV5rTPnRKk7yeRQzSyXh5xrcYWc3wfhXBUlEeQp/uX6/RBgOFRnnLZT
	 sN4+riTrVxz6iMMFEnX8BNFYc1bcaTr/RzrFNCC/4hiKzwZ1YqS587Yp4j5Vzy4rgyY3o
	 JJ/aS5Gd3VrZxPp5gvFt4IUaEDbgqv9E/vLt0fbyE9W1U6QFKC9fY7ucD7fAL0NesbBGT
	 04MqL+rkvBMeBxT9MYO4d5SoCuw87w0+VQYHKixur1Y8B0BfdXto8eWuJdDZddM7w2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bmnGKftg;
	arc=none smtp.remote-ip=62.149.158.147
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3133606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3133606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bmnGKftg
Received: from [192.168.0.184] ([151.47.158.112])
	by Aruba SMTP with ESMTPSA
	id gOsvxeDjnhnl0gOsvxtnEB; Wed, 23 Dec 2026 17:08:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798042094; bh=vtC7BJJ/Ni86DI9ihVoMJ/jwuNYYdk6XTYcvcEQSssc=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=bmnGKftgyF3yXqyuRCKWcObcpJQHiUCSABda5EDE65+72iNxKGqFKIULLRWSvg2BR
	 ERo+SLLNkPWEQ/JNiLdDBZQ/0slY9VLlcZVh23C76d8W86RuHIxYz5q/nCuOExajTB
	 35w/jUxINK5ldr0v5suhhqU+4giP9rIcwLftGFIMhXky+gtdLZqXq41l2P6tOlmSqZ
	 5ygVQHzjPJMLvt2yZ1teSHRiwBaNouXBnyBnf19+TbkXgF1qDj2kX4hZWGd3jAVb/4
	 9N3GUmLNKDPIoCLpX1P7qeUtYk0e+N11IcDUoTbIEiX4NwrD5YQR3uJdhrJkHzsjVU
	 4mo87MLb6Sgfg==
Message-ID: <f2fc5ad5-4094-4ebd-8e95-b6973b38976e@enneenne.com>
Date: Wed, 23 Dec 2026 17:08:12 +0100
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
Subject: Re: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
Content-Language: en-US
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <d1d3cb39-2b06-40c2-806e-149b27501a2f@enneenne.com>
 <6bd89f14-2c40-498c-b38a-770adc7da86f@linux.intel.com>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <6bd89f14-2c40-498c-b38a-770adc7da86f@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfLyUHGgqJrnB2RJTIYuTajjWYCZBNh12w0c9ROyhptg3VjLGugS46HjOdcqu12S6a45i4C1FBuaJ/gP2vzh0b1BNLJtVL4b+O1w5s2cQrmaivQ5NarUO
 qalZNc9ZovXlVffxSENPkd7FlPOFRbCM/53JjezyfQVmNe5OvB5TYeZkqINZvHDEPq/cwZVpfnlit83l3UAnM3ZhdSo/DHq/bitRrB2NGwjbV/IlhztdqvnG
 2a8pFjijumCICKO01BMVQEwBaHUTJwKUZgYaJw6D1I3V9ti2lfWsl6vx5IqFeVcTESSTzDbotzov9skK69P7gV04u3PQ6+rkWYHXRqfDwm65hqtynZW0SWhK
 V70wSydFEl5bZuS0MdwbUbUTHAKhRgYToY1dXN7wLZPB4+giOmorxpaF1lQWrgTQc3QK6g9GNT4LCDdbtl8X6g+xZoD0DCM9cwwLojFCYZ93nTVelDyL/D8L
 DvNBctvayBWCPREADFfuSuXXHUWKCNIS+mXrBasnAwM03NjJYKhcUjW82DGNd7nTl6nNvhzWOgCfM5rytJLxZJnhYFxO/SFv+nhbZKrN4r1j7HaCb1jLwKvt
 xC55JUnX6DvFhK/IU3lgT1a/

On 23/12/2026 09:42, KhaiWenTan wrote:
> However, patches 3/4 and 4/4 depend on the changes introduced in patch 1/4. Splitting the fixes into a separate series would therefore introduce a dependency between the two series.
> 
> To simplify dependency management and allow the entire series to be reviewed and tested together, we would prefer to keep the fixes at the beginning of this series and add Cc: stable@vger.kernel.org to the applicable patches.
> 
> Would this approach be acceptable, or would you prefer us to submit the fixes separately and base the capture series on top of them?

I'd prefer the fixes in a separate series, so they can go in without
waiting for 3/4 and 4/4, and the capture series based on top of them.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
