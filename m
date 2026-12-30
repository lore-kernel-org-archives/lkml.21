Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616795;
	b=wLqt1foDvZ3eajQUgyq9pOd/BuBnA8tZTBDPPPkOMrRn/ECS8sMJCg0mqmNWzG9V6D8i
	 4nVKIokzm3Pfig2d/6DjI8J8AZ2uQjClnmjK12DsNxtLYHLk8yO3SiOyKPtHc24VHDdkm
	 zwICYaUDLzr8dcA2ZUBVsgHDHSSQshIMsulg/QnrvlIO/HRwQyInTKYILlKMy9Lej5lSD
	 ji5Cyv4mP+0tCEbiFHuXVCcTfFa/llp2AInXnE4Ch3qNn9Sik43QWCYdK3f/zj83JnQnY
	 OvnkPor21aKvbuEmD61A2BgtMCuvCvegrjbyuBare4wGulhTugB7o+ywM4UqdMSesNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616795;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=H7oh0dimkcctQkis0f7vEE37hELJ87zSHlcqwurKs/c=;
	b=aFMhNOKCNebgss0AukhYbGbjDuc/Y7JlDLGp6ZVvR3Fkkw8C3xyiM6xUrIfp/vjRz5sF
	 bdEx8ZHH3MeJJZWEr2+2WqkO4MnTwwgLnl3puTxOLrKKpDT5djfq1joqqlJa3xdlrfQEM
	 x1DBdTN1eWgAcpcA4QjgnrUsBnvHLbJtEHlMuJdilq4HgRgm8/XF61rsmCW2xVoawqAJf
	 eF9XGhFsoBjYm/gEXb7isd3mF5bltCK86+WbVz0KUWFbRYCnHIgxIsKNsdoV2shYUjP7F
	 QlPKwNPNB3IYpLs/mPDmhOUWQTBaGABYOjVZbYCdOuHrD1j0MSMIBHWIRzyN9aVWl8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMga2Lvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1A5606A31F;
	Wed, 30 Dec 2026 07:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMga2Lvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B6E1F000D9;
	Wed, 30 Dec 2026 07:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616794;
	bh=H7oh0dimkcctQkis0f7vEE37hELJ87zSHlcqwurKs/c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YMga2LviCTtXeMinLLvXodCqtI2XcZBSoVKOGZ8Vow8hRv9GudwuCQGQtPJVBSxeO
	 cpb5mGUjtE5bGdIfUyNEfGxRUFrCgZIl3QmV6H1zzgOSA082r13DTCT0I+H3s2l1er
	 XItSXBNfbzoqLCxcu5LE3Xrtsx86yTCv5gW6qOXutxltiz8YU3fiBlrHJQp/cS6hIx
	 m2bfa5i4ETm5V5huGBOxj7ugcK3icU81H8hX2YKmfMItgRM3aiM2I3PaR721XU5H4n
	 sQyYqXcZ/pz82WVvAXAqWKSf6KRit8U2UPbph9g74DpI2NLCG6XzbJwXGyqWtRzv7s
	 mY6f7YzOta/8A==
Date: Wed, 30 Dec 2026 08:46:29 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v10 6/8] dt-bindings: mfd: pm8008: Make interrupts
 optional
Message-ID: <20261230-durable-passionate-lyrebird-9ea9ae@quoll>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
 <20261229-pm8010_i2c_support-v10-6-8aa52effc7c0@oss.qualcomm.com>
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
In-Reply-To: <20261229-pm8010_i2c_support-v10-6-8aa52effc7c0@oss.qualcomm.com>

On Tue, Dec 29, 2026 at 06:11:30PM +0530, Kamal Wadhwa wrote:
> From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Some designs integrate the PMIC with the interrupt pin left
> unconnected, deliberately. That of course compromises some
> functionality, but the core function of programming the voltage
> regulators remains there.
> 
> On this PMIC, all internal fault and alarm sources (UVLO, OVLO,
> over-temp, LDO OCP, temp alarm) are combined into one signal and
> driven out on a GPIO pin. That signal only works once it lands on a
> real interrupt input elsewhere, such as an MSM GPIO or a peer PMIC's
> GPIO, which is what the node's 'interrupts' property describes.
> 

<form letter>
This is a friendly reminder during the review process.

It looks like you received a tag and forgot to add it.

If you do not know the process, here is a short explanation:
Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here. However, there's no
need to repost patches *only* to add the tags. The upstream maintainer
will do that for tags received on the version they apply.

Please read:
https://elixir.bootlin.com/linux/v6.12-rc3/source/Documentation/process/submitting-patches.rst#L577

If a tag was not added on purpose, please state in the patch changelog
or cover letter why and what changed.
</form letter>

Best regards,
Krzysztof

