Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178515;
	b=eQ59H64DOpQAnZTOoIvlJAN0CWWpLoTW7enPstT9kLORx4/TPIaUOswxhTu/lq6u5j7W
	 2fvKpwU/ZI5iJdV5QpsOoA3t+gZHzRwjRGNEkYczFWXv4i+JpXDouPqgPQz8+u8T9B7vc
	 hu3mKHpG1Wdd9ta5af/2H6jXVlwwTXAxtMVuejkWM6wydXunTfCeXm0tOmoww74UiRCpT
	 ZwjUVLbJfpvDqxj41nRrWTyJxwOgbZCmGSNRa1b7yMdNfqtAhB3h4MZKX1uXkZztvjtcs
	 PXM5HYKPBuVo6h6aqGYvBQxPxCggMBc91ai02Hnzt52cx+rGE0DUI91PJD7+LF9LOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N/U+c4Hv1/0yJR2C2PxZoAtRyvn0Jo0QAklJNNC16nQ=;
	b=VEcUpcEfVkvWTJYe6otzEiLBKu7suCdA4E98p0C4IY5lX29iIwkDAuv8b6JRmJefyrod
	 nNhauk9qeO3u2KcHjs+mUxi/IL1iTz+oEvX+tO/OlBNlpb6pVb9Q6XAwBaqqAuw0VhXh6
	 I9v7BslbJv8UX0FFV7y5aZmCTpuRX93ARcy+e2iEiyRnv6aIhh/9fTpuY2RYWpjyGLsF6
	 Kzee6zbAjQ4MevlocM204KTsghE2/Y4qK1DvFwaoA9HiAROwNu86EGuXqBEu4IQuwBioQ
	 5XJ6CJ4XZ20e9VxJuRXxrOAY3N2xasocCzxwpurio/VBWHGwnDNGG+V5hro2SrrX9QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAPI0EJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336E260A2633;
	Sun, 13 Dec 2026 16:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAPI0EJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F711F01D63;
	Sun, 13 Dec 2026 16:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178515;
	bh=N/U+c4Hv1/0yJR2C2PxZoAtRyvn0Jo0QAklJNNC16nQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dAPI0EJe5NIbmMc0Ywrlw+SdGtbFl+d8qXxqEygwmT6VysAcwSUcLAjr4TJvmKNbG
	 fQqk0vhFI0/mHZyDn6UmUaLuNCEG52gi/pdlSyPxEWTUQY5Z15UrNS3c5oBGDDPLDc
	 g0ENs1uWpQ33oTm5pSH8eg2833TcgYdDp6ONGSaL2FGBCESymPpMyB8wFjbbdxTelS
	 Ycxip0wy1Bu/Pv05WTGVGp5lfBEplkeEtrrfO4ThQ0V28a3GokKKdou3CIVAxwC/Tc
	 ia1IpiHytfZ8l8sRJm8n9jMKV+rhVVJpzzhjE9XV5xPBDmnmRtw/UWRLY++NMlxxN4
	 FxlM0nbvMa+rg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Nizat Mikayilli <nacht@dxdmail.cc>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable more peripherals
Date: Sun, 13 Dec 2026 10:14:46 -0600
Message-ID: <179717849289.1234987.8244746368093222143.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
References: <20261209-b4-gts9wifi-followups-v2-0-c40f0d970149@dxdmail.cc>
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


On Wed, 09 Dec 2026 20:34:31 +0100, Nizat Mikayilli wrote:
> Add the CDSP, the vibration motor, the rear flash LED, four board
> thermistors, PM8550VS-C and the battery fuel gauge.
> 
> Patch 6 needs the fuel gauge binding, which is in power-supply for-next:
> https://lore.kernel.org/r/20261108-b4-sm5714-fuel-gauge-v1-0-c659b6c0884a@dxdmail.cc
> 
> Tested on the tablet. The LED was only tested as a torch, not as a
> flash.
> 
> [...]

Applied, thanks!

[1/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable CDSP
      commit: 7851090cd10c1206892700c14722a887fd4cbd59
[2/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add GPIO vibrator
      commit: 7779b97fe7cd5cfb817fd4c64da217499bc6b333
[3/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add rear flash LED
      commit: 0b32aec48489f25d051921ae9d269e385cb42d3e
[4/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add board thermistors
      commit: de7ca9aac861a23e3ba78e84295edd99b1657a3b
[5/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Enable PM8550VS-C
      commit: 871c4593eb4aa6d1e421dfc2bb02097eb882e727
[6/6] arm64: dts: qcom: sm8550-samsung-gts9wifi: Add battery fuel gauge
      commit: 26e3b237e06196ad0b089ffd0c48cf1cba4ce2c8

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
