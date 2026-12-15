Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345236;
	b=Skfm3mrULRMu0RR6XkDlaM3NMCy/37kgbipL8T5OpdaNoGqNWYkWjZ5oCyqbzfsQZeLy
	 fEOsVLyX2/gtNcHIt3KG+0yn+Y58GxsZ6W5nXTEbD7mLi2UN7y9Pw/XNnXWVZLdG9nsOx
	 cPF+R3PKwpuD1A2BzpBCv/znOnd23WluKeeK1C/FQ1ClAR2CbXBZcJwOy2zhxOuhf5W7r
	 LqblkQQnb4KKI+5dfp33zuWdafsK1YVeCJA2uyU6WEzrUv+0Kza9AOWAPzMkiYMFkrLkC
	 VcaMTXHCoYulTxTNQYk4Lv1CLZiHdb0RHoa1JK2566zCWXpCR7q+QAZLTejrJAYYmLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345236;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9va1hIgvhQWb/8JYt3fc1jnZy3CA8ZaNvDtEYO2an5M=;
	b=q170o0eLG/1pomT4/adABB3TNcG8yr2hlAAGvxYZ9rgBN9HovFVFIQBuXJTAYj1Vzy79
	 9DyOWEOg3evDuj9IRw+h0fHx/iH6MPkJ4CH9jOQv7UTrbfFmalQo+5/1rxo0i9OKxojpE
	 p7cp2xQQxf0mz2lfdmj1YkohA+71LpyWS81fHLMMcZAdxmaKisYh4Jj2p42m9JyqEDu23
	 ufOYU8w5QKm4Gw8MyYsNwZA73RN58m9DLs5rTbP3TtERgv7jdEkruJEkXwqICdPyTxyDR
	 1MjEHXflx9EGdkgVYh+nZ2VzVVrmhPUmg1Ic/EZRj9bGWMZKX9KsA+eWmtSIwnrvOPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LtlfMh+B;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98476606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LtlfMh+B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797345236; x=1828881236;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=9va1hIgvhQWb/8JYt3fc1jnZy3CA8ZaNvDtEYO2an5M=;
  b=LtlfMh+B7WEm2H0bX34URdjkRSfRWS6vuMuK92+VafOcucN0dlHUY1QT
   CKUry51sdLpKlDScrtgfsaM+Prn5ZU9lxUrXnr2IRBIf7ckDwkGHGVo15
   mHvZWNjUKON1nHYON321vU374yChmefEOkwFMo0pa4pjLy0Kqe7PHfeub
   fLehk4T3IaU7G7sUO6pPRZjFmn4diFeeP9o+DhZ7vwetZXUeFiHEnv+hW
   1+nW1y6rJ2PSu8ZbF2Hq/VQ7b/pZhm6q30K+3AmigZ7bG8n7f15lf8PLz
   adewAMzJxbPFOSe2+XkELhLTGQJPbdGRjrwGIm2BnrfO8P76NafQqhxkF
   A==;
X-CSE-ConnectionGUID: fH464CZfTVq57s7Jjweuhg==
X-CSE-MsgGUID: 9VelGyNhQTKgbzHd8OFIow==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6401125"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6401125"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:33:55 -0800
X-CSE-ConnectionGUID: tVCFEZd9Ry2KltD+5DikEg==
X-CSE-MsgGUID: gKMNoIsVQPGFgxDQSyOOCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17518609"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 06:33:55 -0800
Received: from [10.125.160.226] (unknown [10.125.160.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by linux.intel.com (Postfix) with ESMTPS id 8956720B8CD1;
	Tue, 15 Dec 2026 06:33:51 -0800 (PST)
Message-ID: <d8833a7e-88ac-4605-9771-8f1c32251afe@linux.intel.com>
Date: Tue, 15 Dec 2026 06:33:49 -0800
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
To: Wencheng Yang <east.moutain.yang@gmail.com>
Cc: Dave Hansen <dave.hansen@intel.com>, x86@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Vishal Moola <vishal.moola@gmail.com>, "Lorenzo Stoakes (ARM)"
 <ljs@kernel.org>, Coiby Xu <coiby.xu@gmail.com>, linux-kernel@vger.kernel.org
References: <20261130065719.174405-1-east.moutain.yang@gmail.com>
 <878a4116-b723-44a0-b73d-4e0b42656427@intel.com>
 <CALrP2iWN2rLSOvJjAnOHvnzF0RvDqmWOKEFiOsKUaCin+s0SHQ@mail.gmail.com>
 <ca62f487-86d7-4f0e-a2e8-f9ec0fda6cda@linux.intel.com>
 <CALrP2iWHATw4FKymPzcMBBym2jv23irVrYUownhxN+akMQiBPA@mail.gmail.com>
Content-Language: en-US
From: Arjan van de Ven <arjan@linux.intel.com>
In-Reply-To: <CALrP2iWHATw4FKymPzcMBBym2jv23irVrYUownhxN+akMQiBPA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/10/2026 11:37 PM, Wencheng Yang wrote:
> Sorry, my driver hasn't been published to open source.


it's generally seen as rather rude to ask for kernel changes for 
non-open drivers

