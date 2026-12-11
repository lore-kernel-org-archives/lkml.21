Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021034;
	b=Fku1WWdC4ZxxFSBilv4qxbCtzDvl1lNYtxrwYqENV2A/Xtm/AKegES/7ZsyLA1XUzvJ5
	 16D6+J1SaHEzjHCEQx5A4jHTcdMWzVj02DCeAyvhF+c/9vC8BWsnMKjlvVPhOvXFEVGT+
	 4K+gqHPqwKip+5ZnTErvdwZbgcBTtioKfxIedV6dshXFTIINiXooqj0BGtdjBGed0uXO9
	 xpErpYpLtLX5C1BXOxPs3m3JAZnlNTOkMdYowJAz6x3aS64epBQVTmm4/ewAQo5DMyrW6
	 ZQf6Z9Mbbjdxk2BWmbZL9VQSgLBIYdnxsuWrElbdxKt6MghQ3zUHJnym/zl5Sa9bprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
	b=wEkt7GjFMirAWKZJg3NeBzBLWZ9QXpCMEjLwqlWsDAOs3Ga7MHePmhW8+N8t+03aUos3
	 2VszvofemLowarv09Yz/Y6I4cDEZJtpRTAZ1zVwwkev8C6QXT3icbuPbeNuW82yE4zZPf
	 jSnvf5JZr332S6uAaOInchGX4xjAVU02LNIUUuhyrcs0lMWHJgfGTB0XoSF5K6AO6DO8x
	 M5JcDFRlyTWur7hSwbT9ZhY9NMAgbT/NSzOGu0/JlBTNCOzrywRyKnKdvyVYvqTbxmNwF
	 IBU1x/OLLq8WUFkKNwSvQahrldABHIHm9qPHKh2j9ugwiCym11bgdZ8vkVphNTXMsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE02606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-537548b811aso9200881cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021033; x=1797625833; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=elmk0JKJgi5+UvgDnTrrNtc9BfQUq+aFkRgO157rE09wHA5hc1T2ECj/xQWlqePn2w
         SmyZ2HUDcG3yAC4eLageuAAEU3PEv6gwY2tYuVX0zX9st+qZMpPIzjmMyBQgMTPolswQ
         /E3KpMV7MTyd+zZjhVpmGkacHruoTK3qVBRY4WOT+a/HEeNi4jGiQss2Hizh9kP3F4mj
         hKWqi5h0iQXl1OBUNOQ4QW7it249VWO0SSo87/wDJ0+0Mugz0FqPVpsfTc91noCYWQef
         C6xVelzYpm6I7XIfOneBV7WzB5TyQEKJlWNrzsStPnxCG93zhbWWoN7/nLXBdXqYBefJ
         USxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021033; x=1797625833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=rfKJpnIkQ7FupJ01Uaq+lDpLiOxMZr++deG/ynRz5luzjnb65+b4fe9aRGRa+eijCP
         hgfUL6KcKbbQl+ozGc53G2DKoh9u2fbMpbuvdEQoRvUDfmTBzF2kGRWkp7rpngvsSBro
         TGPagXOGg+kIVzzoVfYXGg95RStNScAbWX2tgW1OHh8f2Y0uGWePIEuMLwoN3RPWvT7g
         vjOXRJEch8+XI/W4vX0OAzbvK5msxZicRt/9H67ylLtjIv+HI3ssk9yV/W1h4DkL9jpQ
         tj+W0gvM3kuFTOBUBK2MIQk+An1qo7PdqK0i/nyRZEnQuPH6yox/PmmQJqBNr2PyFC2R
         sLAA==
X-Forwarded-Encrypted: i=1; AL+hErHLsHPF442P51DfolcRpMYcBgpolrnGSF2e3Lrc5TAyyxIH4NdD+l5MA0uGkEJJYbsxLbnvzHzy1lgwNyM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K0LTS2/Ry/vABHEOPypB9wSaYiQKAT7ZrCGBrgKad5ZxHfN/1
	8UUMHXVVkiVoaPSRXJmaJ7Ux4gY+az+vtaRNeIv3OmDQ2a2G9DF139Fp9QIjmw8Fcj0=
X-Gm-Gg: AZFdTZdIxhJJsX2yxgE4ejhns1Muk3kpAxbeAl0u/D2xGtvOWwiUofyVnUnKnoEmWV1
	gsLgb8K6SiMjJn5fD8H4FOt4HYHeTDDewAdJaf/HcavGo4hu/Dt6EdB8pFkJQsg5BO8LPKPYqIG
	OX1rM8NayEmkP60SiXf2NgRahY4MvRZbQ0ej/WliqtWb4+S/Bcl5lXLg5cov4odVaM0yJLKhX8L
	62CCsmqZyc6XCTc70fFtONCsYl68vEHyCuWe0/lTybcQz8G+C9ahDJgSPW3e85ZqoPt+/uDs2B8
	MxkBP8ehKY8Azg98X2l+Yb0+PKbMi/HGx/Mbc3DQHGZLYpk24Be4ozJHur+ag6h4eYg1+LY/iRt
	DHUHM3hFUSdVYzUZv6q8P9GGjCgzsPcE4i/dmg3nLypZCjDyKPdbl/vGoW8dgP2fqZWkSJQnFSD
	q2e1lI4v3FSeGdQ08D939CYDdzwYW2Wza42FiDQNq0T9CPYYN9QixpDoAECziXi2rbbs++56DdZ
	I3WYtiqw4JtcSg8uR61UYmTP9QEm5gPLWLnVJA3Vxu+bR8i7ZtUaQaMKJKiB3nhhtxy2DZJcWp1
	tICdiDCBff/J73+qRpwg1dF4MtrI3cfY2uulzxvZLeHBEj/veyGwvR18ZnHs8vO2aN2m8VbQuru
	uRsyJLf063oZNQ2FUv93aFYLukLVKdnE=
X-Received: by 2002:ac8:5d01:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55e990b415amr68258491cf.15.1797021032490;
        Fri, 11 Dec 2026 12:30:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm29376256d6.42.2026.12.11.12.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:30:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7GB-0000000DbLX-1ZNw;
	Fri, 11 Dec 2026 16:30:31 -0400
Date: Fri, 11 Dec 2026 16:30:31 -0400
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
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261211203031.GJ2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-5-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> as a separate module, sev-tio-host, instead of linking the objects into
> ccp. ccp does not know about the TSM anymore.
> 
> The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> snp_free_firmware_page() and sev_get_device() which is exported now.
> SEV-TIO commands start with the length of the command buffer, ccp uses it
> so it does not have to know the structure of every command.
> 
> sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> KVM calls them as before. The module also tries to create the TSM device
> when it is loaded, and destroys it when it is unloaded. The state of the
> host TSM is the driver data of the TSM device, the module finds it there,
> it does not keep it in a global.

The module init/exit functions seem really weird, can this exist
independently of KVM or not? If we have to wait for kvm then kvm
should be the only one to init. If we don't then kvm shouldn't be
involved..

I think this series is a decent step forward toward establishing some
modularity here.

Jason
