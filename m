Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205577;
	b=I7KbF0EbIckX0t/uN/2K0LS/HHocNgFJ0+EXbRXs9zzcAvdUmxpLlpWhwF9QxI6ZJhaB
	 hSUigtlyqK0R5d2ilEsMRJGETj9FSXou0OACjI742ZiTv5m0aL9sVYaP5gwXCPBrPMn2m
	 EOB2CLx8LSNpc//gk177YaoDadLXAm1vlN10B5KgwmYACoXdZRA6zssczYCkCOOWD15Py
	 3Fp2QTKvxi81uJROrdMQ81PJjPx2PXiHV8ompZM8LUfJn3doMXrLz6Ld6hnVKv+TFwPfh
	 inD+0S+c1+Z9tRENaliYaqw8kXxA7CVwAAhNDHr80mts+95SWX52tJAWQ9fFTqMZd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
	b=RgHwlbwiu3/y+Qkv80U9JJmPu4V25Xi/Ml8M5oRz2VnSjC08crFTR/bjx6DB2yMT8ekz
	 rFk5JP2Afix8sWzUntWmlIEyu+3HPsZAO8hoWnG7SwZZIAV6500kiBrKcYuFFYgKhP2f2
	 cNj4ZtIxxmsoPvD+FSU6TKI5rgB9v/sf39ePTVRTdzXntbBhRu5Q7PS4HrqI3YAulK0Y7
	 HecDdBbvJqP/WrEFDK8CSXHrgiIRwgNeUV9ljPbTm1tXhvE1/6gb5UuRdUR3nPClmtSwl
	 +DBadoOkdgRoErTQ2k14qVLsdzNflHOOtAN7hkTztLA2dAXV995okFroLwtDkYXchGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B2LM2EpY;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC30606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC30606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B2LM2EpY
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so15183042a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205575; x=1796810375; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=B2LM2EpY7UFjA8/SBo7MnMln58M2TFRsU+LgUJrj7EQpYDsyxHt0ffIpzdtDq9ZCXY
         j52mEAELI3nmPs8EQY9SE078O6P+9iy1odyIjIbmUNeLm4W8aPT8+F21D0Ujt18wOnrX
         fBgCsD5afjsKnYgj4akOcUn5G1mYrJ9Ippgml22RuYEihKnFHlHMOTfHMeETkyiGfNaU
         nTa93N+Hvq69+pZv5D7HA8ubiXKxbPMshWWCUcVbHX/ETyCHWqev8SEwyE8RGwmLvpzN
         V7BbNF45co/fvi4IHj7AW2xL7OXQxppi3WBGrzrnjXl+p8NdMc+G41deqTE3tUphyisX
         9ADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205575; x=1796810375;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=IoV8kbxVJzGkzUZ1srU9TcxVfhhLqmikyoR86EWaerBrzEVexnVPEVzoSdSDMwxuM0
         vJFQ94MDqFoW3dDGn4Hd97FsIZQsNy4/jnGQtkrbVWri7wWaTHeYsFoub/q19OocKG+s
         UIijeygQN1EI58K9lmttRBv+pHWFpHH2UAtKbda+pi0mPPfTgL3j4VGtvLu4WOaStamZ
         oFVqOjwrTOblyiA8rwiTStlbjPCgWnldX2gJPD7kn9pxzplyZTS8mWcdp751WxzSvsyU
         yjI3fQ+ERrcFRNIJE5WjIoZCsaK3a6cGQNemW3kJ+TpCosobShMAyqX9bfSg1NGjSdah
         KERA==
X-Forwarded-Encrypted: i=1; AL+hErG/Ej6ewBpUYK/rPPdYqxRsTOcbCdO6jjisF+ZUoJT/AoBjSYjsGXBvCb5HRXWpjNTnJXFB74SdscoV1/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/B2EInWaKp3MUGFGqZawjNVIUAfycH13hAazvJ+b43CUizm47y
	yleE3jIxbnuJL//GlpPR3eS0aVDWPYX+bP0RaMuMURC8M7zC8YyEn8DIPBKYSKmbGA==
X-Gm-Gg: AZFdTZdNTZnNMMonD7uksTaYydgVweAFCcJeruktXrsNbDRVHc6W5pdx+NekTv1rRJJ
	DZnw7shIKSUzkbmwWIcCL+lTxRGAe7ewAsqVZ9N1ziBo+DnqGy/Z6ChQly/X8ihkdTdfi0AEFMd
	DhghbQxMfKZIJZ1EBfcc/7mH4La3rsMLBeB0AroSBd0B5T3kGJF/uXQSl61htHeiPv2dgsDLjfd
	XMg258GmtjKSNPsNoTfK7UhSL0FZy6F7srnFwy5TGmN3CEix2tEtCtywzfl2r1psuWxZbQIPdiW
	P2Y6IaeZ9HFVTumkkCJuOMcWbjo43IY4LeBpm6c8/lx0/c1u3Ctl2R5frD1Gjui046vsqzDvU9G
	qqN1hLh+zJOGytO6b04KQA71ZOujMU8JlM9HXSpGtrvdgXHNCBNSAmK0Elguam37oKDUzN3/iAE
	TuYaE5zwr4GPePmcG1bEHAYasnT/04c7uTN8j6wmXnGmhcpkNRJJrzmPhAsQEER9/uO1XtSGJ70
	WvKqGwLcdgYgLjsChphquwShY927Jenz0mQ0KsdXcsV41E4I3bdvtHx2wMk+9FbWPl7kS7eUG61
	LSuhAibXI3X++zw/JGL3k/aSm+A/HR60IuZc++e47EJC+WVGVfgjG1S4osvK3RHNw/8OS2p/a2M
	zKj74+w3+7WopqEBUKXv3
X-Received: by 2002:aa7:df08:0:b0:6bc:5f9e:cf15 with SMTP id 4fb4d7f45d1cf-6bc5f9ed382mr1125037a12.32.1796205574973;
        Wed, 02 Dec 2026 01:59:34 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm14341535a12.30.2026.12.02.01.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:33 -0800 (PST)
Date: Wed, 2 Dec 2026 09:59:30 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org,
	ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org,
	danielmentz@google.com, linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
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
In-Reply-To: <179578166371.172025.10770561998032628043.b4-review@b4>

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> 
> One thing I forgot to ask during last review, in case of hypervisor
> support like pKVM how are going to handle unmap from stage-2? As I can
> see from code pKVM doesn't support FF-A lend calls to unmap pages from
> stage-2.
> 
> I think overall it is important to unmap memory from both stage-1 and
> stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> the secure world. Is there plan to support stage-2 unmapping like in
> case of pKVM?

Unmapping from the stage-1 is enough to protect against speculative accesses.

Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
the original intent for this series. The hypervisor really isn't the place to do
the unmapping. The platform should be able to work without the need for a
hypervisor.

-- 
Vincent

> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>
