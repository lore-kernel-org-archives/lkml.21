Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179154;
	b=qy66h2aTpa1Z+QWczQ7W8JB9gdRdLjb5izBA5tu9jMcruQu+m/1pKEximkn98+iLEs5j
	 3wscMM32+jcStLimlGiWWp8RSk0tk6RVjLmpQb6jCuKxAX2lLJedFCofSBtyl1hF5VL23
	 nujFsaY+DjS63bsT3rr2PBdZLdPqlv792xD8YIrJ91EiilAZAag2PZ5J9GskslpCKoUOC
	 MGr44jBeMWjBFQXQ+bHW6ZP3FQ9V0He8X0FuUcZrb+ogwZdKp+JeGIkuTz68GLf8diSkJ
	 JkyZWOgRjGiP9aE9zHMrOoPaot61Hm8ZxAhbHWOoTiMD/kHDWL2WLkpe3Lg9i4xWJvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8BsUqFDkE+N6UqgX1ki+0uHxU1TSGwvFDDxFGI+4xQA=;
	b=5DioqY1dBUPRaArfqH7Ls5KoQSAR1o/4QCHgjIs1X/KpJ23qKLpKRkHzmpDSAX83pqTd
	 2R8gW5b9haVv1SM/gvr0bWcwBkukfuH3Qa6I4XTRrPz6FITGrdXp11UcJw2mVjLAyfXOr
	 y6FOQeJNQr8YLrG6TacLEsXyO+m4kEScK1bkibCRT++46iHE8uCNEyBs1vCWhY2R3MB42
	 lmb/eSRM/6HX6m0IMacwmPJKuznKomwlDXf1t5WGxO4tQ76VFj0iidExYTNnm1UHG0okJ
	 xBkhTyY3yDuufF33kuOCevwYYNZ9QO+UEdrKoadBR0jvGsBPhHMrajvDTi2OOfAyiuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTZ86Scj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9729F606A69F;
	Sun, 13 Dec 2026 16:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTZ86Scj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ECB21F01562;
	Sun, 13 Dec 2026 16:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179154;
	bh=8BsUqFDkE+N6UqgX1ki+0uHxU1TSGwvFDDxFGI+4xQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kTZ86ScjRS5aLHPFvPTzD9nEftXIKuEFSdGorVIOwq5wNun3OXQdBH+8c4L/49z5R
	 Ge8adTZRCj8KOM6NNxRGsNQg0QIL49cCQL5pyBmwCOS8wL7D38IpPCARIQLmVEib/q
	 NSAXIKwCP5L0YTaJ9qg9HsogeigAeZlkI4LjiVesJP8f0tltaCk5Q5IoO3aU3BQbgQ
	 akSxFJC4IATqMOz4QQzr5SkxzuMlvaV6aedNCtMsw/OsZVqmrQn0iMG6lpKq38bYOi
	 4qEUCtI564X0Sh46HwUR650vTN5YGIjZH9kurFxOMl47LYl+sZ/hYXHIucRcRYLNvk
	 RB4q2PkwXijYA==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	Yong Zhang <zy349931@163.com>
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8550: fix the swr2 port configuration
Date: Sun, 13 Dec 2026 10:25:46 -0600
Message-ID: <179717914059.1271300.3942264572832079392.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213140700.11366-1-zy349931@163.com>
References: <20261213140700.11366-1-zy349931@163.com>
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


On Sun, 13 Dec 2026 22:07:00 +0800, Yong Zhang wrote:
> The TX SoundWire controller at 6d30000 reports one output port, but the
> DT says zero.  The driver then logs a dout-ports mismatch and configures
> the ports from a table that is off by one.  Set the output port count to
> one and prepend the matching entry to each port property, following the
> sm8650 fix (commit c0bec4b58b8e
> ("arm64: dts: qcom: sm8650: fix soundwire ports properties")).
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8550: fix the swr2 port configuration
      commit: 0d3ab4b8d41e6f0e90a51fa8b8c7db8c232a50fc

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
