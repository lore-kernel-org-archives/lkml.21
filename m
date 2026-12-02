Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244190;
	b=5UOSlFvTGNGhhTNf+/V/ksAsp5mtiC40zTVzeCcOPl6nPktEk1YpdobxRH/zsUaNjlsE
	 hcw40faLfkQXJ2LfzUlqtcgbhqWkSOy6j4kiSLUIcqXPd7wNSXkly//IKar4N6Kur1ce3
	 EX8QNCfujvJm1HbYgce047TGNbo6S+m7SOCMMv3SZ2xar2qlvpKj6tsQGh0hTb/OZ4yDQ
	 SYlNU/l05oz2MJiJyDyODFW5X2VLoTts+JjBc7lwX0o1sOYBdnVBHMlQeXwVgE8s1jeKA
	 c/TiYsuVVkIvU25e5PQPfbZRCEVf56EUSQjvqOk6Z/USY1nx/QfUrxa29G3PJzXL7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
	b=r4w+loA1lndbiN8x0m010Z3IEqya+PmmYIfgRvjUx2mgNZiwBRl4CRLQMhVyofcGE+Xm
	 xWN0DE8n2+sUCY76vVbOyyl+eTBuExmq2w2jyi6WCPGkIKTY4t4lwaW0PJpddmyK0lxVH
	 xy3jtxYGPJpyjFLBg9pK+dDktI0ra1Ogzc3tuAATsHIfnpUBnbu2dxYKlWx8p6WR2lzIs
	 CUnoTkRogMrpuErt2M+UZplsAUQr8s6QFGMpJoZDN8sWT53TNlKLNO4oxNFMHLBSJhtkn
	 EZFZ6WQx0nEG1GXI9ybUvEodRNPhIyVZyu2+1FWCKwF9i4TOqc61eKKGR0Y6Zjpkrhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3DRPuxw;
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C902606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C902606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G3DRPuxw
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b897016acbso1354815a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244189; x=1796848989; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=G3DRPuxwcZs5tQicy3A2aDyoYNcjCnDYGRA/qSHwIxOH3K1r9OtSUVucQtjX28AG7k
         wLUbVDWBladW/pNHJa8Exd6uaN0nFXqZcdW5NvBc03XW6Htd30KK22Ubg1wBfMCPL/3I
         4FjULyedcaH12eUwjjbMJTOPCxBuYdY10R0Z9xI7h7ML33aYRG0Mg9asMT0d0P/k/LZJ
         xf0YQYquJeO+3uHGw7SbsdEr9su/tR6QuAM3gfwOEtLoAcG9mnOSR6hgsVtgidLptqBl
         gqmvHenPQqZ502MjrGe1mAoDtKtPy6ghOWoxz1BNV40Sv/61rSGpUgp1N4YLbQl97biK
         2jVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244189; x=1796848989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=gsrgctLZ7N6csGJuKiJBBQV3qqzG3hWsdE/COSnMap+6nSFFMofCsYy9Czt1NsMD7q
         Sgtyz8vQVD/TGs0JsZ0qxuRMicD/RqOXE9ITDgZs75IKzzjBc6NFpg9FeiKMh98Jve1/
         Ev1W2SpfCb1hYnrobn/RN1A093eaJO0MhaRJnyc3Clqa2gyXPxvyumxfXlAHXEGu4sXF
         i6lzgdi5kHlcBNWJ+G42vGw7N1Mn0S2vorr5HKAmhIZ4gMpQF5fA3gRygb8ftS9ZdwG/
         Yq+yHh2oUwcve5idgamhqWOsuuxPtjCeGXzDSex7lOPXGsSL+PCXFkkyaZxge6o8aiFJ
         DJkA==
X-Forwarded-Encrypted: i=1; AL+hErEmr+de2eMBfUhwSDvs0xoVJO8qf1XyNOirWGSTEOcw8uWUvzLxl5br8qKr9rf+IkTsC74dNura7AvOixE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DJnSH5K2519TzvaVBZlyTJSZsVca9gRBLCn4+0mS+VojnxV2i
	LNjf0N35biRzFN/gz71nHwz3AS96DvvSQEAHVRUrTgnp9nrkMoz6Vu2bj+u7f/BH3z33lj/kw7b
	zNeRurCZAiyEIpUjVBg==
X-Received: from edew5-n2.prod.google.com ([2002:a05:6402:a205:20b0:6b8:785c:1f3e])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1950:b0:6bc:31f7:146a with SMTP id 4fb4d7f45d1cf-6bc31f71491mr5776591a12.26.1796244188486;
 Wed, 02 Dec 2026 12:43:08 -0800 (PST)
Date: Wed, 02 Dec 2026 20:43:07 +0000
In-Reply-To: <2vxz7bhrvrx1.fsf@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com> <2vxz7bhrvrx1.fsf@kernel.org>
Message-ID: <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, skhawaja@google.com, sagis@google.com, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>
>> Pratyush Yadav <pratyush@kernel.org> writes:
> [...]
>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>
>>> That's not number of flags, that the number of bits in the bitmap.
>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>> + nr_optional.
>>
>> I could think three name
>>
>> KHO_SER_FLAGS_SIZE
>> KHO_SER_FLAGS_LEN
>
> This one sounds the best to me.


Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

I will wait for others if there are no objections.

~Tarun
>
>> KHO_SER_FLAGS_WORDS
>>
>> which one is more clearer?
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
