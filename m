Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015347;
	b=h8vljjfrc1U7DvfV7Q+CgaPM7BGMLYAk5HCrs8HJ9TpQhR/yKF1cr6x4aRm90QOvq3rQ
	 DZ7xxl8l5HqkX5akWjWsUAvqJfP5rw3bM0gKpvFnGzEA4IsCunjT7RvozgYgnL6erUQxG
	 JvPU+lPdqBWshAZLH7FADnamIe7vkevLuZEHMrrqr5H6T0GhcdtHWgX7u+j0J4UPIMZFV
	 jLWUs6jj9p0shbNUutC/kJMeFJD4yZwORyg3vdrjq2sYVNXfTzC3x7y679PthUqdYEE0x
	 0lKrIY1B/ToJ10huitQM9+M0/p4YdnDD/9X+SXnr8nd8HdhCII1joSxhbB7E/HUIm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015347;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=T2IofEHG/NMYRn6av2ldt/G2drr8dY+kU6nsfkvoaJc=;
	b=vCUaRSeYwKlWKrx3Kz+BzBd35x0axmPJxF3BRA/Wq0RIPjGHNMIOU0VlqnN7MN/FC5aJ
	 bnqzKoaFVbm7OTv0j4euO56fxOVQDD+cK7qPPo3M66gmJ1fYsCnRJIa2u1l0zJ2IM3sai
	 c6wc0S+peR0BZFKAEZKihZcNsPE5ftFfDt5E9XTnywE0OA7AUwkvaQRleNeT6W63KLR7i
	 cIvgPQOUkIUv9+u81WLa+1CEhyHSKD6AObZQR0Ld1WnRkCwgath1wvicfPIkcV5L9m3sO
	 2y6x+1iAH0Ub1/C8ew8XvgzUraOHh8MuA9+ArLm4MXFaZ+jJKe0W1rDBxSHWx9ecAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X8eYLIBV;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3A5606A333;
	Wed, 23 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X8eYLIBV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798015347; x=1829551347;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=T2IofEHG/NMYRn6av2ldt/G2drr8dY+kU6nsfkvoaJc=;
  b=X8eYLIBVHGebbtjIHcGaC+mf1KHU5lkyKVAS+g8dJ3P/0Cs0NRxnEDA0
   nKWg6r0nQN3+uOOylF94OPCyTQ5ff69KQ2c6WqzhtCMBvxS9YVJUFk+6J
   rDusruj1kBykqynZVeKVPbF2fFFxzVgUoQ/BBwuYpbozyPIFuycXcibOj
   ZCRNsnFbx9zvSkp0VIqjIkTRC9PyPEdi98VYmpWkw5uVqSqrDxWAGU5G1
   gX4JyqfDJqLhV+WcSfgSsAfR+1UbIRkSXTGUUjHSBYsYJzU95YK285Lw/
   ENqK7JhBV4SiCCc989s/qXqiq3uNqzS/lvCxvmcSLOfix2g3mkl3D+JEf
   g==;
X-CSE-ConnectionGUID: ePjEM9HPT3Sn7QijleKt+g==
X-CSE-MsgGUID: phEstn1yQrWeYQoXz9v+zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7153378"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7153378"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:42:26 -0800
X-CSE-ConnectionGUID: XzI4/i0RQGqsBquxb+CXng==
X-CSE-MsgGUID: /M5Z5G6DSumDyBtvh+ujDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="21187245"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:42:26 -0800
Received: from [10.107.18.217] (unknown [10.107.18.217])
	by linux.intel.com (Postfix) with ESMTP id 9CF2D20B8CEE;
	Wed, 23 Dec 2026 00:42:23 -0800 (PST)
Message-ID: <6bd89f14-2c40-498c-b38a-770adc7da86f@linux.intel.com>
Date: Wed, 23 Dec 2026 16:42:21 +0800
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
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <d1d3cb39-2b06-40c2-806e-149b27501a2f@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <d1d3cb39-2b06-40c2-806e-149b27501a2f@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/2026 5:28 PM, Rodolfo Giometti wrote:
> On 02/12/2026 18:21, KhaiWenTan wrote:
>> Patches 1-2 prepare the existing generator code:
>>
>>   - Patch 1 serializes the PPS generator sysfs callbacks with source
>>     removal using the existing info lock, rejects opens and reports a
>>     hangup after removal, and cleans up when cdev_device_add() fails.
>>
>>   - Patch 2 moves hrtimer_cancel() in pps_gen_tio out of the spinlocked
>>     section, since the timer callback takes the same lock, and serializes
>>     enable, disable and removal with a mutex.
> 
> 1/4 and 2/4 look like fixes to the existing generator, independent of
> capture support: wouldn't it be better to send them as a separate
> series, ahead of this one, maybe with Cc: stable?
> 
> Ciao,
> 
> Rodolfo
> 
We agree that patches 1/4 and 2/4 address existing issues in the PPS 
generator independently of the capture support.

However, patches 3/4 and 4/4 depend on the changes introduced in patch 
1/4. Splitting the fixes into a separate series would therefore 
introduce a dependency between the two series.

To simplify dependency management and allow the entire series to be 
reviewed and tested together, we would prefer to keep the fixes at the 
beginning of this series and add Cc: stable@vger.kernel.org to the 
applicable patches.

Would this approach be acceptable, or would you prefer us to submit the 
fixes separately and base the capture series on top of them?

Best Regards,
KhaiWen
