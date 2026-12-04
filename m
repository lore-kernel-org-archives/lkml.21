Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420430;
	b=XAGWGOukwoeYPCYNhHsYp+ppm/zkAsqBXcjmPamlZyJh0+g045fel7L7FBKETQlSejE7
	 6jpLC2m2uTGwX0seV+zHw+9qUNtrAJ7SCw8lCNxrFqYq+VCE0AOVdhnd0UUm/ne+K9bhD
	 iS1GD6lgPYu/wuuo4xImc+Ohf1hT4cHnnrYzOURNzE5LWDciFRo2wfkQen/LKnWIsjrgo
	 5uj+jmdCTJXkovEPThpKjpk3iHYEAyi9/wcoRoXKLMi3UukSgggZABjtoxoSNEvzvNzgE
	 25nHZxXWimo5vJXiOlTy5CpqaGTnu9OJCeS7VMn63Yruoba/daY2Nf4PjyNG13iTvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fKXW7UssuVPtaPPsfRH47IpsvraqL1jap/agbWlbvEo=;
	b=QUsgwCeJ2oysIfN9iiStvIZnJE53Gq7cz9Z1fHv5KXwr6kqCnwM5lehQOZozgK/D+0JS
	 bIfxgGSMPUtwbJLFSJpC92PWvtT27GKn53JGOM20qUe+xhnnTIu3AitQp4V/DntNwWuPq
	 SCr0a3o1nUpl16h3nN2nEhltYoegQJ5d52V23I3aZPtAXg6xLKK5ju+6IO9r5fRLJzatL
	 4uu+6wZeYSgPkU8/SitGQNh+vJLqkFo46K75WX65R2C25HWl5Z16JDHspA4eR89gz4ftS
	 eHgIOBeOY4oSZdbY/fWHRobgAkdNZeSVokeI3DxGihTQuK7n86720otVGH2PDCx0yPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYeiqj0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06B060A3804;
	Fri,  4 Dec 2026 21:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OYeiqj0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C8A51F00A07;
	Fri,  4 Dec 2026 21:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420430;
	bh=fKXW7UssuVPtaPPsfRH47IpsvraqL1jap/agbWlbvEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OYeiqj0cNFtFCsiatChH3wnaM0FZg4R5f33z3aVKqgA6aG1f1X0mXZB6h7z0vOHGs
	 gLLkxL7M83vBZ6Ia38xrJI3UdFjRDP+FMlAVjc4QbOp46jy2ExnH2QnBj/WVDmrkpt
	 sEc2aQuZ/1XZIbyAyUFvl/2yGeBd+pCA0rGw8/CiMq41az2Uih8Cp1sW+4Mmw3ZpXj
	 TOExZ3ZPN66YqNC/QsdlI8zM3lGr3M783PZFGgRWDxi3UiU1djXpM4syEQmrtesPrs
	 1nKzrAu90qcnQFpztrWI+SBsgLPsSnw6TyrgEuFlEsA3EZIW1PH1xNOMEXVEU6kVZv
	 LTEuh/36x9eMw==
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Dhruvin Rajpura <dhruvin.rajpura@oss.qualcomm.com>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v3 0/2] arm64: dts: qcom: nord: Add ADC-TM thermistor channels
Date: Fri,  4 Dec 2026 15:39:52 -0600
Message-ID: <179642032022.1328189.10359499211570998518.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111040021.3636059-1-shengchao.guo@oss.qualcomm.com>
References: <20261111040021.3636059-1-shengchao.guo@oss.qualcomm.com>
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


On Wed, 11 Nov 2026 12:00:18 +0800, Shawn Guo wrote:
> Add the three board thermistors wired to PMAU0102 (Kai_MV) AMUX pins on
> Nord Ride and RRD: SDRAM3 (Kai E AMUX1), SDRAM1 (Kai I AMUX1)
> and UFS (Kai I AMUX2).
> 
> Changes for v3:
> - Rebase on next-20261110
> - Drop RFC tag as the dependency is cleared
> - Link to v2: https://lore.kernel.org/all/20261103135445.2049110-1-shengchao.guo@oss.qualcomm.com/
> 
> [...]

Applied, thanks!

[2/2] arm64: dts: qcom: nord-rrd: Add PMIC ADC thermistor channels
      commit: 9d43566d318027947afedd5a7aaf1626d79ec51c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
