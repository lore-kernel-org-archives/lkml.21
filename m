Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427430;
	b=ukNLp6HGLUp0vnct7UnmNhp5B0bRry5sG7sRQoTMUnTYjG4WaB2QmWz1H2PmlyDJM61R
	 r5rxtNHrZrLchWv8dAmBzaoiLAU2k13VnjXLn5dF81+VYJSZPpifFPOfzelvesFUyE/h6
	 VdnwuNDiJGmaGQsxQwNU22J+i9ypSaRA4mBws5uM2I9tO2U9Rk53OY76ShUwOb3iB+8ZL
	 9ud8vJ/hBmWsD3NenmbdB9+ia3zPeY6iBvAcvV/8Ve38dh7lBDSKBybbpnCFb9Jt1uh7F
	 X/LlkS4S1HFElqvjM8ZD14ZcfGQJzvOl/QYILrgIRECcs09Edy5elXMSnpmYu0pb6dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5d1TOwaYxbCKrq1bMR2YAoBi2nRxEXftfA5jfZo39jc=;
	b=yxWKmZ4AaeIQRdSV6YV3rQ50BLzn0jB1bF39OwBubAXRL9tYUBnCsKhN1OFieHHOvLSO
	 B9boSlSGW2hfkP2EQ7XgPEeSYE+hLut7BlqoV70pVUn+hn4VHrFIdl9DGzpS4qSBXsVWe
	 cveaxWG4vajroxNoCsNWvuz+WR9eIYeiV5QcCcS5ccrloqzSFxjM5x0VjPVeO6FRH/0hi
	 bhZl8jl4tSrlhxQcQd1EnlnhoCKMgA2Ks38XabWbijWlc7GSdjf5l/0o0wZmwj8itgJCg
	 2t3ZszFJ3pTfAeBdoisli97HnxZGNbPJQG/yKKuMA82rXxMps+ttLZfKCqofTydK8MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyIOk1zH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D976606C7B0;
	Fri,  4 Dec 2026 23:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lyIOk1zH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6991F00936;
	Fri,  4 Dec 2026 23:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427430;
	bh=5d1TOwaYxbCKrq1bMR2YAoBi2nRxEXftfA5jfZo39jc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lyIOk1zH+Qx5EW1yKLXQ9DfOBexPMFfUJ/e+ohyLE2fcZULLXrELJGdQV+e4eiOPZ
	 1dQ/0ztHmFW/NjmaV81gcZNq8NAxk68UWDDVWSIUv+TA1+zT/nkDEkoIce61+O/lsM
	 S7h1z6Fz8MM+0WWXCMroBBmB8RZ0r7p13KLFk3aqFczZo/ygGLMmB9ug7tmoJW9sAl
	 YRDXJLw7B2o8FiCEuOrbw5fdhI1blbDYFg6XU0OZK8SWcD8hXsMcx4l5E58vFI9Oji
	 LTatZ/hTQjt1E3pW5kPlWlXF3d7ZJX0qi2OyhTSATt602eF8dYzEEXfF14iZ93f018
	 rpIqqNILPfKTw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xilin Wu <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dragon@radxa.com
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: fix GPU peak bandwidth votes
Date: Fri,  4 Dec 2026 17:36:28 -0600
Message-ID: <179642739265.1649732.13813408313431980625.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261116-sc8280xp-gpu-bw-v1-1-cfffc13f2fbe@radxa.com>
References: <20261116-sc8280xp-gpu-bw-v1-1-cfffc13f2fbe@radxa.com>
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


On Mon, 16 Nov 2026 22:43:55 +0800, Xilin Wu wrote:
> The GPU OPP peak bandwidths omit the four-byte DDR interface width.
> As a result, the interconnect receives a quarter of the intended peak
> bandwidth, which can limit performance under memory-intensive loads.
> 
> Include the interface width when converting the existing DDR frequency
> levels to decimal kB/s.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sc8280xp: fix GPU peak bandwidth votes
      commit: d1b140869e055287ab19fe3eca6f242a82fb9a8c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
