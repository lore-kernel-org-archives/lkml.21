Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178510;
	b=ZYMnl8uBjJW1HKu3ZU2SDSqtt/fV9CbnIGZwKSfMa7MC8lxWH06c7RQqZcOA/3VhXUOn
	 NvjkNZWB0hzKSIX4QQaNjtTK/L+qIsvd8HbeXtIHxxwnIcf0NVd3Xpc5oXMJuhRUaEVGv
	 4vO2Hy8j+qDOFrX0bEgTtbyHsB5u4dLSLKQaOYDUMVvbX4Wz9alCK35tITesUG1RR1rR0
	 hoJIV4wsOJnf0ckrpfiVaYZOzp09Ggv1L7qA9ssgdzm6hR4wW2K9MokEavTIQxTaVdtxH
	 ee8AYRoOaaNXEDuycpD99ODyzP1AeJ+SRHRAfidc0XytwaPprlMsFBlVJKB8mTkvRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dsiOKp5Nj3vMkq5xRp2tokZt9SxifPuQnASAG/bigZ4=;
	b=BfATj1sE1ery2unLDkTMufQOMFAj9Q8R/JpxrijQxZ9YUUnThPC//R1p3FT+bMYlCzep
	 /jzI7SkHphPg+x6NXXuJhZ6rOyLFNBVOHUhVGlUmUYyTK3EKabfo2pnC2uVnfk2wEJwWS
	 RT10PzgA8Ws3xIzPjTNkrSTCu20oAzZtC4RuagFVoyklAsXKYU9HuhhG8Tu9gfV9XeTqH
	 XN3olRjSLoYu9/9+nZbw1pS9Wl8CH3Q5VQ8k7IQk4HTUOw8d0Kq2l5UyyCzsyw87ZjzV5
	 hygCMQq8HM4B3x34Uc7cRmkdlOwcc5V1/vOP+upny4TGZ/oEBzbJ1qU8cNeuaVwA45g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUoH206v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D779606A680;
	Sun, 13 Dec 2026 16:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUoH206v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4191F01801;
	Sun, 13 Dec 2026 16:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178510;
	bh=dsiOKp5Nj3vMkq5xRp2tokZt9SxifPuQnASAG/bigZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PUoH206vtMlZwi3AHFmvM6uHBoA+tgMeTLypHgfd/g3hq0bayl36EPjRWADmsARqD
	 5g4qrkdG+WYyFozPIXyDYdO/elBIHWrJZ7Wq0NxtbtPuxif//3KW4MRNhPFfa7Hyl3
	 fpD1/4cOuyy0/dnr8YoJCAgtp9mMF+CVWFdjexHDae42QeNNTADttauscPRM4uNLY+
	 zQFbVuNDkpI1j7sNW+3YuIttXWrIt2WbG5aWkim4W4E2xG44Z2g9f+HWnC2jWbYaCd
	 xIYsc7v5Ef3qirn889L66/3i19brKJ9Swjz7dLSqUI7cz7pIxgGTZI5rpMaDvGezk4
	 RBOlrcpq4wNMA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Dawid=20Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Jianhua Lu <lujianhua000@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8250-xiaomi-elish: add BT swctrl-gpios to qca6390 PMU
Date: Sun, 13 Dec 2026 10:14:43 -0600
Message-ID: <179717849298.1234987.830062541882372444.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
References: <20261210-sm8250-xiaomi-elish-pmu-swctrl-v1-1-09645897922e@dawidwrobel.com>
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


On Thu, 10 Dec 2026 14:11:48 +0100, Dawid Wróbel wrote:
> Add the swctrl GPIO used by the qca6390 power management unit, following
> the vendor device tree.

Applied, thanks!

[1/1] arm64: dts: qcom: sm8250-xiaomi-elish: add BT swctrl-gpios to qca6390 PMU
      commit: 0c94ac2a1d70691e7ae1c815e8593712891d9186

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
