Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124172;
	b=wTuaBFeq/y9LLIugm5Eo9MJg1EL8MQprbNQsQYYuFNplftxNyOojMyjzxVaEa/hweP17
	 bZAI7vfcDM7xaCqpx4aYjvlGmtIzaJG7ZsnKtszr2Ku5sf7fovz33OqK3GIPC0MN1s/k5
	 KmwhY/Nge3OeMxUOE2+pW7DbvWKvPWRcmz6xzelF296QOGQWefp/SFsIF8lmO7neRTfUk
	 hIOlQau0sQTDvGE1uP3mNU+hUnpFvemDT/FOXScafpucmD84e2ZnZaUFeF4v+rOLw/R4E
	 PKdFG6YoE6zbj6tYvvrzVUzupPFndI1otiRGg1anu8U9m2CxukKx5obbLR0QojV0nOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124172;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wnTc5wARxL3yXDCYqIvZApYU7fEpMorxrDW9+96DuDk=;
	b=3KjshCQNqIfTIRD+VcU6eeM0SsBsiZAOFbSQ0uagM+Uj89o7CTY54DhRe1ba3bGDnj0d
	 icFhr09wDG/CD2Pu1i5T94cDkYosvN75erFBDsIwQcvBjpnc6c+2DMtfKb+/ioViEAKYo
	 xeW6CUE4CZci/+T7U5fn9cb9isRqJnIFXS3ofW8W2pY7q/w1Bxyqadi6HMHwaxfw7x+xm
	 sLmIuvFyb7NmDtn/bh7L71eVzCXbeR+ZhGFcY8NsPdHbC68HfegseVSNhY08v6/bkHQRE
	 ndLEzDN0Oao18tBXrPXGxSDS5FwFMOiwJcDjNy6W4Yg3C9NVKyHNSpxXZf3fVKRPbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Px6q/3zR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B96606A68B;
	Tue,  1 Dec 2026 11:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Px6q/3zR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E341F00935;
	Tue,  1 Dec 2026 11:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124171;
	bh=wnTc5wARxL3yXDCYqIvZApYU7fEpMorxrDW9+96DuDk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Px6q/3zRcOJm5jAOcUE+i4gBO3p7cNXGBFQ44GlXrGVOtFT5DdGHttzG4dyJnvVDd
	 zl+iEBZcpKNmRhf5Pgqir/bd5qzmJZQcStwW0MP1KTDxr1gB1Flu9JziVkI7xiHjwL
	 4sFNaLpt0sfP9ZPfGZq4fcV4xrzn1jZwZZZmX2Qe5bf3eWlmon8mSRkv2s5Z2Yho1t
	 fmc3HFm6kx+DY6yBnMaQ8z7zHaJq11NFG3+E78ORIjdQ844K/TXYDz4iBTjMRv0PRL
	 xrRRHpvKoIm8STIPKOXm86Tuy3CanIT2jCaUC94fvShOKuHWQC3aNnCErxXMIAEUNu
	 lawhffMzehQ8w==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Wesley Cheng <quic_wcheng@quicinc.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261120-topic-sm8x50-pm8550b-usb-vbus-v1-0-bbda7b708359@linaro.org>
References: <20261120-topic-sm8x50-pm8550b-usb-vbus-v1-0-bbda7b708359@linaro.org>
Subject: Re: [PATCH 0/2] regulator: qcom_usb_vbus: support PM8550B
Message-Id: <179606157310.253439.11227198414497368550.b4-ty@b4>
Date: Mon, 30 Nov 2026 17:59:33 +0000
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1475; i=broonie@kernel.org;
 h=from:subject:message-id; bh=vZglKYtnUYrIkC+pa6p1gF9BULteHtbORToBCSuhW88=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL51nHcW31mS7/Nyulm66cbaW+bt6NPuIZ1ttSTdf/aJ
 KZ6sRQEdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAi3qsZ/vtHJGtu377gl1rs
 71g9tomXl+cc0n55cIW3PsvW4upj11gZ/nB3dNZoueaYFVzQn9983Uz7uXvyOa9mgatbBZSFMnU
 msAMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 20 Nov 2026 11:10:57 +0100, Neil Armstrong wrote:
> regulator: qcom_usb_vbus: support PM8550B
> 
> Document and add support for the PM8550B OTG boost with a different
> register layout, supporting a current limit encoding from 1 A to
> 1.75 A in 250 mA steps, then 2 A to 10 3.5 A in 500 mA steps.
> 
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/2] dt-bindings: regulator: qcom,usb-vbus-regulator: document PM8550B
      https://git.kernel.org/broonie/regulator/c/e034877b43d5
[2/2] regulator: qcom_usb_vbus: add PM8550B support
      https://git.kernel.org/broonie/regulator/c/c2828f718fef

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

