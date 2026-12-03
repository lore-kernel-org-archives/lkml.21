Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267066;
	b=Z54veMr+wCP53YWgYATocVVaSwf5aoYq1v06uJJXzyQHQP1TGVFMzUweGuTgDDDQyz9x
	 bQXKoQ+SBYVKwyjbMFTXngjJAKKi5NMZbB2iNsz7IiGmGUYd3YfpLpKRSfiTp2kHLNWM1
	 /8NRxVWFAX/fhLW5ylm2WaTKGAakA24YKtt8MBoKKmLRntplQDbwkWhivSU83pKwpNcrZ
	 DlM/ik5PAxwkf0adli6fQBVg/i0LCaVdEeTKcEYWijBxIem57hjXdAVKRCQoYc+hVfi2q
	 cgG/q3SaQktvmj5HXsXQCN8ZOKZv78uP2WU87E4Yc8Nkvnmo4/itNpZL5i9HY6TYh5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tLZn/ybH34c9I1juBZE08JdXyeH4v7VEC4gNq5OMkrI=;
	b=ZxUv0ilBFmQbNxo1oos6S6GBVrejleR0CvikMYH5k0dVPiT8X2IVWm4Ol/tIjGapmLLE
	 neJsF9pPIEpWYBJ2l7SXPpu2nTcRZNVNoMW76b65qluxZOXov5ZjBfKoA8WPGuone358N
	 xCjvmf27lo70nptAigzbForU+rm2FZ5xmOi4NZBOkaHvz3G8RyFObt6YNWfLSTIqrL7Yi
	 oh+8I3SUc0qv6QODwrUdbjMJWxfzDKsPm0qqyAigxDED7c4zNPHHrPbISZLB4Ak8eKFUO
	 xLuAJ72iPfPkMO43Tiw/JoOZzq993SDvLjg8VgQoJIYG5avLFIuIc2hvdgUCjzC+tdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii+8ogp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95E4606A682;
	Thu,  3 Dec 2026 03:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ii+8ogp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4D61F00931;
	Thu,  3 Dec 2026 03:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267066;
	bh=tLZn/ybH34c9I1juBZE08JdXyeH4v7VEC4gNq5OMkrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ii+8ogp1wT3g9FT7+8zvuUFdoXf/K3wGAHkzWlWKMUOcKURiYIOM312SD5ayyAtAe
	 IVv9blybMPT5fdjQ7g+mcyGxCZ/i4pLom0Q7C84jCl9EllBqccZUFPLz7tSepT0Y5L
	 LtsGPR96of5emvTYYNVhnqWgKvjn27xkog0jvruumMWmG75AERRTpal003hf48/VmR
	 +zPb4YG4ywfou14uXPjEYGO7WRmR144I9ZD/I2NmwwmWcOi1yxxUv1OEnevZGaE/X3
	 hEJ+/jksIkXfFB82qVTSUYkgTaCPRlS/V5s3I6O3ygunWjzAN49yzjoWV+8f/iMaCn
	 0deTv23OJlETQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: monaco: reserve firmware carve-outs
Date: Wed,  2 Dec 2026 21:03:52 -0600
Message-ID: <179626702973.392760.18095771472389024739.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261024-monaco-fw-carveouts-v1-1-1cd68aedf46d@oss.qualcomm.com>
References: <20261024-monaco-fw-carveouts-v1-1-1cd68aedf46d@oss.qualcomm.com>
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


On Sat, 24 Oct 2026 21:09:44 -0400, Tyler Baker wrote:
> monaco.dtsi does not reserve the DDR carve-outs used by firmware at
> runtime.
> 
> The downstream UEFI hides these from the OS. U-Boot as the EFI firmware
> [0] builds its memory map from the SMEM DDR banks, which do not list
> them, so it hands them to Linux as RAM, and the first write to one of
> those pages takes an SError.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: monaco: reserve firmware carve-outs
      commit: 2c2e63aeda49cf812b91533a963b5c9646e88eb4

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
