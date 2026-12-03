Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267044;
	b=SxQUCQmFx5ikBFvsuN64cWs9edGkXefcyELDIb4Ne4ZvpTRdxZ59Udn5QSFRvqzJVp+N
	 afqjwNDb9pNouOF6WXjdEHpGhuYK4qoZpfDG5zI0NG6siYjNt6dzK3WrL0KV7Q+qDqB1n
	 TUUctBuifN79STNIWR9vj8Aycqchq2zLtMq8Ab6ltT6doU6Z/TTWU+PNMiH272aZwuLVB
	 K1O1g+K9mmY59OPSctmXrt6rBdNsbH1xRuXNWH0O5DA9jwZms5wgXCMDD0Zjkz08xyURO
	 gDcvWIwqZQypDTCaoa/GNdNLAQYI+vE0jGyEUNkEvU3Jl7wyAs/JvEBlboO7ohrnvTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LU1WMZlKe372QPC4+5vgrrbzQqoP+UoYf4dBE83rUTo=;
	b=l1R53bV112+LUODoYiQ+AlhGIKIynUmlaa1f0tEhgv6iHRTBuRoQIEW0und2aLqkUwTh
	 x0YM+M5e1xI+SmFfJ4z5bfxJESaQywfqfUh2mEO3cJpUWrL0MehNU/0zcLCmVPLX+rojq
	 CoG4684B8+UrzoyCkS3q5sqosNGQLRbH9Dakt0OHzMVOCf2UBLVeUOJGx6jC7qAEg3poO
	 UJW267WKssfzgAlya6BnQVH8Q3ygSZCnXvvzBvNs+Vr45Ek9O1QsE17WJ+jJZhNLD5lS4
	 ZEhJtCIlJFc/5WZ32zLrYy+EXId8l2eSyUbxMNSWSDh/Pi/bFpcuUqNhZSf5tSQGWKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCe8fpPs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F02B606A6AD;
	Thu,  3 Dec 2026 03:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCe8fpPs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67AA01F00899;
	Thu,  3 Dec 2026 03:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267044;
	bh=LU1WMZlKe372QPC4+5vgrrbzQqoP+UoYf4dBE83rUTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BCe8fpPsW1eL892Mc5bl3mW9lXVOhtg7tJTPt2MM6+XnjcohKb0L8aHv4qwjAzZaI
	 zyxRNpqe00x4tq0Q2iYnUAjThw2fGid9VMkf6wIYv4A0+fsObBnGTmHZ44+hP4ISl7
	 +kk5Wqs9j4ST3LDqyby0GDHN6uqPAsFhHfRKYCM1dgBLxHDxXBgp3kvMjCGVo5jBKM
	 2+1kpL0uMvTlz6DD5MBDkmkl5gnMRQsXiyPuVb0/4ORX05nwXmB1J0i+K9VYZFeVIc
	 TiwuvuJX2SrhJ6UcwTfUJ3Xv827tWZX354JQVlRWpsWAKs+KgFubz5T/rux5srcSIe
	 uai88bzkg4Hdw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?S=C3=A9rgio=20Ferreira?= <ferreira@se-rg.io>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Georg Gottleuber <ggo@tuxedocomputers.com>,
	Ettore Chimenti <ek5.chimenti@gmail.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: Re: [PATCH v2] arm64: dts: qcom: x1e80100-medion-sprchrgd-14-s1: Add PWM backlight
Date: Wed,  2 Dec 2026 21:03:37 -0600
Message-ID: <179626702976.392760.14528641822269100095.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261025-medion-sprchrgd-14-backlight-v2-1-bf2979485ec2@se-rg.io>
References: <20261025-medion-sprchrgd-14-backlight-v2-1-bf2979485ec2@se-rg.io>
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


On Sun, 25 Oct 2026 08:51:26 +0100, Sérgio Ferreira wrote:
> The eDP panel (CSOT MNE007ZA3-2, IPS LCD) cannot have its brightness
> set over eDP AUX. With no backlight phandle on the panel, panel-edp
> falls back to the DP AUX backlight, which registers dp_aux_backlight
> with a maximum brightness of 0, so brightness control has no effect.
> 
> Brightness is driven by PWM instead. UEFI leaves PM8550 LPG channel 3
> running and the PWM output configured on PM8550 GPIO 8, and drives
> PMC8380_3 GPIO 4 high as the backlight enable:
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: x1e80100-medion-sprchrgd-14-s1: Add PWM backlight
      commit: d23b4f82786d51406a99baf8b3fdd010ea5a628e

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
