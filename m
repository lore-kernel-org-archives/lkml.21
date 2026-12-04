Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420438;
	b=n7EF+d5Wpl5LoJFgZMCDKTqabYv8euMIHrzTDeaKnM+aSzZKSA5Hdh0HSEu7z4M9xHnl
	 kybId0uiXoaWknJ8JV6ZCvJd2W1dR7YBFsm5ZFU11Sugv97Z5myPFQGLVDMj1gKodzO7p
	 3HMK67gEyb+ca7dwiD+3XmjoqpmyU3mD3+WBqIGmvnFedtcxIE/3ORMwN7kQr/R5Ralhd
	 hxdUK1GumID9nMGZIU9ts+0moDa2F2DAqyB9rT1lwrHMDcSRsBUB+vUBeFxGBXM5HlmwZ
	 H9ev7D5N69ijJ7x2/wc8qe3CErvzP0gdKpVkEJMjrusWXdO6A+4+ojcwSFzTvnIr9GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NtrjlqbDlNq352EHp1Y1O7PPU2Duwb5oWBIzSAIA9Mk=;
	b=bRh9QvuFFe/7d9ZfMeBcbGdGb7OxEa03SNQL/ftKmQ00ca7pXXO+AsRb01pnFiWUFiFl
	 kIqU4k6ty4uhfnI8y9qutSCbTXWFUiUiNM3BXQ6DREpNqNvjKcsT14Q4C5ixeZXWF8bQ6
	 AaO0wtqFkpcpJHGuiOTTpgCjp7aboposodoEN16jEFcsLbg2bWwDECz0jVHSpxIRxeec3
	 4Ct8GJ76isMYQfIjAcQDaU5eF3bFLhhzK/2jXVENiQYuPUPi6b9Q3u38rmNK/Ax2WfJTf
	 wJFQAtKONG+g/Tds7wWvO8IqQvJ5r6WO5js5v0a5ydX2KJV476kuT3Op6L3W3VqBqtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjMs5Ez6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9300606A68F;
	Fri,  4 Dec 2026 21:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjMs5Ez6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0201F00A1E;
	Fri,  4 Dec 2026 21:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420438;
	bh=NtrjlqbDlNq352EHp1Y1O7PPU2Duwb5oWBIzSAIA9Mk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cjMs5Ez6VTuKbtILJodZiVkU7yqV+nK1eRWzazElbvwRhKw/7fOzh7XQR07KKOrLe
	 TughLcclqgCjLJ44472pU+ORmJJCzYUwngUvDOPJy97zh5TGThuWa5vAEzJMdIGxEn
	 QjxorqcGg3cGR57kAptIm7SdMumIgzwd1/SN8/zgtdlxM5ULbQtaDiDsmdrmggm62l
	 Ms4bdQb+hNAu9LlnMfjQxQ/j3nUs01E5eJmZAXFcosXOdkEEqilgiFSc3MBW3FWknx
	 nOLQQ8zVCcnW3MY6ioV3rC9675M0qxSznB9DKQ4gxdDtXpbDSxRNmd5JajPvfVwLMs
	 XOiB/4/XIDeNg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Erikas Bitovtas <xerikasxx@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: dts: qcom: sm7125-samsung: add grip sensor
Date: Fri,  4 Dec 2026 15:39:59 -0600
Message-ID: <179642032037.1328189.10904357755061045185.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-sm7125-samsung-grip-sensor-v1-0-d45dd9c845e7@gmail.com>
References: <20261112-sm7125-samsung-grip-sensor-v1-0-d45dd9c845e7@gmail.com>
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


On Thu, 12 Nov 2026 15:32:57 +0200, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use Semtech SX9360 SAR sensor to detect if
> the phone has been gripped. This sensor was initially added as part of
> device introduction series, however, an older revision of the series was
> picked up instead, which did not include this sensor. A link to this
> series can be found here:
> https://lore.kernel.org/linux-arm-msm/20261024-sm7125-samsung-v5-1-5a602ab00626@gmail.com/
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: sm7125-samsung: drop unused label
      commit: 9f5f09bd5a8581bc46dca29fab48a2704277e8ec
[2/2] arm64: dts: qcom: sm7125-samsung: add grip sensor
      commit: f3203edeeeb769f636fac890198e9538368e9723

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
