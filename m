Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808826;
	b=uXF9Vxl8oV/MZ35JObdt/cQxVvnTsYtQ3cxmcP3sG8bsGwryj1e766vxfqO4R99ywtMI
	 OGaOC2PSd4/j/J9lWmGJGaVjyFsVuCKpfy5yWfWhT/Bj57n2kH7LIaxrnxaaQb+/o7/93
	 m88KXksaBMjrCCIPK94vZ/P8cKr1KC9wUziDEDPwbLvCYK1BsKpK2pDfJ2z+a2UAVgmZW
	 rKnLl6Zw6FArkNV2VTBNjWeCDwuudz7p5OhUubQMdJRGPXS6C4P5L+63s0ItFbtLHRJVU
	 1DMe+J5tubV3i1YUZI9DW2TmqRvsgkL/K9LTazBKdPwsyLoTOfJ0jgkMnzqllkvh2KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
	b=BLjYx6no5k0A0OIuISI/fZRy7J+SKTRAEwlGIfbbRCpNHnEwyKycdtSATN56b1Q6OXlz
	 p6IDOauyoSDjtPryQSkkPJwymaxGWMUMg2EHwnm1PIpgZW6T3Ozh+3v6dq+vp1UEE8cba
	 hobG5/K0CtX2YBZDJK5paPoS8FIEyECNsst2bJVOmhni+flgY5fjVGV18lBCR5PJn7NSb
	 JtxRpo09DnUbq1jePnXmFU7o+W560WbOpTNE7AUPcxTI9MNyVTg9tSS2M13UB07PL6W9B
	 YZy9ZuK4SLTnYzfu8yX79wmj5h4laBrTnSslkX20NJksmoehWb7qgDXIXJr6bitMq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88205606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88205606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=DVU73Z1d
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3974c774fso412576e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796808823; x=1797413623; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=DVU73Z1dfZ1Sa7MaWKrPnZMN63uPgQk03wbkFVvOKI9TE5QAZ0811mPK5ubXatMv0S
         Zuo8C87EebiLJiaJN7GqqPBKaMptfmBD5To180M3S61SLF+PcK8+8C+eyMExC4n2DYGC
         hwkw+uToU3ws/mvNYD0/2Jx70tqNa3JYFinsbsWh5f4IsUQ1GPCp/vmzwP2oNiyO+LGM
         Gn6jwZKmDwdcWStxroB7EQkz1uXZBm6dS1aat5JUjMt9qslHFmQYCdXbj5T28a6Ae2HU
         uHMtgkfL1vSOVGi12JgTVu4ktr6RX/YzSW/7vqqbI2YtwbRisg5Q/i+FUc08zh8dqOd7
         UyFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808823; x=1797413623;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hF5iewr0l0EfMezwlF4lWQ10QePyUrB7dvxIyWp2wXY=;
        b=s75dNqN8bJnrlsSsgGCYVpEex6Xk1HzBqpjvYD0dxw7DVrj8MmSk/BgCtd4eDfRzYL
         Bl7b64RXsBoqUnIPUy1hWR8RzGe5szdN1vYB3mOTNoGxg029/fIYyogVMuYLhyN2bTNl
         BcCDvJSiUTxIArCcMtN4iftM7ugvELbs7lFA4pRYsoHxbTMKK++tkLLbH363DvlK9sKE
         Wpzt0K8vu5uC/WOFlj3o9qGPGlj8x04NBE38YjDqY5XuuUKCGAosUQHSO2lbm2HxNkn8
         8NVcvqAdC7iI97D7KLLbustGQEEZyEwAb4x6AShAJOW8IjOyVNM8E0T3lH5jkKSsysQm
         BXLQ==
X-Forwarded-Encrypted: i=1; AL+hErF03a+gr/EcEhjq+/4F1SgeQxaC5FMTkbIr+OYnR5fZHSIlubpZiGJf3R0oaA9byOFAyw3bElKTEo90G6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrREeEDoxxpe1QNGIb2mfnHCdkBufXuq8abDUz7SPbPWF3546i
	LbQigbpYS6Xhks21DULiNr9s17nMI81PzH/gu685ZlZX2JjfXNy6aPCM2v+L2CnbiVY=
X-Gm-Gg: AZFdTZejqILZQwj44nDwAoj60477mBcZixQqRvXK1Cyww9HwC2x6f7QALLk5W7D7q4D
	rafALYajInaqpk0BJXXNHwgHahJ6GXut9WPLmwmr1/s5r59Ur6rzuIHrYHZEOL76aiNBOzLz+3c
	6F7HERq/F1TBSFJRep9yA0Li4YG4c36j4Rb9uZu7x4veW33BA+z7Alo0YVmxD/sSyX8RDSnX6uj
	iW9pbyNjzATD8ELemCMT1niuqNdYN7/HvMWH4tMItj8vbSga+EzN4xPZHH4pznymGReumpq7wS7
	gJlutwPD9CzBDFFy0cGWljQ9QTXnpRzzBdXJWcKqZeU3A4q/Si1eDUSsRxuYa00+zFk79wTNrod
	IIU297izvddnaV0SUZNTwI8f4HVk2pqhPbipSFIz2ozzPi4gjfT4k4WCzXjcA9gAeJhw2BWO4QX
	6oA26m/WZKDlnrfBs37aWsC36jkFd2b21wmixoeSFvIU9uOZX4QSD/qMQo+KQaYuMsdPBipDm2t
	cvuOV96GaHMdaL2nYiAn5gWbs6bwG5vqFbN3W9bqf7JI+uuyq7iX1vFX1+AIWzcNQx6oyb/2Yeb
	Ssaxi/ex680g45lOX8cKGeaQqINO8Hr6y3Y2pQ==
X-Received: by 2002:a05:6512:2528:b0:5c1:4e18:39d7 with SMTP id 2adb3069b0e04-5c3b4bc648emr581619e87.12.1796808823355;
        Wed, 09 Dec 2026 01:33:43 -0800 (PST)
Received: from localhost ([140.209.217.211])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1d5sm418736e87.84.2026.12.09.01.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:33:42 -0800 (PST)
Date: Wed, 9 Dec 2026 10:33:38 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 0/9] attestation: Add a common subsystem and TDX
 support
Message-ID: <axkgGDTgQJ40Y-BH@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <axXPfQwlEwKsXy0-@kernel.org>
 <axat0UH0kEm5JNpL@FV6GYCPJ69>
 <axkDeGQRmONSOvmj@kernel.org>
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
In-Reply-To: <axkDeGQRmONSOvmj@kernel.org>

Wed, Dec 09, 2026 at 08:30:00AM +0100, jarkko@kernel.org wrote:
>On Mon, Dec 07, 2026 at 02:16:09PM +0100, Jiri Pirko wrote:
>> >Measurement registers
>> >=====================
>> >
>> >Expose PCRs 0 through 23 with their active hash banks, and return -EPERM
>> >when the current locality is not allowed to extend a register.
>> 
>> Did you think about NV indexes measurements (TPM2_NV_Extend and
>> TPM2_NV_Read)?
>
>I thought about this. Yes, but they are an expensive resource.
>
>Side-effects are numerous such as the loss atomicity for doing quotes,
>evidence bloat and slow as hell roundtrip time ;-)

mr-selection field is used during query by userspace to explicitly
obtain atomic result for selected mr. TPM2 provider could check-refuse
that for NV-index-based mrs.


>
>If they are used, I'd have a some kind safety explanation "why this
>ought to work" somehwere, and write all down.
>
>Br, Jarkko
