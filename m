Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138694;
	b=Yz/NfQ0LcOYNITevgu4EbRwMYnKxEUdAHrljQP9FEpq846p+kNKq5sOaB/9/6/J7BjXt
	 Ep1g4S3myZuGhfznBzRmd+aHrswOqG3XmOXQzCaN1k6bDc0nJMkiXxuVnTUtVGnmSdnn7
	 ZM+lU717dTryLlWa6w8CV440TrshXGJ87JMUUxCECKQ4AN5zG9h9wISmyEHCkGZAef6Jg
	 RTerDdrrpyhZ1L8YkhVV2Dy2dObpng312NBCwZJPVA9m8IY4hWIRPpcLdvD+jEOo1XfRB
	 tYbGLuAmYQjFms9yLTaeNWDiWqaPN+WohMe+ePjZvGJdedZ4zypjGMkOeeDL1VgK+0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138694;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rwxBiOCkVNrjnDuIHuisNCOfxCAzjmRD+C5CRlRnEtE=;
	b=hDuiQt6d1/ZjqBCHZDIYDg6qEXr/luLK/ERcoK9qwcWYps0pESNvy45ZytnUqisk7tFM
	 nYxM5cGgyP4o2/ucCJ3hwlq2DMDr+yOYS5rJ/2rYGyDLpizYdgnGU0rLpm2IgN3UPxJOu
	 ZYhSZPSeRiOYUOjA02hZOUwjtYT2GqY+/giOsDuYPZXLTEJz5hTp3C0AAjRUmF+lwfIB5
	 Fk38gvPu2I8fSE+pBRgHxtqxmgTZeLMcqpI6uj5FpLXVH4FSBCRZs2RhYUqLLbkvmmP1e
	 oOmhhbdfomjpfzk6/9u8/8cBvquFW5axMNmxSmehLxFfRbpRDrA6F75Ve8O7p73EPJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNJQANFG;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAB2606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFAB2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNJQANFG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796138695; x=1827674695;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=rwxBiOCkVNrjnDuIHuisNCOfxCAzjmRD+C5CRlRnEtE=;
  b=PNJQANFGal2eCisbOuC7YYKHxARWLp9sI61w3g0Ekn+QAwwpGVaEb/2X
   RCj1uLKNhBltuFLSVH6Aj1apOEoAtcq3TIt2zpoLcHpOYVA9QSCVJK2nb
   zyh/pHh2duJe2uyKHpc1KrcHp6IIi//O7Q03Kzs5C8YAUV7Ih9PtD4llo
   R9Pen6RTrrh2CkzLtEI91t2IocHOqGO0SKx90PCYE8Dv/HZCFrmg1JPKV
   M4JQTIfc1wUeUrKIykFLGOa0Z7mVu7FmaEtdeqL6OWjrAFGl2X7UDBiFG
   k6EIdwg4XX+mEh0VZKoe3gOSeZ+D5wsXAidbxIImizWhdJJ6UxX3oSEeA
   w==;
X-CSE-ConnectionGUID: 4WyidyUcQsqQWhruz4cbaQ==
X-CSE-MsgGUID: 9J/TGZ3aQXGDyzaimdKmBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4908052"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4908052"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:24:50 -0800
X-CSE-ConnectionGUID: 9XvTzJQbTJOwgDAyiUfq5Q==
X-CSE-MsgGUID: i3ereDiTSe2IBH8HrFegEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15231974"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:24:49 -0800
Received: from [10.241.240.105] (unknown [10.241.240.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by linux.intel.com (Postfix) with ESMTPS id BE27C20B8DD7;
	Tue,  1 Dec 2026 07:24:48 -0800 (PST)
Message-ID: <ca62f487-86d7-4f0e-a2e8-f9ec0fda6cda@linux.intel.com>
Date: Tue, 1 Dec 2026 07:24:47 -0800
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
Subject: Re: [PATCH] x86/mm: Allow clflush_cache_range() to flush large ranges
To: Wencheng Yang <east.moutain.yang@gmail.com>,
 Dave Hansen <dave.hansen@intel.com>
Cc: x86@kernel.org, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Vishal Moola <vishal.moola@gmail.com>, "Lorenzo Stoakes (ARM)"
 <ljs@kernel.org>, Coiby Xu <coiby.xu@gmail.com>, linux-kernel@vger.kernel.org
References: <20261130065719.174405-1-east.moutain.yang@gmail.com>
 <878a4116-b723-44a0-b73d-4e0b42656427@intel.com>
 <CALrP2iWN2rLSOvJjAnOHvnzF0RvDqmWOKEFiOsKUaCin+s0SHQ@mail.gmail.com>
Content-Language: en-US
From: Arjan van de Ven <arjan@linux.intel.com>
In-Reply-To: <CALrP2iWN2rLSOvJjAnOHvnzF0RvDqmWOKEFiOsKUaCin+s0SHQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/1/2026 5:40 AM, Wencheng Yang wrote:
> Yes. In my driver, I call clflush_cache_range() with a size greater than 4 GiB,
> which causes the size argument to be truncated and only part of the intended
>   range to be flushed.
>
> I don't see a reason why this API should limit the size to less than 4 GiB,
> as flushing a memory range larger than 4 GiB is also a valid use case.

do you happen to have a public reference to the (GPL of course) source 
code to this driver?

it's common to show both sides of the issue for API changes

> ms?
