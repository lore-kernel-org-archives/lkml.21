Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427433;
	b=lGycunzat1UQycQBYpkVerb/LJHlsb8nEmzebf2bJtJ1bYnO9jvVgGF+oTeUDEBqK3Tg
	 PYWXPf3OcAACXBOOAEi3dMVFEj8SnEiGVOV9DB54TtWCWdhkBQHYwTW/nOEoV2hWaXHkE
	 rSl1Z7cGoE1ldGumkF3DtC8yFWzSxXveMaQImhu7hNolvhIVfll1Ga4Y1xOVXDyfy3ERe
	 Gh3EN9JirO/zku4+lmmlMHcChh0VBguV0kYsQ/iaTqTBj5quOiwHbyMrixoyPLdByHh10
	 0yuyX+yNZdyWKBzQBQWc1rl45mYAR+oi/ZwsSLSj+7PUBdzHW7dPfHitaVx/blYnskg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rum82d3PLjRWEINXLEU78icPixEEThFAXY9V6JibS+g=;
	b=l01Bw0p4w2teuGiCvS5NPOOTo+HfGSfT0b3N6Ud4jke8ANHOM2CN/XwZUk3VkGfZ5nrd
	 spQhy7Fd44NCO7Yy3sngqrDyDr2SNsnm5cmZx5E0BEOHTH22kaBV3/V3P7pY84/qgK16a
	 9gHryrxXElWIQn2aXTg8tQdkkR+KtYos+fb4A4x2RBvwQjmfN+Cl8s5jjkVWxHJFYQeoi
	 xJS6lUBhySIlsEabkrslmcJErbpXlhWgX3MPblvVqoaeQm19PMc71oZ7IvOGXiLDJzLcB
	 FM5giG3w9rNnJPzHu9XZHNXQPUi3yYqrVorJ9gXdF7AfJhgyvWDLR+z7zHeCrPjeyWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/bPhMVw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD470606B158;
	Fri,  4 Dec 2026 23:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/bPhMVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5D01F00A06;
	Fri,  4 Dec 2026 23:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427433;
	bh=rum82d3PLjRWEINXLEU78icPixEEThFAXY9V6JibS+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L/bPhMVwVUtptH1RKdDNtgigz4Hg8PUT0IH5gU3p2tXmG//rjHLf9yxQeKKgW6iJ9
	 vSn1Oa5elBv6yoNPmCNO2TFg8HVqqjdMUmLkJMvAPmV6msZmWXEVQElxLFsrOo5//v
	 yh9hETYMA/K6neNAJhCMTKxLa+Wjt0FCUMG+mv3JsmB4/LYtYbLkOfDaTlquB1lLUY
	 c8v5jBrn2A1emwJZUbqU2kItzmiBkGdGBstiDvMBrzRG2XpDdIaxm/9A5ezL392d1N
	 ALXXN9yHhnPS0aBrJsULYvzGnxyu7SpMNc0kIn0o6UOF5vu/yTWybirzv5PrLOLVSb
	 yrNxSYZVF8UdA==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: abelvesa@kernel.org,
	mitltlatltl@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v10 1/2] dt-bindings: arm: qcom: document the Lenovo Legion Y700 Gen4
Date: Fri,  4 Dec 2026 17:36:31 -0600
Message-ID: <179642739277.1649732.7928667594540963648.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126052057.1544590-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261126052057.1544590-2-xiaqinghuan@mail.ustc.edu.cn>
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


On Thu, 26 Nov 2026 13:20:56 +0800, Qianhui Xu wrote:
> The Lenovo Legion Y700 Gen4 is an SM8750 tablet that ships with the
> lenovo,elden board compatible. Add it to the SM8750 section of the
> Qualcomm board binding.

Applied, thanks!

[1/2] dt-bindings: arm: qcom: document the Lenovo Legion Y700 Gen4
      commit: 65f5541efa94ef8b505a85d402576e8d0b1338a2

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
