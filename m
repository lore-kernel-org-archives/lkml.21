Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267062;
	b=PdYoMf17WJLxNYYWLJ3tf7DJ+HhZphi3SdAA9pYEX4nEuUQ+hVpjL3nqEq99jy/l+A86
	 h/XNd3BVg+zRHQXbIJhMBFHBy11M1imeNTtKjXhcNvkRdqgd/svKyS69LadnVPq3FDrUV
	 KXB8rGpe7mxZUbLGXAHOodCwydvphKqCmLMDS4bnZX7o4IxLn3rN/OCd6zqffWR0wr54Y
	 BjciJvS2IoQEI+yE1/KRNmz226H2XkxnzMM5bqlPMx3cVfEZpap3Z+p2+99sdDxE+KGQR
	 Tif5t0QqMhNZIAJEQIz+K2iufioy/bT94SdTmNH6KpVJ80mcMIQ0pM7cCsecp/oZWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1o6yvPXK5q8wjlfZa8Vc4N798zf95LqvvfvZeqqLw5k=;
	b=hLMKvc+iIRGPn9SYRqGeByn6PO/rP1sXZM7mXSiAx+l2/GJLPxZjPfJ1ModWrLZVPjAQ
	 rf0hr9Hofo76tOM7xX4tGK6zblK6PXSYwdQCdn81VmW6T3mvBDcpOQ/o+QW6cq94lhVNv
	 93r89VkImzxD4gKgvLoswtgrOP8RYL5G1waJN85OES/fSl7dPWSyWjBgkFTM2cTApRrPU
	 pMNitHhORu2/mh4NalqrobJPF8IzPIqKDDMdcvWAk4NoJs9TKqzQSW/tJG4SCB1972meX
	 oZ/9cT57ZxIv4UtEzT2mlfEsJCQ/Do33HZMXz6tk+Wb636rhCB8vG9yp3EKmjkQByYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KM/WXg8M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1711606A32F;
	Thu,  3 Dec 2026 03:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM/WXg8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D266A1F00925;
	Thu,  3 Dec 2026 03:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267061;
	bh=1o6yvPXK5q8wjlfZa8Vc4N798zf95LqvvfvZeqqLw5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KM/WXg8MFqpBm3oxu0ewinIKp+LzEUBcHMoubjn2/fsOdRPizmmTDIege4P49e3br
	 rgPSdURpYlKlsPb5fm5kJVXT+y7T8berCv/ETVtPssJFw+ysAmp3kBxnVVEl/u5rT4
	 SyIZaoR4KUmimq8qHTCXizzzUIa/r5qCGT/kenlLzr9uNzQV9DBlNHWJMKepTnyHrS
	 UilWc3XbHiH6HZG17S8sE3pHAgHiV/6yGjvFIKQ9mVbEuVgLnV30uJsrWFVz1jT2oB
	 ZCtBy25vUCo5fSTRDeZ5fAQuBeCoWTiGrK0ASzfUR/yR1SK6do2l5joYLX8Q1gEMx9
	 ROAtROutXVykg==
From: Bjorn Andersson <andersson@kernel.org>
To: Lee Jones <lee@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rob Herring (Arm)" <robh@kernel.org>
Cc: mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v2 0/2] arm64: dts: qcom: Add MSM8996 SAW3 compatible
Date: Wed,  2 Dec 2026 21:03:48 -0600
Message-ID: <179626702963.392760.11474954846356615596.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117-dtbs-qcom-v2-0-c0697a0bf016@kernel.org>
References: <20261117-dtbs-qcom-v2-0-c0697a0bf016@kernel.org>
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


On Tue, 17 Nov 2026 11:10:41 -0600, Rob Herring (Arm) wrote:
> 'syscon' nodes are required to have specific compatibles, but the
> MSM8996 SAW3 nodes are lacking one. This series adds one.
> 
> The binding should be applied with the dts changes to avoid new
> warnings.
> 
> Rob
> 
> [...]

Applied, thanks!

[2/2] arm64: dts: qcom: Add MSM8996 SAW3 syscon compatible
      commit: c63952ebc90cfbfc15ff06480a0426c08b16e539

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
