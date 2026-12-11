Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020812;
	b=JWr0JX7AYfwLuWwfVWEDrgejdNyEX1v8LBT96c5Xds2dgEIgGe123JZ7RBqWxRs5UPJ7
	 FMAZyzoydfok4tEwQaoufgD0IAfy7bVRYfy59PT8ZdxlwGfbfYhG25yXtgDQeMD+C9Hyf
	 zp+XXPR5aeEgQxlOJzqcyFaQT5nS/6g8zsiJyCjI458kMtgrdm/Fyo2LzOQ7RwGXoPnCw
	 95s+4MM3F5SLNWMbEleBbkJ+29yK7EXyp2wBABXZ5q5FTIKDER7Uh8y+y2YqRlu2V1TLZ
	 7xLFkKQEKWV2HQt8lNnm4196IU4x4A2crOMxHxP9X/FTE2/QSpqHgNnfcerL4VE0BXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
	b=Y5jxvZxAoHN5S3BSbB2ZQLgJzSwHQELR0r5+opooBDow1KIcrt6OJG8i0BDv+jZpif6U
	 4F80lmS4bntw0MGwZcXPi/qsdlLVwfMPDRu277Xi2owoZjy6IbMNC3UKbV3NS1MBiU0Lt
	 oM1ifX3iH5teKPo+wtEA6WeZu1uMP8CuTd4u7suogctCUEipOMFNCfAtfV5vbe6FuJyEK
	 sKLjelSByT1bd84umCyf3dtH7WJnA29c5PG+UWSqPYsWjWxSAi+seGDv5ch6QSRVvcYZj
	 nZ3bGk81Ov4/FESZnq+f6b7wY7Y3mdLzjj5/YMFHMcW+rMkzIl4akKw+qCwy8xjNURw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB04606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB04606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-943e8d35f74so140343985a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797020810; x=1797625610; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=J4IrhxFVX3MAQYjDvngXvJZrvRp7ksfoigKmaB4j8RsCwqYiTkbMjb0SdMFoUrU2R0
         inPIEC1hP5F5uJO0tfzfC7HCl0iSMZnLOlKa+cAg60VM9VdnTG2ophY4Bq8wu6f9xncS
         OOPUQs4ZKFbWmCqEuQQ1nLWXGcGLWyfy9kbszuWppcQVyzyJYY9rIOCBqoO4PPagv5Ny
         hylGutp8vHqtcdIBeqvtslNM1DZir0s5RyPPFroacUK1upmThw8fcbjd2s9RKvjuOyms
         igULxWHb4uRaHTFo1ajtSmKv2+uWbgSm+OsBa48O8Y8z99QmFwwv5ENEv9hYBIMrHMW6
         tv5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020810; x=1797625610;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=mnHKTYAoTBSRkjOdZFDNFdzz64+A4yF0beBSFNV7qqLPbGnji4xJmKrGBCEOEybvxq
         vzSNkhGY/BxXCyOhCSN5utgAsyyC4dwYS+li859dIu1O9dBcyt5V2q1dsJQsDhQed5ZI
         Kt4vEwov5k8wljO68P0/1LPUGPVqP04S/yERij1BOVP8NUM3BGokqzjRtq546otCPGvb
         8Y5eQeDioMcgWKYoTuvsHErXXb8RcSIkQ+KwKuT2zUyotk1XHWTEaSWR/uw0D4uZMzaG
         L7IBFxP0ETlbjfRz+qmBMaOcdbYtL0up1uh4IP1pYXyL9K399HIKKsSUBfHJDk8h7eaF
         nzWg==
X-Forwarded-Encrypted: i=1; AL+hErGIKlNzMQ1hCI/ZMQgA3pGSb/d4zdbVUqioa3nc8pTt8elTwZzsPHaZTyvTFZKDVaql1Utqy5pSzg8x00g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/itGdTYa3A8oCB1YwXx+YAubM2o5o5h17Ia64tKQgQWi3e8Ukm
	jZi7gRfZI9WiqTUUk8oqJckTX6l++u5dOZAIMngDIXJoymWTdAxhpjxInfc72hUCUuU=
X-Gm-Gg: AZFdTZeVPBgnhhbXh+YunYVgbxr8+X+cblIbA48wh2G2MK3zWFq45U84J3352g9fe/9
	4CfumY6P8Edl7Vrs5hUIp2uz2ytZfeEZW+DESIDK5qqZ0eCtXVhpE9fVMUskSQ+lTtvzSQWkJyi
	h5yoX05Xp0DNx6SXywTHgyb8qcVnkvMjkyrRyU9bPUzzqC0AEIaTuqJkgCzRl2CuFjaPhm2BAMz
	qUi6MXfVZSFL7ufkr0q8htm6WpsuYlzeeZwf/U87QrcjCgBWBbISDPLDIcDXsDw+5X2S2e9gQc/
	sTdkExi1uSo9XVC2UlAkon1U58+N0AzFWL3Qdwpz79d7G4YlfePgV5sREcrGgg3xzexDaGGzf4r
	ZrAZ49M7pm7175Fs/tNCoFX84IevkwUQ9iM0j8FVUi7gjQknbgnamJ+ymLIQreVyVRHXjIhXTJ/
	3ll6lU3ulmAPWIDfLS0boqi++bjyga6VusWM5cWBQjcugnd+3e2WopIlwOFBzZK51rnBvncYI4l
	JjeTl9vcb4fsWRNptp9270gkEQS6RQXXmIlf+yxgoKTIEhUdc6GznDgAT2tl/YLai8DlvYEL38H
	MlozYTB8FeP1cvByYrj+chPodWqLZCssGpV9Sg+36Fo2FpND+sRnWmDbpX7FJdNyv50N+cj7sX9
	I3Q6KkVqozFT/fEZjXz0wZHewNrwnYc8=
X-Received: by 2002:a05:620a:3728:b0:93f:3e45:a419 with SMTP id af79cd13be357-94ae6df8774mr581946085a.38.1797020810428;
        Fri, 11 Dec 2026 12:26:50 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fa1sm312803185a.14.2026.12.11.12.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:26:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7Cb-0000000Dasc-0yk1;
	Fri, 11 Dec 2026 16:26:49 -0400
Date: Fri, 11 Dec 2026 16:26:49 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 3/4] crypto/ccp/tio: Let KVM create and destroy
 the SEV-TIO host TSM
Message-ID: <20261211202649.GI2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-4-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-4-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:12PM +1100, Alexey Kardashevskiy wrote:
> ccp creates the TSM device from __sev_snp_init_locked() with sev_cmd_mutex
> held, so the TIO commands have to use __sev_do_cmd_locked() and the status
> page has to be allocated by a special path to avoid a deadlock in
> snp_reclaim_pages(). The TSM is also destroyed from sev_firmware_shutdown().
> 
> Make the creation and destruction an interface of the TSM code instead:
> sev_tio_host_init() and sev_tio_host_uninit(), called by KVM from
> sev_hardware_setup() once SEV-SNP is initialized and from
> sev_hardware_unsetup() before the PSP is shut down. They are called without
> sev_cmd_mutex held so the TIO commands use sev_do_cmd() and the status page
> comes from snp_alloc_firmware_page(), and the init/uninit calls are removed
> from sev-dev.c. sev_tio_host_init() does nothing if the TSM device exists
> already, and sev_tio_init() does not fail if TIO_INIT has been done already
> (it survives kvm_amd reloads).

We really should not be directly linking drivers together like this
with direct function calls cutting across all kinds of subsystems. It
is especially strange that arch kvm code is direct calling into the
tsm driver.

If PSP is offering a multi-functional command interface then it needs
to instantiate devices for its subfunctions, not just cross link
everything together with direct calls.

With some AI help, if we start from the Secure Processor driver, it
looks like it gets split up into about 14 different subsystems. That
seems a bit extreme, I'm surprised this has not been brought up before??

So, can you think about in moving toward that direction? Look at what
ARM did in drivers/firmware/smccc/, that might inspire something?

This seems to be gently moving in that direction as we get a cleaner
compartmentalization at least, so OK for now?

Jason
