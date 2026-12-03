Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270056;
	b=rG9fe/ii2e7SOxwVFqJLRfE9R6tF3xtyKDpUqy5PLOB7Pc5qKx3EJXv65QOQo6zrz9BJ
	 tX1/qtcpxsq/fQaGalk7VwQu9giIieFpafhIdvxLiB3+zpFJqMAqxSnClDbImKXAJSSdV
	 SxSoAowpKFBjr5pV97k1cjMGFZgjFifEpMRonxgFOs3+62e/pN0DC5+ce37xBtDh750rm
	 DCKA61ONFMgg4XQiISmRyga0GK388+Pgg6pSfMHExB0F2a9t504noZswQOC/NLYgvNpKS
	 NjtK9RR0nRNVW91lGI6hsX0rM+eo1nK02OJcOp8q/3gicP6frBpmxQJQGQ3G2CAsjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V3QTuK9rr2mbwhpQuNRFZFr7sbRH0SuIzEgoKmcggnc=;
	b=SxJmSYTPqZ5CymUldckbp/g+AT34nHXO2IthKb3bziZksPUVUC6Pm7qLlwMY4tXFGdCl
	 FF5gIxcSPggZNK+QMTPh1tW+dDj+PwSV5CH/WG8peylADnwWqAFr62qP4XqPwUKOGtAKr
	 W7YI+zFKhP8bFSTFQ5SWARiYz1IDLRR8juBp+NpQBXk3Jw4V44ohTQRprIYhz56j5aLxA
	 6jUeRjumE78heSeqcsu1nvt+NI47+SvI5amgh9Kkd6VG4JV45ilCNpN9qxpbQP8piabtv
	 IAQMI8ZzU3ZM6LKvAaRxb9d/2xxyqkUNBBRVRHmMdDAjQxKaGh6Cv720m+i1xbVUDmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m59k3F3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A522E606A32C;
	Thu,  3 Dec 2026 03:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m59k3F3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71C4B1F00899;
	Thu,  3 Dec 2026 03:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796270056;
	bh=V3QTuK9rr2mbwhpQuNRFZFr7sbRH0SuIzEgoKmcggnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m59k3F3qfaaY8CE5hNAvK9FNazi8nIHzf3Ixj5W+GuzVqatLIhBPvdrRF1fBWkt5u
	 VRPif2U1SSjizuGyyQUbE8wDFH09Fst6nBQVR2e1Ese0NGLCy6qr0or+OvGJYuC0U4
	 NGhmemd2xMV7SMAcrgvRAcv2q2fhYwzVcpq0CtBKB8R2ikSbP0c5sB8JcmiSJdLgP3
	 FnNOjbrspAxVjvxk35k2lNAvhMZYByY+/8nFTh90YpJcuYwqwMk5T2ojMJ+Blz+kbq
	 J+bnGQSQFtRuVbe31vyKOxd1P7Z6msjMM2mxB4zopFT79N8ChbJZQK7DsRtY/ZPpUq
	 5fQJKJ73E14+A==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Alexander Koskovich <akoskovich@pm.me>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: Re: [PATCH v8] arm64: dts: qcom: milos: Add Adreno 810 GPU and GMU nodes
Date: Wed,  2 Dec 2026 21:54:12 -0600
Message-ID: <179627004851.566700.10631468777190838769.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261001-milos-gpu-dts-v8-1-98b14721b7e4@pm.me>
References: <20261001-milos-gpu-dts-v8-1-98b14721b7e4@pm.me>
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


On Fri, 02 Oct 2026 01:33:39 +0000, Alexander Koskovich wrote:
> Add GPU and GMU devicetree nodes for the Adreno 810 GPU found on
> Qualcomm SM7635 (Milos) based devices.
> 
> The qcom,kaanapali-gxclkctl.h header can be reused here because
> Milos uses the same driver and the GX_CLKCTL_GX_GDSC definition
> is identical.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: milos: Add Adreno 810 GPU and GMU nodes
      commit: 3c8aaf4ec2ac1c450e284fa0d8817eba101d146a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
