Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976432;
	b=eL4TdP35i+6k6w8ZxibkjQxf7FSBBzeMmDgJkQU0lCfrIAFrpI+VejQC6cMruZgIfdXe
	 DMSo8AOhKX+HzDf96J3sXQF/MRVLmiAzhmJRWL7QjqwFe4scgtq/erWggUec2JIa+jzEb
	 +FvcNDFmYDHKsOdPJuu6jM+G6/bDzooB2KwjTQZ+lYEKjpRKeIkja0/j4w088/Zrj88mW
	 4vG52ycUn5r+11hqK4mlBtWaEbPtfLPPdNyVwJVoYc1yAem0Ygx1piO5JkCG+3o+puS+7
	 L7uk13fcTpe/FV97jUuu1SMYLsbp90kHfgdcApitu+VhQX4qJD6hPmwr9A8Ez8YvJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PhVw2KPl4fp5JfbSdqPLc4FiGwvoObFrfr/ovwl8ZtU=;
	b=BzoSOY4716ss6SFtvUdf6eNkuKVlrSy89Za2q2XZHyXd30ujSmA6Jydxp8nlgFRAr+GT
	 NevuwaDMbnrJDdAbJk24Kh5jonHkoCY6DA7i8/rZID2Wuk0L8iL8z/O4tInD8Jdi5/TzE
	 LdpJVxVQ6qBqHv4T2PWypayowr/jMzhJkpNL7AFzgsECE18gc/Q/L8zQhIUwIxvgt72oH
	 6V4laYGrqoBsgWFigA59IjijCK1d1hPoC1hERC+vlrQDlIzs0pmLJuasnM/o2T+fwXIkx
	 s7jXUB8ixfNz/N4StfQ/QhxuqmZYrGoXw7ly65oTvZChef3QmBMjvYKnujVH7ZZKHTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULU3w3gD;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE26606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULU3w3gD
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so866893f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976431; x=1798581231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PhVw2KPl4fp5JfbSdqPLc4FiGwvoObFrfr/ovwl8ZtU=;
        b=ULU3w3gDHtTS3PFisAqAEJkauZf65pVQP1kjarSYf3bSHMhjhfDDbKztA+RPXU8DNh
         +KLVISSMvxZKCY4AsRl+urmuPDJdGzUhUj8QTtpqH9E/GULHB/B1AEztLc72CnkUz6q0
         D4PC6X7xft0mqNZ0ACo9Tp6aI1zcZnHnjCSenADmClUNR/0nhMIeWg6FIb1Zn6r7IZ1s
         6yq3mvVjPDrY/L/H72y3DSQ2d8fh/V5YRg4O3W/1L7vfKON8pipKqa+TIbFFYaP7lrt6
         Q7HRamEiyj5EieyXoRexS/Gh4WHNtyWNIWBOck7Vv6accIqx5aFDKXqLgbkiuBLfNpYD
         j4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976431; x=1798581231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhVw2KPl4fp5JfbSdqPLc4FiGwvoObFrfr/ovwl8ZtU=;
        b=oLeBHngOiWA2yoGPLIcudZbfRRZhKtcbpHmeK8RkCrotVwZQK6PRsOxnirk6St9XLs
         U+zCEnpDLYht5E/bcoF5+CcCNzQyHE9CoqUKs1Gkad5Em/4gz8xo0SNoDod4gNKiOy4w
         hcW7sBos4ghR7JmZVG/qGse6XQlo/lcpeLVTCOgHsU4FgG5oAHJT7Mw/MUqNtwT5OZma
         5UZsMFxmBVnDd4QbDak9dU/Q5OZ4RFbdobaaGD8h8JGGxsxMN8L25OI7+i1BOB022rvE
         OltwxCproGCegqVPRLQ7ixMm3ShCGgWeMDjAkRQ/KVodiJNArOhIt8k60iFmsXRY6sGN
         YoFg==
X-Forwarded-Encrypted: i=1; AL+hErFQUhtMOY9PoYsPeuMY0sXAl+4bN7nGe12PGQ+AnCNvqAu6IKBj/khP5Owv5qa9/Wue/L5XiJh3UdZ9cFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE35nWNVqChW8wFUjBQKyAbGyNibueoegD5pNQKcM0fYeHXJ+Gw
	xCkP0HOfgNGL/a/fhEV98JQ+mNsL2NQns5PQKGGGZ6lTHkbBN/f0mA9Q
X-Gm-Gg: AZFdTZek6OWkcKOXXGv+ZqhskvZF+Gw+6ZxCnm2RdzANpIupUxKwoPcPHSnJRhIrPKz
	V5KX2RSifCjUWC96XWT7fqAGxCJgovYKYwiSkSm7xPLdTRCPhsiqRXaUi+jmY7grMZvF18w0wVZ
	EB6By3N/Zhn+peaZzfW/l+5jJYVl8uCBTj1rEbTXWUvjT+3ErNZ19YRKHhEB70JS1i90MMVcRJb
	kRF/dSXuvVeNFfjCNR50q/T0gj1zcJyCkAuPP9tSSDOyYXRJKG2cUV4IEuHeJBcHtgZcOO5AfPG
	xN3LnCxrBerebsNeivbrSg2MRO3y/gvrn8FCGON5oWIv6zvRm2rbBz3x6FY5hRdLVE9ex8qyynD
	587krZ/zx2Io5/ebaV+OvGe15QABUoNhkStMROCmsrCUmr1B8zClAVXOF7AzovmK1JUAxnBPnEr
	NL006RVaOnf7UXDCH79RbzTt17TuyjM45XdYVKXKQjK7CjRytm0W+s/P6O1K9yOLEXsEYJA3oOH
	OfZefVZ5JW/ernuBY9/sGRriZ1M0tipRfY/4PBj6lnfWNX7kiq91tZMdtPh9JRlPCQqDlXC5UsZ
	ChZecBaJ0nW/sXVg9Fgy6p58+BnBl9WCQdb9LIfkWhXgw7bT1SJStIWGaCJCnXrEQD8UxJ1626I
	zzeJ3
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr8772021f8f.9.1797976430585;
        Tue, 22 Dec 2026 13:53:50 -0800 (PST)
Received: from pumpkin (host-92-21-235-9.as13285.net. [92.21.235.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm19327475f8f.25.2026.12.22.13.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:53:50 -0800 (PST)
Date: Tue, 22 Dec 2026 21:53:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Jack Wang <163wangjack@gmail.com>, netdev@vger.kernel.org, Andy
 Shevchenko <andriy.shevchenko@linux.intel.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Elena
 Salomatkina <esalomatkina@ispras.ru>, Simon Horman <horms@kernel.org>,
 Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>, Jamal Hadi Salim
 <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 linux-kernel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, Victor
 Nogueira <victor@mojatatu.com>, Vinicius Costa Gomes
 <vinicius.gomes@intel.com>
Subject: Re: [PATCH net v6 0/2] net/sched: cbs: fix 32-bit rate conversions
 and slope tearing
Message-ID: <20261222215348.740ffaed@pumpkin>
In-Reply-To: <20261222125056.04d147c0@kernel.org>
References: <20261209121301.66308-1-163wangjack@gmail.com>
	<20261222125056.04d147c0@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 12:50:56 -0800
Jakub Kicinski <kuba@kernel.org> wrote:

> On Wed,  9 Dec 2026 20:12:59 +0800 Jack Wang wrote:
> > This series fixes two 32-bit issues in sch_cbs, found by manual code
> > inspection:
> > 
> > 1. Perform BYTES_PER_KBIT rate/slope conversions in signed 64-bit
> >    arithmetic to restore software CBS shaping on ILP32 kernels.
> > 2. Convert q->idleslope and q->sendslope to atomic64_t to prevent
> >    64-bit tearing between cbs_change() and cbs_dequeue_soft() on
> >    32-bit SMP kernels.  
> 
> Maybe others will disagree but the second patch does not feel
> worth applying to me.

Certainly using CAS for 64bit atomics is horridly expensive.
(without considering sparc-32).

I do wonder whether there is just an excess of precision
and there is no real requirement for 64bit values at all.

David
