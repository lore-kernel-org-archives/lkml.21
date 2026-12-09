Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843614;
	b=B2i3mA7y2zqxhW+ynXiWQjP3fBFf5ASPHHKN3WVb7b7WWqvxL7sBoTphfklzUn14iAAZ
	 zAiJvPKUhFovORG+yxNLVTEXRrXzj7YgCXH3cpsRHxjKdLxCocbNB0nvM6zfS7uAE9yQl
	 ESK/s9Am7mMUQKdwXA2IUrgqJKgeh9vmlHdxLGSqpomeSV8br307YJski4BZSE62JBlZm
	 UtaN8EhjkS4NrNSnK5yI9S6UDGKb5qdy/GJbjckEtnZKNaYqNrZAy1l9hJezPMqUzp6g3
	 ZCg4Sv9htjkZjIdFe4U1xc3SoojDFZY0WZeU5CMpEITUekyOyiTc7eCdQ1gOzfkbomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ovlps066koH1FxtufgQHQjKNTD+G6hBQp6PSO7WAyr4=;
	b=KVnHKkLqUMC3n4U9CZLeoZkebQ9hKuVe5iunVN9NtbaY7F/hOvCeykw+aOj/IE359uqu
	 dt7v2EsFToThQhQnW6xHmAD53LzfCxdFwgFJRbAqyU+T9M58IPSuaPLjINOSHU6OtsoIn
	 SLxqX0smBrcqJ++9+gas7rtAULQtSR2CKohyQ0Z8EFI9SdFj0boorr/39JWPP6r/H0Dvm
	 725mmigcPQI32pQVAlnMO3f12gLmUZJadg24l341vnFOrf3PkIHVOzi2gQ0vMj9kLKe3T
	 +NhJrmIFKD8GnkgRFF68wgJ4+f+dWuNxoxXUpXfN42/VQT125Q/KfKL4wibEWEkzgJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J4/dWRvf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95594606A31D;
	Wed,  9 Dec 2026 19:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4/dWRvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C651F00A1A;
	Wed,  9 Dec 2026 19:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843614;
	bh=Ovlps066koH1FxtufgQHQjKNTD+G6hBQp6PSO7WAyr4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J4/dWRvfBu7iWlIkh0S779SXdK6tclRPirMbhxPyQvh59XF2PwWCqWCHUwxTLw7bP
	 OUb0l7+CtjPG1Ahyx3Ht+wVeynL0fptoTpb0M3USPOSPOjK4UTGExLDG0n0zUjL6ug
	 PyFqhvU/r3JbfcTPEncbmdJCUuzAJAf8gu5a5ql2JSXKGCpA7LTcpeRpQMRF35Baw0
	 yxCImZprqsvRTrYo0xKEMwBF5WIchfdO9ccj3osrWTmk86KjvUtF70MrriQEU0PnKk
	 GDKIM3IkhDDxPC7Frul/qb/ooYBlyNSLgUpHssGCbXTGJF736Ut1SGjFbmRtk4Ljsb
	 AoKj79xfutHDw==
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers
Date: Wed,  9 Dec 2026 13:13:20 -0600
Message-ID: <179684360146.665079.14883526246221733744.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209025642.233148-1-shengchao.guo@oss.qualcomm.com>
References: <20261209025642.233148-1-shengchao.guo@oss.qualcomm.com>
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


On Wed, 09 Dec 2026 10:56:42 +0800, Shawn Guo wrote:
> Qualcomm Nord RIDE and RRD boards use the PCM1681 audio codec for
> playback and the ADAU1977 codec for Capture. Enable both drivers
> as modules in arm64_defconfig.

Applied, thanks!

[1/1] arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers
      commit: 0b7588cf614726a2e1ec445975d63813e34daab7

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
