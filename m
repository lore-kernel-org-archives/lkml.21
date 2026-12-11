Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018874;
	b=C4UElaVA3x49HRGMC/4+qL9y89l1gDmR4LK1ifWV+5kOw22Jia9HJBco4nLxe8kQYbaP
	 53FKoB1m+fjYReRcsKlgeYzjQ+DN9W/ziqrHmgIupPedCfKgJTZLHJVALwdTdcZrVaKsG
	 QGVqWizR8iJ2wteNTHdP1+/VXP0bWcMYeLWq+9VLJMwzj6/YLcRTpqdcFtSpbR2iuVwmM
	 ey/Sj4fwIsKidAlGq23l9bQMHnsEzeOlgrWb/rq3wnR6Aj4z8xgsQxPocgabConMfrGhT
	 dKt51pcRQ9/nDjcz+1Qov8Acx58at8MUu9SvGOUsLtYXdnGvFWGYM6S+/rVT4UTShaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
	b=HQKP5RfvQL8xt2gwCP8uVZDYZpJaCweUNdAm+NiwqUPB9stcoiv4nAIgZt1kPWQCyZ8O
	 q/c8LBw3tFiZHf0+o5jpIeQllPHNuwrxiYX18ULyb3+i4eJm1h5QQA1mA1nZy7i0wo4w+
	 zyj8lK+mQv3HhzB4RWIs1mwhylOvCuak99IAEolp1EklAwua7HMPGe1O2N3eI6t8B60pc
	 ykRvdD2WHRUabMRqcSHrA6wlUQV+qpkZHX94RzwxMeraNfwl8T8VpFeUh5oKyI/uUQ/eO
	 xpbwTxCOQcY8YVqidCqNLfIOWZeVXv74DRYO5QKtOfm2ZA6n8wJXJ0DaK+hxFWcSl6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718BD606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718BD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55db674106fso8685751cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797018873; x=1797623673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=XR9zi6NfJHVIecluG18qq09B7rXByJvwwODD1qgJOj6k0/lU17XPLo0v7oeZqJjYK/
         2QQDBTccRR5VCjVyS8SpLJC6L55vyyDCCXFfrld4FyKzlgAgwRbAeugu6y6wy77/Sf+K
         dFZ3q7qfj626dnIW2itEf5x47XUebyCt6O/IuG9RNZPUgTi2YYzeim+Wyj5mStH0/pzG
         MM46fOiFuS3iFg7ZacYC5yLYrbNt6pvO4PlKmh8/4JWd13iy3J+LR7JXAcRLvLqVY9dZ
         waKZc4z+N/gi6RLRSLMx9l2P9IAyyUZ7m4zVNxSDvo+G3MxWcmASdqA+Jq1o9taPEGiI
         1Ohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018873; x=1797623673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=B6/8dVlJ4mjim5zodKdwAcjRTNqk9VcxnwcwMLD3/3YUiNfQUxt1oQix54QHRETfSW
         qcb5y5eL+Wb3M4feDLTbxQMhQWITsZSXQM2Bp+Qx/342vFWuITHOI/juL2BowFCaJnMz
         tEr7qE6Qj4Akk3hfMrg0Qh/MAtuB0ntj+oweT88GnEiYZ7Ko6LJuCPqQupLsKcAfQQuT
         uHk+vqmKmEcvHPiCD9YhMAjTvNBhQM5AVTgBv8AmlIBqgp/X+H/9K5ujRkqKZ9dS01Kz
         qavf9FjQdB/mApvnXjQCwyPOgiJZumpmOYI1o4nJfV5WXKsckCaqc4k+p56onzRLWwho
         r/XA==
X-Forwarded-Encrypted: i=1; AL+hErFOlVxcDyry+6x0bLUOUUDV6yj03ikjelqKExmMyQ5OsjdQi+1EJb/aAVG2im8OoQ3A7XoEU8h5py/GF/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KVEibUTU1o+sUM8RHtMGjmH238OXIsEFRD7k2fkcSBdDEifbQ
	nUxyfsT2waqWub9rSky6MgHKtUMfbIMJWUpGeSCWQGKiEZUAQnylG3woGAGxbySPeOk=
X-Gm-Gg: AZFdTZd+a/BXuKqpdcMYC6E6lXnrSeDt37BTXi5gQHwDAwXVeQ5pSK4et/XkldeWFuE
	Smgb9LOU+FVtXhqlnWxP3rZqVUhLDETORvMIBTrHfsx6RrTpCRMjCMwTHdXhPuvwwjE3nZ9YTom
	rNuwQYthLtnlXcUdzXlJePRQDqYPYrqOF9ej4lNifcNGHDv0/eAW96fiwKtAmUuF8BHtQwGm7ED
	gzCxPJfYPR7NBIYy94lJj9G51KAy6BRYq/yVc4IDfEwpUkPw35bvHFWZCYb4jOUtxM9IlDwxe1P
	lWaZGC5V4ER87hYtNsckCIYOutAd4bJ5NLoBIUaXsV4ahbFNiqiWwg4X8aT0vcMXUHMjJCqX3NF
	GfZwLOHxjQGO6SL9A12zo9yCR6Mv3qjylvtsXPIq7k9FTgTKtlUUHE0iTPRCi6qF0eM4IQRFDk3
	tuLXW6sWW8Sb15jLQqTI4Czx9Ubq21z7S4LMticSAft4usXmXuGXsS2hQPXZeqth3um9BQmUkVf
	DZv4S7UMGX2h8Ri+ezCO1s/vXNUbJD3boEi5okzw+xOGw02N2s1rtbF4kVysbszZz8CRPEhKtO1
	49zBqfPNp5SkWL29Fi9vFUg4uCbQ6X4BIKRCY4Ve0BaXNZrDbpmCL7wKFvlxC70pVqSM+AhWCmx
	wtpRls9gQMGczaz4TmHS5spWR/M+SeyYZpB9nxCsQ6lpMBO9L9GFH
X-Received: by 2002:a05:622a:1ba6:b0:536:5880:18d4 with SMTP id d75a77b69052e-55ea6ccfee4mr3287051cf.11.1797018873324;
        Fri, 11 Dec 2026 11:54:33 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a7b0f54sm24257561cf.28.2026.12.11.11.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:54:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6hM-0000000DWxQ-0byW;
	Fri, 11 Dec 2026 15:54:32 -0400
Date: Fri, 11 Dec 2026 15:54:32 -0400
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
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state
 in the TSM device driver data
Message-ID: <20261211195432.GH2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-2-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
>  
>  	memcpy(t, tio_status_page, sizeof(*t));
>  
> +	/*
> +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> +	 * refuses to connect devices.
> +	 */
> +	dev_set_drvdata(&tsmdev->dev, host);

That's because this is an anti-pattern for building a subsystem :\

The driver should own the memory that encloses the subsystems struct,
and everything should have a container_of relationship so this doesn't
end in troubles like this where the lifetimes don't make sense.

It is probably easier to fix that after this patch but <SIGH>

Jason
