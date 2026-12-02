Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227583;
	b=zJ3bk9Ud5RjwB5Ubz9qzCzXbHFncXovWubaAxYe5Mn62mbI75kUWTDf1kPQO4isPv4Tm
	 PtEas5ACjNORuJcuhcZYf1EA2FdPPjhJ3NWD/pX+gg8T7BHwVPNr3fFe8Fgete5P27iPB
	 aX2CzMWscrVBHqvZ3e8xy3UYHzkJ9iSLkcaW+8MLWU/uKFXYxuCTq+kj+FYckyk374aOT
	 bYoulFUUL9dk1LpwhPWhr5E64sV2Vhn18/avygpt0G4iYquwxS8ws7ubpCXu3b2a7EQcv
	 5phvj13RLEPZOP6Iqeta8aaCh54PRQZ5FN1rv/mSEJTzkMdHpPy6ZceqlxTeq8MYziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227583;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=D0xrsT7p0ZDrE5EDuuPeDmtfrG5uriAvTYpF4Dh43LY=;
	b=W2Wmbygn7ojQq8djc0bzg6qh9ccexwG1NHqHCEfKXQIyQEIFA0XRWd5ut1N2Ip1udNbt
	 LlX9apUru8n+LBnShnUv+hs7z0TZOMTtIJWDnDZkNi1Dw+/KVbdXp+MF0501aaYnLjt43
	 GyKmLi2sOz5oADtErKflwPfCcfwB7UGEcmjyK+o/pL2KCvwODCESvVtxOjI8sL8C7nwKx
	 t3IWiwJKwsai1nPziT3TMbqGqaLyb3qUoEeHTg/jm3K+xeWZwmo3tBDVpYtOtB/vgVxFl
	 Prm/XQDxqXHC+955TnPtbxmdbJuOwSFUY1hUMWeXQ0oV+IrXNHsxCGdOAeMiaQN++Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swr6lBSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B82C606A331;
	Wed,  2 Dec 2026 16:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Swr6lBSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5DF1F0089A;
	Wed,  2 Dec 2026 16:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227582;
	bh=D0xrsT7p0ZDrE5EDuuPeDmtfrG5uriAvTYpF4Dh43LY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Swr6lBSd8UvncW1WbmuMfakiXQnYAPFCpa8QKjwQ+yUZFbk2Bkw+PUhD78FrRd5ci
	 dgMJ6EWMfWAe/8FFf4M8C/FxNxjU2QCy4y9OjSS/G95Mn7DkFdoHqdef7aTXd3ttS1
	 oal/cI8m8KY6zBghNsg6ZWqpTIke1bZV3dsCdyjqs3LV+aUq14ugul8mzDPCyx4CoH
	 EamIBf2t5kUz+8NMEa4yX3sVXxsfNo4t/3KTxTv+ooRg3Lnf7dPiTXddrlI2YKkdCz
	 bnH/7wPYHEOngvgaVPqjZTRzkcDs+aHDX9g+WSMGMmxN5zmUtMQyuqIlZjGXFpk2z6
	 Q4+s9CtIEi3UQ==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-kernel@vger.kernel.org, mfd@lists.linux.dev
In-Reply-To: <20261126-max77759-regcache-flat-s-v1-1-edfb4b93685f@linaro.org>
References: <20261126-max77759-regcache-flat-s-v1-1-edfb4b93685f@linaro.org>
Subject: Re: (subset) [PATCH] mfd: max77759: Use REGCACHE_FLAT_S regmap
 caches
Message-Id: <179622757936.86804.2815734289491508520.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:06:19 +0000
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
X-Mailer: b4 0.17-dev-80538

On Thu, 26 Nov 2026 10:30:16 +0000, André Draszik wrote:
> Reading /sys/kernel/debug/regmap/1-0066-charger/registers triggers a
> regmap warning and prints fake zero values for unreadable register
> addresses:
> 
>     max77759 1-0066: using zero-initialized flat cache, this may cause
>     unexpected behavior
> 
> [...]

Applied, thanks!

[1/1] mfd: max77759: Use REGCACHE_FLAT_S regmap caches
      https://git.kernel.org/lee/mfd/c/9cbb19b18437

--
Lee Jones [李琼斯]

