Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021120;
	b=oG/ghUSBqQL9htMb02D86ooGX7kSTLw3Wa8DSRXtkZ7ab/MV+84rVQFWyAQZAc+p56z8
	 G3CvhJyB7tF4cDqf/yuWrsCOF+Qe58TfMvBh3ZzuXDQIJ4C0RGUAxFq8poL10k3Z+sPJ8
	 nknzRDC3I5vHqiLHyT+49AOdj+RzMDKigFBSj6iPPztxZ/W+lNJisjpIgKxV8rE5J9QH/
	 alv41PXw2L2sv2UE8yvD3lynkfHcF+4da6nDvDXe1wujErup+7MrCWsFGOZJCTGhHBe3e
	 ksrLYSNoYj7MEWumScMu0CjtmaMIgUGHDiO6TkSWK2Snf7MLW++Dj4x11jEMIiwX5EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021120;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OLlP3UdAY4JhZ6VRztLmwQy08rAZKjx6lDfMWkA68E8=;
	b=5tSIlcZZ1cofjgvjspAGFYaHtLf/+5+PlXofGAKx++oOFrYSYdo6f/8S8fGnESkAIY7l
	 XZbDRoeGRP4hCdv9gEMmN+THLS68v3tagy+Tm3tU7wwuMcExGNwRiH5CKEmv2kydIJ+Ff
	 C02pnJi1SBazTb2mN7Ba6IETgWX+HeXtRRmmNimZ9DFZZQin2jXMgWAuir2BSJY7Bk6aU
	 TAwPrE6yCpbx28xXapNEdwx5roBll6kXB7wE5AX4o2cpQaradOtyByrX+fzWSn5NFV7Qy
	 bzYkpM9VsOcLrRxjA4PYUoGJeedowybopM7j1iKf9yMDrWifY/CsMu4E1aRR+f4JCng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=4rfD9Wgj;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=g3xC9Zea;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B3B606A338;
	Wed, 23 Dec 2026 10:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B3B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=4rfD9Wgj;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=g3xC9Zea
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798021115; bh=OLlP3UdAY4JhZ6VRztLmwQy
	08rAZKjx6lDfMWkA68E8=; b=4rfD9Wgjzf5rkdTtax2eDp4pzE1JaYiLziUf+XHjwbjWde1wuD
	Fny3Wse4CU0v+slQKKZX2qEqPp/FcONUWMBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Date:Subject:From; t=1798021115; bh=OLlP3UdAY4JhZ6VRztLmwQy
	08rAZKjx6lDfMWkA68E8=; b=g3xC9ZeagBD+xxOcKw+xACiuxQxuDPuOMZDGp4bjtElYNcRqr7
	1oIRm4xbLNXgAH6MvL9JXZs7O0hVuVrKN5xrLyXNoZNOrJRw5sKKeQcPw/wCO/5NR8BjrW3MGrs
	cfJMZa+mWTVFUU6UucVcRnByXcZLgDyO/Rk/bUKYTzKRM+pJPFUIhGHjcxaViM0ndn+Fg0luRNI
	EEjPF8/ZVbS4yIaTMddUAIMqYCr3lUREx4snkgp7FPEnsGmCjvHk1YD4Jqz2K6qbeL66hQAPM+T
	Khiz3/jG3Dx2T6/UwxjbwsO5q5XmBt0wuDvOwVK9rX+JRpNTLxL0oQ+kmxRurHlmgXQ==;
Message-Instance: m=1; h=sha256:esIn6qEtOaHtBzipUhdMwoFsdA6Viw+qN3U+Ea1P
	19c=:Kzqxx09FOjmSlLCHVjrHcw/xaSkZn0o8jT+QAh1hU9w=;
DKIM2-Signature: i=1; m=1; t=1798021115; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PGJhcm5h
	YmFzLmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
	Pg==,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:kR816uyKf4nGnUdSG27x
	t7yNQzfgE2Qd3sg5XHjsqhcIhnfY8bnLa85rMVZ7o+be2k4Xz24I8NTHFQEXPOXMDw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA0hMUA=|v2-rsa-20261206:rsa-sha256:lUPaFJkz18hGKe9AR/n8gJSW0ES0
	4O9pgRYrZfwh5UOmHAfsLkneIFQVXIgG7LpqPKuiA4URVpG6k8dsR+upWjwWLIBuc7Jq6qiY
	NjS/8lIwmc9Vz7TE9y+V4pGxufnQCKkHQU+qYTajKH5YTQaERjg7fgBVssfeFj6FkbCMNg0I
	AHZjpYMPJv7VZBPjpPz6RuZo5frYRhS9/mlwwnMpEQTWAQ8LUj3wdr4WbWpWvKtRRLhpCTp1
	6ojiCTXLi97ssF21LnEvW7rJlVIBUK/9EqEHyC63O1Py6vXeQijHrInFHYLg3fB1URf148fP
	au43G6pYF0S4qG3mLVmU8Z34Fg==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Subject: [PATCH 0/2] Add support for Samsung Galaxy A20s
Date: Wed, 23 Dec 2026 11:18:31 +0100
Message-Id: <20261223-a20s-v1-0-95a8f829d0ca@mainlining.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3UQjg2JdQ3Nzi2TjpGRDYyNTJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAM3gH7NoAAAA
X-Change-ID: 20261222-a20s-1778c3bc1325
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798021114; l=704;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=Kzqxx09FOjmSlLCHVjrHcw/xaSkZn0o8jT+QAh1hU9w=;
 b=IfYfGoLNbjMNVSuNP+5amX8e/mKlIxgCuUPio/vAXVKzVJOgg4xgcWEMqpIhqKXnmqWBf1bb8
 52B/PgrhVq0BzUmXO+JOCRQ5CbBcfuXINoG1U1K3zeViAk+Fj0rZRUI
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add initial support for SDM450 based Samsung Galaxy A20s.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
Barnabás Czémán (2):
      dt-bindings: arm: qcom: Add Samsung Galaxy A20s
      arm64: dts: qcom: sdm450: Add initial support for Samsung Galaxy A20s

 Documentation/devicetree/bindings/arm/qcom.yaml  |   1 +
 arch/arm64/boot/dts/qcom/Makefile                |   1 +
 arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts | 293 +++++++++++++++++++++++
 3 files changed, 295 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-a20s-1778c3bc1325

Best regards,
--  
Barnabás Czémán <barnabas.czeman@mainlining.org>

