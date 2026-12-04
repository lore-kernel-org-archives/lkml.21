Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413358;
	b=hqd9h+6EZoRdZQAqkjfr+CnfoCAX82qLrYz0pjED0ip52qxKHcoUK3lBc7nlz5zHHNkA
	 8lySt1m5s8MDy90+mIfnTq1ReMhslqGWlxUJ7xb0T4EC7gUOrsLFDA/BKV+jcVV066f4M
	 qlkIJ6M0/0imTGdo5v03hknsYNiNmHzUOHUUMStryUs6Czjxjsoxp3XCaCmXBqcdP/PD+
	 XAfMGCiEOSBRcCftLlrSHgHkTsJX9/gBpQMAE9i/0el2Ua3DNpbmPkL3fL7cpbVWksUXf
	 O37R28KNHJkY72zamr6im4j73Mh45QPBRHWbfGqN07Lg39ldUXWIBOJ1a6X1d1vVFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413358;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wuvu4aLCnMXKdFOI96VP/66QfhNP6cl5Lr9udRo0Nbs=;
	b=YljFEvmnjn6YkSBRLoIMeGjO977aJYVtB9mWSKvauXT24r+zIou6cYLW9NqjqFKLIn3U
	 0UDmUIudP7I3idx/QWg95OF//sJ4yXIYoshfkzZIDegk1ETtQO9CAYa2gbTI1nH1EjKtH
	 CF2scnf4N8p1B/EHigfye04lfX+4aXgo/ogliOYlF62TUiq+ssD8K1kebQDtm/GMpmKBZ
	 /sRolJQmf9KI3uSpMPKVkI38X8GnSf/JFSFIHM2nHNpb6/dybDVKlCnIxdN6w3e74eO7n
	 9IL/e/OSiPPJ9FSlY4NkZIAciygP4vTIjYP2IK5iNOSIY7fVvU63IZf5T1ioWwTj/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxgIEoV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F66606A680;
	Fri,  4 Dec 2026 19:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxgIEoV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730BF1F00A15;
	Fri,  4 Dec 2026 19:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413358;
	bh=Wuvu4aLCnMXKdFOI96VP/66QfhNP6cl5Lr9udRo0Nbs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=oxgIEoV5iEkJ0D4gTZlMk0s4q605XcFH2NV4RKOIvcrjMwt0Xq32D7iqCfKJEvFlh
	 38XXi5GwG3h4OxSpoEtuCKXstNzVTwDOImvNMy/VvGNGFUU5mqNGXriFIblRrgwdCG
	 JBiAMidzQKGEW8rPj8s1w3XWDE4V928qumt21M2+KN5PsiUHIAwxAVWe5vRYw+2XkL
	 MGsXhds0Xn8bb2v5/g1P1zHVzFvKGwBnq7g8F4SXWeVlYeuiUKhLAyZf2gj0IKlA+3
	 R7NOfscUsDhvTSOuzj7gDezR5QePiAA04w+fB5KIx6CDapUIVSUAm7sP4v3MIE1NdN
	 e5MHuuWf8sfvA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH] dt-bindings: arm: qcom: Fixup sorting of Eliza SoM entries
Date: Fri,  4 Dec 2026 13:42:13 -0600
Message-ID: <179641334343.1124094.3897117201052970549.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261012094843.66537-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261012094843.66537-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Mon, 12 Oct 2026 11:48:44 +0200, Krzysztof Kozlowski wrote:
> Commit be9222a4f92c ("dt-bindings: arm: qcom: Document Eliza CQS SoM and
> its EVK board") when applying patch from the list, placed the entries
> not in alphabetically sorted position of fallback entry (the list had
> correct placement).  Fix sorting, so the code will be more readable.

Applied, thanks!

[1/1] dt-bindings: arm: qcom: Fixup sorting of Eliza SoM entries
      commit: f24063a38b10f23735ff5a270804c179b995165b

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
