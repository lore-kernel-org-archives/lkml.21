Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711625;
	b=x4AgTYDd6CE7wfjGaoNvo3ig6ZdH/sUhAfRCdeUkn2oUnYKI6hy7Xgf03s83vLl0CTQg
	 tD6bbsHCbZxNWbXPDHmIVavG+251G78hNEYewdH6QINLAq41MU+7B2p5guorregPfCCpZ
	 A0WYCv01kbCYGaKe1DXb9AYM8GeRqcFg4MO+mZLCCsH5zCw52Miz2Bw2idBuueCM9HiaG
	 4bSehVvdrT0MI0M+LYogRggCl1unYcrxvVvKEjm5QB4/v38l6El+7kwMT93R955osgzTr
	 4BFGqaXODomVWYMVOaVrhPe3BAVTd90L3dor+pb7kk5xW+YqITiHcuw1qKVXm70nGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711625;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=Q/jEqYNtwIqdH6JNps8ADR8Ajugta7fmneo+9EykQbg=;
	b=almT2hjxd9S9XFi3eX+eJHPL946tJjZVZlbdBlKKL9jfJAEYP/JRVXoyA7E102e6qKsg
	 l+D7hzkmy/wssNhB2ewwuXabEqBy/TfuHwBWnbGarFqYr74tNrYB2+dxN7KIZinwJuMOV
	 QMzySgU83aFczPmPLooLfcu3YHPS+2ngbMrDHOLAULrI+pd7BEl8M4eZTBJcMlcylVosT
	 auprh6OE6hiD+oz12E4mAUSvjtw+LbKMXvXBJJ+QwBhWZ5iU/jfMp4AX8QY8VZQLbi9h3
	 mn+0DVwLaQbeF6DJcuzkg0+qJHduhEuQHNK63QHhYBWCTXP8Nl3s8dKVMR/FSpYCVYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=R69jJYYw;
	arc=none smtp.remote-ip=62.149.158.117
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBB3606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBB3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=R69jJYYw
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id jD3exn1vcW4WdjD3fxETgo; Thu, 31 Dec 2026 11:06:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798711616; bh=E3w8LrxmEuFa28S99dlPnqDrCxuB6Swq33jDWkIWYLA=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=R69jJYYwB3VsW9lY8bkRX1RZi/s0Ia+1I5sRFNKXqd1HKajAvxY3Vy+GOF1FX9+Qy
	 d5tbeqQL4WsOf6+VTqJgmxg6I8dd4HLSSxeJZsuIxmQSAjaYimyT9ZrwvChwN/XPk+
	 Mg5bu9kS0VdifbfHmxByVDRT8OesRcZauOCnQygNRWH2Kc/RPH2epgND9IcAwPyoeX
	 IgijclT8i4sR+crJ0d5kLRSabPlvKaBToFsLx829RbOm5FJN/Vlw2mUxsK5IZg+7cL
	 5ysWf/QypnqOg1CO0c24oVFFRBO4YPK2poYzBkDvbMBWyKfdK7WpttzfLE/Wjg6Zhf
	 apUvmU4a5Zr3A==
Message-ID: <fc8d051c-cbbc-4a6c-841b-9a51bc7593af@enneenne.com>
Date: Thu, 31 Dec 2026 11:06:55 +0100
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
Subject: Re: [PATCH v2 3/7] pps: generators: fix poll support
Content-Language: en-US
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 KhaiWenTan <khai.wen.tan@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261231153637.3736847-1-khai.wen.tan@linux.intel.com>
 <20261231153637.3736847-4-khai.wen.tan@linux.intel.com>
 <azYFdCdgwdQZ6hd_@ashevche-desk.local>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <azYFdCdgwdQZ6hd_@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfIY2bMfXoW2jos7lHAxjGJ4+aWQSEHByTWBmege1j/d696xvSre1R6bNPsJkIKaBn3dwjBOr8CdOz3eVtKgdC59iyLQR1YUVnXV3zTJ/C7Fa4V7kSgkj
 MfcPzeNTzOwacsuX/aM//5/x3cP3OEHl7osIyblVtnKgvFWfkxgvLM2YvHkjEUrXu1y/hyTvNH8Wo5kYRY0Q+BcPtChu9VTGpLLkg7o58d1k+vS1Q80crWhG
 DfknmlCvFskMkcp8i+aR47vlkSdXZYnhxQ4CYvPA+vpOzbQZnY9jGIW+3+/YzJSsAuewpYkLCvOLypBxVgTwDInLkFoMi4IBJFPQ7BR0irj26RJDzVdds/TZ
 s+0p94pakVv/kLhbp/Hu23NzFEul7zhj3R6Xj9815dddfFhPrJ5O+aMwV8p86tLu1IHXOxUDLGlD7oTEmWi7cQJk8HzDzLawJeyuBKUXVZfuqfBguHFaoQ9A
 KkqYKSp3vvQ0DI3PRkYw2Rk6zvg66JtVwr5QLk/dkyo2sw6wr68eVHGe02qiucDnlbwjKvt7kiPLa59emUoGSCjxiwZ7vAc/tWFRvg==

On 31/12/2026 08:34, Andy Shevchenko wrote:
>> struct pps_gen_device {
> 
>>  	unsigned int sequence;
>>  
>>  	unsigned int last_ev;			/* last PPS event id */
>> +	unsigned int last_fetched_ev;		/* last fetched PPS event id */
>>  	wait_queue_head_t queue;		/* PPS event queue */
>>  
>>  	unsigned int id;			/* PPS generator unique ID */
> 
> Side question (mostly to Rodolfo), are we planning to switch to kernel-doc
> format for this (these) structure(s)?

Good idea, but in a separate patch, not in this series.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
