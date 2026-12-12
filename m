Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081162;
	b=zWEF/ivn4kzdzI/gyXJG63pZ4tkpFhJCRyweD2z/Vetz+3tle5LjmdLky2zrTEOOfKb4
	 8WmFFq6BZoxEye3xfymaYHSCV8mBCsJccKEFbUQ1YU2fliL/0YKvcaAyzVzjJ8MUSf9CT
	 nsgJeYTzZEi2ZuTPnQHEbdkwDy25Yzfs2MOSMrR+0UyTelQ7kpAoRXpN02GczEJotliko
	 csSe3p5kBxWIguOWY4XcWa4tf6fO94FhWp9mo0uaumD9yr4ldO6aeGpqLi5D8yi5FLHKc
	 8cr6f+wduVtazzpd/AdTHkOnjNn4GJLZ/3XczVmPYCTrkMmpAGC+b9kqnhV6F29+xvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
	b=446mqw/UpbNlX2GponRQKtYubQusc9fRNssqEt8whUIZhPoViZuT5wTsSy2R0jj2l1zg
	 QDvG+ubwy4mnhBa05XsHJPp4x8VmN7ekM+cQ0WzOYn6iLGyZ5Ew6q+L7Sd8M/YY7GpX4/
	 KcAXk1RFhbnmGLd0sqFJN5p7hA4JeX3A/h/riel8A+cd87zumIimc2k67qcEoit4TkWGE
	 l4jqjfMLvCNu7rk08qEzlzKSPrZQRVTb/YO0Jm0saEzK8iF766mDpsnBWsnHcoTNNeZbN
	 YLGnGyRFHG0T9jU3Yf42nmkEWk27ax4poWk2rUz87mLJUoDsrT906bhL4X2tdF7uWaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=resnulli.us;
	spf=pass smtp.mailfrom=resnulli.us;
	dkim=pass header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E97D606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E97D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=resnulli.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=resnulli.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=resnulli.us header.i=@resnulli.us header.a=rsa-sha256 header.s=google header.b=aNWWHD18
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2398456e87.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 05:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=resnulli.us; s=google; t=1797081159; x=1797685959; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=aNWWHD18KByeoGvPWLDwoWjZVq4FAyJLvKoa0ZbuIDJd9QXs0xoiHZaZkUVsAeVrCk
         baPt54fjjdJMcGxgpD5upZASXmZczDPeBAC+zcWvakfvFXIt2cO8JN1zJLvxqCatAqx8
         ojvSSUyizdpf5mtCjiCW+sFMWvWq13H6DhSwPlZaU2N2TgSREOWU5O8GVzXWKqbUHUWm
         zPPV+YrDPenZT7k1RUNRi6HxhKGMtOYCmLHKSpS69bKgD14fAZwVI3o/iDcXCMDFrq9C
         eIWOQ2zBnR1x1/9nZkStB8D9tkd31X1UaE2TFpxqFizOYHcVCyTpQ2DWMv71KXu9voML
         LiVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081159; x=1797685959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8K9KKKNh+aSF7j6q8FK1f33Tu/m0cjPA3ON8bKEhBY=;
        b=WjPgRWd7lcP2KEOs4MSQWNEjAE7RvfGKt97VaBGrJuO2+Ow9AWdVZV7gUKLuYIZgbS
         +ZbX8NIWQzCg5/jfKxRi3t5bntDrwnHbveLoVsoteBVdx2ckjVNujoJsx6RIR5q0BdSk
         iJt496wXdnGmvT5+OSuNdeNsODP5EbK9RkXFI/Tp7rYF4xSJKFRChsY9o1EOXCrwK0oB
         80PjIGbBBkfVbr7HIxfI/grhTssMVfs37qtiUbDyJ6ljOcMbx3qeN56UFQWQ07yiUT2k
         9ScfOll04hb/iWlyaLk/upFyUgFz1ds1/9uEb4Xbt/Mi+oASUP9IjjgE5Jzwvzeeoyfs
         RjBw==
X-Forwarded-Encrypted: i=1; AL+hErEqlMWVPf4fZgFEmPmArHAtWw03eXfYZfJgzeeM4JagA+EB7rsQuEoPqDSb7Q1l14+ZPFZRzfidh7K+C/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl+EMUmvcKjZzGaXhWgUn7V0ouF+ij/O/fC9CxOFHJ2ZpXTGRW
	wOen/DdEiGFpsAENPJjCiHYTdGUaf67GBfNGVXjmr6YrupbNuMP3MoB+9EZelo5h52w=
X-Gm-Gg: AZFdTZeAJFR2mjDhzhrxP+UwxfTJAMdKPBZZOphv9KkZXRVyvJDaLW1mReLzUCyfhsG
	jS5f5ZvTmbhVyiT9mDpmpOmGGKTfGu8FWBrMHUnWvUVllWtBeCNCc3GPW3x0QWfaRWIoHYoYcV/
	Zzkjh3cRITdbv2r9lBUy723YzCXc71PCocsEAqTpB+IP47RdYJ2FkCM8zpLaF+LNuQZL3/OajdJ
	oupTofwFeXF23daqLsCTaHDvJHlgkgrNPqsjuemJlc10NzhuOUWIIS/9qucx8RvPoWhlAY3PoBm
	EgMc99mfR8cb4RROJp3zwBvsxKOBSCqk1r9REiOAUHfcJSF4s/gTOmCEmSH0+VYs8XXqagaNbpn
	gDJqXxX31g/8TsMW9CkTXPnA/ujctJUvRqW3KTfiEtN54vCjJ/ZKmGHUKjyUN9Kdeqpd2zlc7Lp
	XdwR6Zab9gAMAAhsrGV1q9tjEreBJqtSLk4/jvCufRh/bJO/ouVW15vEpJpixCOcKMb/SulPNYF
	MEyJuJPzae39DIYULFKfDv+viL0XLQ3jNQCSvGdo78qnt/lToPsUHC2kdPm4etER/LtriN4hQiE
	zy8t62dRjX9heqjS5ZCIsWfdJgEJIbT+ZPyjLWtJrK9ErA/jglCXbq2ewR8=
X-Received: by 2002:a05:6512:2c90:b0:5c3:9bb4:a30e with SMTP id 2adb3069b0e04-5c51897fae4mr254251e87.56.1797081159190;
        Sat, 12 Dec 2026 05:12:39 -0800 (PST)
Received: from localhost ([208.127.45.21])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fc1sm85925e87.22.2026.12.12.05.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:12:38 -0800 (PST)
Date: Sat, 12 Dec 2026 14:12:34 +0100
From: Jiri Pirko <jiri@resnulli.us>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-api@vger.kernel.org, x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
	jgg@ziepe.ca, david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org, 
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com, drdeeglaze@gmail.com, 
	James.Bottomley@hansenpartnership.com, aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com, 
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com, ankita@nvidia.com, 
	suzuki.poulose@arm.com, kas@kernel.org, rick.p.edgecombe@intel.com, 
	elena.reshetova@intel.com, dave.hansen@linux.intel.com, 
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com, jarkko@kernel.org, zohar@linux.ibm.com, 
	yeoreum.yun@arm.com, dave.jiang@intel.com, nik.borisov@suse.com, 
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 11/15] ctlv: Add operation dispatch
Message-ID: <ax1HvTr0trz-nl5X@FV6GYCPJ69>
References: <20261113155515.2510194-1-jiri@resnulli.us>
 <20261113155515.2510194-12-jiri@resnulli.us>
 <yq5azeul19kx.fsf@kernel.org>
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
In-Reply-To: <yq5azeul19kx.fsf@kernel.org>

Fri, Dec 04, 2026 at 02:03:58PM +0100, aneesh.kumar@kernel.org wrote:
>Jiri Pirko <jiri@resnulli.us> writes:
>

[..]

>Could we also add a helper here to select the child family's schema when
>decoding a request extension record?

[..]

>When evidence-get selects the parameters record, its cursor still uses
>the common attestation schema. That schema does not define the SPDM
>fields inside the record.
>
>Reading those fields therefore triggers WARN_ON_ONCE() in
>ctlv_message_input_slot()

I checked this a bit more, the posted series only has the reply side.
The request side is in the branch the cover letter links, in a patch
that comes after both series:

  ctlv: Add request-side extension reads
  https://github.com/jpirko/linux_mlxsw/commit/73fc6f5754fbac15a5f782da5798ddbc5dfbdd5a

It adds ctlv_ext_read(). The family that declares the point passes it
the record it selected from the request, and each family that fills
the point gets a generated _read() callback, next to _fill(), with the
cursor rebound to its own fields. That is the schema selection you ask
for.

The test family in that branch has both ends. ctlv-test declares the
point, and in drivers/ctlv/tests/ctlv_test.c does:

    ctlv_test_echo_values_extension_get(&extension, request);
    ctlv_ext_read(ctx, &extension);

ctlv-test-child fills it, and reads its field in
ctlv_test_child_extension_point_read() in ctlv_test_child.c:

    if (!ctlv_test_child_extension_point_extra_present(record))
        return;
    [..] ctlv_test_child_extension_point_extra_get(record) [..]

So for you, evidence-get calls ctlv_ext_read() on the parameters
record, and the SPDM family reads device-session-id and slot in its
evidence-parameters _read() callback.

Both callbacks are generated for every point a family fills, so the
one a point does not need is an empty function, as the TDX family's
_read() is in that branch.
