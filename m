Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331670;
	b=hctRhCM16sPjjswlAi4wxat0q0+8yQpbT+8aeWLn20NsxjoQb7QoQzmpIiIrrwPdTgKb
	 bXb0Mg9vyLJmg/9xlX3RDfeRejC8Pv8UIGev4xvkCQHCYljp4S88jwXazCEpc8NwUovY9
	 tfe+xPItGJ7f0R+YvikUVIpGO4ET8Sev4EvWsUmzu/7+pBTjKJc9qooIN6ZlHLCqMjqyj
	 hKi6vaq608qQCnjoppOZ663B+V+oPdaL/OdboVBezeCMcI9D4SLEDi7UjnR+G3LPEYgZo
	 duHfxHzhsvsnipDsovaXsnBKki+3n42DybxBd1m73pTm/h9hLqalffAUgPIjbOix2yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
	b=FmAGo3QIaWRFHWKqB2NFrbXqRyR2p44mlSMGv3pnZg25PeWal/+ZS91RpEg6oksLijzZ
	 z4n0kh/SJalqyEVkDnOPkxMGg951Aoh0AgT3pK1FS79erT2Noyc/iOkc4nKeIfjG82vwd
	 kf8rLMjNtPVgDWR46wGYMqFBt6/qFNvQmn0mryv+w1ZMGoAG6Zxkb+bQBnFwwOBcpAfEs
	 tmWtzyOOCIl5uQ3H2F1rKpEKdufr7rhvlmohfQjG99yThtm0C2bEnqNtZlbovWwe3gHQl
	 ToW9CdOy7NBtvxE2DzbF9AZONcheH/t5kFJ9OMCbBCdwk9ayK6rWQbbPlVpKVm+wjAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Oy7RQuhB;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7AD606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7AD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=Oy7RQuhB
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02426c82cso6257421fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797331667; x=1797936467; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=Oy7RQuhBlc9bAzGcw4PJ8LRTzkmbC5yeIP+m5JXjubxw+ySpVxiyf/nscKevnOxBLv
         E2eMWov6BGE2aO9FTgpgkSUEYbOLXtxhKkNRdPp0JFE6luFw2jJmK4pdL4R42AhAAQ38
         ReWy8nCR40yIGyYNo5zInhVDhPfjPob0cyVUDO8rJoQDBQCJd2P3s5/BrJxyYt8n1y7w
         Un8+TCixFtnap/aB/S4zK4pXUNwcgDN0RuKLVrOqM1rqgGY2eVyoIYs/OpLCQagEm/LN
         fZ2HN/xqi8L2Vq00D196dq8bf0dLOzLfEcO/BEdR6oJgBcM1vASQix0u2F3Qi7HHTZ3u
         DsWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331667; x=1797936467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMA6klQyICpl2xCVUh+N7gGARjLC7rIRuJGXaAT0iUw=;
        b=uHOVdzDnEhPLLjvhgNPUD0dIuC4Q8fYasNzFjRQqTrNrV2qhSCnhF5RDgTDwQkuH0E
         GbAT5Jo/rhbZ3e3IB32N30mDcekwdsrpt9sLVaYue8817L7HKSlL7KSZrD44x2BBq0dJ
         2SQrqXFMe7EMw0sWDVQ0XQn/Jk1JJ6Sh5Qs6vuU0Vm8C6MvAuLqBL0DAZiGhwR/TjC4Y
         ocvfKqEQ17rOitDbQnsUF6Z4Xi3U2xLIPsegJUVIrHjSOZXoyPjEtB4ekjKncXMuZACc
         0PVuQINGXLAlJVxVVqiLQydK5/Lf1PaYVZCAv5nvX7Nj0AVM3KsTcGbsyXcDwC6RArat
         Ny8g==
X-Forwarded-Encrypted: i=1; AL+hErE035REN0fmNim0DJ+viafv3QZOski0UBcVxjMCOF7vY2FL98XFoUrnKAWYoC064UsPFtfxNGhcplN+Kj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3qYEPHF3tvdmIOE4NL1BgX8VY4Iu+ovYxAfzsZoHOhh8DC01g
	1rqqUkDb6SAWpbprszltHizdnF0Ug3eS7mRVpZtHq9qd4mfKF2sXJp11DZkjyumcHq0=
X-Gm-Gg: AZFdTZd6+QCkVUOn8q6G6o4kaPiOxqhlLgUc0OTWFjTz3jsFHOLW0v2rujfb9mzchD9
	leGCYUEY5SKoIWEDbFKK3DCI4bILrs3AVXd9kdKT0bQXE3Mj/J3ED7gJyJ3vQPAa0L+zoeHTRxL
	zO/q43uRzoixlSgR+xUS7qLIv3bJ8KOipIEJClThxBWB+FHT4sm6A9TFv8JTbywFSOpWn+Ino1J
	rj2c7+Z+f43ZBACZUji1MlcgiO2KGJinTuIyafnfRXA0dB1uwbr+qkXmYn/WgPA+8WFKhm7ySW/
	3/RZowWFlZuUGZ2E+RSkHS2yBRz2sVWsNhed3oEAff0a3nQ97WZ1QA85AEwADgNxr1H74aJvIEI
	Ng1vzT4dpxmrpY3kjTv8YIERHcbPi3Lmne4mnq5fR6RUmNcgVGO2bXenZNFB0WyQkUpi4Yqz6MU
	LFQrJBENsdNxS7zm618HunRVWu7JAlYx/Wku7xJf1Yl0PcV+VIZ9gzWY2e0bcTRn8jwcGCIlGA9
	iioFHMWelbM1ymS8sHZDUTibTensNI34GBfOrweLedOO1VVv8DvOEWxIqgAvu/lEXvLajz7gkIt
	cc1DJFN8iCeTUexZYKA0q3gWFK7wpVxmDdjTMk8=
X-Received: by 2002:a05:651c:a147:b0:3b0:1749:a49b with SMTP id 38308e7fff4ca-3b87523e587mr6483211fa.8.1797331667196;
        Tue, 15 Dec 2026 02:47:47 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da356b9dsm3069641fa.14.2026.12.15.02.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:47:46 -0800 (PST)
Date: Tue, 15 Dec 2026 11:47:42 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Peter Fang <peter.fang@intel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, 
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>, "drdeeglaze@gmail.com" <drdeeglaze@gmail.com>, 
	"James.Bottomley@hansenpartnership.com" <James.Bottomley@hansenpartnership.com>, "aik@amd.com" <aik@amd.com>, 
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "Xing, Cedric" <cedric.xing@intel.com>, 
	"alistair.francis@wdc.com" <alistair.francis@wdc.com>, "linux-api@vger.kernel.org" <linux-api@vger.kernel.org>, 
	"Reshetova, Elena" <elena.reshetova@intel.com>, "kas@kernel.org" <kas@kernel.org>, 
	"ankita@nvidia.com" <ankita@nvidia.com>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"Jiang, Dave" <dave.jiang@intel.com>, "Quigley, David" <david.quigley@intel.com>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>, 
	"jpiotrowski@nvidia.com" <jpiotrowski@nvidia.com>, "suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, 
	"lukas@wunner.de" <lukas@wunner.de>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, 
	"jic23@kernel.org" <jic23@kernel.org>, "ksinyuk@kernel.org" <ksinyuk@kernel.org>, 
	"sameo@meta.com" <sameo@meta.com>, 
	"sathyanarayanan.kuppuswamy@linux.intel.com" <sathyanarayanan.kuppuswamy@linux.intel.com>, "qinkun@google.com" <qinkun@google.com>, 
	"pgonda@google.com" <pgonda@google.com>
Subject: Re: [PATCH RFC 20/20] attestation: Add the TDX family implementation
Message-ID: <ayEawgCqrhJFX_Sr@FV6GYCPJ69>
References: <20261103005851.GH3889730@ziepe.ca>
 <au5LCE1jau0yDo5S@intel.com>
 <20261109171236.GP663069@ziepe.ca>
 <cbef9bda9241ffe98652172edb67fab3eb1c35ee.camel@intel.com>
 <20261109234252.GR663069@ziepe.ca>
 <4c75b369b68c98c5c35e296895b6935342dc7dc1.camel@intel.com>
 <20261110131114.GV663069@ziepe.ca>
 <avNfZ0lLl-OrkCHs@intel.com>
 <ax5DREt0LSqhMPp6@FV6GYCPJ69>
 <ayCDIjHKfWztvA9x@intel.com>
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
In-Reply-To: <ayCDIjHKfWztvA9x@intel.com>

Tue, Dec 15, 2026 at 01:00:34AM +0100, peter.fang@intel.com wrote:
>On Sun, Dec 13, 2026 at 08:16:15AM +0100, Jiri Pirko wrote:
>> Tue, Nov 10, 2026 at 07:16:07PM +0100, peter.fang@intel.com wrote:
>> >On Tue, Nov 10, 2026 at 09:11:14AM -0400, Jason Gunthorpe wrote:
>> >> On Tue, Nov 10, 2026 at 01:30:16AM +0000, Edgecombe, Rick P wrote:
>> >> > On Mon, 2026-11-09 at 19:42 -0400, Jason Gunthorpe wrote:
>> >> > > > So we have this SGX based quote format that is fixed because it already
>> >> > > > exists
>> >> > > > in the wild. Going forward we are moving to DICE, but that is a standard
>> >> > > > format.
>> >> > > > So also somewhat fixed. I guess the question is: is there some combo of bits
>> >> > > > in
>> >> > > > each blob we could check that could deterministically distinguish between
>> >> > > > the
>> >> > > > two? To do this we would need to analyze the quote formats.
>> >
>> >Yes the first few bytes of the quote are a tell. The SGX quotes start
>> >with a fixed header (04 00 02 00 or 05 00 02 00). The DICE quotes are
>> >CBOR Web Token based and start with the CBOR magic bytes (d9 d9 f7).
>> 
>> Getting back to this one. The TDX provider tells a DICE quote by these
>> three bytes, and I can't match them with the only public sample I
>> found [1]. That one is a single CBOR item and starts with:
>> 
>>     d8 3d    CBOR tag 61, CWT
>>     d2       CBOR tag 18, COSE_Sign1
>>     84       array of 4: two headers, claims, signature
>> 
>> d9 d9 f7 is CBOR tag 55799, the optional "self-described CBOR" magic
>> (RFC 8949, section 3.4.6). The sample does not have it, at the start
>> or anywhere else. The parser that comes with the sample [2] detects a
>> DICE quote by "d8 3d" or "d2 84" and refuses any other outer tag, so
>> it would not even take a quote with tag 55799 in front. The quoting
>> extension document [3] only says "EAT encoded as a CWT" in Table 3.8.
>> 
>> So what does a DICE quote returned by GetQuote start with?
>> 
>> 1) tag 55799 and then the CWT, as you wrote
>> 2) tag 61, as in the sample
>> 3) tag 18 directly, without the optional CWT tag
>> 
>> Is the sample perhaps older than what you describe? And is the answer
>> going to stay the same, or does it depend on who produces the quote?
>
>Thanks for letting me know. I wasn't aware of that repo actually.
>Please treat it as a POC thing and not a documentation of the quote
>format. The "d9 d9 f7" (CBOR tag 55799) byte sequence is the current
>plan for Intel's DICE-based quotes. The plan is to publish the official
>format soon. The attestation folks just did a redesign to better align
>with industry standards.

Cool. Thanks!
