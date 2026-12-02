Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249165;
	b=Vx4v7Tz1/mkVthfqv1gZgWoz3VueprH1FyqGkAz4zdm4gxKZA5kD3K5gSk+xPWqllc/B
	 AGg2TuBdrcF2kq5fam0NRYIFVJfX2trHHBGuxqBMuZeAQscci9xMPZH4TwKjdH+2hoplq
	 LBogq4Mwnbpf34Rd87yPkL/kVjYFa33xCnvFZz8Cb3bn0foqe0HmL1SxnFDtUrsf6zBmp
	 fWJC0XFmvntEOlQi0KFycUnOV1kJrjn/4eDUsSRiIQLsM94SbQfvNkDD4zqYaWTfiWFNV
	 3aQ3Oox9ecDwE/NYzq4XvBhCnpXtOfSq2hk2Vql/GJw98/hmK2dd/X1KzTKTG/OWTSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HhmJ0FIKNBfhUbnTbERMoAIUE3QUndMwjLgUry22KVU=;
	b=CG9xXWWCZsTOX9sV4hDiBBjwEpAqvfolcXK2yTh4QJtCgxXQCfDcaRNvOV9WKYVpzI8u
	 y1GW64tJcJTC01XgUNRQ90t9MjKlQ8QB9J9GzfnwAkc5DO+TOwdP/JS/8Q87gbkbO5BQ+
	 GDhCD/+592JulVo4LlDoJ99WvPW9T5g8PA+XYCEymVj918ZjzfNNbJ8LxWcQzQKyitWW0
	 wVUyoeamrsgextYv8Wol+YUzG1esu/iJ53cMoPI+0Gsv7Ig4fOtA//4Oka+oNH9osKsYv
	 NRA6Qk1dC6zmYRicFcmjg1R9Ad8lmUNWCD4EmcKR9ntC8Gx0GCPtn0/I66nS4RiN+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cstzo8tn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F1A606A332;
	Wed,  2 Dec 2026 22:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cstzo8tn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5084F1F0089A;
	Wed,  2 Dec 2026 22:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249165;
	bh=HhmJ0FIKNBfhUbnTbERMoAIUE3QUndMwjLgUry22KVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cstzo8tnYEkmC0SwXfryQHZwwQqEZnSK1oKPDL5WBXRj+/Pyq3kjrxz6z7QFhF2KD
	 P93/LtbROquvJdTCsLiU9D60Sd3yzqR1lfvBqt3fjPyW5bGacpZlffFNsC8Pb4wqE7
	 PNcF5fzRDvkyX0zUyNag6/Xmbo6BFnMS7ikoFTkT49BdWqSUNU62JdNh5yg3ifDDeh
	 lhapTvEGqJRarXlbwodmUSMS559TSNd1nG3rl3CeDZU2ym+ID82NnUWIxeL4TMgOVj
	 Yomta2X0HZY5YHnFQKqY1N/SXKQGuBoy4nxLXGJxeA4P9LYfW9dYksHp7S/lH8ptvw
	 mCvHdi2s/+/xw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
	Jie Gan <jie.gan@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: kaanapali: enable ETR and CTCU devices
Date: Wed,  2 Dec 2026 16:05:52 -0600
Message-ID: <179624915624.215017.5576664065620261807.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-add-etr-ctcu-for-kaanapali-v2-1-91f1d133f7c5@oss.qualcomm.com>
References: <20261201-add-etr-ctcu-for-kaanapali-v2-1-91f1d133f7c5@oss.qualcomm.com>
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


On Tue, 01 Dec 2026 14:30:57 +0800, Jie Gan wrote:
> Embedded Trace Router(ETR) is working as a DDR memory sink to collect
> tracing data from source device and the CTCU device serves as the
> control unit for the ETR device.

Applied, thanks!

[1/1] arm64: dts: qcom: kaanapali: enable ETR and CTCU devices
      commit: 5517ef2d2e31e7577e648857f9a170e749de1cf2

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
