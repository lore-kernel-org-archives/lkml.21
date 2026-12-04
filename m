Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427408;
	b=abdPixi1elR/e6lJVVK5VuOYIWFfG4WQXMSzu7vWX7xzMHfjwurTVQnWJInl11nFG7NH
	 2WtZ7xcu99dGyxpJVRDs0ykKPM9tJNadJYiw2gZgZB+P3RKQaBUVer6LkEcgOcj8TLLTD
	 7/KbBUoJfsvf0JZkebO8ztxpL5hueJR2MQHLik3tNxXsmZ75BLVovBEdG2Wf+KwKxe5wh
	 kArAopZkL6Yl8U95JcVo4W8RfdJQ4KQJT3xVwHyVzsbg2dNXZzLLAPjHJhFUwNbxUZjZ4
	 7qbv84AwRcVitmmZ0uD51mwVM4Avhk37ZN0Z5qZFnh92g9w/B8amlJJWmX3QQi6ZHMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0193eGPgyste/2qNy3UBLWXk08kYrNi0Dew9jrb7fWQ=;
	b=G6FVocce8gmEf1kX2s6p2DwYOVyNJwjKbc4t6XDgW9jAwyrZWtKhTLmxtWlpfdqXuF+U
	 oJr5osC/SdhVehdo0XMvjrsRry/5Pvf75XvCq/O1IxWF/r49SZZh8tJ2DO/1OvKjKsbn0
	 SpMGiO1iE7/18yWqYZHQ2MALZFnNQsRt1mi0eI8kX4xv47fzMPQ2CnHpPHfLqpY4dn7eV
	 V+43KgGUOrjnDZcf+JSAkq4cNLeDVE09E33E4G4uRdENUewfe/eUYPWmQYdfOXiKVmfrN
	 DdhY1SuI7cQ0kyJ5hg+l/1jnE3qY7YdVPzi+PRvPsBdoRJmS0Qv+m7uDCDCT4bQ66aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3ws+pTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC8760A2615;
	Fri,  4 Dec 2026 23:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3ws+pTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F18B1F0093B;
	Fri,  4 Dec 2026 23:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427408;
	bh=0193eGPgyste/2qNy3UBLWXk08kYrNi0Dew9jrb7fWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U3ws+pTXRS7OpvnZlMeMfr4L/aLU1SfJi6yxZXJJM9QTcY56P4F7zzkvPGrUIDLwF
	 K+HssSrpTBrLgmnnCnFbbDmoXzS9YhsGGY6PMhV5XRQmIEq9Dy+JVcyUrtZVU1XmSJ
	 1Nh135a3jjVsdeol2HNhYArVDelL6bTlfCuMR/zrBOtXpOEDeQDu/qtawX8lKzkHTa
	 rrUJ44sTvDNm9kQBZnbiE5wpXWVDoXNVOz0SIOetYxMX60W5As2l9TmbZ4qVI7XFK1
	 BdJFj/tC28mTj91m/bkX+N6qdCOiEpMG6rwoTzvKAErL/OVvICpQHjFB4EKECQ+/LB
	 nM9JM+yaVNweQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elson Serrao <elson.serrao@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 0/3] arm64: dts: qcom: QCM2290: add the Embedded USB Debugger
Date: Fri,  4 Dec 2026 17:36:08 -0600
Message-ID: <179642739316.1649732.2402152565708136329.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261124-qcm2290-eud-dts-v3-0-b3e5af3701e7@oss.qualcomm.com>
References: <20261124-qcm2290-eud-dts-v3-0-b3e5af3701e7@oss.qualcomm.com>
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


On Tue, 24 Nov 2026 18:48:50 +0100, Igor Opaniuk wrote:
> Describe the Embedded USB Debugger of the QCM2290 and enable it on the
> Arduino UNO Q.
> 
> These are patches 2/5, 4/5 and 5/5 of the v2 EUD series: the binding
> (the "qcom,qcm2290-eud" compatible and the "qcom,tcsr-reg" property) and
> the DTS, split from the USB driver patches as Krzysztof asked. The
> driver change that writes the register named by "qcom,tcsr-reg" is in
> the series "usb: misc: qcom_eud: add the QCM2290 Embedded USB
> Debugger", v3 [1].
> 
> [...]

Applied, thanks!

[2/3] arm64: dts: qcom: agatti: add the Embedded USB Debugger
      commit: 6896bfc7354f5c8184260dd55f0c9ea2f44e6a5d
[3/3] arm64: dts: qcom: qrb2210-arduino-imola: enable the EUD
      commit: 00ab939908211c3de17c0fa6ecddf050840c7dd3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
