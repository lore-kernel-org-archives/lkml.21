Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100850;
	b=wGOYtkPwOJj1mBEzXJ9BXgggcQXvRdDwFi/F7uIwDvbHlE2Y8IZ71KwJZri0Baxo3X1G
	 eIdENgUyXeTRdvIPNuYkIkkEtt4+WP9E3rNRCYfWzU9LKeihksGu6kEmbHMjhVQCgwj+Z
	 S+nXhuqICD4NVbhSbqL69e5TplzI+piNe34BiO7/bYXmTYnXtWzad9C0YzIQc3Lw4A3iP
	 utZxOZkeGizIul+Fmo4cosVOa1AxpH7cyWMmW96VCTEKsXWsNGRKXwHT9pJq9T2+QylBy
	 +2o3aCv8r5eE/gC1SoSnEprnOCMwOVzT54Y42hLrP7xzMayZKvkHDVZlW1txiPu3QLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UQ9NkUgkyVs2UBKHXMxKHZc6Mhl2CeiVFFYOJPuaLOc=;
	b=sHxYu1StZ/uoZDjUbujqADTJAj8CHm/bFZm2byqwAeT+3lBRRMMMWZYT4hkNhJr5MlKl
	 zDVhHGCnyjq2BDP+pxIBmghOJt375RR/3jIKBWNWaTWFE4azZ4TD0lBLV8/sXo/Bz1Cz+
	 N5OlnDrb8XMLvM66rIBgJetDMy/A+mvhcgsmf3P2RWhwUn64yNxJZgMcAS0lJ1m2/cEte
	 qSepo9EsWYuaV58cGW3SE5bseeMlbCvN8tnmRZ607hkktKiOMkyJlgd9bkDtO+pBEafaC
	 7NgHoqHgeMrbmVvSFX9WQw8iTlHZzt/FHaszizKbQQs8uJkR6AQJQSU6VM3rMNjgyJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N1hmFS7o;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21F8606A31A;
	Thu, 24 Dec 2026 08:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N1hmFS7o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798100850; x=1829636850;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=1flh/dUy8WWmCHQ8q3p9CFgixzeXgSpEy8vl9/Pbg/U=;
  b=N1hmFS7oqqQNdbCXy5UYu40FaYU7c75EmzAs6HZ+wKJQINk2TOB0zvRH
   hzl94Yqwd63VA27IUjeeQQn3WtcOZSc03kNVOnYGFufT+Rh647EqOtPqe
   2CFBZ/KW7mjZHkqjPcyAKUseTaY1qKpM5Mw/rGrY1sqVEpHQrpccPLDwU
   BDon+tkzLqgKx6By/GnADbQH1emiwWABIHFrz7M1U+Thz3g4HErBlnBgZ
   OBXjs6tf356NjTAFhj8m4ctLFiZoNbPMPjbWFaSzsnYwz7nKDxjRjxrMz
   hzkS0xnZDGevJeOIgQX2FHEAKwPcQBpZU/edxABbb6xA8/HbkcdkAkz39
   Q==;
X-CSE-ConnectionGUID: vLhETGOrQIKzTc7NQPzlqg==
X-CSE-MsgGUID: uJZHWl/eT06+MHzj80D0Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="252149"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="252149"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:27:29 -0800
X-CSE-ConnectionGUID: njCRVqJ2S2St79V58BbWjg==
X-CSE-MsgGUID: aKGNlSYKRrO/hot8PdaLng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19574564"
Received: from linux.intel.com ([10.54.29.200])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:27:29 -0800
Received: from [10.247.27.52] (unknown [10.247.27.52])
	by linux.intel.com (Postfix) with ESMTP id 8ED0F20B8CEE;
	Thu, 24 Dec 2026 00:27:26 -0800 (PST)
Message-ID: <1cd55079-5c4d-49ad-b09b-b7e73ad5dc3f@linux.intel.com>
Date: Thu, 24 Dec 2026 16:27:24 +0800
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
 <6bd89f14-2c40-498c-b38a-770adc7da86f@linux.intel.com>
 <f2fc5ad5-4094-4ebd-8e95-b6973b38976e@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <f2fc5ad5-4094-4ebd-8e95-b6973b38976e@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/2026 12:08 AM, Rodolfo Giometti wrote:
> On 23/12/2026 09:42, KhaiWenTan wrote:
>> However, patches 3/4 and 4/4 depend on the changes introduced in patch 1/4. Splitting the fixes into a separate series would therefore introduce a dependency between the two series.
>>
>> To simplify dependency management and allow the entire series to be reviewed and tested together, we would prefer to keep the fixes at the beginning of this series and add Cc: stable@vger.kernel.org to the applicable patches.
>>
>> Would this approach be acceptable, or would you prefer us to submit the fixes separately and base the capture series on top of them?
> 
> I'd prefer the fixes in a separate series, so they can go in without
> waiting for 3/4 and 4/4, and the capture series based on top of them.
> 
> Ciao,
> 
> Rodolfo
> 
Sure. We will move 1/4 and 2/4 out to a new fix series with the latest 
update.

Best Regards,
KhaiWen
