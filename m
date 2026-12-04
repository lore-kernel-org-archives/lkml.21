Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427431;
	b=NZ7iatRPtomGgDMW3nQmkdEyAM/CPGEjBdErnNtID3bay8eckiOJj7WlpY2cDAyAIdBY
	 7CuxrDt68eI/pUzowFtAfSu195QORibBcVyHllMA8pLc1P9A0Hbvp1cd+Y5TY3OrQbP5W
	 hd+qR+8yB6AqfXgnCu96zhmPcVbVYs0jCNqmLhCfDkiY9bOcZNcV/w3dygihBIn6CaUcn
	 kcgiuqOEDrjs1w1X2NFDl0C8m7blxA5SRKmVhvGVo53JSDVYuLV1B4fPqvXg9ps3sRhLw
	 wsJjgGxulHhiY9v4hjhfEyZVV/0pSOcHRKgAPOMPoTGQ3EMhhevlzj3xfKOhaaOoAtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=piuIVp+MWoPm82Ra3LR3HHt+m0/Wj8tsMQ6GakKnh1Q=;
	b=ZlycxCmGaa532yDSPK3y3I1FeprkLc/0KQawChD2Kz0dcjolnV+9SpZ63vaOWsFuy6/j
	 j0Ld8EeW4/2Mkl/SJX7CuQmo+yS7D9Ri6wfHW8mwQ6Uh5ypgkuw13OG68UhJhSp5C0bV4
	 I8qleqi2MYjxGeksjbN6Pq3znxgZSMdJQPb7AyEjThM+WPWJTij7qa7rkocYZS6mt+3jo
	 XBKV9QsN6lOlsrJ1l2+zNYsRx/HClNdy7nbQkwht6X7nW7eoPxCkAYul5cBT7p11Pj6HI
	 1SBX70+p9YVwnWd8otb4OXzdb8ke9BW1HVo4foGbVHliRTqnDmDYTld+ZJJhVmV3BJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK20sb2D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D841A60A263B;
	Fri,  4 Dec 2026 23:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK20sb2D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A375A1F00A06;
	Fri,  4 Dec 2026 23:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427431;
	bh=piuIVp+MWoPm82Ra3LR3HHt+m0/Wj8tsMQ6GakKnh1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FK20sb2D38UgzdzA0xLYcsyN/lE7zq3SLlzuKZEyFbHW3Ik/TMBaLELw0jCxBA6KF
	 vl6kbHv0QvZQk0/URmvwyig2W00p/XkiIyWS3ET9qtO7SxrkDBSCEvSkA424EaKHnf
	 lU7f9kkF4GZeOwcDXGE6gXIihh6OyfiQ9gtPfS6zR4j/DaciOR9yDz17ZhI8Lij1jr
	 X5eLGXJhCbphgSI2czj0JkTCsBaYruX5Py+imJO6/k8mIdJ6S4lELaVKVWpB41PZTb
	 +r+OUxt4xcH8IKyz46m2/CfokJssMS6nBINy6ec1B7PjJGU7PSPZjsJrob19ACQkwk
	 CwkwRo91UkDXQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Vladimir Bely <vlwwwwww@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Nikita Travkin <nikita@trvn.ru>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
Date: Fri,  4 Dec 2026 17:36:29 -0600
Message-ID: <179642739334.1649732.5736592403237818192.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202002023.441356-1-vlwwwwww@gmail.com>
References: <20261202002023.441356-1-vlwwwwww@gmail.com>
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


On Wed, 02 Dec 2026 03:20:23 +0300, Vladimir Bely wrote:
> The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
> MICBIAS1 (matching the downstream vendor devicetree). Without
> qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
> (noise floor ~1850 vs ~55 with the property enabled, tested on
> SM-A300F).
> 
> Enable qcom,micbias1-ext-cap on &pm8916_codec.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
      commit: e8323da563e6fc77c25ff51c0c92eed5f4b5fa6a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
