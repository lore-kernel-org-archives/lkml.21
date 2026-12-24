Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073769;
	b=vBnWzPnDzp80K4mYwLYKn+Vu4RYIqjESEyf1dBChfO5mQl19y94bKf//g1dj9r7WwUe4
	 0qW1V6U7J0Szf/xV/RlCo4RucCYdwyEhH6FDdwYYKWP7vxDy/JXOGAEZtEGgDPhUSdlNN
	 y/rcHY7cXIZtTe80ytaQk91zV+5OtleqawjQB6pC9L1eyxsu9mdqYGcdm86+9G1uA2LyM
	 /zUEt5U/f3+JqINuDqTl29mMBLfpJ5DujXh0XAWjCV8n+RKjHEudRAlSrTSykSC+eRLkE
	 gAeRs0ztbt28I+2sE66j28t4xdEizh9RPq63hmpc7NRFqLsxgZqTKm44KcFEAjJbcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GGW+vTYbiAnrBhCFpenn5YPZaBj5RU1DvIZZxhplXoI=;
	b=THAod2UrkHq9M5gt4DUu/CZKFE2CIIf+O0dyGCuwpregeKV2zIz+gq+hLF6sglD8oWMk
	 r/48ickk5w2rQp6fF+peguucga+B+GCz4Qt8O0ehysmPg+K2yfaJuPU+eOBzybrBwPhZW
	 gSoRIuU32qTYz6lnfTkmF0dCc29KvW7/gHM/7uaQ2qzrVxHQj653w/0F2ZLGyrAZUsx4A
	 mTqZ2TBCqzdJTHIwy1BsALBfuSVeskoTGnSW2thudJemF9gzRP0W+hrbiw3vZgjFtw3Ld
	 a1UcA0S0JU927oC2bitZ8XdKpFun9sgactQE+uNOpijzpQTKmUmEQBNucpG4jNCyu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=cwIlFokz;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DCB4606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DCB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=cwIlFokz
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f22cb83019so1239728b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798073768; x=1798678568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGW+vTYbiAnrBhCFpenn5YPZaBj5RU1DvIZZxhplXoI=;
        b=cwIlFokzRrnaO7qopjbMJjIksGtpAKMB0zTW2b3+2gbYJ+l2UpAEqxYRqBWdMSfHBj
         SiWroLDVvGHftPNpRrArzzzIbyivsvZNBt35LycLkU6sgE6lUshglnHTKmEY/SgEVgTA
         wZaBRhAiG4Y81eviCYXVNY753krCkqXWtRu2ovNtzxuivs6ax2pDwqmLNhsdcLU+Nkbw
         AYkuBFcXN5ZUJdLQkVG6dFMVldyN+K/2tLQxvxQo/ZJ/omiZLrAObA9O84Yu/XD8yNF/
         7+x0+ukSEv252Cqxu5l5/tKspnPxVh9FzGSoKVabRIyT7pI9XAWL27a0nH/sa86etlzj
         BSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798073768; x=1798678568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGW+vTYbiAnrBhCFpenn5YPZaBj5RU1DvIZZxhplXoI=;
        b=QjxXrP6aPtpk+kUfD9M//NuwYJ620+lW455ra/qphqdNc4BxcNE0crmC387QhGmMHq
         c+CiyWJ0gvQ13pco4MWywEHOXe8HcPPlyx2Use2w6UssXcf05DWgci7GgksBRZmtFOsj
         1pQuju2oeYl7N35uOdUxLkXR4x/ZxU+jl00dvCRoZP2ThWj4OdRsBomTQ37p0JOXSHcM
         u+OouMewK11uhKQBFUZdS0cxINhXP6ZA1uWSzRhs4MnlQc/xmzNZ51KCVjquvOIPE0Nb
         TdbbvHX3HvywIZ6eCz66h4LZRf4qtIcMSezH3vlu5ySuG5EYg+vJGb6YxP3qjro7nmDT
         MUHA==
X-Forwarded-Encrypted: i=1; AL+hErEyjcKl6Rz9LrC09mp+gKKYP0PnNsbIRXLOEC1V7/Ww4b6rs+Ezf9PS8M5BPgF6YWdK8io+tPIEBdanVC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXgRbsvmxxEmnmM+bmXU5bM+r4+4WlPcycRcR9qV1oeMsYDsaq
	GhTiqDoQCSVw9zmBHgfMkcDuAxmuDv5n7Xk7QCE0i0CdzCb91qkkGGlXuQnB/z3tdoHDKpT898e
	Qe5LY2VQQ8A==
X-Gm-Gg: AZFdTZeHq/b4q/KaC7H6vu5ihetofK2AkIDtFCoxBDDxSpoRmJHuO8CBg//CuHdKlSd
	0D/DtdgU8KWVXHnZ1S17gS4b9VYPZNlYrO8WRCHIexfOEsJCp945rfJoyNm5V5aQIkyFap6JOgh
	YL3VMy+ynXgYmLqEPsrj4Ve7LhssNeQfHj8S0Xh7qNCpTRGMwkF7QAboFbGk9BDvihXcsDd9z7B
	4BA3DtjtES6EmlL0CpYFyB3T5jSzhz43xKgqOykWEc8FOhiALN6+30n3UveBYFj9lIXWj0bDwsg
	gYWM6wBjQUt67RA6TtTfpuWgEaUegviOnqof/61KYAJgS8No4Qi8jpHaeu9BIqaw5TIEVUihC0D
	hN/vlxjyjAEBA4tlqDIEv8A8ysY/ZyA94Gg2rs9MG9wuuV5ErfLcQ8nImPmaARRwRvWQw98sGGW
	lkBHQ8MNk7nKx6ZDZzYZDmrF+S6796g06dzZttth8qO7Z6xqTqBwVtFQ4BC2sOgJQUovJUcae2+
	ptRYfIIlHoTN2FtyG5mBUm5i6dJRvMvKaLw7iHCFWS+pnb76l2w2drLYtx3KjMr7Ac3oAPs74xk
	TjOX5oh8cHnpMrre7QeGk6QD1DhSXeETAlMrIjk2HgmyTMzhJQHby2Cvq0DPjB38/fZ+msODGrl
	0QAaC7jne66bLQ6bWWOJg+N3ry66bAzxzNALsP999QwLd4Vd4Rqjd2jp0uwDKx+FQ6yGm83y0i3
	n0mejJUT441xWiJKUguVu6nrf03MkkZh1pbYPm
X-Received: by 2002:a05:6a00:f87:b0:8e0:e493:ca26 with SMTP id d2e1a72fcca58-8f274b9ccc2mr5154982b3a.4.1798073767657;
        Wed, 23 Dec 2026 16:56:07 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-2c7d-4df1-bd3c-f324.sta.dodo.net.au. [2403:4800:34cf:9200:2c7d:4df1:bd3c:f324])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm11964965b3a.2.2026.12.23.16.56.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 16:56:07 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Christophe Leroy <chleroy@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Thu, 24 Dec 2026 11:55:56 +1100
Message-ID: <20261224005556.51719-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <7e140d61-0931-4332-bfd2-4e6aac83a12f@kernel.org>
References: <7e140d61-0931-4332-bfd2-4e6aac83a12f@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026, Christophe Leroy (CS GROUP) wrote:
> So the above anwers your question, accesses to a guarded mapping don't
> need eieio

Thanks. With that pointer I went and read the 64-bit side properly, and
it says the same. Power ISA Version 3.0C, Book II, section 1.7.1
"Storage Access Ordering" [1]:

  If two Store instructions or two Load instructions specify storage
  locations that are both Caching Inhibited and Guarded, the
  corresponding storage accesses are performed in program order with
  respect to any processor or mechanism.

and the programming note next to eieio in section 4.6.3 "Memory Barrier
Instructions":

  Because loads, and separately stores, to storage that is both Caching
  Inhibited and Guarded are performed in program order (see Section
  1.7.1, "Storage Access Ordering" on page 823), eieio is needed for
  such storage only when loads must be ordered with respect to stores.

_memcpy_fromio() only loads from the device, so for ioremap() that
settles it on both.

> Don't understand your reasoning. Above it is said:
>
>    eieio could be useful in the rare event that a region where
> speculative accesses are not allowed lies in the middle of a non-guarded
> page

I was reading the ISA, not the 8xx manual, and I should have said so.
The same section 4.6.3 lists what eieio orders:

  1. Loads and stores to storage that is both Caching Inhibited and
     Guarded, and stores to main storage caused by stores to storage
     that is Write Through Required.

  2. Stores to storage that is Memory Coherence Required and is neither
     Write Through Required nor Caching Inhibited.

ioremap_wc() gives Caching Inhibited without Guarded, on hash and on
radix. A load from that is in neither set, so as I read it the eieio in
the loop orders nothing there on 64-bit Book3S. What you quote for 8xx is a
different case, and I cannot make the same claim for it.

> The question is, do we want ordered reads when reading a write-combine
> mapping. If yes, then eieio is needed for reads.

For 8xx and the others the argument has to come from the API then, not
from the architecture. device-io.rst says of ioremap_wc():

  * The CPU may speculatively issue reads from the device that the
    program didn't actually execute, and may choose to basically read
    whatever it wants.
  * The CPU may reorder operations as long as the result is consistent
    from the program's point of view.

so I read it as: a driver that asks for ioremap_wc() has given up both
things the eieio could protect. The same document also has the sentence
you pointed at first, that memset and memcpy "are not guaranteed to copy
data in order", next to memcpy_fromio(), and it does not say which of
the two wins for a write-combining mapping. Arnd, is the intent that the
block functions keep the order only as far as the mapping does?

> Best solution in that case would probably be to have two versions of
> _memcpy_fromio(), one without the eieio for guarded mappings and one
> with eieio for non-guarded mappings.

_memcpy_fromio() only gets an address, so the caller would have to say
which kind of mapping it has. I would rather not go there unless there
is a user that needs ordered reads from a write-combining mapping.

>> If they are not, patch 2 is wrong, and _memcpy_toio() and _memset_io()
>> have the same problem today: they have no eieio between their stores,
>> only the mb() at each end.
>
> Which is correct I think, because you want ordered access only when
> writing to a guarded mapping not when writing to a write-combine mapping.

Agreed, and the ISA text above covers the stores to a guarded mapping
too.

If the answer to the question above is that the order follows the
mapping, I will send patch 2 again on its own, once v2 of patch 1 has
been looked at, with these references in the commit message.

> DEF_MMIO_IN_X() and DEF_MMIO_IN_D() have the same sync so I would keep
> it until further analysis.

Agreed. Neither patch touches it.

Trung

[1] https://openpowerfoundation.org/specifications/isa/
