Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420424;
	b=LLdtmMDWGLiFr5OFRO8fXK2etPF0QFh3T1t3vMd2uQ8SokvSg3TrE6uJ3NTSLYp0b66+
	 2y9avnt2G/mNXI/RODNxC69V9GVfUzmFiy6lDCMsmgBfXVl2mSXCj9z2gaQnRW6oMa+SP
	 6izqNOoZS2MtL87qatCcbDbWjznR80zhjuUNAbujyhS7jMKqWhX6BIfnI70Uh7RXDOfb8
	 /ucqao/lOwKYfWQBtJdFHZSv9YtQP7MvkVrPJwtfv7SnmyuzFIYLewtAZrOxIjRts1bLu
	 X3laCsQ+voF0YMwxdPG/76WEEh4X5I+8jLfx6JDLF5xpD4u1zddmwr/Ksj2ZDvI63uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jFPzuVow1FGtMQ9sa8r6vtUGBDLFtF10Rd09kM20C7w=;
	b=qpJ/xTc+dYbT0F5MVvLYK1wb8DloLwM/WtNzWxGUgADoekmuiaC6qE6VdWhtnCbMJLPH
	 XgRtCTTGOoTjaaJFIg0fvW9SQiyugVOoX1n3IIERFG20idOcdu4vgtMJq53LtJGZlv7NU
	 hHGOOfXuROPJ2XD/ZoQhtaqbKr2L8yCbLHP62ArlesfCueHuU7FK8XTlSFs5qv2scIuSy
	 KFDtibGBi1rpfFL3OQHDX6fXU9WWLXskOgR5qWnvdkYwypKiRR9Z1hfgECwTbUPhXJuao
	 VAIGaH7788WSrsCsYZei0zXJrDvq5p4bC3o/BrFgXS7HWgKVgy3UIpxvEGBe9I+IAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNPrbywN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277AC60A2609;
	Fri,  4 Dec 2026 21:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNPrbywN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBB3F1F00A06;
	Fri,  4 Dec 2026 21:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420423;
	bh=jFPzuVow1FGtMQ9sa8r6vtUGBDLFtF10Rd09kM20C7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cNPrbywN5w7ammiM9kY5Tb7S2PQG9AK0dns0WuEMZ5pnkYhaSY8nVhEEBG/H5hYpr
	 h/gZ7CnxXavh1d55JDV72KJTYbSZOXt3J9fxf/NXC7kmXryNXbTpOx0jxwVQJxSPb/
	 r3XM61coUyuy3yByyEjG5e9p/b8bXaZAcq1VFpO7FI6g1Nc4HOFSfPymJYDqfFwA2O
	 LD20qTw4gMhHYqXlW5eULPiXG+6uIx2vayFLfqLiGcemKllrM7cL5yloao9m5Um01Z
	 gUKPMMyHYjsEAGe9n8f95tcxMUnYdtardTV7QbSk8D5FcNmifypNGVVvAs2LAz+G6H
	 RZW2kz9elUqtg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Deng <wei.deng@oss.qualcomm.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mani@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: hamoa: Move the PCIe and UART graph nodes to the board DTs
Date: Fri,  4 Dec 2026 15:39:47 -0600
Message-ID: <179642032033.1328189.10046220307542532849.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-hamoa-dt-fix-v1-1-55efbac840f4@oss.qualcomm.com>
References: <20261112-hamoa-dt-fix-v1-1-55efbac840f4@oss.qualcomm.com>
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


On Thu, 12 Nov 2026 16:00:25 +0530, Manivannan Sadhasivam wrote:
> hamoa.dtsi describes an empty port/endpoint pair under the pcie4 Root Port
> and another one under uart14 node. Both belong to the M.2 Key E connector
> and only the Hamoa and Purwa IoT EVKs ever wire them up. Every other board
> including hamoa.dtsi inherits two dead nodes they never connect.
> 
> Apart from the dead nodes, the change also confuses the pwrctrl driver.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: hamoa: Move the PCIe and UART graph nodes to the board DTs
      commit: 027723ea42053453b82bbcea8a2dc835e0f30d4c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
