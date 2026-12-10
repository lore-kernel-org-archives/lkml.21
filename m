Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884965;
	b=JYA+Ds1P9TKdVMFS5kkvEzYtSIBOEdi2fBs9zPkt/M0ciEORwimSNSOd72WHRN7fu6kI
	 seWc0L261pJZWWu3pOjgTDAqb5fvjmoh12S1pFo20NAkj/fofBITqu3Hj+t3bT7cTIG67
	 RoXwszoynxelYDox9b7nEvQPOZ0Vq+TftPzaXKnPH/bJdkoh12Z8VQorm0NPjjLhP+f0l
	 5qebd8yHZBeusVKjuxSJMCT5LsJOS+LSnZhcQux1rVd1hpqXVhuYD6ol9ORokzLMmgtGn
	 ZhVMBfEbKVEHgblVq1zcWwrUCdp5Jah+hupG9Fsmqq1nhZiXjj4EXSFjKwaAcy97+MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NXSy1wp4v5UxB0uIsjZyvyR5xkmntZ6B/m1k+KyJtuo=;
	b=K2IscaLVxn30hZHwFBozNA0pxKw/d6RVND0OpxbA0zyhvpZeRIVdCWO3Y53TNQMV8qO4
	 OFycZtbGbE7NGrGn/g6xkhRvMSatLEUn97Dr/ArX+vxhqlxuAYzZmn+F2elN1O1arQYDH
	 3z/XCFjU7bp4mpYDl3q4SImeDw+oKeulTN8iAfpP3Fryln2IEw7+dPLi63a6OlkU8QLAz
	 RH4oEEzXAvChdksAtP+uKRr+VAyn1sMDOng9/jxq7mx84kKe9jd6TkidMbpa4bJ1Bb66h
	 DqMVLzx4H5ZfJz+oXbZFteaoXc0Lgm0K81ron3qym7hECJ3lYl2XIpY8653+5hxNkfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=L4amvnnq;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A24F606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A24F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=L4amvnnq
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so1005110f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796884963; x=1797489763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NXSy1wp4v5UxB0uIsjZyvyR5xkmntZ6B/m1k+KyJtuo=;
        b=L4amvnnqnT/zj6LQL2UioRpydWmVPVhOKYryNiXZoRYmdA52wOOLTMBuzTocAkjtsU
         HTtoUCsLc0xL3yPbv3RoymVxbtlWzXgxHTAQKnNH43ie1NZWpCoEfWSDnpWVA83frDTj
         7Cr/gRljGWjFefidXBiZjvraFR46f/7pNcq8wCyTHfNtXWX+1xi0GK6X/YCWbI+u5row
         4KG2/rZg9AU0PLh19LK90Z2kV2KH3LSA+jKV3a6NWIM3zMXYkdTEhUANh6TnxpX9Jc/j
         mUgChQf/ckTRCdLw2gCw5FhQFVBtls09gOCpnwyEnzYtaL81xzkdjJbYhj/lAfmmYDw9
         e3RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884963; x=1797489763;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NXSy1wp4v5UxB0uIsjZyvyR5xkmntZ6B/m1k+KyJtuo=;
        b=U9wyhL1Gko21VcS3Xm2L+jOfrfjRqpGmzPbQ9vz98WVrOpPmuKuFKyDDm2uNeyxzX7
         dPfZ/YcvLI46u7aaUwLlTTu8kHNHqhJsOE6jM8fE++bMZZNVhNNeDLvEF3+ReGefNeri
         29huBPLdmD/EsFH4FywUOUAkHXMOkJXjdlI9W0UNqeZuArTOkp/TVvDvveBZEWwt5cY5
         eA0ijSoapZjdgMOfMuULZSgpiEU+tTafkvYToVPQt52YPqUXmerwbz1sxwJK29eIwmfB
         edkkcAhOYfTJMTl7w4fZIZHPjPn54UDD0IjdDXukRoycWp47qinf3swgIIMMH1jlpDKt
         oqog==
X-Forwarded-Encrypted: i=1; AL+hErEeFcE5XbM/hdhaehwMilgm4Fao0eeY20NkRq8JreGLpFjQ+4AyxQGZWTRyXalc9qoX1GUC/AJ4AgLLRms=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrSrLzblx60ERuv87dK1Qw9YJDjo/7pbZmSL1xvwF5fXKDkZOF
	vCSHBt5VUt/RLZdjCMPphFAUd0FDter3VRxjy0ZowAkfHNryXTo09M0qgIKlI05CW98=
X-Gm-Gg: AZFdTZcrRNFWsoz1HIleDdq8wXc2DMDpB1xsOXZ8wIcg6c/kmhqvzvOTVpSf0QrUDoH
	awf/8pJyAJBpBKfGe5WUO2VsVWVGnsmtok4YSQsFpdn0pQAMT8wd+YZJTFEgmTgElppx8Bh9KUv
	mtCRc0pfVSTzgtkwoqmeJSScz0CO/LcVfH2LQgUZkrkT8NKYContYzaERXwJhwtAGNScfsJSifp
	v7RcYcNtYj3Akj9mkXThDECkfY+UHxpUN1gMDH25u+t7Sz6aqf7l51ZTH6MugIlG3uHazyBpu+L
	0V4Gnd74JIXKy4v2PhFynYuNJqGOWK8oX8pyPcM/06ebwz/qYJRZotLABUJ2kCxLQjcVlprYVlc
	roZ7QkOKjEyBGM/0CsfA7AHELLke+Lgblz+4EwMiVRGvv5YoSVEPAJlj6WJ0VtCe+XCj5bBUNYB
	smtx/xn9OCvUtH2haYz/WSqV+LqcdvpXPkP30e5aSsY+NapOgK7cmxla2D71kRINqpYnbJtqu6x
	OZepIl4oguqYVH96sSX0ukC9h1I0vIdZ0Fj12wfTLa+aSws37Rjf76LTP5mDFz1OwpYKHmC0lqt
	1jYBaKhSzJK5G8xlsmp1LgCG12D15T/tNmFDviqc71DoqY7ircyo3Q==
X-Received: by 2002:a05:6000:455c:b0:4dd:1803:25e7 with SMTP id ffacd0b85a97d-4e046db9cadmr6212987f8f.19.1796884963303;
        Wed, 09 Dec 2026 22:42:43 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a3380fdsm10733392f8f.55.2026.12.09.22.42.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:42:42 -0800 (PST)
Message-ID: <0fd26786-0697-41e8-a0f0-1bfaea95783a@suse.com>
Date: Thu, 10 Dec 2026 08:42:41 +0200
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
Subject: Re: [PATCH v3 1/8] x86/virt/tdx: Add interface to generate a Quote
To: Peter Fang <peter.fang@intel.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, Sean Christopherson <seanjc@google.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev,
 kvm@vger.kernel.org, Xu Yilun <yilun.xu@linux.intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, Chao Gao
 <chao.gao@intel.com>, Xiaoyao Li <xiaoyao.li@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, Sohil Mehta <sohil.mehta@intel.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Kishen Maloor <kishen.maloor@intel.com>,
 Elena Reshetova <elena.reshetova@intel.com>
References: <20261204182022.324230-1-peter.fang@intel.com>
 <20261204182022.324230-2-peter.fang@intel.com>
 <4278bd1e-53b5-4acb-8c49-b6788f7696ea@suse.com> <axn4iLeDdKZU2meJ@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <axn4iLeDdKZU2meJ@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 10.12.26 г. 2:55 ч., Peter Fang wrote:
> On Wed, Dec 09, 2026 at 04:35:28PM +0200, Nikolay Borisov wrote:
>>> +
>>> +	/* Populate the linked list. Allocate new nodes as needed. */
>>> +	for (int i = 0, pages = 0; pages < num_quote_pages;
>>> +	     i = (i + 1) % HPAS_PER_NODE) {
>>> +		if (i == HPAS_PER_NODE - 1) {
>>> +			u64 *new_node = kmalloc(PAGE_SIZE, GFP_KERNEL);
>>> +
>>> +			if (!new_node) {
>>> +				ret = -ENOMEM;
>>> +				goto out_free_nodes;
>>> +			}
>>> +
>>> +			/* Write the 'next' pointer. */
>>> +			node_entry[i] = __pa(new_node);
>>> +			node_entry = new_node;
>>> +			num_nodes++;
>>> +			continue;
>>> +		}
>>> +
>>> +		node_entry[i] = page_to_phys(quote_pages[pages]);
>>> +		pages++;
>>> +	}
>>
>> How about this:
>>
>>      14         for (int i = 0, slot = 0; i < num_quote_pages; i++, slot++) {
>>      13                 if (slot == HPAS_PER_NODE - 1) {
>>      12                         // current node is finished, init a new one
>>      11                         u64 *new_node = kmalloc(size: PAGE_SIZE, flags: GFP_KERNEL);
>>      10
>>       9                         if (!new_node) {
>>       8                                 ret = -ENOMEM;
>>       7                                 goto out_free_nodes;
>>       6                         }
>>       5
>>       4                         /* Write the 'next' pointer. */
>>       3                         node_entry[slot] = __pa(new_node);
>>       2                         node_entry = new_node;
>>       1                         num_nodes++;
>>    2627                         slot = 0;
>>       1                 }
>>       2
>>       3                 node_entry[slot] = page_to_phys(quote_pages[i]);
>>       4         }
>>
> 
> Thanks Nikolay. This looks cleaner. However I'm thinking of rewriting
> this so the loop doesn't do so many things at once. Perhaps you could
> help take a look then?
> 

Sure, let's see what you arrive at. But looking at this loop (not 
because I have written it) it seems the intention is clear:

1. We have to iterate num_quote_pages in total
2. For every HPAS_PER_NODE - we allocate a new node
3. The gist, which is assigning a page address is a single line.

I don't see how this can be simplified further without introducing 
function calls which imo will hamper readability because you'd have to 
jump across functions. But in any case let's see what you arrive at and 
what others have to say.

>>
>> <snip>
>>

