Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828104;
	b=EgRHQyGPEy1SY8wlcV7mBpiEpoWtzLqgfdMThNXkGpjsAd7DJwntBsNwy9K/arI67Jay
	 x18RBCUckg6bvOfnGbwHStBEXll+/Jf200RmpRIGnhAvAtbbAlw1iOKEOi9o+2gQTBfFo
	 6pY3hdLp3TVQXm6D+5Lmkc2dwNg2GinWM+cpVfyfcsMW82ao++UJE6qbHvrod+U1WB2GT
	 wisCHKTSEQd5xPCqjASj7l+f+bWjNxi/CUR3yZAOc7yi4/UFv5ZlCzg6C3NS1+f11gV2U
	 /Tnzeu+9gVoAbZyFi9zsWRwmp/QDtaEQEEgNTsnlbj5WNMOf7DvFKMfM8qYkvF5pobA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
	b=WZcrmTeJWnc2sUpppeQ494gb5jrAXL66QoMu8HG8kUt3Pq0nx7f49HOgrfmwIjjBDuBE
	 Rw2qqPLvRBFPbqHCmHhmfKfr8KfkHhdI9l7sMiQaFYd+cVhwpdZDei4EqSA2pNo8IY7q9
	 SS7iowSo94xFtkNm4GejFv7ahj6Z0U90rvRvNsWG8NNeoQBUzyCWVL2S9bIOqhMiJ3mcy
	 Nrk3FjbMvAyIBd9OTRkXTtinXTXUZIPEuSETvfvAUUaKPqTp5YQ8wl4lMcQ2tOb+p6T5o
	 Shl5D1LAzeVmEtXxKrTFlSLM+1/oaApq5SnOxz+gr78iAVfCc3yvxYyT+aQ3MXRke7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10C5606A68C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:55:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10C5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=KvaApi7d
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso9614061fa.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1796828102; x=1797432902; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=KvaApi7dcKQFU2XKI9pg6UcboTSayUFtWJ6WC8gfndq7W85mvlauBs6d7Vzk1y4Nun
         jOXfaKmPWTDBWnGyNu/mT/n0pgEdM8APipctQvohi3JEL29q+I1ZvSyBObvhammRkCzi
         81oE6Vu6SQPVCqlk0MvPichxQH7m7NAKGdMtQebND6fmHcZLAGHiCNX8sSPTVTiwJtDl
         d36zy4JRBuk5ClSKgUp92VvQB8xA1X6CjGGi1EtOrlC0PYrXqyQNlHRWsKfNXX7NY+AN
         COJ0lhHYcACrWWE6JvO6+BaZOw8RL4wKGnt7z5pEVK8hWSXg0WfD8fGPf0STw0YD5Scz
         lMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828102; x=1797432902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/pOoj1bDkQIJDneVGgpP3XU74GiQiSGiCo3l7oqaAM=;
        b=VwPJsiEiZV/Si+xxZYDHfzpuVDfPDeC66SDitp5HayzNUzVcMXlT436GL73s1LPSKL
         IwvqFQzApqlhUffivMZIKgflc8JWotXuKVj9FsHqh6korOjtTXeQpv7OCc5PlK1+/FMS
         6GAdSpQfrvXRjhIktSnpqPxOuj2dK0YZ3t8V1CPIN9WRYip65t7hloCJ4ripbSpJZIfG
         g4ZfPi+gqadlMYZ0dWIKHjNZTLGax0BUpVDH4KbNksMXYjOQYa0UOPC7Vju1LtOyqtDj
         3cDFqAmoSzwgx+7b1rYUjRyJv1FOt6dFufeNX4F3f9XAqCUx2T2F6UbEU2wASzgOiest
         A94A==
X-Forwarded-Encrypted: i=1; AL+hErHeUN+rsnRzsl+28VNDn7uU8qvKiuIJytJ30C/ydxBciJqxL1O0T6I6zFkaiA5uFjQ423FiZ5oFxrv97II=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGyjFA00D5xNau9GdZ4QL6RUpq5znm5lG1iTP5PyCFmmiGkuSO
	udsNqtyZ4wjY/HaGbPpLUsj6Nl6LE6nE8Dz3KFFug9JDD8ub7DVXH4u/WPXKa2ZK9AI=
X-Gm-Gg: AZFdTZe5UkF6L4BZKYw03LjVAK7YguEd3L91tvO3zENmSmR4fVfqNTBQ4UJX/yJTFf7
	wpRlk6k/OVVOiKSSnYdM4mx80BwA+TdjeAR+yQsasOWCwcRAHYa+Gmn4vgxEGrCEafnx+JY+dIG
	DbYdj6lmABIW5nPnV/5GUyBe/zR36vZzP0LN118KxklW697nszjfTGabdiQGEN/XkP4Mop9u1Hr
	5m1kDs+z5g5tg6hzY+BqtpaxDyvUO7AdnCWiul20oV+xT2p1IwJy+IZ7vrRURldwDiiCWg4aSL2
	2i7ZV2X9E3uDiGSjl762/KezjEALLHjh3Q/u+E79iZsilkGWYSJS049Vnsxu5I1m1sOwrO1d2Dt
	5l7luixZRznY9H4koSAz5Iw0hb3/eef0trpoqF2jogEmzmKSkE6Ypt1Cm65psF3zkZJYR5u5JBG
	YNhHtaL3pYBgKGemleILg9xwthWRE9Hxw63BL3rPKpM0ssGO/vwvrF9Wn9/JH/g76Wg+DqGc+vH
	ji0xrenYkMEsa+7QrcQWzDCnB4o4UEXDM6O5qnS0rGfCR8bD70UQ3xlhpDC43MA4MLPUMFk+JkS
	7CZYh/G+uxtmAlWyMgdBGkJFXy+jbt/61Yk=
X-Received: by 2002:ac2:4bc9:0:b0:5c3:98d3:242f with SMTP id 2adb3069b0e04-5c3b4bc58eamr798229e87.40.1796828101580;
        Wed, 09 Dec 2026 06:55:01 -0800 (PST)
Received: from localhost ([165.85.84.250])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45964c3sm613740e87.29.2026.12.09.06.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:55:00 -0800 (PST)
Date: Wed, 9 Dec 2026 15:54:54 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, aneesh.kumar@kernel.org, dave.jiang@intel.com, 
	nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 8/9] attestation: Add the TDX family specification
 and generated files
Message-ID: <axlq9OdfXKPDN9LI@FV6GYCPJ69>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-9-jiri@resnulli.us>
 <20261208201716.GA1125654@nvidia.com>
 <axkkAlhECrhp6HBX@FV6GYCPJ69>
 <20261209133339.GL139675@nvidia.com>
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
In-Reply-To: <20261209133339.GL139675@nvidia.com>

Wed, Dec 09, 2026 at 02:33:39PM +0100, jgg@nvidia.com wrote:
>On Wed, Dec 09, 2026 at 10:50:34AM +0100, Jiri Pirko wrote:
>> >In all three cases the values are reported in the signed evidence, not
>> >sure the use case of exposing them separately to userspace..
>> 
>> Exactly. What's the reason for exposing them in parallel? If userspace
>> is interestested in them, it can collect the evidence and parse it out,
>> no? Why kernel does need to do this job?
>> 
>> I'm inclining into just don't expose this "personalization" evidence
>> part.
>
>Well, AFAICT the use case of the personalization is to allow the VMM
>to inject configuration into the boot process of the VM.
>
>So, logically we'd want things along the systemd path to inspect the
>value and take different actions. Parsing 3 different incompatible
>token types to extract it is not reasonable. It is why all three
>arches gave a way to retrieve with a direct call.
>
>It should be made easy and uniform so personalization can be useful.
>
>I just don't know if we need a sysfs file or if a ctlv is good enough
>because I can't guess how people even intend to use this in Linux...
>
>But at a minimum there should be a uniform ctlv, I think.

Fair. I looked researched who reads these values today::

- Confidential Containers and Kata put the digest of their "initdata"
  (agent policy and config) into MRCONFIGID, HOST_DATA or the RPV, and
  the agent in the guest compares what it was handed against it.
- Azure does the same with the container policy hash in HOST_DATA.

So on every platform it is one opaque value, 48, 32 or 64 bytes, in
practice a digest of a document the host passes in.

The other two TDX values are different. All three are set by the VMM
at launch, 48 bytes each, but I found no reader in the guest for
MROWNER and MROWNERCONFIG. MROWNER is checked by verifiers from the
quote, MROWNERCONFIG by nobody I could find. The same goes for SNP's
ID block fields.

So I would do this:

- device-get of the base family gets

    # What the host set at launch, immutable since.
    personalization?: binary(1..64)

  filled from MRCONFIGID here, HOST_DATA and the RPV in the other
  providers.
- ignore mrowner and mrownerconfig in TDX provider. A verifier has
  them in the quote.

