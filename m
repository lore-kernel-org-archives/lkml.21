Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885129;
	b=YBGtPuzrnG1hPMGqOfCWflCPaBHyXF5wL4gdJl6DIo9R0YnWVLmJ8LL+g9oZKmNH3HGW
	 Ot/w8ze5zUUDkcEjtg7P9x9sV7SQDARLduRebPT71lJAXnjsPl6pwF4wviqmRW41YNWGA
	 27lgxk4CAtYFLskyA4rubQfiFffTl8+/zu07QnpcBL1u2RAdu5ZsFGjAs5XKH+Hcb8PzK
	 zcwrxWyCDZBVlS7zY3aYUoBbZU2GW8NLVnTi45HyawObjtCioYCrHk9mfCDUDLgUemmIi
	 7rVpytuQ0NLVymBNBTA7onhkoIBK68doUJOFH6HkMXb6tobAM6/Ws3RAhQhTZWLugfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xjF9jcw9t43yflR/DYQ5Z/jUyFsjsk7cgw1clrMmx80=;
	b=i99mCOHGJOwZYWDgIYRX78mr4RtTidm+JDmSHqHzzDVsGBpcACd3CFASQu4WG8FkBmdz
	 A1cNZ0KQhKSyqY7extGjh9Rg1CfE7+0fb7msWHkk6LSzCykhQyGOh5r5+Fr/HnFUztcFl
	 Di9qt/6WO+LtRh4xRgHj+90L5FOVydcPGMA7BVyvq4eJWkoNZWJO0Qivd565L8DcxflZK
	 BHCVl/C8zf52K6MqvVvc+Bm7yCrHW8haD+xeOb5edh3QUTFJmFjEPds41hGUUgLRob/Kd
	 nYV31gz2COse76PrEJBYV7VnA6NOl94/mXe6ubmNtciFe6K/oEGf+qJOgYc4EhzHsdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=d5L8Xxpe;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B1F606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77B1F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=d5L8Xxpe
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so12571005e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796885128; x=1797489928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xjF9jcw9t43yflR/DYQ5Z/jUyFsjsk7cgw1clrMmx80=;
        b=d5L8Xxpevngi80ndFYBNmy0AZLr3bUmfOTRI7/jP0g6rUyEyegCp/275yZ3yLq7h7f
         ACUExn7BBa1+/5lpL0sfQD8x1bqYCMY9QuZ9tjv0g4JazhTVusTTxVtDICnM+egz781e
         lutbaqPhaaR+FAIwGMAs6VSGHPx0UfaMFDFbjrqCbId0oMCVr04aDNJLdYETDI8vOCRD
         gQuSCiS03A57OlIfsTcKuV5Ct2XiqKXmXxbVhAC/OkpUwCdwxiJEf8KV74VTIjnGqqKV
         wbiqneQqQDkAOr1SM4h7z4d2jLfzn3jl5rMGYGtPAxoIXSXAos85Vh0MfIkLCoShfqz4
         J8qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885128; x=1797489928;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xjF9jcw9t43yflR/DYQ5Z/jUyFsjsk7cgw1clrMmx80=;
        b=iQPDnrbpjBGkLPCaUkeOLK30QLbN8Lnp6TCTzkW/ZKSJ7BaW9SR4JEX4m/uVheXwmu
         MFVeGy1R08kcorMiRBDqW6UuJCyI2nQs3GUHSCPn7Mdg7EnC+vfPRTk9trm4eISb/Vj4
         L3WlgwcRcAjlq2CbWuAHGtX9r0o+hgLKcJ25qk8fM/5w3I4YkrseEYJXGOC0H228d2PX
         u2Ngpc2+jga6aM/w3y5x+3sYJKFWMagqk9Q1N9YhLrL3gGK3KuYsAQmIfe5Z2ycYHm0x
         Edz6X3KQpkcRnBBGrj8Sy5MEqRJZt2PAURYFpIN27AUemNRMJ5nRAGZ0RK9UHeGc8RO0
         TZOw==
X-Forwarded-Encrypted: i=1; AL+hErEtyeed4ATYIQUsZj9tYgTTj3FPT8EEhcK7L+zbbpGAQmTUBCHguPTRptUBqZberm9FuGyGMtc+WB9SxOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8flLAhkmSJbv78owBdWClU/m5BnDdRRkcW4/pIAK5l0xTr3BKZ
	LEwWu7qRQ9ninXHUBzsezxFjvBtynu/b6E3udmBUU9K5F/LZsJTT8Zl7K4Hj1qnHx+0=
X-Gm-Gg: AZFdTZch42I2kT78QOvIf9/DNyyQkniP9L1W4h+Sws96PnQuuCQtuf9vwUFMstwLQWb
	HU/sE10wbW6ExX/ZGHe7ivig670LZqYclSAnMy7CKtcl7o1pU6dBkGfZN8cUPlKVfebrpCo8TSg
	xiLyIR9G4uqDUuhvFBlYcBBSns/JLMZHsiGxzA3kAMASIBkTlQEVt3uJ7KAJCM1HEGTy5A7/IaY
	f0zavQIIMwbD0gA2beuL4IYvIi7/157U8g0CRq0vnInsdrViF+ioeMG7x5Z5Trv9MYIuKQEMm+a
	NlQQRiAXyBCLpZI6bv+KdmJGWYAq5XfquIN+GHnSEmPbJYghdvsboQN+H717sLwppR4Qa5BlY/A
	RU6U2DVmu0D+JTDjcTTncbQcOvJ4QNs1FarCwvldW8jaSxLn22qXZ3bO7DZnLee5xHD5ZorixjW
	kf28YKVp5CEcc/PQOjOScPBVF7WcesPZhzUYwExRnJMTz08jTpXwEoa6tDGFMbLFs5zRZJfew41
	zLzdv8VeQO9hpqeS6DkDNGe4mubGNs+D5Re86kyUPWWPsGHSO4OStytLj0QHUpasw52u8QhCGu+
	Cp3EeJbo4YxTqRWAtFpJnAjE9fdKmqbepYPe2JYCQJGYTKRiDzWnxw==
X-Received: by 2002:a05:600c:8b63:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc0ecc7b34mr97170075e9.2.1796885127839;
        Wed, 09 Dec 2026 22:45:27 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm44053985e9.13.2026.12.09.22.45.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:45:27 -0800 (PST)
Message-ID: <dab133b2-ccc3-4000-addb-9c8891a9cf76@suse.com>
Date: Thu, 10 Dec 2026 08:45:25 +0200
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
 <02b242bb-088a-42b1-8760-87483a36ecff@suse.com> <axn76QgLsAWX2p8J@intel.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 xsFNBGcrpvIBEAD5cAR5+qu30GnmPrK9veWX5RVzzbgtkk9C/EESHy9Yz0+HWgCVRoNyRQsZ
 7DW7vE1KhioDLXjDmeu8/0A8u5nFMqv6d1Gt1lb7XzSAYw7uSWXLPEjFBtz9+fBJJLgbYU7G
 OpTKy6gRr6GaItZze+r04PGWjeyVUuHZuncTO7B2huxcwIk9tFtRX21gVSOOC96HcxSVVA7X
 N/LLM2EOL7kg4/yDWEhAdLQDChswhmdpHkp5g6ytj9TM8bNlq9I41hl/3cBEeAkxtb/eS5YR
 88LBb/2FkcGnhxkGJPNB+4Siku7K8Mk2Y6elnkOctJcDvk29DajYbQnnW4nhfelZuLNupb1O
 M0912EvzOVI0dIVgR+xtosp66bYTOpX4Xb0fylED9kYGiuEAeoQZaDQ2eICDcHPiaLzh+6cc
 pkVTB0sXkWHUsPamtPum6/PgWLE9vGI5s+FaqBaqBYDKyvtJfLK4BdZng0Uc3ijycPs3bpbQ
 bOnK9LD8TYmYaeTenoNILQ7Ut54CCEXkP446skUMKrEo/HabvkykyWqWiIE/UlAYAx9+Ckho
 TT1d2QsmsAiYYWwjU8igXBecIbC0uRtF/cTfelNGrQwbICUT6kJjcOTpQDaVyIgRSlUMrlNZ
 XPVEQ6Zq3/aENA8ObhFxE5PLJPizJH6SC89BMKF3zg6SKx0qzQARAQABzSZOaWtvbGF5IEJv
 cmlzb3YgPG5pay5ib3Jpc292QHN1c2UuY29tPsLBkQQTAQoAOxYhBDuWB8EJLBUZCPjT3SRn
 XZEnyhfsBQJnK6byAhsDBQsJCAcCAiICBhUKCQgLAgQWAgMBAh4HAheAAAoJECRnXZEnyhfs
 XbIQAJxuUnelGdXbSbtovBNm+HF3LtT0XnZ0+DoR0DemUGuA1bZAlaOXGr5mvVbTgaoGUQIJ
 3Ejx3UBEG7ZSJcfJobB34w1qHEDO0pN9orGIFT9Bic3lqhawD2r85QMcWwjsZH5FhyRx7P2o
 DTuUClLMO95GuHYQngBF2rHHl8QMJPVKsR18w4IWAhALpEApxa3luyV7pAAqKllfCNt7tmed
 uKmclf/Sz6qoP75CvEtRbfAOqYgG1Uk9A62C51iAPe35neMre3WGLsdgyMj4/15jPYi+tOUX
 Tc7AAWgc95LXyPJo8069MOU73htZmgH4OYy+S7f+ArXD7h8lTLT1niff2bCPi6eiAQq6b5CJ
 Ka4/27IiZo8tm1XjLYmoBmaCovqx5y5Xt2koibIWG3ZGD2I+qRwZ0UohKRH6kKVHGcrmCv0J
 YO8yIprxgoYmA7gq21BpTqw3D4+8xujn/6LgndLKmGESM1FuY3ymXgj5983eqaxicKpT9iq8
 /a1j31tms4azR7+6Dt8H4SagfN6VbJ0luPzobrrNFxUgpjR4ZyQQ++G7oSRdwjfIh1wuCF6/
 mDUNcb6/kA0JS9otiC3omfht47yQnvod+MxFk1lTNUu3hePJUwg1vT1te3vO5oln8lkUo9BU
 knlYpQ7QA2rDEKs+YWqUstr4pDtHzwQ6mo0rqP+zzsFNBGcrpvIBEADGYTFkNVttZkt6e7yA
 LNkv3Q39zQCt8qe7qkPdlj3CqygVXfw+h7GlcT9fuc4kd7YxFys4/Wd9icj9ZatGMwffONmi
 LnUotIq2N7+xvc4Xu76wv+QJpiuGEfCDB+VdZOmOzUPlmMkcJc/EDSH4qGogIYRu72uweKEq
 VfBI43PZIGpGJ7TjS3THX5WVI2YNSmuwqxnQF/iVqDtD2N72ObkBwIf9GnrOgxEyJ/SQq2R0
 g7hd6IYk7SOKt1a8ZGCN6hXXKzmM6gHRC8fyWeTqJcK4BKSdX8PzEuYmAJjSfx4w6DoxdK5/
 9sVrNzaVgDHS0ThH/5kNkZ65KNR7K2nk45LT5Crjbg7w5/kKDY6/XiXDx7v/BOR/a+Ryo+lM
 MffN3XSnAex8cmIhNINl5Z8CAvDLUtItLcbDOv7hdXt6DSyb65CdyY8JwOt6CWno1tdjyDEG
 5ANwVPYY878IFkOJLRTJuUd5ltybaSWjKIwjYJfIXuoyzE7OL63856MC/Os8PcLfY7vYY2LB
 cvKH1qOcs+an86DWX17+dkcKD/YLrpzwvRMur5+kTgVfXcC0TAl39N4YtaCKM/3ugAaVS1Mw
 MrbyGnGqVMqlCpjnpYREzapSk8XxbO2kYRsZQd8J9ei98OSqgPf8xM7NCULd/xaZLJUydql1
 JdSREId2C15jut21aQARAQABwsF2BBgBCgAgFiEEO5YHwQksFRkI+NPdJGddkSfKF+wFAmcr
 pvICGwwACgkQJGddkSfKF+xuuxAA4F9iQc61wvAOAidktv4Rztn4QKy8TAyGN3M8zYf/A5Zx
 VcGgX4J4MhRUoPQNrzmVlrrtE2KILHxQZx5eQyPgixPXri42oG5ePEXZoLU5GFRYSPjjTYmP
 ypyTPN7uoWLfw4TxJqWCGRLsjnkwvyN3R4161Dty4Uhzqp1IkNhl3ifTDYEvbnmHaNvlvvna
 7+9jjEBDEFYDMuO/CA8UtoVQXjy5gtOhZZkEsptfwQYc+E9U99yxGofDul7xH41VdXGpIhUj
 4wjd3IbgaCiHxxj/M9eM99ybu5asvHyMo3EFPkyWxZsBlUN/riFXGspG4sT0cwOUhG2ZnExv
 XXhOGKs/y3VGhjZeCDWZ+0ZQHPCL3HUebLxW49wwLxvXU6sLNfYnTJxdqn58Aq4sBXW5Un0Q
 vfbd9VFV/bKFfvUscYk2UKPi9vgn1hY38IfmsnoS8b0uwDq75IBvup9pYFyNyPf5SutxhFfP
 JDjakbdjBoYDWVoaPbp5KAQ2VQRiR54lir/inyqGX+dwzPX/F4OHfB5RTiAFLJliCxniKFsM
 d8eHe88jWjm6/ilx4IlLl9/MdVUGjLpBi18X7ejLz3U2quYD8DBAGzCjy49wJ4Di4qQjblb2
 pTXoEyM2L6E604NbDu0VDvHg7EXh1WwmijEu28c/hEB6DwtzslLpBSsJV0s1/jE=
In-Reply-To: <axn76QgLsAWX2p8J@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 10.12.26 г. 3:10 ч., Peter Fang wrote:
> On Wed, Dec 09, 2026 at 04:40:39PM +0200, Nikolay Borisov wrote:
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
>>
>>
>> According to the spec if there are no more linked entries then the last
>> entry must contain NULL_PA(-1) this is currently misssing from this code. So
>> even if you make the LLM fix it or use the version I provided the NULL_PA
>> handling must be added, because otherwise the TDX module might go off the
>> rails.
> 
> Yeah, my previous versions were more conservative about this so this
> used to write NULL_PA to all the unused entries. The ABI spec [1] also
> says the length can be supplied separately and the TDX module will know
> how to walk the list. So in this version I just let the module do the
> right thing since the length is provided in R11.
> 
> [1] Intel TDX Module ABI specification, Section "Physical Memory
>      Management Types"

So 3.5.3.3 states:

HPA_LINKED_LIST is a linked list of 4KB pages, each containing 512 
8-byte HPA_LIST_ENTRY entries.

The first 511 entries point to 4KB-aligned pages. The last entry, if 
applicable, contains a link to the next HPA_LINKED_LIST
page. This link is a shared HPA. If there is no next HPA_LINKED_LIST 
page, the link contains NULL_PA (-1).

The number of applicable entries in the list may be implied by a 
separate parameter, e.g., specifying the total size of data
contained in the set of 4KB pages pointed by the list. If such parameter 
is not provided, unused entries must be set to NULL_PA (-1).



So the 2nd paragraph states that if there are no more linked entries 
NULL_PA has to be set. And the 3rd paragraph is what you described. I 
can see why having a separate parameter is sufficient but then this 
makes the spec somewhat ambiguous. Unfortunately the spec is written in 
such a way so as to give leeway for interpretation. I guess not having 
the NULL_PA is fine, however I think this aspect must be specifically 
called out in the changelog.

> 
>>
>> <snip>

