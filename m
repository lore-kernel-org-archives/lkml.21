Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205654;
	b=j/sR9T4/SOsBPoaMCu2AVA4KXtL+3DejPTNc0Gx/lesjRrsjAy+ExS8lRy/X+bBS0gKR
	 HR8OYVcQKbkV8TMO2RGL4an/cNjOrN8u9EfVlDH6cFE9SJCSVvvY058KWshhN61tpqoHz
	 jj+7lu1HIBPQ4DEzEWWGBoYmGzhZbv3dRUrsu1baknT/UgpSrkLsefvPEKjRAzA4OWoKk
	 hJ+sqWbuQx3yXYce1Hgq4YlqHgo6OSd/M7YsCSRw/JMHHiu7Jo7ha8DMqeD4vK/w1tC4I
	 hhEFZ8Fno1wYQ/q5xgKa0297BcOidHzg2IjscVXvffH37TUV7E19gzoxbKXNmST7zbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
	b=Sy2YdBhvpbxSt5Bvm60W0RHeJubIGGGS5oeXcQHd1Q8J99w5vFeNYBaEZETer89wzjgC
	 EQ2HkktPPC1ZWLnCp94leEuYoxIV3VH77HBUKkf07fkIwzdZR/RyF0fA9TCM16la94R1F
	 FNRqsJUm8jfZ+aCY9xTh28j/3FfNjERwS6RXMB8dsgFwiQr/XNQQQ0SVS8aSxCAz9+KLU
	 Zmg2wULszPP3uGlIURXGctXkei7+JgcWVayWMp+HKuDShZM1WUiYcZq35rrORzcMSayjN
	 IFCAkm/BH94VLL+ekc/9VkDIkdqJjv4liTcaRrWFeHPj1Fxwnm49+pKIxO+LTpMTMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4SfTC8M;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B52E606A684
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B52E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f4SfTC8M
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c513a854320so1107331066b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205653; x=1796810453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=f4SfTC8MBDSOSNdmMU4uwFXVjroz+bsOk5mQjj1Oaa6kBXUUEGznaG7W1vmmgN60Ax
         WwxOc7Bb8vvUJqxSN8AWrtjnI4fguzEuihGwRcI0YB1wpDU9f6fZsvOrF2MN4SDXqb+y
         uxixasBVNUVUyYOkYyph1v/HbGuPmrsGqT4XvKDaBbfzH/fZSon5pY61Szbo5PF9pZzN
         o05ONwNEBajCeZeXOrHh2/2A03NRyxG7vsq+Ig9HWKxTzTFu785sGkOQBU9De8FWibIu
         Xr/55lUFag0Qk67HWYPO+B1Y2tRP79GIr8fCMmddpdvA8a4Bzgmw7XVMpWh+IUGHwrPc
         ZLBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205653; x=1796810453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2bVOrgs5Zl4ucRESL16mlRsLil/eixeda0adubL6cMM=;
        b=nS9pNkXhJQTShOvQRIv0nf8lls7lkxxd9qjbjri5v0VUC/6qV3smcTnmavvy0Abj6z
         AkZhfx4goYkplhMhZ6c77pMEcDE/29lFZlydciBW7CjAPZoX4fmYaZKus8ToTAprTpvq
         9AXp1ntSrHwHLUvF2L6llpho2Lj0DNS7pfCkOxSOY90HBZIToF0Tuu1zda/R8EvuCFHG
         Kh8Ws42E4CUW1vvoBkdkGXbpAwm1SePPOgx4bWR+44BdftkreGUFb6KSew4Ck+QqI9oL
         a6/IA0R1AMpX2yioNfMlbGsKcee4ogLtYN0NjulSIS8eMbMJBbiJGUDcL3NP1sbymVGR
         3Ceg==
X-Forwarded-Encrypted: i=1; AL+hErHXlASpm0xzaNmWCyN7HmrxqYQZ3uU4yreqo9EnDP/6BY0w5EAqnSDj7NlWa+n7FjDK+OSiSi7IwVoBTBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Q4BoU2MwVTxxbKU7M5NB5HOt2MtHzbezXiGY4cC/bAfnvngqo
	SLY/pByhpNVkHUoEUKJ3KkWoOCbE6hPzktT1YT4AWPwFNGDW9JgmEw3TVjs2IOdb7Q==
X-Gm-Gg: AZFdTZcQ0jGGwwbp/uzSlJgG/EHcwqxCagP/rISIg8ks1TYgjWVis/+bo52QBqxnL1q
	W4IKppXNMd/n2NDLkVpEh0cA8afBq8M/54mN3BYiG3ygxNhln8yCUWHF7K6M84omn+ZVFMTRcRt
	zgtgwai8a36PPAPn4MShKGXBSUpMxdehkkeLrDLlTU9xEqGEGCB1EeUjFiXc90uvuhFrm7eyFJI
	I6iyB/qvWvKrvQC1sJvdw1Nz/AYYNbG+8GUgXQPksSTdBMktR390eO8Y553PV/VCsv931Qugv9i
	1R2SmvLABVGj3g+4Uwkm8NxYM/yg1UA0ssGqQ9vXsBHqmNt8yOGpyIza0acxtgX6BXc99ltxCxI
	IAVVU30kscUBpcqwjr5ODv4EYrvcfAWihi21/f5l0xQcDVZoS8LllecH/4ETReNAlvS+jRuZXnA
	eZfVgk1DsJqc6pNmkTwoTBYP1bnAm4QlJgJnUuUDN6jGm8YSkV4fidYgUPMeXNJm98FKP88I0wF
	vlDd4b3WDBQQFwXfcZh2/tBqN4X0X0CVCuAxVpLBfy3U93kUTwmoythHdo+knPf+T0RBzaPPQwo
	e9rEWzcVUSpNeQc6OZg3UU/rg8wsh5e0f5rk4ey8XBQeSUaUpFzC+gCxAHsWmTked9ulAHKXzqh
	pTHnAmsFky07MTiAc2f+l
X-Received: by 2002:a17:906:da0e:b0:c46:a72:e0c3 with SMTP id a640c23a62f3a-c513a84dd04mr2658000566b.16.1796205651971;
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm692933766b.14.2026.12.02.02.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:51 -0800 (PST)
Date: Wed, 2 Dec 2026 10:00:47 +0000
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
Subject: Re: [PATCH v3 8/8] optee: Add support for lendable-dma-pool
Message-ID: <aw_sT2Za4HvDFBDc@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <20261111110738.872947-9-vdonnefort@google.com>
 <179578166371.172025.1170602724631713692.b4-review@b4>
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
In-Reply-To: <179578166371.172025.1170602724631713692.b4-review@b4>

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > When memory is lent to secure world, fatal CPU speculative reads can
> > still occur while it retains a cacheable mapping. Use the
> > lendable-dma-pool API to unmap pages before lending and restore them
> > upon reclaim.
> > 
> > Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
> 
> Thanks for all the rework, the OP-TEE changes looks good to me. FWIW:
> 
> Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

Thank you for the review, the new approach looks better than what I had in the
v2.

-- 
Vincent
