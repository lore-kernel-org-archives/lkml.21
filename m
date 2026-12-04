Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413355;
	b=43T8R7B9UHEcbipf/z1GQBTx5Z+fn7PY81DloV0+TiEXQwwn8v4AeOMfmU4FGnSuYUYw
	 V/Ok3ri8KxREwmtvs0wt72poqfsdHzZGpGdnhIiMZMZLQlv86E1Gf9ElPQ7i9NWWGGXZ6
	 i89l9TH6HM6rHRt2x1FsxnlChgKr9/9c7pLV9Kh19kZWbWJq/zKXx7uMAewSGPHglFAoQ
	 bcM7ToevNf1H6JWOH5os6sKxP8wFb4TYuXfSWqnMJfKqYe+cjQv/HOoqZjCmhWnCOzEvq
	 JiRywx73Dga8u3GN9rj9kXXsw2ovBzJ3NbJsz6LJGQ3Oun23GlD8k3IVaQVxubbOVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z1tmF6zw5dm4gbZsH/utuSWpdzLYCvUZacjJMwS6ZAk=;
	b=inskHaHXyD9I8TLQBfFaA74fAbXN3Uydn1EsaiAYSQ3d+p2b9oMvu0dfd2IGxYiNtZYj
	 N9S8oJVMFetka0EQTax2VatkVEZwB2y1+pZOONAuoXdWe5C6AKFu6WjYgAgj+sVIytPd6
	 WMC5dvuzQjcsxQQcExbgjbJYuBQAHJVLQmQtVYSOrfUGCvvWPQiFPBwffiW6vqWi0ldUZ
	 H1lgplDw2bVZsefjwqUN/XjH+qF+m9TsKbJYygpzNIm4y0sljfIlrjpW99nYiqTk1XZ3R
	 vu24oNU1s1gN9yV0SP3zRrks9nMkNsQFxvMwe3I1g9SEPek2iwX4Bwg8BAhr7S7kdMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsidOt72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8921960A261F;
	Fri,  4 Dec 2026 19:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsidOt72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A521F00A1A;
	Fri,  4 Dec 2026 19:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413355;
	bh=Z1tmF6zw5dm4gbZsH/utuSWpdzLYCvUZacjJMwS6ZAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RsidOt72LvRBFZOvF0mBJJ5GeOtxGvbP30c7d425dWovEUfaRdK+UQQnEQaB87BZ/
	 60lshAlAD3akkQ49sQ6Th8Fzg0X1hWTccEuTTM9kg2zBoH6CgXJJQfTTXYDimgMuj8
	 3dDIgFqeoLQKzuptEfhz631KZhXAn2jmmBKLlos0EuoHyHqM89h1eZtmct1MmPJQ66
	 bDy1R9zOs+jPmYZqKL7Lou04BItEHYFQmIlZ60nsiHlndMqRerO0f7J2z9vXppEGkc
	 TRDPDdotHcSxMAuvLkWaKIW5J4wjdSPizanCi7inDVmewTJryNSD3IpUx0gkj4jIyO
	 lscD1n4S7uNuQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Juerg Haefliger <juerg.haefliger@canonical.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/3] Add HP EliteBook 6 G1q support
Date: Fri,  4 Dec 2026 13:42:10 -0600
Message-ID: <179641334345.1124094.12462324213893022320.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261013-add-elitebook-6-dts-v1-0-f22e67fc7f9d@canonical.com>
References: <20261013-add-elitebook-6-dts-v1-0-f22e67fc7f9d@canonical.com>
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


On Tue, 13 Oct 2026 16:40:55 +0200, Juerg Haefliger wrote:
> This series adds initial support for the HP EliteBook 6 G1q laptop
> (SKU B16TPAV, 32GB, WWAN), based on the Snapdragon X1P42100 SoC.
> 
> It's very similar to the existing HP OmniBook X14 but comes with an
> additional built-in fingerprint reader and Ethernet port, so the DT is
> largely a copy-paste from OmniBook.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: arm: qcom: Document HP EliteBook 6 G1q
      commit: dce39a27ac5235ffa17e815778bc7b58bd9a1a80

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
