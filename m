Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237700;
	b=gezCS2e6LfZHiDz1f2Q9Lgf0IT/reRxXz7lgpnS3vcRCSZDSk4mdtCU2cabJEIJEo0dO
	 5b4pcLIlAARJgLqmu3VVHy+HDJlzQSUQ4sy9//cnZpufFA7dsOf0e+fvlA4OnNcr2SZkZ
	 v+43DmhdKdS3xkQJJMrZ4J8jZtyL8YpA6XOABhGa1bwZjkRSji0Kd3AFNFFgeckPshPgo
	 kNuQppJHaGopp2KmhhpW4a3bZV7jCYgAinixLUyVMHkNW9XGNBMAYKKcchAPKymU7XYER
	 8LKQYboayaNKbUPgZfcQC98+C6aRB5jQpP0SfmwSMboOS6BNUoPiD9FLj+MfiK3IROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
	b=jsXRFpgHfKsODrPVC1EWYTot+SmTN3gRM2LbfRR2/s14UpVOUSDQXQ0Bx6AP19a8JLx5
	 5fpMdQjeoH6PlAZk7URfbg4KiatsvRbEYlZaX+uzWvlWQ0LsoKg0o4N/SUrLKpsd4GL1j
	 vV8mficg02pg8niIDuJjmLNOtEgP8WuhTpuxIdN+GLQgYj9PWOu1YAw1zRk+aBywcb9en
	 VmAN6BdTdk9RNHZp1HNi6+IzMFYD2OGh4iJiVOyS2eYoDRVFap/tve6B0WqVfZuVUFKOQ
	 Q9wBQBQz65teRpJbqX2Jpp+Im7MDR2j2YvqSSLl+DgtyDvl2s5QkacWBM66MWLJMTXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Haa7pBAd;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB04606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Haa7pBAd
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so21667625e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797237697; x=1797842497; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
        b=Haa7pBAdGGIokYTHNQtAKv8ngTMETGcYt2rIaYK1Cwl8SoY+CosVq6tefKF93nKUds
         X4PfkRNgh6pXPQDshOp0vqMw6juO6FhqAonLfnUPaYw/vIYTQa+lGh5WEnP+1ryLgVBa
         iE5TkFbnT3JNfS9vOaPCIuX0dPTtjMveqlYlRycKzE3Fur5SYKU6h4oE4jntGNzdYvsz
         pUhZFy5FNQljAhi3mqbUzUflJPbNcC9PYeFDId9TxV6AFnMib+Bo6f+SPavksPXa43tv
         W5jPTBROIVYh9grEGto6if/EuHdQrf9kkvsqIAq8oHlewmB3zoqk2yNZ3lPzPZ05gBrg
         QlPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237697; x=1797842497;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wNrQc0m0Niu+HDvShAIoaOOVgId5cHxQ8nd9OiX03Zg=;
        b=mtMgZmvQjTFtuW2KHMC3b6HtCXWCOxSIRx3g2kRMsD0Z/urCgVt8s0Sl3epJXNqgVZ
         ehANOEWDs86l4g59lgQhWfm0dzfJg3rCPT1lXO9NhNESNsmoOjuLw/BzrLk3dYC24fXd
         p12RQ8SURrR+R/z+IWOodHfrWs1AOOBwtkW7nX4YBAN8e1ZyzV2I3sBSlsQVwKhKOht7
         wW6cFSA3H0xCsPhLvpXA2qyw6h9G+xAiHtX4LNPE1eHm7HTE6v0GT+HPsH3AU/L7AcHG
         /w5iGvd7klYTHh/AObI398yohH0qArGUFLlWi0jL/AB9uYGLRCzG6tOlHaDyD9MdmL6S
         fVvg==
X-Forwarded-Encrypted: i=1; AL+hErECbg4zIFj4WgNRyr+zjhnn/93AstKpo69xHPe+TVbf6oCDMJCbt+fpnkUPiJNPq1R/Mu9EXWMPCtg9NNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yHuhLI9OwH0KFVD3zmB2XaVpU8avz6jjuHyiV5g1kI5AgfMg3
	lPveuwigEfbWIDFTlvRCMglRwKFdX75FGtBvpjENfzZfz1XES1AMMKTWUNf2ZzevPx0=
X-Gm-Gg: AZFdTZfVv/Sb4BfFtSJBMX0WUsCE794vc3ja9ZVPeU9yo21wLwszKPgAlYDZRqddUaN
	i9IddYLH5NINDr93uib49h1JsNgDmrbdfuBbP2S3lGxIYpx/n5nlymrL6Y3C1QgFJRHQA5hHkXk
	lPf2Gkwtn1N7vZOZiHAYw9w4F7HGlNs7Ae2KynXbXpq8dvlCIZ+lB49VnMWxtzYESbvpZImaJAw
	WnLlrjO/4+AQp6waH2YojxAYGi1Fm2/uEI6F+N5lNUXZch0nJl4Nw06ex2KhAi7sgnEmy6pG5ov
	YJqSfiJ7Kib3MMB+aN6BBEEjzSJuP/kLeAFvxNuKijP94JOYcnVeHKEKliilduCsvKHqcs51Dj/
	PWC2kcWPSVrfDB/WIK8mAinyf5x0UqWrxqw1DhUAEe11Rhf74NDi0iu2JsVV8Vo02M6PRNwMkqY
	Oq7g+z0mXAtUAvVcVf+8QreOCD78LRypBWVgjvvNGihfY9W20qriwrEeYB2rbfwMwUYAM3mrycr
	i+mGCTXkoUm5FWOByViiCM75gR3XeRprmQA+0byRsRRNyD1XBpe0Ff8sjjlskAJ+3nFjxoF3zj+
	L0Lh8p9gc6EeA9G7FJk/voNkz0WUZ1NogHPzgQ==
X-Received: by 2002:a05:600c:3e1b:b0:4bd:46dd:e65a with SMTP id 5b1f17b1804b1-4bd46dde71fmr59290565e9.26.1797237697366;
        Mon, 14 Dec 2026 00:41:37 -0800 (PST)
Received: from localhost ([128.77.52.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73adc9sm8527936f8f.58.2026.12.14.00.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:41:36 -0800 (PST)
Date: Mon, 14 Dec 2026 09:41:32 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	aneesh.kumar@kernel.org, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <ax-rrtzCzMyQw0e7@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
 <axlq9OdfXKPDN9LI@FV6GYCPJ69>
 <20261209151122.GS139675@nvidia.com>
 <axpjlc3AUmhgc-Ld@FV6GYCPJ69>
 <axxsURu5RY-REPQq@intel.com>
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
In-Reply-To: <axxsURu5RY-REPQq@intel.com>

Fri, Dec 11, 2026 at 10:34:09PM +0100, peter.fang@intel.com wrote:
>On Thu, Dec 10, 2026 at 09:38:05AM +0100, Jiri Pirko wrote:
>
>[ ... ]
>
>> >> 
>> >> Fair. I looked researched who reads these values today::
>> >> 
>> >> - Confidential Containers and Kata put the digest of their "initdata"
>> >>   (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
>> >>   the agent in the guest compares what it was handed against it.
>> >> - Azure does the same with the container policy hash in HOST_DATA.
>> >> 
>> >> So on every platform it is one opaque value, 48, 32 or 64 bytes, in
>> >> practice a digest of a document the host passes in.
>> >> 
>> >> The other two TDX values are different. All three are set by the VMM
>> >> at launch, 48 bytes each, but I found no reader in the guest for
>> >> MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
>> >> quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
>> >> ID block fields.
>> >
>> >Yeah, not sure about SNPs other stuff myself..
>> >
>> >> So I would do this:
>> >> 
>> >> - device-get of the base family gets
>> >> 
>> >>     # What the host set at launch, immutable since.
>> >>     personalization?: binary(1..64)
>> >> 
>> >>   filled from MRCONFIGID here, HOST_DATA and the RPV in the other
>> >>   providers.
>> >
>> >That seems a reasonable place to start.
>> >> - ignore mrowner and mrownerconfig in TDX provider. A verifier has
>> >>   them in the quote.
>> >
>> >It looks to me like the two owner IDs are also intended as
>> >personalization information as well (and nobody used them). Why they
>> >split them formally is mysterious.
>> >
>> >I think Intel should decide here if we concatinate all their values
>> >into a giant field or we expose owner as say personalization_owner
>> >with the two concatenated?
>> >
>> >Though given there doesn't seem to be use of it already maybe it was
>> >just an idea that didn't work out and we can ignore it.
>> >
>> >We need to document the mappings for some of this stuff so admins can
>> >figure out how to use it..
>> 
>> Peter, could you please provide feedback?
>
>Hi Jiri & Jason,
>
>It took me a minute to poke around and do a bit of archaeology on this.
>These 3 fields came from some learning in the SGX era. Some SGX users
>wanted separate identifiers for their environments. For example, in a
>secure container type of use case, MRCONFIGID could identify the runtime
>layer. MROWNERCONFIG would be for the workload running above the runtime
>layer, and MROWNER for the owner of the environment. This was previously
>discussed in a QEMU thread [1].
>
>So in today's context, I think MRCONFIGID is a good starting point for
>the common layer. I think not mixing all 3 of them would be better,
>since they are intended to be used separately. Leaving MROWNERCONFIG and
>MROWNER out for now sounds okay to me.

Cool. Thanks!


>
>Thanks,
>Peter
>
>[1] https://lore.kernel.org/all/31d6dbc1-f453-4cef-ab08-4813f4e0ff92@intel.com/
