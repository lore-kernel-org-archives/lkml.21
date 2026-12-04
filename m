Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420415;
	b=WtHA6Y3Uvos/fqdsGmfktWcPmlUDe4oGy1gRzFzq8cZX2Dvx1nL/IHKR/waR46V0xkIq
	 FZ/4gDmtb3jM/oB1cr3p/GwE+rx9zPMrR5SHVeFxFnJPi4O15Tiu/KinDC5cPIeWfgC/J
	 OxT+5WmVPTDf6pw05pDhTwqpNunJVQBZmqMRHN1N4LGPhFCgFYC697EzcOGS29r9ENl18
	 lRrTpJ1Bsi/GnFHorISdFPISEyMQj3r46LaWdf7lS88zYEmztM/f047bEPNx8z9jUz0pb
	 n9Qo/N0VU6r2Xawara39m+u+i+EDhHvjF9zNjbXlREzEKW2AJ9Bu5lMkSWof4LKMpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tbljG+FOQ9nXRlIJ1/h3w0W4Q8Mud7FXd9LsjF74Yzc=;
	b=KkNsXEYnTCDJswXYYlaYvOFq+wdWgNGFxgHhZmzM5RVJX9xESJEMRLFPEoigE+5e26TK
	 AFYVISP4pSAd8ZSg0HFk7KDcTENVBmfmjnV1Bzq+YAmZbqZgO9nr2PfGIXrMPj1+LVl3W
	 GMHXn/fCe+OuN5vUnC3gG03qFdUoufxT8l26sVy96EG0NJwDZxJlfA7K5M3pBdKGoCBJx
	 ttw8NpS6TLmZxtMHzjqDakTQ4TjmVNxd5305zGPe2LjIpj/Um3CszQExX67wI6/OARilu
	 QdGqHdUr4ZEUXQWjS6GKukPmFZdx14h2dEax3tJyfPwqDmkZ2TnK8Dq2lejre98jlrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll5CRRMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7698606A68B;
	Fri,  4 Dec 2026 21:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll5CRRMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9143C1F00936;
	Fri,  4 Dec 2026 21:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420415;
	bh=tbljG+FOQ9nXRlIJ1/h3w0W4Q8Mud7FXd9LsjF74Yzc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ll5CRRMDRMZFK3YgVxrvIaGHz1JZXUNIxIGFqq7SO8EETdlOs7T5k1sSwyEzYE6cI
	 /6fW6vOsbcOzMcGkoYhOi6ILXFhq6/Zb7Lm9nwJKoMuy2s9e8DtGq1wo/KUyETG8fq
	 We5JNFLUFKeeu36H2zUq8aF0Kj22E9T0vVtniBuqTRIj18FhOjv/TqmdzQwmeSWVq/
	 eGD8mE0Wi8Sas/+PSvABTgX89OvznvPssvNbgClc22xPJVvicq6gyTCTiG3+XiW/CA
	 8ApnLvHlVdobZZaM+CRTVrbW5RZIM5hWF6FP0ZI6o9BDUzf4sf8Ox60wSpaymBW7K8
	 IMlzQ688a3fZw==
From: Bjorn Andersson <andersson@kernel.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/2] Add support for reporting boot status on Qualcomm IPQ9574 and IPQ5332
Date: Fri,  4 Dec 2026 15:39:41 -0600
Message-ID: <179642032027.1328189.15187729335597817293.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-imem_restart_reason-v4-0-3c7177529526@oss.qualcomm.com>
References: <20261112-imem_restart_reason-v4-0-3c7177529526@oss.qualcomm.com>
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


On Thu, 12 Nov 2026 10:08:55 +0530, Kathiravan Thirumoorthy wrote:
> Similar to IPQ5424, add the IMEM node and the restart-reason child node
> on IPQ9574 and IPQ5332 to enable reporting of watchdog boot status.

Applied, thanks!

[1/2] arm64: dts: qcom: ipq9574: add support to get watchdog bootstatus from IMEM
      commit: 564b8d81ba8ded3861930220e4a45ef30bb3253b
[2/2] arm64: dts: qcom: ipq5332: add support to get watchdog bootstatus from IMEM
      commit: de8492b955977626aa4659ffcb9e4590b6bf0b8d

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
