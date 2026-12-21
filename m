Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873164;
	b=qAUVmrzH3Ibf+lRJwBIrXfRsWlh5DAh5iJWjrIevl/pire1hgWn86hvllIHhTX1OPMvW
	 K6X05woqS2OHk39/oUIbcVrHvmeP0yEDrGYQWBL0KXG8k+0LFy5fz3CQUbU9zod1yJbwa
	 gWV3mEKRL2dOjWLxuZ7rRYnMfVQr4MctDi6sJpFuR2Es1E44wvOZnhdPH2LxjXotYoPF4
	 wQRV+S4uOGC5d88NXmzNUCsI9DU/LNZMWnQD4c4rwGx6Mq20cn/A0+Xy+9nStAQUA/PAY
	 QZZR3XB5CYGAwiQ876Z9w7TQHxC6eNH6x1sZo4TPhF1zAzSc6YR31leVzdpJYuY4l8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
	b=vHCnerxuqgar+mKR21gUK/RS9TlYsasx1t+EYQGCmd+QiTjpnFwX9Aje6NZdEIBSCcIu
	 aJ+fj2NCPuQeRwZn5FIEhKnQGGa3I2F4aKejg25FGWTp2fO69zVDrfvzd+DY2g7vflj02
	 zFkfFlJvDwA755kCcjQ80bOxdF3ljtX9XqwvwdVnLMG5Ns8osVazWxvm+oHUAjuw3fB3s
	 vyH14VpniwcIYHcI5SxNv61ocbxScIpv5+HaGKOCjGl+fQnnA103fpOhX91HsA0QaIfSl
	 svP9Cs5MRiEABTFpzOGBl6YkUcC1hgdcLgHwcGus92rJ4duclQhgxIHPi1vb+PuvrEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK1tK7YJ;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4675A606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4675A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RK1tK7YJ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86652a70a63so1105694a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873163; x=1798477963; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=RK1tK7YJwnKFs7k839nR/uQDvfLalwzcML/2CtLFrPlt0aGVG/uT8SD7EF4sKqcttx
         fCN/4T+o9I41ll5lycyfe0PmDFnE3vqsp3aYcgR9tEZOQcCwK48IfPbVliiBeWIm7+SK
         yYxN/OC73Kd2AK9TowKf3RkFAWt1rVLFFKeN/Xjxxfcqt4SuEWI+TrlmbilAHGm3Cm8V
         QCEkTgnt4SrdZpQx21iA3KYEWu0ojkV5u0zkiFD5elFesrqFwhuZym4HHNrZh9jJMxMt
         deaegYVjiosVP6yvFM5bdxHjjSemVFvTtyZFb7M2HlDeYrQ4159PK/eNVZdjxDGYvP2b
         QY2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873163; x=1798477963;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OzPqZ+nNiybxH/XNRXdb1P29IWPLNuOpjQ8c1VgAMI=;
        b=EbB1m6UPsMv6OQBPbert/AyHw6ibenn9FjKo2GfOMlkK8KP07dzQUFQIANSh8477Qw
         sKsI4hBX36LxNm9Ib/E6SEoULwkgKKQC+YrE2OGlbNFien6rR97M5vn62Q59+Gkkpp3O
         enshg28CpApRIEhh5z4UI1UDIQtg1p/op36Jx+Y2YdiGdmyKnKsJE0vdh1lWa7qT2Phz
         wx6J4MNgbDb05cELuTJwknn1zrCPeNQ6rVcfTudh7lBUdvadQDV5r4o51XUXS2lRWXdb
         gL4l3fHss8O5JmNs/ZL051p6L5Ma5o2E3gk88NoBFg+m7FDgdyesXY7ShtqHY4xaFMDe
         BADQ==
X-Forwarded-Encrypted: i=1; AL+hErEf+tDpMZcVC7ulHLnliopi/ulC8qwTLd/uOZVzoQ3WEt6taJgutRvKGwfcav7oq4vLk4ZYRwOJpEN/jCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0lZen4xRzvkXWsPlhwWTOL1BLFYnTDk2iP3dfj18WemUOYy4C
	wv7UFGfSRyDLkhMg+u9IkGJROFFRhzf3rCF3ssGK+J4POxOaVdcaL48T
X-Gm-Gg: AZFdTZd8f1F5qHgqkDNc3fSCC8BtlRB9EVqryaucOqB1XXfmcyPbUil8SKLiGHgyLHP
	mT1ajaYaU2IbrneoQUmMGReikRPHw3XgxhSOo0WtktefMO42nuaE+kWZU/037qG42OVHUM1DFBp
	L/TUimpjQ8vXXx7bLCPppBQpRJuTDH7mb2I6uVhildqi/Pgjz01TbhvsGMq3GQBlPhwF+b+H1Ky
	lvcvJUjwoIWehm8wTZcR75dxvmMgdDPM0+8nmx0I56EZlSMTy+lSic9dQKVPFiSk1W3LbTTYg2f
	wFDDeV9Bf3oBebNVV27gC3yWawnjuv/uvRB0ZDoO8KDixznkYgmqd1jM0c9sofGGvprF74Ty6d1
	x+sQvFdoAJtpo6k+nGxpSEU3QcsU79EddWgiQKkCYq1wRAdVP2b+bV8KQhdWKnWvBcSefgghsto
	fqS4ADE4MI5PaNgUonF4RVFKMJWnUiD08RJSUXX7e3ITz3cvdClhwUJ/qn1zSwUk4cEMTp9Gg4Q
	qluODWVPKN5HOHQT12w3ja7qo1lyBqUUhICBz49WVKyStPuufTltJ5x2SjYRMLn/TvJJ7Jc5DZ7
	aidgZ9mlEUmt7fq9Ogm0sUPnlkY4Ut+60sl7+lHSHBwtQPkQDKwcc6sOyRv2+KoX/L5lnrCVOTf
	4NHcTmBbF7kSp
X-Received: by 2002:a05:6830:a20c:20b0:862:c62a:aa92 with SMTP id 46e09a7af769-8664ba30c53mr4260407a34.8.1797873163077;
        Mon, 21 Dec 2026 09:12:43 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm4557980a34.18.2026.12.21.09.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:42 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tim Michals <tcmichals@gmail.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 11:12:26 -0600
Message-ID: <20261221171226.2103024-1-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261102-warping-victorious-shrew-7cee1e@quoll>
References: <20261101185735.762559-1-tcmichals@gmail.com> <20261101185735.762559-4-tcmichals@gmail.com> <20261102-warping-victorious-shrew-7cee1e@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Nov 02, 2026 at 11:19:54AM +0100, Krzysztof Kozlowski wrote:
> and here, same comments as for v2.

Yes, v3 did not explain why memory-region can have fewer than three
entries. v4 does.

Which regions are needed depends on how the firmware loaded into the
E906 is built, not on the SoC:

- vram: the virtio vring and buffer pool, a shared-dma-pool. Needed
  only by firmware that uses virtio (rpmsg). The pool can be in DRAM
  or in one of the E906 SRAMs.
- dram: firmware code and data in DRAM. Needed only by firmware linked
  to run from DRAM; firmware linked to the two SRAMs has no DRAM
  sections.
- trace: the trace buffer. Needed only by firmware that has one.

So firmware that runs only from the SRAMs and does not use virtio
needs no memory-region at all. When the property is present, vram is
always first, then dram and trace, in that order. v4 says this in the
binding description, the same way xlnx,zynqmp-r5fss describes its
optional virtio regions. fsl,imx-rproc also has minItems: 1 on
memory-region-names since commit ebb21cc5d1c0 ("dt-bindings:
remoteproc: imx_rproc: Document memory-region-names to avoid implicit
ABI").

The crash interrupt is dropped: the A523 has no line for it.

v4: https://lore.kernel.org/r/20261221165702.2096171-1-tcmichals@gmail.com

Thanks,
Tim
