Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413359;
	b=CHuHSeBnWalD0wjmVdFahN78ituhf/D7Tc1nTa4a6auhjgSbaMnOYbq5i7hDxbSt4+bM
	 RGiTdphwQUHSNKwSQQ+47NIBvLi0hKZpVlYWgINV0zW5pVFkRunDo2GCZ7B6WLwOMZKMg
	 cfBsZhwBVUV5Ag70WGix0hAPhy6vONcy7f0ljONcLjCpsNJ6lFhmGiLY9Yd+zXeu5XhFE
	 dP9gIZj2jE6fAyiADCzzOw9WhzqKXOkX44qDPN2PC1mpG8g0mEqYdCmHUkxty/mFr5E2I
	 94zgPsv3QmOPs9f8KEHBuNppgy7IDJQiSbtmQYexWISBu2s/uw44KT/FZQTriFoNhzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=euS633JuVFrMDWflFT+dA7d1F6OnMzKTmJJxx5HyoYU=;
	b=ioUlauIP4WVxjqbo0NgcUi0RLRmvh1bJH5BjkFiLOe6mLtr7OEN0ogFtcdW6N3kCS55J
	 YQCL78uxAzSfSJ/IuZ1A8+OPHkhC1ntqj7bqdZ2ihrdTa4+zwWl6ENkgTAYgJzdH9Q3uy
	 VifjFYYvoikFZ2o0lnBUUxnORZUsz6t6S1aAVrPIraipxHBQlNV7dSmXpx4EIASFxjFaz
	 1ZU4FFTMDkdJpLSYg9DYR8MUqhNtlioicwCoFDbc5AwkH9JNxUJz3ICyDwOC5/GKXtl9i
	 qAQlWlwxLngqefrq2jL0pLEErBGkEVUgYOIokvpUumXVSorS0TrsOCAbZqfPFIYduFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oaf8tcVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71259606A6B6;
	Fri,  4 Dec 2026 19:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oaf8tcVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0E81F00A14;
	Fri,  4 Dec 2026 19:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413359;
	bh=euS633JuVFrMDWflFT+dA7d1F6OnMzKTmJJxx5HyoYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Oaf8tcVz372eiir33mUWEErOSov+0+wGLuYAMAcU580fM70vZj9D3bzKmzpq1CX2d
	 JXqTzXVRLL7wBHsJqUpy0lmaauGL3awMfv/4Kb836snd8VYUMIkffYP8FXj6xCjx7E
	 Gm4EKSfZhFaiWOE8SPoqJbmk1aET5zIwkYs0AeQbxyGTRR2S2xVWOi4Mg8/K0O1xIY
	 EmKKrossrEmqKEaLqC+Kq2LtBUb3ojIZSjAeBFrMw1zUuzbdxX/+r+OLmL7uzix/Fb
	 tWv/VEyqMvki5WbDeKAizKBiY+RyOhEVStrlYL6DXcROzfq42/LpjqRmvKA0fh7TP1
	 t3elQlwFFYuwg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Demeter Barna <me@fromdisposition.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Subject: Re: [PATCH] arm64: dts: qcom: sm8350: Flatten USB controller nodes
Date: Fri,  4 Dec 2026 13:42:14 -0600
Message-ID: <179641334356.1124094.13590966264682275007.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016-sm8350-usb-flatten-v1-1-22a2ca3e642f@fromdisposition.org>
References: <20261016-sm8350-usb-flatten-v1-1-22a2ca3e642f@fromdisposition.org>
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


On Fri, 16 Oct 2026 13:57:09 +0000, Demeter Barna wrote:
> The USB controllers still use the legacy two-node layout, which binds
> dwc3-qcom-legacy. That driver updates the QSCRATCH VBUS valid override
> only through extcon, so with usb-role-switch the controller does not see
> the cable being pulled and does not enumerate again when it comes back.
> 
> Flatten both controllers as on SM8450, so that dwc3-qcom updates the
> override with the role, and move the board properties from &usb_N_dwc3
> to &usb_N.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8350: Flatten USB controller nodes
      commit: 5b3529401d8f93f929bd368d59c0a3f8ddd25f73

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
