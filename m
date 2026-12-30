Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.155.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647309;
	b=p5y8ASE+Zq5+CeK+3qCD5fBDcn4YmfX3VbMzkZXg9h/37G3TAVFQRT7wEQkyc/jcBSu8
	 x5AAj2lNhKpxoahJJUiaJilOdocKFLfKGmhSOvYOCqdiseDtd0/dgp6Nhf2mly5gCYpqZ
	 271CeyxEtUpYitID67HK2sKTHC4T/oeUEvR0WTbq8ylD7/BpSWmpVXMlP2N5+qi08eGYx
	 6pospfQCDicYrfUdOLmIak9apI+Ki26mNLIWR9D8cX3Ie+cz8xdyfHnQ79tEXUc0wNgit
	 mn7oOo3KESDcvXBd03BY8eqtKYfzMdgj+N3orPGqFw3J0+pPH4FiUAtSqTbkN3101Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647309;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=bmEpzl51iHmUelnBnbr6cXne577d3eKp4WhsTvBYWe0=;
	b=cZkBX0aTAN0ffNk/ad/Oa7/RssYsFylRrsB/3Gu2hujEahJT4C47dVqVhfWtSqmFiEQn
	 dHIANmFL6xu70oNwfULNsSzhNpevBXIP6kXYYRdi1M6IHlSA9KImtZOcy5H9DDo+28CIV
	 TQQELY/nSHZ9XOmOtTX856zKIi7ilQ5f0jXZiDjzHpP1M7nu11YMj3LmgIHZuvnAgSnyV
	 7y6sgz/2oNcPAYv5L4rj2dT+2lL+cwmHq+yN1gG4D1DMT8tprsZy4RP1P5JupHaeJRm7g
	 HDjWmH79N1w/dE6J52ynpt7SJ590jlBESVO8Vm2VDfF9cCPZFQqKtlTKYm+Tma5JlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mMotz4Z9;
	arc=none smtp.remote-ip=62.149.155.132
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42C7606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42C7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mMotz4Z9
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iwKExeYmvFYYXiwKExj2Tx; Wed, 30 Dec 2026 17:14:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798647295; bh=K9g0UzYxk3QxqPBPDlwoTRtGdR+UdskruK2uy428xu0=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=mMotz4Z9w67SziLxL3WcYQUu/ep0tyVOvrWH45HZCI9Itj9Tp2BHcEFkwnQXMoP12
	 dJ8egn4LUEPh6XFd6UbLw78xNEzzjwEfGn/Iu5cxz7AdsAxo6w9aM2gqzx06V6qvTf
	 rGakINPZaxYoh8W6jOCtkeIiv23Ub2NmN6tDN11F31ysGBT1QjWmKTkS2YSSi2j6cC
	 GFGP/mqCr3Zc91CtVObi8wc1qyt3kpqgmaiA161fvvGIUs7at2o/bUWNN8kcyhm8FZ
	 dmU20io/rHuSqhne+/EsRJ9R1FrmUsoI5Xs2R0zopwDqsmAP6Gm1Y2qgBrq1ANRZWY
	 eh8UCdaDzS+HQ==
Message-ID: <0ff02e3c-4356-44b6-9c32-73da8276bfbe@enneenne.com>
Date: Wed, 30 Dec 2026 17:14:53 +0100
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
Subject: Re: [PATCH 1/5] pps: generators: serialize sysfs callbacks with
 ioctls
Content-Language: en-US
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Thomas Gleixner <tglx@kernel.org>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-2-khai.wen.tan@linux.intel.com>
 <74a95ff6-5d89-4891-8f3c-2dfecc13c814@enneenne.com>
 <azO8CBiDVqaY47rP@ashevche-desk.local>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <azO8CBiDVqaY47rP@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfKSxAE3wsY5ERuHW3rgV+mIiNfHqWZdRCGPZQPYyUKGbhiQCbN3naM3fw6prEAVxtbC9cL5D46cveKhiN9Kt3cOE5i5wm1fc3MYZipyucP61dNBkZJ2o
 uSaVvPW1KFXWQ2sFgK/+HECjAcAdMjilGpQoslaAMHf1cnOBWTrZLxiwQDPwIPW/9RvVPyaNUWDYwGu6L2whnXpCj2J36HQ6smxQJk8HdZKWlEvVA9vhgRde
 X4wCF5WZolTzYyzb44Ec8DbWWbr+5+qzOSidj9xEEI/1O4ETM4X5HTkxr8SnILO7rsHlLl3KejNcBu/k+ZKn2Hhb7mzmd1OFNIB9a9gm7GrsDo5U3R8BBCMz
 /i5IckWQuvXsV7R9J86/OkD1e93aN9yVmkQ2DgQ+G1/6JntbXniGgCeHzKAZdjJArFPBhs1izxI6+qO8n/S+e0Pz1+P+iCjRt3DzxTj3WtTMZezYRWuuV+W1
 zynUpiZsn01na07qznVAyuC2RnkLCa1E4SM8CeLcEt08beOQON5q3yPX3mdhrJVmtR/MlXcTaDNrDJxz5wkNe4mD5gI5EtMX9UzsBA==

On 29/12/2026 14:56, Andy Shevchenko wrote:
> On Tue, Dec 29, 2026 at 01:16:00PM +0100, Rodolfo Giometti wrote:
>> On 24/12/2026 17:59, KhaiWenTan wrote:
>>> +	mutex_lock(&pps_gen->info_lock);
>>>  	ret = pps_gen->info->enable(pps_gen, status);
>>> +	if (!ret)
>>> +		pps_gen->enabled = status;
>>> +	mutex_unlock(&pps_gen->info_lock);
>>>  	if (ret)
>>>  		return ret;
>>> -	pps_gen->enabled = status;
>>
>> Can you use scoped_guard() here, as PPS_GEN_SETENABLE does?
> 
> Why not guard()()?

It's the same to me, guard() is fine too.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
