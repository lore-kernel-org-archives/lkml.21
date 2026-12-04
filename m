Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413369;
	b=FAKC2oiEdEOCoLg2JbjdDyB/gv0NsimRqwJ6d/aHyZISfa7qW0ep14dhPUcB5whnkYMD
	 1GIuKo205z6xQRC5MfQ2QA1GmvaD7/0JhjgAttEJRLxnw+oGv/GJ50kaLHjGdhkJn60ms
	 jq+iPurnREyKfSeGxQgZ6TLb9lS8dEyt6LIwdmaOXS/MWxS1V9XUZOQO1WnE7WDNGxQel
	 zSkT82z6YZz/ZN4ZNoWIERPhjJUVcr+xVSmiffSj7lpsuBKYkkvfZFLNpPOqBImIJcgTt
	 FTyT64ewNjTwkhyqJMlxEziK0Tbbkk7Xongob2IboBcbZL2f7xCbh+x/EDvgmu83naA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413369;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e56HXtLtr2kr8D0YF0DNGHIENvpZ76fw4JXzv9jXavY=;
	b=h0pQXrqPILIIAvof4lsSoM3f+z9GADVcw86TTrT7FI9DCz+OE8edbHLPDpU8S/T4gwce
	 QydaxcF48wW7xQEdknkxftCL8PGvmtHUFAw4PuumAz7xaXs6gpUclmcuyBWOuHlzBXIEZ
	 pwM87JXPbPKyvShg4EmRnmouwEKXRrlKdFrGKw6BpdP/F/I3QO2UjL/UQV+vLS960dV0t
	 42pXAotwci5BXV4GJqNn5Gs1X2n2m4bA5KZPXqN/1HC/CY+JMxCNOSY/B5b9yLK5etggP
	 jpXuu93kESn7halSmjDRdCynfzulWtATGRaia9pudFbEJYNK9C1z6cZrIr2LZ2QjO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NS4yYsDu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A2960A2620;
	Fri,  4 Dec 2026 19:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NS4yYsDu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9931F00A17;
	Fri,  4 Dec 2026 19:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413368;
	bh=e56HXtLtr2kr8D0YF0DNGHIENvpZ76fw4JXzv9jXavY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NS4yYsDuyesvM79MTLnphSRVXcuvBaZTdXSCjBGeviJX92pqRapKqrpqeTKKzp/f5
	 /Br4A60gzf2bU/cZS9YJPfVzfNX3v9RalmtEQV/ghr+GZkcjYsHcmdd1fS2aDYtraY
	 t94efyK/AmPpI+g9wJdHieu0LC71DavHTMaZ5nAGtx3phWs3knXfKpl+6Y7Kz7M92a
	 YtkCFY7MCFYX6oB06HCqiEXcuGzbqfbJFT9tBjKNiBj4qPvVszoRVJuQWQm0NT5sM9
	 UpKvIFUbC/1QbvGVcpN4hMYuNK3LosYvuFFkqC9c7AKswP2h/9xD0t8TxzYNxltB9/
	 7bXv3K69skNaA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Val Packett <val@packett.cool>
Cc: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: hamoa: add operating points for pcie4/5/6a
Date: Fri,  4 Dec 2026 13:42:22 -0600
Message-ID: <179641334335.1124094.12902646931144661102.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261007182251.24119-1-val@packett.cool>
References: <20261007182251.24119-1-val@packett.cool>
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


On Wed, 07 Oct 2026 15:22:48 -0300, Val Packett wrote:
> Similarly to pcie3, add operating-points-v2 tables for the controllers
> used for Wi-Fi cards, cellular modems and SSDs on X1E laptops.

Applied, thanks!

[1/1] arm64: dts: qcom: hamoa: add operating points for pcie4/5/6a
      commit: 988975e55f66bbe8164e8e399a1e61e9989d5c86

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
