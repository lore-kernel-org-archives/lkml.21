Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685561;
	b=JC/c4YtSnQ9FVkeO66FKj08tK2Ub3AGig43ru/YhxXpzmy1kkDowKMeTJOo/8uVzsUIm
	 QRFKb5i8zd5fqzviEiYop4IdzFcnDAdosD1PZy/BmKSx3VP0oRn3HD9IXj+KY0ctEPr+n
	 242aNb/2oofPTxx8wF3kLNgX8wtXMdEglJ3ekfPNucyTQBKbRrdptpy9CbYn0TTg+nKzK
	 4LkfK6KUgrT5mAS16KbExQpaAJH/mqE1GwX9Wt5amICRpADj1nHYTphmRcdIh5XtYzI1M
	 qJtUl5vKrR0uvjM5y+n8GakAt+BMOQKqnc12vzaNEHLHiasq+cSbmdQKYFNNLK6cUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MzPpxCnxZDSzH3Id5l6LKvtrCyC/RKZ2kih92uOgamA=;
	b=GPqUlgZFxp/4p341Wqnwj5vcNpWECuOBpiM+zUXo9kvAav1EQAO5MraXGgwU+wdWJN6P
	 ELm1wAMireQbxE90+0XVsqzFp/1LdV5T7/EDRdreBVPpKje5/wPpSMO9dMlcWvy26aRE2
	 34AJwHnJpPa8FrjLTVR51o4X6MkLzGJ95vaiWb4u2ekl4Y4MezCo4LmDRVUkbmj4e20zN
	 B6RpAL6ENDV3Hy4j334HhIWhp9sjWPMVDvEC3VFbnsrYGyZPCG11Iw2MC6QHD8gLb22ne
	 Qoc/azt9NqfMd7RZBQGH1Ci6HyPocf1kq2tHbyEAj4j9rYgG64buy/2rnII393LNDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb89ovM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094C6606A6A1;
	Mon,  7 Dec 2026 23:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sb89ovM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33FF51F00A17;
	Mon,  7 Dec 2026 23:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685560;
	bh=MzPpxCnxZDSzH3Id5l6LKvtrCyC/RKZ2kih92uOgamA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sb89ovM9Gi59Jxx8ZZrIGmZCFoHHckxi7UNTlO+Odf/C1o7TZ55+a3EwFxaYP2tMd
	 Be7hSmeQrwzRU4G9rtP7X8a5TPWxqOSPzzncgkEJhdJSWGHUJ6BFBVPeLQszzGr/fH
	 QijAFqP49WIPtzQjkawnpZuzDssz7OSnEW3sKECSbIdVNebj8vzte04ihD+DkkRnxS
	 uJVJfPayjBA+rDiGVWZm7xDysjwC4h4YDGNdcQaLu/mE0Q6Q/D/cjZht096SZzTse4
	 Sb2pnhMuWTQK00VBNZqgCWMIjPJaliBy4JMdmBDVMYYc7Ki/U7xMFlCpqxDhuieBQW
	 PzEPMQldu8D/Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Zhongyuan Zhang <zhongyuan026@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: dts: qcom: sm8550: Add Xiaomi 13 Ultra
Date: Mon,  7 Dec 2026 17:18:54 -0600
Message-ID: <179668553335.339392.15651813042831715735.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com>
References: <20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com>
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


On Fri, 04 Dec 2026 11:27:58 +0100, Zhongyuan Zhang wrote:
> This series adds a device tree for the Xiaomi 13 Ultra (codename
> ishtar), a phone based on the Snapdragon 8 Gen 2 (SM8550).
> 
> It describes the hardware that works with drivers already upstream:
> UFS, USB-C through pmic_glink, the keys, the ADSP, the GPU, Wi-Fi and
> Bluetooth (WCN7850), and the bootloader framebuffer. The display panel,
> touchscreen and audio need drivers or bindings that are not upstream
> yet and will follow separately.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: qcom: Add Xiaomi 13 Ultra
      commit: 0ddb6a7ca29ae4cbbd069f75cb91f5365c60e5fe
[2/2] arm64: dts: qcom: Add Xiaomi 13 Ultra
      commit: d8c28a57051b783564b2c9500ace3ad7b9b30032

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
