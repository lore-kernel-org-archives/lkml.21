Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845322;
	b=Tx+M5MYrYuNzGxOxoBf8Lr+KwHdIiAgyp26+UWTg8WGDJZuRsvCtPGcKh+UFTNbq4jsx
	 ebW2BFFfObFZkrL+jvFQ4/W51ZDicaZspbXv2lT/Ae0tmGnUO02A4dXbqwZR8KsIYEXBu
	 4LPXOw+FlTpD6r9p0Gv7BDISNVto6XBErrla9IvG/itA0tLqSLmukH6IzxwUazcahgGvH
	 bWskbVtvQzZgHpzDqSAg6ER80zYEQaon/mcU01WQPz3E9WZfC4zgf5EUXLucqUkObCaBe
	 VWiDoKCAutvNZs6+yinEbWSnvg0f1Kjq2QQBAZ/TAYT1l/FJqq03OfHXGxbPChBTg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845322;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=1Rk31gUSQdHVESmw/3zNjv2BE8hGQJRjhUVKkmjUHxE=;
	b=LVvM+DNmWGCm3CgWqadHkljvFPuIeslTxnXFcefacZYOHjjfeMTGAQf7W/BZT24LNPqF
	 DSMHbL9uN+1BPIBRFeZT7mfPGuiEe5afQ4A292NCpf5QtbL2E6Np5u+9MZdtLL0RaCqa3
	 vG+HILAGbZpwxXmKvrr2NTJiJVN+BrjOC3dnKkUoXWb5s0jG2SfYp3PfTgIs9NtojxeMB
	 QKwGEX9X34svQAanvjHly9oPH+H/B4OcT0cDqgb4Yq4x88DotviGCFsIqRz5IJ7vJ9N4U
	 HcGLiYZ1Q7rctC7UeZywi4axx6yBp5bPpwKCbhnkXFUKUc9hnECZnAoNs8qKdBvnNlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CSOavcqI;
	arc=none smtp.remote-ip=62.149.156.87
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26857606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26857606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CSOavcqI
Received: from [192.168.0.184] ([151.47.140.245])
	by Aruba SMTP with ESMTPSA
	id fZh1xFdna2DgZfZh1xJyIJ; Mon, 21 Dec 2026 10:28:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1797845313; bh=PhjkEGKUK/JFZRo36HF+Q2CpfWyxIr2tkgfjmLNa8Q4=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=CSOavcqIOScAjtCGc+QRhwNdihXbXo9drj59jctY0ph0zKtZIKrZnxdW4ijmMsLsW
	 /GytSTa4tHYa+CkV+hwNRduxi7JuG0jck0gUUOgQ8Fup75ypjNBrgj5GJNj49vrIA2
	 zhjMqRyE0N6M18phTo+MoiDCARqymaEkMMralVfhYVooLQ0lixygEVN8EFXHCVoOAC
	 6mO70ASITSJz6T1ZgXrhiUDEr8lWptsSVmXxx9OB/sGPBvMDlZEMJADEmswqFTDXJD
	 wR5LnwEsHIFKWpuu/C0Zot991xXLcbab2dh9qk1yvgnzPTilsw+Fg6up1iO6c9pWTj
	 xpIiD+6PSBcvA==
Message-ID: <d1d3cb39-2b06-40c2-806e-149b27501a2f@enneenne.com>
Date: Mon, 21 Dec 2026 10:28:30 +0100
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
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 0/4] pps: add Intel Timed I/O PPS input support
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfCYVniLSZUQc5tK2t/bCHY2e6Ab49eM1GUrZiqIxMhIDwRUx5yItjlteRWFHAjS54ZfoNDwJr8ue3ysUPsWQ2bwyIbqL5xMPCj9FiFDYmjhbXIz+6qu+
 gnkFDpo8mtGIbLkkKcJIyHeF4T9zyW68H4yEpS8cQom9k9zraHHPl/4aLodoTV/7yYmYH2ouqqgSWmBta82S0uunLvP4W1TUasFMsk3p2tChaQqCLpoy9p49
 +HuLTat4Cu/Qi/BTlYVOpunjXNTgJD9q59giNaz2CFw+0oJn4afpOvLDtmVloMyop8W1ah9QQlwuWoyvt09Q+xIOTzO8LUcFwHypBNwE1EyiTV2YVoRyn9TL
 ZqrEHO603D8R27l8mEAEQKXobM8loy2dGFk8DVsNQPCeyL0Km+H7pqhA1bkMAQooP7fiYKjq9PjIWqjqz+ducBa2uD7SjasJwU2GE3Yd2GXNhLj/Q/hDPO9z
 IaDbGrrdSNav3ljsH9b0nLNM0q5TSoUOCTk8sPc5yjmQeS9oXY9ltO4N6Ore9tbbjbmeGdOt9GN+FVwW7Bvvo1aDkV+mAHkp0lXdYhZgQntObplgodcyJAFD
 6KetOvUTB09mc9k3lTrbBnGt

On 02/12/2026 18:21, KhaiWenTan wrote:
> Patches 1-2 prepare the existing generator code:
> 
>  - Patch 1 serializes the PPS generator sysfs callbacks with source
>    removal using the existing info lock, rejects opens and reports a
>    hangup after removal, and cleans up when cdev_device_add() fails.
> 
>  - Patch 2 moves hrtimer_cancel() in pps_gen_tio out of the spinlocked
>    section, since the timer callback takes the same lock, and serializes
>    enable, disable and removal with a mutex.

1/4 and 2/4 look like fixes to the existing generator, independent of
capture support: wouldn't it be better to send them as a separate
series, ahead of this one, maybe with Cc: stable?

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
