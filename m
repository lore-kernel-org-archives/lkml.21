Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306058;
	b=J670yRltKMEY7l23VThZBEYtbynuHbWPQS5yyLdA7vrJUFOa2BuowToy1un2xE+vwRGw
	 jFKqb3JoOwqr8uuPAOvAu5rJm15xleyFgZOF4AGG2H1ezSoLHaXGqwVI0cZZ26RJIW0py
	 Y+5RwdRY9hRTTWrs50ybZ7HcvxhtPAq2iyMev+fmbmZDVjJy17sS/iYJkFSqAY4l/2Toh
	 6D4G3ao/5yG/xblDZSdGkk/lDn85lHy9GKgnDAZZt7GqcE56sUN6UCKOK6nCQxS7ml+cd
	 5Qwq+iEFhd/0RY5/mpGPJ5EWQQ2z5/ILO44lkVVLP6DKvMHRAjsOaKCkKc4IY7JURCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306058;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=beN4xUKkKuLabDOdfCcTMFm8oH9zzdobksA0sJbHy0E=;
	b=kPi6GupAw1jmmd2Azl/tg5/27GO1O9d4ZQj9KReT3gR3DH2F4BWIAW/CbOkpy2EM3YNL
	 bHwyL6DwhcEN63feNppwgTMMq/p/JrCWZzBZQj5NvbklCje0S8RpwcwzSuQtnLZE3X0RC
	 5cx6jbofZsBGSVjcTNNrP6fNXha50vsOksYs+J0p2DeubiZQjqihrjgqam9pw8UJ2r8cA
	 gxEWFn+O7m4i2vzziiJCROjJx9XkcKDK6jGgQZ1HgPscR5Km7aUWoJZqfOk6h2ZEppPaH
	 +f4IoCQcSZy4lJ/CoNU0KxFV9Up21mu1uT5+1N2STS3l9vuX60v8RYaxcux413ToavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX1DurYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71DB606A322;
	Thu,  3 Dec 2026 13:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OX1DurYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4101F000C1;
	Thu,  3 Dec 2026 13:54:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306058;
	bh=beN4xUKkKuLabDOdfCcTMFm8oH9zzdobksA0sJbHy0E=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OX1DurYUHmuRwsj5Whv/ygpLc402Nxx51OCIZoDrvjGb1VNOAomK83iRnDE/su2sm
	 Pv0oKlO14t1ZRB8+HJwUThtljqy6tfi4myrs0i5Fm90huK7iTCef+SRGjy6n78y7NC
	 E3nHuuDw/xA2hXL4rDtzy719C+lPc9tOf+56EB9/FnnrxvTXubsZO6eSIU3e29L75O
	 U3btFIvw4JhwzB4YY7Rc2iUAtL9Wn9HnHh1x6eSJ+8yWAQDypMDWkqn7ZObFf6s0yX
	 uRQ9qYn1yd/qS41/guTo+ZQbUb2glzWW33R8ZgmqX7x/Jbe4z7I25zt0kSVVhUhfcd
	 opbABq2E94Adw==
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
Subject: Re: [PATCH v2 1/6] dt-bindings: arm: qcom-soc: add Seca to
 Qualcomm SoC names
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yadu M G <yadu.mg@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261202-seca-base-dts-v2-1-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-1-43d1951f68e7@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:54:08 +0100
Message-Id: <179630604846.127483.2489728716260601463.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 16:27 +0100, Bartosz Golaszewski wrote:
> From: Yadu M G <yadu.mg@oss.qualcomm.com>
> 
> Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
> compatibles are checked against the SoC naming convention.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

So this should explain what is secaau visible in some other patches...
but it does not.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
