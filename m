Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100938;
	b=Uy20irUsufJ82GPzzYEalsK3FcAHLqDGbe0M1Sq0Kn6y0joHILR0M7nHhGpHGdbaBsYQ
	 9Wc6bn8QhV4gDV/+koLTFwAMjMIyzr3/w5lwG71e47Dbv5+5c5B52yuNsN9aWrM/2ZBbb
	 kGFcGky16tS9yeGz2iCc+FfPLjnaSZ6yzi11leEIC8Njz7LXG4JH6ay39XR7FuToYK+Ez
	 kjgT1AMdVckqMbl+nOgRjO+PgDbL9QA8HB4nMd1W0tyWMXNpKjdodMxZsSwpdoa67+8aV
	 RFC67epAYC0iW5lmGF7C4tSFvuD1bcghmcnLqn/bPK40lg8gepcmRNEPZLgmULJLyag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YLKONlm7dxw1yfjzIOlhWcv6XwDlBHg2naq2WWwkUiQ=;
	b=ufz3D6yzzQ5BLpD3/amLgomeEoRyeYtreNNRs4e3J/s8h7J/ofCtVLRnUhoSh4KAb+SY
	 M33O9P+MjZbxuuB8BWAnscmfYcyh66iAXsj1eJDMEMUK3i8KcXoW3rLMGpeijbIi28PWG
	 6ut5qBkXKZq61YwO4O8CA8bV9lA6bNe6MDmmPsZGa0Y5e+6VbrO4LPd7Zmguqu+rXOERp
	 Chez4lUvKvKT1O2Tu1X5xj6sb/GoqHsmcxHfECaaB5HMMKZuvaq4ym0ELoDGwQS8NbVl9
	 kTADAIRK5adw8KwsfetivqUhnXF9IL6vGAV2Pu76NjtvNXIY2ejKyPmQWiv2Ld/cbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HWvDylQP;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A6F606A31A;
	Thu, 24 Dec 2026 08:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HWvDylQP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798100938; x=1829636938;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=r9527YTT1wEAYsmkJzRU0B2ttFV9u3VC+OXUYWcAo5k=;
  b=HWvDylQPIlwvMZMLuBH/TMWl3fCoCxMMdslrASyT5VYnsnHo8RjYzHNb
   0a3BJRYkXczkWOEAqVmrF78A/6isW9XNVyG4uOixDRnEU5XTr6KQnQZ+Y
   5kryLqopfSF0NzMLZUoiTJHMMH7KdOFQAZP6i/GlnWFodKLUERfCuQU8K
   YuNz/KCU7KBJrU5ggr2kBTYV4azgDwLAs4D9ypjq8ljyiTMe8R2JUcuK4
   /hzQymdd6OgR0nR+2F3C+db2ncSXWvtE1MJTr3VorIaxkPCWBHCOR0OaJ
   iXZQ85DlBuEm9qGcsBLSPmWkbidivdamvbok73AUrSwBKP+pbRGTKq1eY
   w==;
X-CSE-ConnectionGUID: TeGJoct9QYaFkoawzl7ExA==
X-CSE-MsgGUID: INBGvyOxTEO/yPiLJV+dvw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1967710"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="1967710"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:28:58 -0800
X-CSE-ConnectionGUID: zLwxgqi1TLWJ7U5R4HRRFw==
X-CSE-MsgGUID: SrLsi0kuQ/ynDTiBRYciVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19494311"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 00:28:57 -0800
Received: from [10.247.27.52] (unknown [10.247.27.52])
	by linux.intel.com (Postfix) with ESMTP id 9AE4220B8CEE;
	Thu, 24 Dec 2026 00:28:54 -0800 (PST)
Message-ID: <680f58ec-c24c-467d-a7e2-e5195acfe701@linux.intel.com>
Date: Thu, 24 Dec 2026 16:28:53 +0800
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
Subject: Re: [PATCH 3/4] pps: generators: move TIO ownership to auxiliary
 parent
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-4-khai.wen.tan@linux.intel.com>
 <19d9f2fb-d957-4258-8dcc-b39fc485ebcb@enneenne.com>
 <28c7a4c6-c01e-4a67-9a57-bf8ad329c4ec@linux.intel.com>
 <782ae839-7a4f-408c-9190-2a16d98f86cb@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <782ae839-7a4f-408c-9190-2a16d98f86cb@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/24/2026 12:08 AM, Rodolfo Giometti wrote:
> On 23/12/2026 09:43, KhaiWenTan wrote:
>> Will be removing driver_manages_enabled and all direct accesses to pps_gen->enabled from the TIO driver, leaving the generator core as its sole owner.
> 
> Good. Can you do it in a separate patch before this one, maybe in the
> fixes series since the race is already there today? So this patch holds
> only the move.
> 
> Ciao,
> 
> Rodolfo
> 
Sure. We will also add this fix patch into the new series along with 1/4 
and 2/4.

Best Regards,
KhaiWen
