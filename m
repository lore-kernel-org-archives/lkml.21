Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548819;
	b=kTWKHkELuz3xdtJ2sstoa/+ARPhO5QsgvD+u56+nncP0zHxKcT54cX42ahM8duG46Tbz
	 LgLT0AW34qFxy/nD+XFU1kh7Ux3EP+xe8ED1TBaeIMWp2MLbVZN6VLxhX/TM8KR5xX0J0
	 ziToR2/MpWXRkA3jEOPMoneydT8hbOvZxwNmMPRq1sUTAxQI0RD9uv/BDsVpJqwUMRAvv
	 goD79sHZ1GERnr73+MNIfz11mMajPONhNnqsPDhjtKfqNQFF3hHzHw9nBPoNJTMmgl7c4
	 FbICa0ffhgSh7fcQVMyZXZiThC6y2ExpGPByHztQ+aLqrtI0bJvzqya+XD4Pl6pNL1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
	b=nzvU2llpVXfwzpWv/s1rEg7Fy+m8my4HNcUDep2osg88YERSbDrq2W6YnF7usB1BhL8N
	 F06qcy77T2obxzNJrOny7+KMDlk7frneGoz9i5hmbZ7lhQXFkYgkSL5d+MAprCoSHDy+Y
	 mFXRl7T5rGLm2tulWJNIJdcctRtume/ZCN2rb6KLWiPWuXz+V3UZpVqQDCTQQhpUfGORp
	 25wWy/w/wfrCNcXM+CJtJ8rulZU++2fG5bg6k+nhgwJ1597ngMBTaaAJVbmEKsGXG6VoA
	 Oq4mHZiq7XxHYtU5Ycv8JYMSbFBlVwr3aCmFT1pIy6jKq2Fc4lfjO4wprVnF7rLwfng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J+mZEPjC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6678606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6678606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J+mZEPjC
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc758830601so998139a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:06:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548818; cv=none;
        d=google.com; s=arc-20260327;
        b=HLNQhscMkkQ8ggO3ePMr4KlLzswZsBZpc9g61g6UMDOxDDhfaiedEhHM7DxclWfrkK
         cfwH3wgpcN2D+bMzxd8PAeJZKVatQcDiAyjAFEEvUw7oSkjBVl6nrN/3G3VQEE74LVrB
         3OwrFPc3LxiE0OqgvyJ6lLeYZCuyxvX++2E4wz5pHzEv+zAqn2HUgTRfaeDB1adsetNq
         +8+1p2xuHoTwSwobdLaOKqyPyqqLBwPwYXgGqy55uPdgCwm7x5Kj7B1dparQZFQcl5Md
         M4Y9Dw/vnAqa0nyWtsrKBnYh5z41ncM0bjGwqeD8hFCsiJ2L29qxqrW6V+4JowbTZw4C
         2gHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        fh=7JS91IQLn+dRiD6YNI0nGNAHRoN/beBop9E3fpE1ByQ=;
        b=qCrNp1iGpydDZxWEwi0I9ksendoO/wWWkvPJ28K34PsBkj6EBJgKe+LYXmo3UgO0Kh
         5JKFUC+gk4XxomjQlYsRCMU/7DyKZbAsPX7NJ15mLo0uxYYw+qwgIyD5+iTaWcuFSAx+
         uPbbgMh1m4xk1Mclua02rXTFIDW70GZM+fCBR00sZFHO3FXEmey26nY8/KRqRlqC8Cuu
         /nGRoaa81JRpr9mHsgB0UXxnCEVq5CnPLhQWSsXOTNfdTShs+pw4eqDhW0m7kyhUZvcs
         pPGror0W6IuaXsHH/oyvuMOOTXINP37MzkhyN5NQ6ifsqnXNYDKzXFehRPGu8UcHizqr
         5qaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797548818; x=1798153618; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=J+mZEPjCN0P8yQvMrwPfR6lYhdR3+YpmXcTcH4tnlDXLjuq/7zBD93DNsEL9xpQU0h
         +6POH2scM41vVqK6TQKtcNKo8Zy9adoT4pZKwpiNjTRJGDXoiHabdjn8Osju95l5ePqq
         iicDIHT1tZEFGqyIp3XTpCv/MmFYHfUWdLU1G3sTUGPnuLtTrjTaprCvB30tTcNuWxbg
         FHpoRhqeXWrRDCG1u/nt8PvPIZbu6VfAam1MUUktp0nXdFJfN7RBInazGEOAB+CF9Jda
         nH64CWCsQoMuvQ7pGvfAoKmNMnigcT8dkvwsa7nd35SAod5qmXA7s7uMh5B0fIsbljCF
         hLLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548818; x=1798153618;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qtll/qCwT1eFhE5GyPx9yhQgoqqAEGZHnXYiyrgSEKw=;
        b=vvg1kllr/t8VxV0CwzAmpuiYQPl4lc8DmCEwOoZjb1dqLUESejoaILgY7ISTrpQ4+m
         aIaNc7X33Qyi5VbuZWLMlIxPRG/W46D9djDWCWsdGr2N3qoH02tmPPhqnhVbdADDcCdi
         s34sa0W+LfWb9YvLUQgMXLLH6WrwQaa71x25vZIJsGltapB3EdUjmqkcw4DFm4H0Nl60
         KVZHwtzejiJ+gbVMhoQOkfH5r7loMa4z3D9U7J7yK9k3LCW5DODK/kaGTJ8WVtXtcnU+
         3u4eEkKS979jg6Hybw8z2yCPK4i4b+D/orNNyfImIkLqMAfu4xfKJe0W1Owik4/yOA+y
         9t9Q==
X-Forwarded-Encrypted: i=1; AL+hErG+yin1d6OjwLuHqxrLEfkO9sJ/gbyCaSO1yR7Wgh4vNrMIfCucb0Wzs6g1PnlvB+lGb4N9TLm+HquDFYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH53pbN0mXwuAPMTbunYjEaq0geub8TO9tVddIojJkt5jYZUtnl
	l6M8AWWW88gVPb8iI74K4j+rYqi/KD6C1N+fFSW18roUzZDI4vcHQhl+pxeAVe0pHXXAdw3s56t
	OpUQtbfJajo7HnawSPwy0638BroBChwheOA+0WfqjnA==
X-Gm-Gg: AZFdTZcGmU1M6UmwsxRNFWuOyEUSc78HvbLLXurwqgwScsbWIIgwa3dsQLu0UQt61/O
	CyXNGs4pN5bIx4kT2LmP637cTm1rYU695gqGnP+pTLkoXeDphueWm1i+t/kdna9HO9BX442svsr
	rbcCRwHBNgA7VOuSBVMk2iL+MZdORbCIQP9fBmO0Htfct8kHn/yXFxPz2vfMnQFFQgZ3Ik5iBRF
	xL/mVm/CTsRt0rfforeeQS/mdM18mrSFUE0wAklH/rWUdpbmdha38ml59JY6qFFvIRp+lVfkobF
	ds/E0sB51w8tDPFT1z8gJ4se4xCqkXzG7OLi3hGMjNiQMiX/+orPTF52LRPKWznQrBeD69QWHI4
	Wfbmf78dH0uHt+jjHhqIiHrKC/WfZUtpP8aFzHBoraA3PU/AznXz/Yp/P
X-Received: by 2002:a05:6a21:ed12:b0:41d:30b8:7261 with SMTP id
 adf61e73a8af0-429e9faba95mr3886880637.48.1797548818162; Thu, 17 Dec 2026
 15:06:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com>
 <87pkvlovl5.ffs@fw13> <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
In-Reply-To: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 00:06:45 +0100
X-Gm-Features: Aa3M54pbglg4CQmacRPwO59pC0VVFxedcHeULd7IXkM9c8qVj5iTfOfXWbvJgEM
Message-ID: <CAFGrd9pirESruTpGeWVJE7f5_tEROtV5MM41N3mf4CzCPo2Exw@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Thomas,

On Tue, Dec 15 2026 at 12:05, Alexandre Mergnat wrote:
>> How are interrupts in this domain masked?
>
> They are not. The wrapper has no known mask or enable register: the
> interrupt handler of the MediaTek downstream driver only uses the
> status, ack and ack counter registers.

I have to correct this. MediaTek has since confirmed that the wrapper
has an interrupt disable register at offset 0x8c, with one bit per
source: set to mask, clear to unmask, all sources unmasked at reset.

I tested it on the board. A masked source is not latched: an occurrence
that comes while it is masked is lost, it is not delivered at unmask.
With the lazy disable of the core this is fine: the first occurrence
after disable_irq() is acked, masked and marked pending, then replayed
at enable_irq().

v2 adds irq_mask() and irq_unmask() on top of this register and masks
every source at probe.

Thanks,
Alexandre
