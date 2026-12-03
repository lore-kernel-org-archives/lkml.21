Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336675;
	b=Hk6dDKWKM0ZjTOhQRVOXkOEt/FalFwzMb4oIU5G6Wi/HqJhbBNk17WB12w64f9nzNlYz
	 yHVlx139+r0YWprgqmLAlAGnA/47g0BZo7hss7zYXDN6TRza01nDsO4eN5AhwDcmR+5Uy
	 VYbHTuMNH9QKjGz57nC6ty05O3JjSQZdKRj3nBCvjepeAyI3VhO4bxyyx5XlNuBJgZ7K3
	 EQh5fF4m36pe3BZ7wYz2KKOQLGWniUMHqFsDFUS1TGjtAfkJfTAUTyZ1IXqWhBJyZvTTr
	 xRguo8MoIimHpdWbNU6sNznZH5kEzOsGzUA7E5IWHvW/46UikqXkBObC7dcy4pk0VUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YJYRh+RFCXoGK/KZR/KlqKWXlHAYdxGX4+HN4H4kVNY=;
	b=oZzi8FOm24p2rSoZxhsAZqjWyvwvJvlPI/Jo0R0ISW7/7O/GCzEzCNUKZAycbtfZJmFo
	 8s1A9U2pWc3xDlO1GObkSc/zHKm1SwHewEpq8xDGB+Wyur76xk10lKwFK/tcRGfm9qwNs
	 /EWsucNZOwsHZ1kR9dJw1Vi8Adyj+Ucjhs2wOYR9gVjbab6/R2vPOf+N29dZHKX5g9kMr
	 GxIaMzg7Btr0CzUq8/YOzvTiZOWZ0JciV0rLJsaAYaOva4pZYemYCiZKzY+eqVWSnXjIN
	 A3kvogx+MVJFldj7JY96bLwR0EnbMj03LKBCDcMbXvVayfhQptqVkw+X7qjzDhcEb4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9CYWS50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84723606A33C;
	Thu,  3 Dec 2026 22:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9CYWS50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418B21F0092B;
	Thu,  3 Dec 2026 22:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336675;
	bh=YJYRh+RFCXoGK/KZR/KlqKWXlHAYdxGX4+HN4H4kVNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9CYWS50yIA8TE6SwNcRuLlPncL52BURYfvuDOqQEaGZ0qtoDu9zaumPHwebqScml
	 8VkkPMF/MnJtxIRY6BO0iK7cYlTMbUnTbEzYZmQkFEsyRmNB5Ctb0/yuH3AUDQDliU
	 NXuCzd190vbA1UTNVMxWeBTpU1ZGakbfZ0FyLy538qSE3fZNJ7OUcr3tp5eCnuYjYs
	 ZCViG6pwDtQ+FjH8lLxPJbNxH4aOef/9efqpO8ehA0n5p8e/6bncfFuc85wSGZQck8
	 MCeq5P7S3kQbxyaGWEFiyiXyu0rermVGIYYqWxl6C5iCc4qLYRsItAQ5T8h6cpa+NL
	 PM94JHPe9PE0Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Vladimir Bely <vlwwwwww@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
Date: Thu,  3 Dec 2026 16:24:30 -0600
Message-ID: <179633666754.709212.4451234231315578019.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128235912.978710-1-vlwwwwww@gmail.com>
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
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


On Sun, 29 Nov 2026 02:59:12 +0300, Vladimir Bely wrote:
> MSM8916 already defines the bimc/snoc interconnect providers and the
> qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
> is missing the mdp0-mem interconnect path.
> 
> Without it, mdp5 logs "No interconnect support may cause display
> underflows!" on boot and does not vote for memory bus bandwidth, leading
> to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
> timeouts, and subsequent IOMMU context faults under memory/I/O load.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
      commit: 4b8b733f3b2d999cd5f90d817c11f33725796a8a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
