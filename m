Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309816;
	b=cMoIB5tXsSeWL0XCDy/e6zGqlHo3zBuxZnyZz19bsBBIFPBmP0Nrm2sJFMe9r9R0IK05
	 Ec8gS1mO/7mj/dHZ5nC20sLu8splOpbPvmjPb4mu3DojbwfSrkxm/vNI7e/TMgduZOM8e
	 umWFE8MWrO4wc6G2SGoq07UxX07EP5z4fTtaOEi5RAGq+SnOm93cuHVahm8aXUS5XTA4e
	 7EwHnhpe7uXGvwp0a1JvwjVZYPqQYmIQkxaAixXHgYAJoHS193WeMZqXeUsCCf+kVzLsK
	 GkDq19lBIsM3BNZmBXUF+3TKSTDtPer7exCW+OazsBOT99K4Ko7KoTC9CRhhs+nzOoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309816;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=JtYc9gnHJAprnQF2mppMWbGX0FozhH3gQ+oCfNCS8Lg=;
	b=LlcKGJv305LZRoym9T598526oM4rRspjsp7esEBc43pClHFRLakyvOncTZ6MHYzQPjR7
	 /4wv6D86kYOTIciI2uNm8hXLmMepIN35ctTGgDpx7OcFs4UHneIevz/9Zi42KU+QXFKH/
	 mBbq1du6di6voau8IfZW7u/QAvdGj3f4zeG8MLQZnHRX2N2DtdeP+UZvT8c2vJ9XQ70yA
	 Wse2r+BoVTuq8n7q8Of2nhPvQJl4KLKEGhL6ST5W1fRKF4BZvBFATILLr5EZZW5sx12+t
	 lKSoIVsMskxMgDHsjuFolnfRUrPt1HUZOwahGLj/NeZc94k0NDKHfhN+ZMY82K/wm+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpcBNs7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770B3606A31F;
	Tue, 15 Dec 2026 04:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpcBNs7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8CA1F00936;
	Tue, 15 Dec 2026 04:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309816;
	bh=JtYc9gnHJAprnQF2mppMWbGX0FozhH3gQ+oCfNCS8Lg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gpcBNs7MX9Eh593tnUslw5qceTZ1HJO/MIXHw5hv47beQxshZm+ogqnLFhF6SVwes
	 VGCsL1mOLWGZr/kYofzMB9K5hSGYXrOcpVkhFk7YLfSQ+txLw0Mfhlo4ov6AjCcz4I
	 pBdnqzF84GskhFiFojaCB+XOVbYUz6Rp2do6KLWzsBrGVcKd6Mqbinkc7NhkVRORJo
	 2IPtBHpDlfldNfr/B6a1V31S0mAS+2TcC87NtKQt2NleS0AhOCHIDH6rKyP8/pFAqF
	 IoVPEqUAdIt6r8+33ug1PgoLkk9ilpAq2FDT1MXYyUTNoLWjMKANO3D5gKrIfoEQfh
	 4ofpffpmC462w==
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
Subject: Re: [PATCH v3 1/7] dt-bindings: arm: qcom-soc: add Seca to
 Qualcomm SoC names
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yadu M G <yadu.mg@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-seca-base-dts-v3-1-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
 <20261214-seca-base-dts-v3-1-b0409c8f564a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 05:43:32 +0100
Message-Id: <179730981284.23258.5386867181573539900.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 15:29 +0100, Bartosz Golaszewski wrote:
> From: Yadu M G <yadu.mg@oss.qualcomm.com>
> 
> Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
> compatibles are checked against the SoC naming convention.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
