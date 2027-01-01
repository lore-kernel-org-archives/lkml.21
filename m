Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762286;
	b=W/f54EiHZ/+iJeYZEa7N+GQI/PwdmoEQOE+WmNKPhfgO0ngMQyRjpwl32fC/l0aDoh3T
	 caPiwZ0a+7peoHA9av9SraO/hF9oC2VAkeHTlBj5E6UTp8JPyG7cLQn62Nd+Lu3esT3XQ
	 dTpPsfId5SYGQxQs98dKM+DBBLtsVCwiAZC2M7yNGU01zLZ2+8mIqUQxf66F/FwnGpEWH
	 CWiTDXAdJFavv6KWhNIAVlwpEisA9ooEoTG3VIxmBiH5mIpPlXIePfSnjUy3sTBxnKnd/
	 ije/y65YElSr4cdeIZFGDKeN3rHK46XJjDLmuzXhNDLJ4zqIOuRTInck+5TeqNZ/IHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
	b=UibGcrQYbXicqjuRXZjQES2iAqE8Gs+o/jEAoUlynJy/3wFeZEp3SZyjCO3GGg810vwz
	 FKGlFwL4YrBJOMhAIsJOvj3D5x/YiB9J8bKXoVu3n9a9rC4PB2yn91HcNAAMGXlXCVToB
	 xR3g18F0qu/Sa94lxqyMfWmMCapzWpXwbGrzrQJMF9bJA9xdmSB7QVvk7a+5+C/GPwnDp
	 FMmmYhzVX1u73md3tvN0pfhGxJNQr51514xfuQl+pSxOgTWhiSvu2Gjyr7P6o7lJ8o8R9
	 /JV9CzInzHJJTaKYo9RmJvXyjDlmNqtkAwgfOPzOTPiP46ceoH4hbMGFFq7LwtS0gUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b="I/N+YhOK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DA5606A69D
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DA5606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=I/N+YhOK
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8661bde0190so5954297a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762285; cv=none;
        d=google.com; s=arc-20260327;
        b=PCFw2BthvwSSM7IT3LAXZlYRgqt0Vyk7GJhowtSyu9CfP3nDXTPKS86bQL/julJmjj
         BVfFTSSdCpHKfcu6nJdKPeh89vmynK/SRErz1gPVliFutlYEcvny8mMr5r7CC5vs/prm
         38+J9gH4hXy7amabJ+NM8c7Qr0xh3gM2ncZwQ7/4pEA9t4e/Er07z7gIohlS9e+Iuq/R
         IPnrRExjRlOJoG9KlcfuJ4bUCiN44gcgb2pld3XoyO+ITgblMZkTbmxtfwiT+Ym6OZLI
         lYPkLs3oIOWQDnmp4XApTvIgKt5irvpsHZyyngcuU2Ma+7P7+pK+55r0npCdk2A7y9Ge
         OBjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        fh=wmMx+4ayrHVVN6qVYizDxWEwwfu2LLdi2gr0kvmqXKg=;
        b=oTGAyy2OCsBHCkeWJkYcM5gE7jSayEbrKrSHdNmgWg9IVCWbJTeer9fyeIBGcmvvEe
         n3RO7T55F8KFBXsyanxmzUyNrXtShJXGo3TVjldRO0ChHKLUCFitt3YP2rw/N5bz6Wfa
         7nRzzH/Hx4tZH/arR07p9Ud6sbPFS+Dd2oWtIqN21aVQAufefMUpqWsk0vdDDZFmCkoS
         +dtVdfHw8etPDX2eCotVceKwdXM/Gbp/PIxc88V8rhxhHtMaf8o9q6SRZa+ScZdXLWQ2
         eZ4LD4eLAyeGM5IewR2nSq55VQ+5aZOz3Q0prUunRuA11cAa09EUGP0QSWC/e1xbGCw8
         HILQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762285; x=1799367085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=I/N+YhOKh6jPyr1UJDIrvuvEIkh4cApaxkQ8L9ipfRK4eGtVAgjLZWlW954rhUQP08
         5v44dEbpTc6l7vL/CLsQZDq9uWVB6fpyqdP6CQGklB9fl/DycOCTdd/cDBkbi59yukz0
         0jpAt5aWt/hfRdocTbE376Af/Xux3XhxCBr5KL8UU21gtStfhY0WTkWnZ1HIY3YHzEP9
         JAwg+2OpvXjAHE6tc//5lmrk/a0do8FiW33ZY9xJUECbFDL8IZSsSjNcz5ox9s5q/Rr3
         Bhrn7C+SOP+BQaHCRPIJztdYkDnAlAKrS108L9lcdQmqafWKZJoFB+vcjVSv+Xyijr4k
         3SQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762285; x=1799367085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=zoo617BpfO0WfFOJnaetDx2uLRrATb179Tb87IAl5shllkMpHMCfkBt0nN77xsf4OU
         wGPHIGRQtgP3VpsbjabFRRATgEYEIjysBFEymWucMOR1KntoRW2pFr4qAEurCeKxy1pU
         dIWq8M2Re89fvYAtUwrH0VYzIRGS1BSCT3a5raBxVBWMOzEJrbde8EcAGIVKcF74Px3A
         BU0ldDWuL3z4iVeWYuvFATZLR3RaxkfrkdlqneJy28HDc2nJ0VM30y6T561rp1oBV++p
         ulno0O3gRKpYlL4gL8QaFTZObXnF6QIP6zgqYqavucBiSQfr1OgVzEHJTVXGje1lzGSD
         EBRA==
X-Forwarded-Encrypted: i=1; AL+hErG4hUzVC6xrWd0FP4Aebp8yBjIcSNNW2r7iCAxTtlBmTaHruyGyeGyuzEaK/dLxdgWl2OKACqp9kiQ1cY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJh6cUpePVQByLOCzbUxFDW+3ZLMKkc7L4MSvpt0GFb+p7TXwl
	wBNhShvI/+UiPnllZwikQXAf9l4xZH18zbDqwYR+n4Pr4oIaoy+LgTysEPG8jgygrfmEeZ9i1CQ
	3pKiXNnF+pRDqwMFYIT7erxOE4CHDpUlTMyQpWzBGbw==
X-Gm-Gg: AZFdTZftaFTaKasoyxbp3BUCvIKfjZKXntEmn19Urv+zm5izrun3tReGK5cp1mcwi3u
	4fmX1VZxdPOqIuUQRHGxvumqRgtbsCPTNofUkYBieogmN2wFK6a3ELakM+K9MGuLelxRj8BjN2X
	U8ATFl623XDSJwAaluLWI9mHwTz6HGtXXGkTrzqe1VkLIbhNnJFCuw6RHJzDe4bX8e5LIK7rhBC
	FRg9X0A1nldnH1MoGxfNIC4LYTTiVp5KhbzVzhrRzlMrU6tx7kGFA+BkjF0y/O6tCQxTmLCq/dF
	l3PyCgd2eeHIzODLthvAgewX8nnTril2BNXLsYwdhJFm9kH982dci5YVjuPyVgLupSgfbM8DXGE
	oHNmHOL7VZiQOcIELHTRsDR1mB53xLRWer1XoH4Oybb+DD4zDNAkRURrCgoCxlmeDjJFSi141d+
	+gJPFDrO4ytAQNcZmuZ/NFtDuxQsMNAJQvsEWC5Ys0M0dQsOppKHYlPRzJoAMO/vc9n83io5lxb
	QUGHAu/efNgurqORBEStfFf1kXcclAyUk7qBa8SsgRt+DRICiihej6iZ0mTACPyeVwcCskcDNFN
X-Received: by 2002:a05:6808:c1a6:b0:598:566e:36bc with SMTP id
 5614622812f47-598566e393fmr5356740b6e.9.1798762284801; Thu, 31 Dec 2026
 16:11:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net> <ayyZYWl65tBm0lht@intel.com>
In-Reply-To: <ayyZYWl65tBm0lht@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:11:13 +0000
X-Gm-Features: Aa3M54oaweYH9FqdGZu1XnvAD-vK8rDKPaDHGyPLmuwAQRxkY7y1Gqk_Q1EDwwg
Message-ID: <CAKV3HMO+LCZQCRash+HY9R6c9fKFDRdmjeRr02h79bwPq9LqoQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5B=F0=9F=9A=A8ext=5D_Re=3A_=5BPATCH_v4_0=2F2=5D_virt=3A_tdx=2Dguest=3A_Fi?=
	=?UTF-8?Q?x_and_speed_up_the_wait_for_a_Quote?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:02 -0800, Peter Fang wrote:
> This sentence is imprecise, as previously pointed out by Xiaoyao [1].

You are right. I told Xiaoyao I would fix this in v4 and I did not do it
properly. v5 will say:

  The driver checks if a TDX Quote is ready immediately after the
  request, and then once per second. If the Quote is not ready at the
  first check, the request takes at least one second.

> This talks about a different series but does not mention what this
> series does (the fixed 10ms approach). It is only mentioned in the
> changelog. And IMO it'd be great to see a comparison of these two
> series and reasons why this one is preferred.

I will add this comparison to the v5 cover letter:

  Jun Miao's patch [1] fixes the same delay. It polls every 2 ms and
  lowers the timeout from 30 s to 1 s. This series polls every 10 ms
  and keeps the 30 s timeout.

  - Polling every 2 ms returns a fast Quote sooner. Polling every 10 ms
    wakes the guest less often. Rick agreed to 10 ms in the v3
    discussion.
  - With a 1 s timeout, every Quote that takes longer than 1 s fails.
    Rick expects Quote times to change, so this series keeps 30 s.
  - Patch 1 fixes the timeout check separately, so that it can be
    backported to stable.

Thanks for the review.
