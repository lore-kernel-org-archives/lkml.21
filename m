Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178508;
	b=MFXp9TujQeJ+DDAaf5YMHcsnCTYlQ6qv9Pl8R7s8J8H0l5FhxVs9ZS0Dp+E1zHAVy7M8
	 1+nk2hNl0qOX8/iosZAQfU61t4ZkJwQEc5MDGS6YsVKxjqslsC7IxNmQdY2WErwKltnwN
	 mUGuJJYG277KLsAvcLd+BbJzeEpc9QKAzAqN6QJE3kL2rpwmMQgek5QtGFZUy6OVtUARF
	 ZQuvEahk9pBv7XH/rQcHD4UEZ8h8Y6fOvJc8foieYeEP6JDf9M7dv9OKHAokos10i/30S
	 giKPbJ84IOR+jolpsf0M5klVkXA3F8gK1RGwyl6zPngby3Dy3ZbsZGSvxPsK/Hnly0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F0dznAoEuuHWPsgYIWULmJd9RmBQIsZJ3teQ/EkX2QE=;
	b=wfdKn9gwDk3J2TT/SbEAXBR7+iQBXdCelHjeLoF03UQkDnn/oPk2Y+kQrLf8pLX0EQKt
	 eN+zpnHVpNXFFce/NgHg/AAKO7vhvGJk4jB/Mms1OhcsrylVPxLbOGb5jsHHnE0QE1dnC
	 XOL66O7aDPzFNywQLwILnJ/VFYHPHGoH9WQxrf7R707khUQva1npt84gVEMo5vqOypXBw
	 +vsHzpnf4LJZeh9m3M4SVdHa/HxHCTh3JfUR4rlNspAOxoq0Ht8luT2ATqqLfAobgEeVl
	 RBE9u2d2kdTTEsNY+eKnIz/pIHgelInqdWjZSnaZ2H6Efr7YWzdAXtIUiTxuUEOSfsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUvXc3MD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C80D606A331;
	Sun, 13 Dec 2026 16:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cUvXc3MD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410831F01805;
	Sun, 13 Dec 2026 16:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178508;
	bh=F0dznAoEuuHWPsgYIWULmJd9RmBQIsZJ3teQ/EkX2QE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cUvXc3MDdvm9vxGMk0oldrGEy0F8SYA/oJiEbfwu3LNQNvLpYqF/B6kl64UnZagZm
	 UJXw0pkwHp2HhjQo7rYP5j7yRNxiixkzzB/f3dYypaWreKP4W6PuBkORzTV0tciibB
	 /FYBYonznn7L98J1tVxCQOddZxaPU8zDjKr9p+eyx5k0NmDLB7u2olaQZCl5coF5I8
	 SsR836ZZ9E0b95QPIT8iv/1lfucFzRuygHtf2rCRRC+UG2O0So7II+LTa2ZdCs8ogT
	 BdtvFpfLLI3H7tk0arP5R/d6Ac8QRxhyl+vTACcfVCA+q9Y7O795IX5rIxmAjV/84Y
	 VPpwA1EMu/RFQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node
Date: Sun, 13 Dec 2026 10:14:41 -0600
Message-ID: <179717849257.1234987.14031226231801212222.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
References: <20261113-shikra_ice_opp-v1-1-14c222a83d6a@oss.qualcomm.com>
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


On Fri, 13 Nov 2026 14:31:57 +0530, Kuldeep Singh wrote:
> ICE run on default 19.2Mhz(minimum) on Shikra whereas MMC controller can
> run at higher frequency(example 384Mhz) too. With no clock scaling in
> ICE, it will continue to run at lower frequency and thus degrading
> overall MMC storage read/write performance.
> 
> Add opp-table for ice sdhc node to support higher frequencies and
> eventually enhancing the performance.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: shikra: Add OPP-table for ICE SDHC node
      commit: 446f9afbcdca3aa212a3a9d715b51b6ee447fef5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
