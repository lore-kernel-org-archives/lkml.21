Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427409;
	b=DqwBujSapxKnSM5t+amCcK9Zf+UfQralia7ZdRysh5I/wzR5bbYC4BrAKsK+S57raesY
	 bXoHlpIm2a4K/x0c/EszQ6S8IQ/iGf8O7OlstWoMH+a/UxvGgPa8ViB+X8bGsQ7iUVw/p
	 enKLTwvn89uOqnliHGg8g9rQeq71Ic0cJLVu9GwAr8lOij2iAOVEz4uY+ff4Sz9p6Bzt+
	 bKrn3mNcbgNL1evKtwMWVSDxPW/PisNdqC/p3CCvEVReqRD0VlqDPkrt4WRLNb9USy0ju
	 DeYVaw3YKTZOFDsdLsNmQ5ZUrbU9SIyRYmGh0ixiI/no5PhHn1qCCmU7kosV1ARwkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dSBgPlborxgW9/sUzT1qipnfuYQnI0ZUZBD56a42T58=;
	b=H06zf9c4Q/DBHLO3kjzls+LirLeiUQwCwsrQb+S4i5iMLsmZuVe+J97AdJjHRHwCLAft
	 vvljHR8ddYiQPwgnN2akpMFD6AbkmWkjitRnp3ntcp8P2SzDf48odbWhBfIv4Xkd1jX9P
	 GYeB3ns3liveuVoZiFnSKLk6VQ3zYLYnDNcfwDidsVWrgBqAWQDjL0iWqyE089Ium4dYg
	 PY8oRTKWitAQD9rqFuMrcdxu3CQYfB41zjYfToWqkcusjm2EQ6Z9rwl2qoRj7gFkCjecx
	 sewP3uQq1pMBJhppMfJpz0g0hf3Pb9n80zzOF8dCPOxw3z3Srq7yVRk8io4gBDdaN6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eah8SM2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC69606A337;
	Fri,  4 Dec 2026 23:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eah8SM2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B651B1F00A12;
	Fri,  4 Dec 2026 23:36:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427409;
	bh=dSBgPlborxgW9/sUzT1qipnfuYQnI0ZUZBD56a42T58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eah8SM2FO6m7AvoktsS1aKymWKna7ozj1l7UZV6ucwMFQhqc+pzgbff098c0PcwqG
	 rutvmZGux+9/AMPhQMSar1q1KTQ3aXTj1onggenaTIBj+3ieI20PKEcXv4wt4Po+rA
	 wj/DKq3VIEWGJkyVJHsgWkWlwgNAWPqyujyVs74l/AyeBGAYT2FeHrS/uKatCCyj2/
	 qw1yCkQN7kjxG5S7keZ0fj/vZs65GnsnweIqGVJbCoqUlkgOjgt2Ck8a0VXNT9rWGk
	 baYs8BO5hQxK1Jbxk82cPwgswMIO4VRZoWbyF5TTLsWlafQee+1u2byj1KPzrsqjiX
	 XuuMy6YcgGKGw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v2 0/3] arm64: dts: qcom: Add Lenovo IdeaPad Slim 5x 14Q8X9
Date: Fri,  4 Dec 2026 17:36:09 -0600
Message-ID: <179642739328.1649732.14287147332279628962.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
References: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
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


On Sun, 29 Nov 2026 23:01:44 +0100, Jens Glathe wrote:
> Add device-tree support for the Lenovo IdeaPad Slim 5 14Q8X9
> (machine type 83HL) on Snapdragon X Plus X1P42100 (Purwa). In
> some regions the laptop is sold as "IdeaPad Slim 5x"; the "x"
> is Lenovo's Qualcomm suffix (i = Intel, a = AMD, x = Qualcomm).
> 
> Working:
> - keyboard and HID-over-I2C touchpad (several vendor ICs)
> - eDP (LCD PWM backlight and OLED)
> - HDMI
> - USB-C including DP altmode
> - USB-A
> - NVMe
> - microSD on PCIe3
> - WCN7850 Wi-Fi and Bluetooth
> - lid switch
> - Adreno GPU
> - speakers, headphone jack, internal DMICs, DP outs
> - battery / charging
> - camera (on usb_2)
> - fingerprint (on usb_1_ss2)
> 
> [...]

Applied, thanks!

[2/3] firmware: qcom: scm: Allow QSEECOM on Lenovo IdeaPad 5 models
      commit: 102855e726f274f0f977a908c8ab27f17d20cdfa

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
