Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073910;
	b=M8KN5j8Ti7bJdKTKbYpRjxXzlL1qIuNcUE6yS7RYNTq+pTSS1gQTn0kyrwBw1TP3SY2p
	 n5Dnq3y7IMUQHEpvna8X3v2gXvpRt488//1O+QoIqHygehGpvg0NPELvRMz7pRP3NDjKu
	 H+iS2tGUuT3eJP2/+IRoqugsNloAN7ntaawk5z377pCNKKSV2IiA63GoqZdBF5s4AAvDg
	 VQYufGFJATmmQCIqp3QEpe7H4C7bLC6h8XZWF2ot82KycM/oomDDjYuo78lcntbeWi8XI
	 6dWQeT4hDIKjjz49nQ6VYIcCf0v1EeSPuND49QhPSLjiW6JjKhPMRh+pYq8vB4fsTRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
	b=zEbpMq7JJAwXSnUg99Nt2hkkl/M7y/qlW/Eq34cVQxbEqnDgawodh+NGGfv3tTkZV+WN
	 5llDemoOIk6+ArcZQXQ937wwqxdiAWqXJAepUPBZrLYq9T8EMG0ppLlpdSt3Kz6YtRbLd
	 vfvq2+WH93KB/5VnLUSptwwAvaUDaS7/1L+EapCziPlu6he6cB7u8DZR1Gr2P7taCcBrV
	 lBfTPzAhy+SYQJ7dq3f3ZmfHsKewxB6QR3yxqihuj2gUn6kdCcpsvZ8YhNMYkZqLMGsBe
	 ICmCGh+c89pi/n3T8U+dkvi2YEIKWAA2hS4uPtih9dITxnbz4ycFRAI1RKIQM9V1MiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiT5Pr+G;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF72D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF72D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XiT5Pr+G
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f761231c6cso151685ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798073909; x=1798678709; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
        b=XiT5Pr+GFEjtFpA9mkNlUTnahFtJmtGUTS5Brlq/b60TgyWf88Byvn/4/f9BPZ1Sun
         7MUSDwLpNfw68tlzMLDq4RnP5YJAIJQHnRGyVct010gUvIegeatgzNVR+yOV3uS3rwli
         fO2xMdAiKpbnwJQvGbF9BQInlla9dGCr430PTChANIrkrObHu9911oXhwan2hXKFBn4K
         LtqonbdvzzmwczbXWuRiJRwbkrpl5Z+imu3oFgJvd4ZfpNeJ2z89adWN8h4wgqzvrhIA
         82gAbNC/TSTQ+NtXKveDMKpOX642Wmiu0DD4P1l16qfzbbWn8twEJHhDi/8cjuOMuFzE
         t6AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798073909; x=1798678709;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+R80erCJqKv1CeevRLxyUXJHpx72lW8MmqlAZ8BsBuw=;
        b=WLUQ+eGu5XypsGASYY1J00NOES7lRyiae1YQ/r/YiSVJpTwsA/Knk2aUBj3TZ1+WkL
         TavsgowjZXDuHUtgsTeK0fW/lqh7gT+/8xie4/NyNm/oTsylUpoQo5Tl/j/BHBwYbl1E
         j6XUUuVKzZpbwhgVCfSPpkP8a5k/9d2KQgkPHJqQhUs6heZBa83OgATn1dD9KFqUUpXw
         YqfV77pCCq0Tl1HNDM+VTwgUbXZotXVQsbDn3lo3d02hIstM3cRvcN7HN5BPTqsg/9F1
         iivKjXcPB5zziA86mbR/aZ9fkhBc/NYCaY9ICgoSqDW1jDUFQkPW8k4RyurO9czC/VR8
         bMeQ==
X-Forwarded-Encrypted: i=1; AL+hErHcs+sjWV6Q21a5EuotfcDIijRGipayWfvDsUqEabcqY5naR8cKJHo48QsTWGdbl9zcceOwbfVajt4Yn7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfBbrSjVaT/zuRu9BQQQ+iry94qYLcRHyEvrKCP//DWq1QK5u0
	lV02UnvpWLpwwrg9fOT4Roi7ngjzTbiGIWs7NFi7JUNZIQTmaMd0keDw5Ms9lZcUFmCtK8b4gBc
	NG2c1Dg==
X-Gm-Gg: AZFdTZdoWwdU4zYCSDxz9RlZ2JdGNBAeMnb1zQpepZSFRc89p/qmrCvVeWNzE6FZmT9
	RR8RHXTKLOBMI0l4Zq14NwjibVOK6XjsCkFZFK15I4BF3XjKM6EAskbd3OtzPCPKlnwZAjjmiEn
	Gqx1Fo+czFrFM6tXfIxkgMn6O7buOjbxdoFMCjpLzBU+CZ+BELkQrGum+yEJ/W1T0qA73xMomEi
	ipzrkEh7R1jClBpQmk0jlJ5wunf2RUzRF2S9vFk2FZU1BtnIT4kAyo3IYs9ThRQZkec05SwV9Sp
	7tUJTyXc+MetqGHUk+obtr9OoV1mQulkyKkLu5W+pPjNTX2DB152xe0i5IJ2SCRQ17ni1pOy9aE
	FTB+FIbdTg+t+mN3KNguTQcaP/ohhYOvNzORpoYsxfoE578qmkCcXNzPjheiWvzzG2Un803qpdG
	PLX5GU7GIxIy1Eyfvi1X3rtGMALPAS2bwNr8HLbIZTuEtB/GZMM7mPnX/p76jmmv7ttjsSZRK/J
	fvToClef6mC8prdIqjyBeTWiw6HtLp9/w3Y9pdBZ9kxKyYqee7yJIVB3yD8cgIcDA2kPTdbjFDi
	Eqlyesg5YHVsGKOCpIAODFCUCjo1I4l0hcWzTd6LD3W1E71eD/c7bskSngG/DNobDY0iE8pvLL9
	AzJMMvvFwn1E98jSL11PfxiPPkWYokBJL
X-Received: by 2002:a17:902:ce0e:b0:2f5:3ac7:deca with SMTP id d9443c01a7336-2f76811b9f6mr6584945ad.13.1798073908712;
        Wed, 23 Dec 2026 16:58:28 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm12204246b3a.35.2026.12.23.16.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:58:27 -0800 (PST)
Date: Wed, 23 Dec 2026 16:58:24 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Subject: Re: [PATCH v5 1/4] vfio: selftests: Add vfio_pci_find_ram_bar()
 helper
Message-ID: <20261224005804.GA1919139.vipinsh@google.com>
References: <20261223002159.724622-1-almasrymina@google.com>
 <20261223002159.724622-2-almasrymina@google.com>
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
In-Reply-To: <20261223002159.724622-2-almasrymina@google.com>

On Wed, 23 Dec 2026 00:21:56 +0000, Mina Almasry wrote:
> +struct vfio_pci_ram_bar {
> +	struct vfio_pci_bar *bar;
> +	void *vaddr;
> +	u64 offset;
> +	u64 size;
> +};

Only vaddr is used in this series. Can we drop bar, offset and size until
a test needs them?

> +struct vfio_pci_ram_bar_desc {
> +	u16 vendor_id;
> +	u16 device_id;
> +	u8 bar_index;
> +	u64 offset;
> +	u64 size;
> +};

offset and size are both 0 for the only device in the table, so the range
handling in vfio_pci_find_ram_bar() has no user yet. I know David's
original suggestion mentioned a range within a BAR. Is there a device you
have in mind which needs it? If not, I would drop both fields for now and
add them along with the first device that needs them.

> +		if (!vfio_pci_bar_is_ram(device, vaddr, size)) {
> +			dev_info(device,
> +				 "BAR %u offset 0x%llx failed RAM check\n",
> +				 desc->bar_index,
> +				 (unsigned long long)desc->offset);
> +			continue;

Why print only for this case? A matching device whose BAR is too small or
isn't mmappable is skipped silently. Either print a reason for those too,
or drop this one and rely on the SKIP() message in the caller.
