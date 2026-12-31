Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716124;
	b=M1D/oL7qvmGe6MjCBXQQ1v02T+kt7AV/aRosD6D4LaaXsSFf9OKkIaGezFO07dCK8H+G
	 umV+J1VOKRIEqcZUgvIy/PGNR34tieQBaDQ/KYdKmk6w9Ul+6dofSccRKD6/aLB4xcHVo
	 gZY0yGp3XLCQOVp5uCm4AOBzYk8dokdYZIKntiLQRBz3Oh4i8rUoSzcfRLdI/a3RtMhV4
	 vHHid5d04JzXt7XuBE99L30vACejF5owFGPktBDMCQ/3Um5kbV+PW6zK+JPAIEXaXQqUg
	 St3wzENm0to9uUEOod8W03MrvTrkYSQh/uK0XisDUtT/F9ZK5Hos4Wmd9Qa/yCBXoyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716124;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dEE21NW2Ptd3b+ak1CkXN5aGAZCuceUyc8mEZKa8RZg=;
	b=Q8MrDU6sD2wGRWclbMMA/WkUMEGOqA13v80PNhzeqdVY8OlfzC1TEpO9F1+HMmGyzneb
	 I/68kzvNpfJcyor10E7plh9eLuWoh9ju1OBQeXBCIgSfF1gB7Nlaezs9rZN08Wl+SUdIX
	 6zZPXzsDcZW0JYDB2G/be/Jn+IEdzuxKwGbo682w9rOGhYHweKNcIf2/Ar3Ow6GXjME1p
	 eKWYGOpRuPk5FzyxURUpJPwIXUtEbj0FvJ5vf1eezWEuLjAdsSJxHvXzBzsRot+Hr9cvO
	 F7jScQYzhpaBkOGG/G5tcWSCvoInWAsCRqMc5lrnDfPHflyet2IR06YHFDfX9hPtTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMmIPXwM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCDB1606A31F;
	Thu, 31 Dec 2026 11:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMmIPXwM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFE51F000DA;
	Thu, 31 Dec 2026 11:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798716124;
	bh=dEE21NW2Ptd3b+ak1CkXN5aGAZCuceUyc8mEZKa8RZg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PMmIPXwMCrZZdQOYEhOQ4C/r9J/fbVDb9il7TvatBaMMfwEZRtLEn/MO/TgKg1vHO
	 4AFMzDgOVAVoads4Sb1jwW6PwSsKv21in2NNIrL2lFB/aI7x4fv9DiAjsoIL9MehUN
	 YCMaBkmO2WRbJU6Sblaotg7RcRAzvDl+1xtOOpEg57+I/bgIvSE+JXdtOmZR5ioRoD
	 JwMxQWikxN038P5Q3gewgwsKBg5BhjnGQGxMwXDwjd6Ab6BVnF62A/X/30jvSNe+H/
	 ceFmcXL2AABsnHxjEQlkZvdAnN/svzKrwS0e3vrDvKGfltrl3TGwp1nu9p/FJ9ESRs
	 sNaXosD8sPjZg==
Date: Thu, 31 Dec 2026 12:21:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Trijal Saha <trijalsaha2012@gmail.com>
Cc: sboyd@kernel.org, abelvesa@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, luka.gejak@linux.dev, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: spmi: Describe an SPMI bus on GPIOs
Message-ID: <20261231-gay-responsible-gecko-1bf6ff@quoll>
References: <20261231021325.365078-1-trijalsaha2012@gmail.com>
 <20261231021325.365078-2-trijalsaha2012@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231021325.365078-2-trijalsaha2012@gmail.com>

On Wed, Dec 30, 2026 at 09:13:23PM -0500, Trijal Saha wrote:
> On some Google Pixel phones, the host talks to the clock buffer of the
> cellular modem over an SPMI bus that is wired to GPIOs. Add a binding
> for such a bus.
> 
> The host cannot detect other masters, so the bus must not be shared
> during a transfer.
> 
> Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
> ---
>  .../devicetree/bindings/spmi/spmi-gpio.yaml   | 76 +++++++++++++++++++
>  1 file changed, 76 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/spmi/spmi-gpio.yaml

Feedback from Sashiko looks reasonable, please address it.

Best regards,
Krzysztof

