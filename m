Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326220;
	b=eg5AVXpvqs0SYOs+Y/VeP1y8gauiOHqNk66mCapLlHbPD9q53ufXYW05ZQPHhGnIOfee
	 r6W3j8kxZtu/ZTZ/y9E9xgzS/rMlLZQy7zIIFszGzzQdYRcMsJEr0XgNWuqgG/B3JRp3A
	 S2QtAyy6jYi7yAy0QPO7wnq8LfSXHxkcb7Mvpyw94FJ62uVf40xqIGWZ9gyDzcvXjDfyv
	 7d8RRLexGviqgO6Z053tTu/GNUJntPaMkcgd1pTLl20mCzK4pUUEeq2r8lhHc80zcf32/
	 QcZ8QfIsGAcnXS0HoePpaNG11nIh2JkgTrfCOFOnWZLnOnlHOisxOPWYY/0l0wRrZIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aqhv9z6GD6WpLvt3+8ICTziPNIhX8dYaNIB0UobCarE=;
	b=ncx3P29WUfqTQuid7uKwtXLkZJ6tGL79H0iCLhkyypbo+0zzeyMhHTAhEYSZBEbP9jl/
	 FSR862fqJ4O9AFSwOjWavUPR7/BJyCAzG8AniwOVDTEFZfKYJPQbrEie/XDxoeCI1o3QX
	 By4VQv/op8B3rrFKDxLKUGG2T0gZ42ca/5AUgt6szWUSKGG7uM20mokYWVE7azE/qgjBe
	 +utftalBOm/r1zQBPGK5PPwHhh1wwzO/3jIWVru+W5M+3AerMFJDbNCyw1IFRAsxorIeu
	 dtoS/GSgBeSpKu2i0NRmeczwU4Bb6Ty+mjMAup3Kc3Me1j7VPw+HXjznx3O+ZJdn8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=OsvaN4FR;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32D5606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32D5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=OsvaN4FR
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ace304021eso4747501fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797326218; x=1797931018; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aqhv9z6GD6WpLvt3+8ICTziPNIhX8dYaNIB0UobCarE=;
        b=OsvaN4FRIOfNIY+6Chxy0cvMnfieNfpQHMipI7sC9Afyxz8ydhOgC613anxROOQkZ2
         1aJDYeaoZO6FXUzss4dS3+IWU8J2RnCbofLj8QKX5oQL0XUMortd7/Fw9A39aaeHbAZ/
         Rg7NjrL7ulInyFqKL2HCPs5+cX+oueLqnJMHIQVIQuqyvIVXzhupuKE03MV9/lFpaVGh
         KbkhmTdfJXgzGN+YqLIJV/B1zyksOYdgJIGs50jyTWQWMlFzU7twt45ByscUXEZJw8fP
         aXRksNBwSLjSFg3bLD2NP+KC9P8hw8IktjUbmrMFwglHJuDdPPOqeCq/q/BUXjUjTebG
         9N4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326218; x=1797931018;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aqhv9z6GD6WpLvt3+8ICTziPNIhX8dYaNIB0UobCarE=;
        b=dpO7HQ6Td5DHlL+YqNvoDxmhTdVIszGLcRXnFMu35Va8eCN/vur1JzZGECpLf8fAFr
         6uLcw9wzWeHKKm44jW4sB5Sb+1k6aHN0beIrYE67Pps6QIxA63MxF120OfUT2gODKKht
         haLIDd3PF99F6FH/njm2W8/+HzKjz8bw4SpKdiE5LjDQHYlib4aWsUhmF308PxThVRZ+
         UyG45h29AqoAwg06EGWQ4YBB/GZGg2n8NvLEKgjpMhImP44tMCzrPfhpM4f9Lekk/KUf
         4BDTUHktziuUriNiUYp1jhbuho65uUKWp+FWT1EUDk8aB16SGWbrl/Hz/m7TOibdLp8C
         WSPg==
X-Forwarded-Encrypted: i=1; AL+hErE4FCj+COp2UIEViVrjZGycmKN2lwlFPq1qAJidkUUF6qdmlAyQ+1ufncZAyMl3SSrGyoZBXGPJqX6Bbb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8oQ4HCnhJSzYPG67y3S2flcc35gql8ix3KiVZqsJV3+LLUPf5
	RjYClo1w1lB8ps1hJIcBIx0UswSI3ZAJselSkixJMUrvcJIEDi0G6HaKLjs/cKZNmVI=
X-Gm-Gg: AZFdTZfMLgRpHNsjbJu3zZ+DXJ0w8n7v//WRwjt3jMqlg9Il6YQOT7QfROyOWWjQA9L
	f3IItQoon8PIfO0BBcwsHglV8O+93f/KKSl3VGdLWqlXlyDgO/5hgMzQYUDWh8BUhI6y1uXzIO0
	JUyKRSdI2dHORMUYzKRLNcPjG7Gj6xYrmklZjCoR6bBbZ6tG+GNZ7A6jxn6Bfr8n2UAX3l7DNh5
	PCPUEjpYvCTGBUgMkTewkdmQryJew4BnlvcEJ+DqW1EjCJMYVgB6QSNJiWaCk4D9ldeaZBPKYQR
	Tmm/IoboF7+5HaRx/CCDNNWl0bgA1vtDJqwTzf2ouc+YDzqcmWBkvuvonStJUpJsGn5k6wPV+Uw
	kJIu8nL3Pem3mFeCY1GIFWaNxqMiJ0JKoqJX70aBxeEUic/TgFaFNbvhgyMbhkAoysf67+NkVlM
	5UWh25cs18QDTV5O0sOPYxiFJEsoQyE5sg6ho2/cBCUEtqnWKXB7nbtJbkCS33oXpMrcqs5EX5X
	adLUBC2DDbdN/SpMyPLBfOoRtFLmlyf6QMBLscQxE1TekGF0f24md/bwR5yHcDEoIx1uMLivZg3
	hh9qP6wYSJtaoo/lp2f1pZxA43h64p81EFFYMDQd
X-Received: by 2002:a05:6512:1094:b0:5c3:9b93:c264 with SMTP id 2adb3069b0e04-5c53e76978dmr596838e87.21.1797326217225;
        Tue, 15 Dec 2026 01:16:57 -0800 (PST)
Received: from localhost ([140.209.217.212])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm298301e87.78.2026.12.15.01.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:16:56 -0800 (PST)
Date: Tue, 15 Dec 2026 10:16:50 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Peter Fang <peter.fang@intel.com>, linux-coco@lists.linux.dev, 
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
Subject: Re: [PATCH RFC v2 1/9] attestation: Add the base family
 specification and generated files
Message-ID: <ayEBQFMmMfPi534x@FV6GYCPJ69>
References: <20261113160838.2512652-2-jiri@resnulli.us>
 <179573913907.519186.8407997114208887089.b4-review@b4>
 <awl4L8vEV5bvwE-Z@FV6GYCPJ69>
 <20261130202539.GA114472@nvidia.com>
 <axAf-XzKgcyP1Fmb@FV6GYCPJ69>
 <axKOsolwxcVp0oxE@FV6GYCPJ69>
 <axL5AoaIN8KYeaT8@intel.com>
 <axa5KNdTgiGop9RV@FV6GYCPJ69>
 <20261207135522.GA4186851@nvidia.com>
 <axbOhaGYLd6J3q6o@FV6GYCPJ69>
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
In-Reply-To: <axbOhaGYLd6J3q6o@FV6GYCPJ69>

Mon, Dec 07, 2026 at 04:47:10PM +0100, jiri@resnulli.us wrote:
>Mon, Dec 07, 2026 at 02:55:22PM +0100, jgg@nvidia.com wrote:
>>On Mon, Dec 07, 2026 at 02:49:22PM +0100, Jiri Pirko wrote:
>>> Fri, Dec 04, 2026 at 06:31:46PM +0100, peter.fang@intel.com wrote:
>>> >On Fri, Dec 04, 2026 at 11:00:51AM +0100, Jiri Pirko wrote:
>>> >> Wed, Dec 02, 2026 at 03:01:58PM +0100, jiri@resnulli.us wrote:
>>> >> >Mon, Nov 30, 2026 at 09:25:39PM +0100, jgg@nvidia.com wrote:
>>> >> >>On Fri, Nov 27, 2026 at 01:54:49PM +0100, Jiri Pirko wrote:
>>> >> 
>>> >> [..]
>>> >> 
>>> >> >>> >The comment should be improved to define what consitutes a 'format'. I
>>> >> >>> >was advocating that the format should define enough to check the
>>> >> >>> >signature and the challenge universally.
>>> >> >>> >
>>> >> >>> >Like Peter described the new TDX evidence as "tdx-quote-eat-cwt-1.0".
>>> >> >>> >
>>> >> >>> >Poking at the IETF RFCs with AI a bit I think it should be described
>>> >> >>> >as "CWT EAT" in this language. The EAT RFC defines the location of the
>>> >> >>> >challenge and uses the CWT packaging which defines how the signature
>>> >> >>> >is placed.
>>> >> >>> >
>>> >> >>> >I think ARM uses this format too, IDK what AMD uses.
>>> >> >>> >
>>> >> >>> >The EAT itself should have information inside that describes the
>>> >> >>> >"tdx-quote-1.0" idea, so we don't need it externally.
>>> >> >>> 
>>> >> >>> Perhaps we need 2 attributes, "evidence-packaging" and
>>> >> >>> "evidence-format"? This is a bit unclear to me to be honest.
>>> >> >>
>>> >> >>I think for now we can just have the packaging, the "CWT EAT". It is
>>> >> >>supposed to be self describing so userspace should be able to
>>> >> >>understand what it is after looking inside it.
>>> >> >
>>> >> >Okay.
>>> >> 
>>> >> Actually, how do you know that quote-dice is "CWT EAT"? I wasn't able to
>>> >> find this anywhere. Could someone from Intel jump in and point me to
>>> >> where this is claimed? Peter?
>>> >
>>> >Hi Jiri,
>>> >
>>> >The public documentation is not out yet. Intel should publish something
>>> >in the near future. The DICE-based quotes will be in the CWT EAT format,
>>> >but I think the exact details are still in the works.
>>> 
>>> Okay, thanks for confirmation. I will make this a generic cwt-eat format
>>> then.
>>
>>But just to be really clear, use of the cwt-eat format would require
>>that the eat be self-describing, ideally in a consistent way.
>>
>>IIRC there is a standard locator in the EAT that you should be using.
>>
>>I'd really be happy to see drivers come with dumps of what are in
>>their tokens before we allow them to use these generic
>>interfaces. Just so we know it is being done properly. Maybe that is
>>too much of a dream..
>
>Okay, I'm starting to be a bit clueless about how exactly to lay this
>out. I used AI to decode the CCA and TDX DICE samples. Here are the
>layouts at the same level of detail:
>
>Arm CCA, delegated mode [1][2]:
>
>    CBOR tag 907: CCA evidence collection
>      map key 44234: Platform evidence
>        [263, byte string containing CBOR]
>          CBOR tag 18: COSE_Sign1
>            headers, Platform claims (including eat_profile), signature
>      map key 44241: Realm evidence
>        [263, byte string containing CBOR]
>          CBOR tag 18: COSE_Sign1
>            headers, Realm claims (including eat_profile), signature
>
>44234 and 44241 are map keys, not CBOR tags. 263 is the content-format
>number for application/eat+cwt. Both members are CWT EATs, even though
>neither has the optional CWT tag 61 [3]. The Platform token binds the
>Realm signing key, so the verifier needs both. In CCA direct mode,
>the Realm member is a bound claims set, not a second signed token.
>
>Intel TDX, DICE [4][5]:
>
>    CBOR tag 61: CWT
>      CBOR tag 18: COSE_Sign1
>        protected header: signing algorithm
>        unprotected header: X.509 certificate bag (x5bag, label 32)
>        signed claims: eat_profile, REPORTDATA, measurements
>        signature
>
>This is one CWT EAT. The nine certificates in the sample are carried
>in its header; they are not additional EATs. The sample carries the
>challenge binding in REPORTDATA (claim -212), not eat_nonce (10).
>
>Intel TDX, legacy DCAP [6]:
>
>    Intel binary Quote (no CBOR tags)
>      versioned header
>      TD measurements and REPORTDATA
>      quote signature and certification data
>
>The distinction is at the outermost level: CCA returns a collection
>containing CWT EATs, TDX DICE returns a single CWT EAT, and legacy
>TDX returns a binary Quote. So each needs to be treated differently.
>
>Any ideas?

Getting back to this one. I did not make it "cwt-eat" in the end.
This is what I have for RFCv3:

The base family gets one generic format, "cbor": a CBOR data item
that says what it is, by its outermost tag, which is a registered
one, and by the eat_profile of every EAT in it. The kernel says no
more than that. Userspace decodes the item, picks the parser by the
outer tag and gets to the EATs, which it would do anyway. One value
covers both tokens:

    Arm CCA token         tag 907 over a CMW collection (RFC 9999),
                          the Platform and Realm tokens in it
    TDX DICE-based Quote  tag 61 over tag 18, one CWT EAT

"cwt-eat" would fit the second and not the first, and a value per
wrapper (CWT, CMW, detached EAT bundle, ...) would only repeat the
outer tag.

The standard locator you mentioned is eat_profile, claim key 265
(RFC 9711, section 4.3.2). EAT leaves it optional, "cbor" asks for it
in every EAT of the object. Both samples have it. The TDX one says
"2.16.840.1.113741.1.16.1".

A format is now the encoding alone: enough to parse the object
without knowing which device made it. Where the bytes do not say what
the content is, the object gets a profile, the third enum from the
event log discussion [1]:

    Object                Format         Profile
    Arm CCA token         cbor
    TDX DICE-based Quote  cbor
    TDX DCAP Quote        dcap-quote
    CCEL log              tcg-event-log  uefi-cc

"dcap-quote" is defined by the TDX family and "quote-dice" is gone.
The CCA row is what its provider would list, it is not in my series.
CBOR that does not say what it is can't be listed as plain "cbor",
its family has to add a profile value and list it with that. That
goes for a CCA token whose Realm token leaves eat_profile out, which
the CCA draft allows [2].

evidence-get lists the representations an object may come in, each a
format and, where it has one, a profile. The result of
evidence-collect names the one it came in.

This is less than what you first asked of a format, to be enough to
check the signature and the challenge universally. The signature is
found the same way everywhere, it is COSE. The profile says where the
challenge is: the TDX sample has it in REPORTDATA (claim -212), not
in eat_nonce.
