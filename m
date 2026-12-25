Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225698;
	b=lllQwQl1yryk4Mnb5Ry2wY1Z+WwwUaKMb8elhBszosvLeaA2q4WEevmPjNRyMhItnS4V
	 2iry6ldArnxmcHV+23K1VKMbL/9Y5206h4iXyzzFKFQ+/uh7to4ARxuifkhglgb4JUrL+
	 XLS2Q1klZe5JdIszS+CLCQhAbFZzfnpEufjBXBgw66HdcedoM3uvnN0f2ER+ZCi4Yhglf
	 ACLCz7uv3Vccr4EEDDRqroy6YIKQhi8kKipuhuW64Xv+n0nBgHC6FhZlVJMhoDZ0IqJP5
	 iOlaUyn+aZzl+6yhxt0KhAwxU25/PzRbKGg9Z+tIt6u1zDoDrFV5ILNasRNqhP5aEhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
	b=NvkJlcwTDAvB9ZXHhWkAga8QGstT6T3SmNwKvWy4rTqYndjB+3EAw3fD5APDR00csBC4
	 tj//MWgigcumCoaTHJrLh5z/He0/LlU9GbMKLcXsMPMPrSTThA7hTa50HQplFrqT3xcTc
	 cxh1vGBuZRGMQKweY9CWzS5ZtfE3FSnLKc0En5y35e4T/ottTooVwd6jSYidQKe99n95+
	 lYDc4i3VeO4AysV0YFBBWY+e0VG09JAoxvo7OHyVviCJql15Vt82CjPCG1kwW4UH3TcvG
	 mvh7MatM8+HqLaVA+oFTUYbRBCxtqG2pnRjpkhjodNw7lsJ0O2vRermhl5TXeMCblPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f7n06HL6;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D03606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 19:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f7n06HL6
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so19531065e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225697; x=1798830497; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=f7n06HL6ruKkTaSQgeYxdgmOvzNGW+Rkeojm9X6BTGOxlrTbqqtRbk4Tik87eTqxD9
         Fp6G6md1LOSOTqVYqfdv+C/Ut6BfnZWeQ+HQ0nCkSSAVh82W/Mnbab6VlgL4l2aeoYp5
         OAgSnH6XyvsoXc3lxL24RvH3EhlroQg01IHSI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225697; x=1798830497;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=GgYpzKmxfSZmY1qvcG4GSk87MBfBNMhdbKZhCk3oXIIboskmdS/cyHdy5xFi81/2RZ
         Panhc9vmccVR5jON6BKo7bZX2hk9OHj/02FEym4djGGhxRp8DdBbE6MjuhdpKanMpVWW
         cmZR9D0/qAdklIKCwLMzhYg4DuavwrxBdAUB1C3pSzmywJmfKdI9qwDr2mq4vYDpRWBu
         WLAUYNugBMHKE9VjCUjxaTcXcQKhJNyZPxB/S+qTJMDGSE2NrW3k38zZDjfWYJuE18H1
         JtclGiBF/TRDAcyi9iNISJPh61KCggkEWSu/XXjgWlRWgQTf4YySzT8xPAgVoTovpVe1
         uVFQ==
X-Forwarded-Encrypted: i=1; AL+hErH14HNiLG7TTREpFya8ukaFsTiHHBGjUftmzjdzRexlapBVthhe67Ptowoal98UStkkDoViA7TsCk7uk4g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxYaLDnMsuR7RvaBXExlmojnfY3N47prpXv8Pk/Qc6MywrTHsF
	9NBJfxz3IVgdmrd7iENqqLaf8r19LIA4Pd5EI0H8YHxenTqC7ASPpHwTzJ4p3uJwyfo=
X-Gm-Gg: AZFdTZd0sfe1v1oQo/tVceL+TkKp5XsZnhVX1TWRxLg9xwoV4+zWBSn9ajRzLqCG/Rl
	4cKfZ0TljD3+L1Ld6FyWLK9q3QgWs+ZSLgVmDruZCA36viooaj9iOAx3z0K8bbfpL67L8292zDa
	jU9QcyqmdBfw+E2xdOyRqtbFjTZ9wprNzdmPhc8wZYZSttHtzjzh/T7H+KxKay50+bBG2QGj229
	K9u+NUM2nb9qMQsJHJQ+z8I/X4OViEzOrqWyqcs3oabPKR1pHjYOdwpp1asQ8gcQdJrMZasXo4M
	uvuX5JG2mIm8JdmB09doKUpIhKEzTNQF8ruymAnAenSy51KOJC6iPbCwiMh9Fc5HhQrke/tsAxd
	3mG7jlCdpKG61flniRpIfGFA6H89tbvlPg90z0aykyD3bCciwzQ2XWt6NMNOx7cVVgJy8YICXzM
	yqB0QHny3tcKRiUCuN8OFUXAzMjBLB1GHoMAgF6G5l7PSdyf55DVc88dZcu7EPJhnGtWhqnoFPv
	/rmINrhoREKQmOhbGng+Lfe/zCpeF4vFdRAzD9X2FeBEtbXj9ys4SkUmp5GxWQs2wL+227eCcoA
	X2kVoHDYauTTiO1Hy6GevLdqW7oqt7Q/itUxZN7vQE8wRlqJx603s1+Xl/t47QizhRTZvQPEEn6
	YlJ2Zmwg+8v9qL6jhFP13zliiyQyVzSe4AvAxtRoYZyS2yjwpnkTTz/84pfs/FUKgAxi1SBzDAS
	ls9uTaAe/pAbJNIx2dugdS+bM6ub5ZMATjZJmoV4Vn2XrqPowahOOH/P80j5boBCO+CJJArhPhM
	rJAAcs0
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr207356205e9.0.1798225696016;
        Fri, 25 Dec 2026 11:08:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm390163505e9.2.2026.12.25.11.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:15 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de,
	dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com,
	pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com,
	graf@amazon.com, hpa@zytor.com, liam@infradead.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com,
	msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
Subject: Re: [PATCH v1 0/7] kho: fix vmalloc restore and harden early boot
Message-ID: <ay6_Hbr1HECRt3L2@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Looks cracking, thank you. And I like how you preemptively labelled it v1
as if suggesting more versions are inevitable :-P

I have one comment on patch 3.

For patches 1, 2 and 4-7:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Happy holidays,

Chris
