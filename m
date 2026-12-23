Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021120;
	b=RwWkFLsi4wa9kjhKwfox7iC4AlNBrYS1ZM8uQkrpDxXNHzeR8RdCXSNeoV5bW/6Crowh
	 qacEHOzBwvTe6RZMT7kw6b3nL7Yy+WV5v2hMv3SjOdNOZpsdgDs6vuKNJn49Gw7dB5LhG
	 DQGjBfbhQt+brgxYjPmkF9TYgaAsmqrkLGHRpkml4kMgZrEblaOh5ORMNFVhg21EtHg9z
	 7y3Bd2uqzD0Y+Gtv6iezIdk59SRP3ntCrPz6TNZ27vucGucWTd0onOLI+FuE3GL3DIzze
	 UGeXkgkKK4ySKfLqE8tF3nzXXM9xmACtSVE3VGnV+I9wfCoZzbQSwhKnRO8qqlxoaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021120;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e4JVOXFO8zxV3T5yyfO+sF4+Rt26sAJvDczYLNcatX0=;
	b=p8P3Bpw6R3Y19nkhuRnFaQ51a+GhFBhpSSvHq855iv9o6fWZfsBfynYBTBRa/kJ0eI0T
	 rTTcSshG8U4685R2R7xqdUL4plOnk6smO0/IHJs2VaumMVdVH62mrull0UxvWuiAlugxw
	 p4r3UacAtrwq1l06dd/rof42utgHSdmS6YhJ+JiMFzdE5+ylq+5rxKq7WQZpDE/EzRUpK
	 Blt1Vh0IPIxtlctPeD7Kldz9EQzYaSIyxeB8FHnb9rr1wIZLYbw7A59H+T8W7yfX2cH6M
	 UPGwsRkWGq55iLt4ZlB7oPLslAWh3r0GsqxYJ7ziXifDV0tQYXTGF9Qf0Ui13pkctbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=uEBFg98G;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=tWZ+Oprr;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BE9606A339;
	Wed, 23 Dec 2026 10:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BE9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=uEBFg98G;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=tWZ+Oprr
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798021116; bh=e4JVOXFO8zxV3T5yyfO+sF4
	+Rt26sAJvDczYLNcatX0=; b=uEBFg98Gx7JbqHzpfMTAH/j/vvNI3GidiBmVAojjcYup9a0gI0
	Rpidj5Pq/C2WNeV4b9sHNmXzml1SBzhfUFBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798021116; bh=e4JVOXFO8zxV3T5yyfO+sF4
	+Rt26sAJvDczYLNcatX0=; b=tWZ+Oprr7Zv7faSwrmnoGIUQLvyK+ft8rJ57MlQLmyICfdohtZ
	UqPOR4y+JJG/WaTYV8Q4ECnJcPtH81sov1QiColR/zlI2kK033YZxydtFB1JIYNoUvZecFvWlC1
	EchWf2X37fprbu4lbKQxmXRj9pp32Ulru7brIqBmwjJour7oKiPIkdZ6kjIUAE218bCPdNARsVS
	LOVwxPMmy0Udeal0hIAb2K9Zs9j8QJdwBjH6yrd5IRbtGBVEZEJPcoGaLC2Tm5kR97CpQQjiDDO
	q4zL/+Ti9vHXiRikQoS87WgNpoXhT8cSdJ3jtelELeR/ms2vEP7mER7MmC1RF6bgbfA==;
Message-Instance: m=1; h=sha256:NBcV46qnQLzaee+3XIeRO2crNpfWoUNKMD0UIc1J
	7WU=:Gz984RkrrrMEZLmN+Z+LvXMNoF6qK+KmA1UAXdi2ubE=;
DKIM2-Signature: i=1; m=1; t=1798021116; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PGJhcm5h
	YmFzLmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
	Pg==,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:Lof9Rwl+N9czsIIVATJG
	k/QcWVXASNrKrcGY0wY5or7J0PiB9kKwoAviOGQqmHC2ux07EiBGeZrqjwf67wEpBQ==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABIeLDw=|v2-rsa-20261206:rsa-sha256:mc2OURRz3Db6NxBhFFilWDj45nyo
	um5Lj6+xzctDxxYX1phT1d7tS93tZgEJ8Oc0Rtw4A8m4oBq/wbaSJHvw7wDSi7OX/vq/BmvQ
	d8D2Ym/g+stdt2/4FBQd8B0VCqWVkwz7zEBjTC552XrBQY3hyt1jQC3UETKsZY4oH5ObA8GS
	f16m9xyuPuyVC2GZjTwrrUCgrSt5LFCiFzUcUg7Uv4dSHTj8LWGeuGOLeojHFbFjn9oHWIzS
	ZV0eQLpc0lss0XtSeeBkjOhmULUTKinWdKgjQlluLvBsrFiQEKfrzcv9EVj6NZOYHfYoy1pc
	P0kalOKNusKarN9+qnLSErXxVQ==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Date: Wed, 23 Dec 2026 11:18:32 +0100
Subject: [PATCH 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy A20s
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
Message-Id: <20261223-a20s-v1-1-95a8f829d0ca@mainlining.org>
References: <20261223-a20s-v1-0-95a8f829d0ca@mainlining.org>
In-Reply-To: <20261223-a20s-v1-0-95a8f829d0ca@mainlining.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798021114; l=684;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=Gz984RkrrrMEZLmN+Z+LvXMNoF6qK+KmA1UAXdi2ubE=;
 b=MdOEijZAVdsnPNm4qxVF1AGrUacR6sECNqjjoDM0RBMaJLKqPQVbNCrnrRkSOPDhhtW9zEykD
 1nn5OEd5iOSA0XkBPZqPTSWwX74C1fO4kXmPoKK0SMnbSEa5gscdcUJ
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add SDM450 based Samsung Galaxy A20s.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..136a8442fe53 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -989,6 +989,7 @@ properties:
           - enum:
               - lenovo,tbx605f
               - motorola,ali
+              - samsung,a20s
           - const: qcom,sdm450
 
       - items:

-- 
2.56.1

