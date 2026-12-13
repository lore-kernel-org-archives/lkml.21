Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178519;
	b=5YKqC4cIvsI/pAIzjI0Tf5S6nmT35LgdlkJ3UpeFPgEXA6lhd7dmvei9eMPBorsUqXt3
	 eTYF1n2rY21LgKfjuP2qYCCiOO2tv3nMuGiC/AKj479OaBPa9Q6IFAQ/4tpQeNwO++Gv2
	 5VXuOo6loITDpVIVmKjIrCNFF2XziRhDg4NOcmBNr50sPdLYacT8j+j+b0RChMMpsoVeE
	 H4/v2R6Xl1hVO4rXK0S8CEDX9D9W0LHiDK/rFKMxJ1cfcYLUfJUNwOh0fnkTfqWCbR82p
	 djLQ7uC/323vDb0uzT5SPIcLimAXPMfQOQBTw0Tfp5AawHOAglRp4iS8R8MYjqOGxZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jpcWSk0MKOeq9YI2u56isDhm9sZSoGoj5ZGZqXyq3r0=;
	b=HMFxqhXxZninonrC0bXFblpVKHC0sFgM3NeXF6U5FERoaCZiWj6X2Z1UnstCsdtGo5tU
	 iq6vL5cvuLySHglkKRwgmk1kvd/9WEFi1zeJK9ZVbpVY5mUM6j40ArnLoFybadpHzdJ0e
	 eT8hGB6JxNvRG4e6dYccOnkghVHk0Tz/thuhqJeMTwCWs+N/WDxUhm03XLB8LGE/aiMHy
	 JR4+AKZtxSALmyModsUPt5gGOVBQ6s+DePgeY5oYuaWV5l99xzYpdtimygX+HV7AMrPWb
	 qq37zpAi+TSiGTcfjbp0dV24XxTvlM35fWqBH5JiFr4tU3ycKP08wc+TFSJvOfpxz9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C81Yf+fW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9FB606A6A8;
	Sun, 13 Dec 2026 16:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C81Yf+fW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AD321F01568;
	Sun, 13 Dec 2026 16:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178519;
	bh=jpcWSk0MKOeq9YI2u56isDhm9sZSoGoj5ZGZqXyq3r0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C81Yf+fWn140mvQVxRIzrQ4Uw9HoTcqe4zLU+Dp/A0tqa9HpXM6oC5PDxuhIFnMdE
	 Fbf92GgyExaCTXNmqbIO17D1DuGH3onfAbZXjztFTZMqrHLplEJ/r2T3MbxfNDcOXT
	 zJIEPHXQDbHZdDHnlTbphaB85qKs2uDVlzdKcqdtYDBft1lKH2dx/Fhp4GX1ZZSgUz
	 xqYiyaSmVg1YV9q1tiKligCKOFsvzLCRbXPPkkrs7HVEuYZEuz07YZYNdRhZ81m41H
	 fKwKWseZpAN9Ypd8wEsb0M8IkFSmzAkSQg42b94vJBlP7Wiwfsf7iHoh/CDtYb8eZP
	 eGsW+a0vsHbDA==
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] soc: qcom: socinfo: Fix SA8797P and add IQ10800MD SoC IDs
Date: Sun, 13 Dec 2026 10:14:50 -0600
Message-ID: <179717849294.1234987.2318752855442362191.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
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


On Thu, 10 Dec 2026 11:03:56 +0800, Shawn Guo wrote:
> The Qualcomm Nord (NordAU) SoC ships in several SKUs, each reporting
> its own SoC ID through SMEM:
> 
>   - SA8797P    648  default chip info variant of the family
>   - QAM8x97P   690  Snapdragon Ride modules (QAM8797P/QAM8397P)
>   - IQ10800MD  798  Dragonwing Robotics module, e.g. on IQ10 RRD
> 
> [...]

Applied, thanks!

[1/2] soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
      commit: be21147c09f9cce8829c6cb411af345da69f75c0
[2/2] soc: qcom: socinfo: Add SoC ID for IQ10800MD
      commit: 3e52c22f16a55615369102fd385c98c5011d1a61

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
