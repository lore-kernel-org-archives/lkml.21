Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081553;
	b=Ve+f2lafX/pGB+3aTk2BlZsvCt/YLxzEqdTZW+s1ivq0JiDL3L3dLLROHjnXxPpzLRH7
	 +mzRLkX2v3dZJ309yi6Ro2pBNsBvV9jkI5gt67RtokPp+0d7FQjFIoDdCZMql9ER9+Fls
	 V3N9xNu9kmvwQ3Arg7/Bk/BRsRP7FwkVUOj5kJN9CbBmvTc8EH6qZ6EhysmLU9bVkcCCz
	 8bcKcl2rZIaWuS8X22X5YeCRoNmnmuylIbn15EmBZX6zfE4xNDN1kfC4B/sRWmS2b9htK
	 k6odVfRwMHuuEyMvaIjlg9CMqDNxehWZFJ+fweehzC/HhFyNQNd+eUBgbWd40PhCeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
	b=lgQ96T/D0jSomFJ6uAEsfGjKrR/TfPgUsoR0IvDDGG5iagBNtKMjFmKuZkthqs/Bq3ql
	 c2rk3OqGz7Eb8oZtkMG3ZiOdQNo/dzIUt0gXBdW3rnlxTWtgG2vbIEICi2BQ1134KAhZD
	 Oh7J0atfxkkYEgZzOaAoq7/mcEEMvFksZwayS8RBbC3D0mLThcBC6MQM/pnpkB+9UFgX0
	 KjjoYLbST+Pv7CRT36YJcYOJxCy0EN4LwKgosFg+A9hmxQ42G5cDvkcK9MgK/4aYvInVz
	 f6kABiOcw9AYV4/Q4uWTG7ukwT8wXO/1xGCaAs097Mj09yaVI918by9KKZinFBulehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b="s/XVvDvl";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74405606A339
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74405606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=s/XVvDvl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so14038705e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081552; x=1797686352; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=s/XVvDvle4Euam2Y6Lfb1k0JC5csYnomNzW6Kl758e0cnduKrDoTGza3yx4MqIemO+
         DIXcaUD+JB9kRtNgboFeajSCfHDvnLpxOs3x4KK4AeIcxcQ3J8c/m/vJvioBmqR8gEVL
         i8K7DXyFECbH+hhWgOCSU8hPn1YT7Ml/AxaKGACBKbEIqjxSVPhxIQragyu5L4PYkDBF
         aTBgaMPP0rWxE8dEbfLjY0X3nDD1ohpaoVdF9aQUWUs33kmLVSL/j8o88ZxvxVSPxbIZ
         SYZikSOFC//gfqXLgqyRfmb7FN0MfvSvzwRd8BD2OA+/VcXQVcvks0B3TA9pE2LLmkP/
         JSqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081552; x=1797686352;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PR2ZdTkmN/VqzEaWysqD+Mkek993HmAsD7cS2d1xpV8=;
        b=gs3lzAiORcESL3G0A+CbG9jECN+IZdkouYpy6Ayn3nIC1fKEXst9htaSfPgouzIPIi
         DYjsmYXguvNlv1ECiwa9J1m/QQkDvvvWfe1QLAmCLjGTShB/4G0QfPraolACeK8dnWI1
         JiB53fhJk5DVM41w49o+RSKKAWl2AKSO8toC4jC7omV51vwMweO7joAkht1bZtCPNWl6
         svtyvKQ+w3SRfeXXFTdnHg2qi0oVZggB8PWu6Q2rCUswGTG6LbIBkRSPmh33132sFswG
         eirsXeDMUwV1yvGhcMh8pi4WpkGGMSr0slLj3/p+HoKXCArMLkx31QuoMY/4EBDBitoU
         3Dzg==
X-Forwarded-Encrypted: i=1; AL+hErGpGzxMTh89yZcdX6moPkfLJtwV8qZmlx+3QGvCkpIzu6G2WahcHl1BGDjWU6VeHhGzSC7w++1uDd1zFE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w24Wc102DkoC3f6Nab/Aa1tapitmmdGWOqWy59lY9Cs+JS3PG
	VekZGVEQMWjut3v4/dLehTNoMqfpuaXxhFGjFqBBFLjk8Y6xL9VVN3pR1+Y9iWttaTg=
X-Gm-Gg: AZFdTZexcQccqTCz3YmZwd75O5W7HD63AvDRTVOsF7F/jmQZjkpRdTpivsLgJQwJ9t7
	q+IoqTkAYqhI3xNR5E6SsOhYK7Ex7F6Pwqi7g55lgqC2tdMEwlSEATZS9AM5mrjHPF1T2SF83p4
	tbcBQ12njhfes82KKCTUguvkSG6NT5Aude9qs74MJgYQogNQP2beLS4kN+hAL4YBhR9ktc27vsv
	UFkdYCB6wIfmMzAFaNFXe+ngIxWJs4BmOXUd6blNuMavMqBt2P99ZWT4SwZk2IKdSfbwTsej098
	NA0PLI3DdIgmkVvBy4jd736dv55r8iPYc/bIpQA9y6AQbDAub1tDpQd6D1DP4jQAE/RR9b/poMc
	HvXuIFyhrgK625Jx8Oica99AKiJ8R8MpBz/Y8pGKtzmA/S0cTujdQeYtsz3Wy5/OnTOfRJvaY8J
	rN3AoHzfNTVkOjBgmac/ZEIUIcIUsCKBhPm3FzCslm1YKobGfYfJZ7lwz4I9AA1CI/2XcwHyBr+
	fzvhvjnRJC8zEcP3/FUSu5wVf2Np5VNJnJdrIJDc7lCUHAu2UQvM4mm9GnEMuqgyLXkLdk2wBsb
	8dVroq2niBY3SDs4ZZAvc2XwFgXbvFthzkRIMjt6kWekkff4V8b/YIEHuIaj
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bc36817ef5mr23144085e9.2.1797081551507;
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm131046445e9.9.2026.12.12.05.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:19:11 -0800 (PST)
Date: Sat, 12 Dec 2026 14:19:07 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, linux-api@vger.kernel.org, 
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, jgg@ziepe.ca, 
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, rodrigo.vivi@intel.com, 
	cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, zohar@linux.ibm.com, yeoreum.yun@arm.com, 
	dave.jiang@intel.com, nik.borisov@suse.com, sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1JfsaaZlsX4hZv@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
 <axlgcvMTqd0ozw0H@FV6GYCPJ69>
 <axlkg64Cb-F3f8Ow@kernel.org>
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
In-Reply-To: <axlkg64Cb-F3f8Ow@kernel.org>

Wed, Dec 09, 2026 at 03:24:03PM +0100, jarkko@kernel.org wrote:
>On Wed, Dec 09, 2026 at 03:07:00PM +0100, Jiri Pirko wrote:
>> Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>> >Jiri Pirko <jiri@resnulli.us> writes:
>> >
>> >> From: Jiri Pirko <jiri@nvidia.com>
>> >
>> > [ ... 1027 lines skipped ... ] 
>> >
>> >> +/**
>> >> + * ctlv_ext_fill - Delegate an extension-point output record.
>> >> + * @ctx: operation context
>> >> + * @request: validated request root
>> >> + * @record: output record selected by the generated helper
>> >> + *
>> >> + * Return: filling callback result, or 0 for an unfilled point.
>> >> + */
>> >> +int ctlv_ext_fill(struct ctlv_op_ctx *ctx, const struct ctlv_cursor *request,
>> >> +		  struct ctlv_cursor *record)
>> >> +{
>> >> +	const struct ctlv_schema_tree *tree;
>> >> +	u32 index;
>
>nit: just bothered why this is not just "unsigned int", or "int"?

True, will change this.


>
>
>> >> +
>> >> +	if (WARN_ON_ONCE(!record->tree))
>> >> +		return -EINVAL;
>> >> +	tree = record->tree;
>> >> +
>> >> +	for (index = 0; index < tree->ext_schemas_count; index++) {
>
>Also, giving a proper name for index looks weird but cannot complain
>about it ;-)

Okay, will change.

[..]
