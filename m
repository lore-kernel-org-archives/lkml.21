Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267049;
	b=puZwI1Sj1Gk7EWeRlxFy+Pw+EvyMYOvwJi57VaInfxpvSwcj7yC0W6jYrAiT68gUdCw0
	 nApiNRFQA2c3rtww1BJ+yDmBuTaGz+zCoQqlbqLcj2XmWe2mCK4vZivTj39CjMudvqqcH
	 2+ABu0BsJkWaCt3SH2DwhQidMduKFDcN1aNkwsQJBaZ+VKqv4LSixq5Szs6eP4PODqSwg
	 ZrX+eJfnmJ3snrtMIBFXN3di3+1ZIGvq0G2jZkcCSDrBjeDrigARRnuNs+2bJjXED6q8V
	 IwBtWf5+YaBSkOHr4DcmuGyZLhjSX02qlEp893eSth34EjsjeSRfoIcCvwf0osaWEZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1x9eb3CJoR45/PlOhbpgRoSXHLqY7Zpu5B8nCdbunCk=;
	b=H+Sv3n98U3SRPtAQQxJQrjXFCVH4aWYkLOldJXVcpEDzR3bO7Jcqzvvu1E5sjIaBN4a9
	 2zorghQ8G1CW1Y7ksXMc3tea9tNi59gl6FtEadW9pDly1ji1RUG5t/vMFX5cHTtC+BbIx
	 pr1gPxTQ5lrc+j3/dj2wxFyj9unWeC33huKYbDO9gyftHb3ztjLQA0Y1mIy8rOz03PcJ9
	 UTSCuTtObqjhEGK3dQy/vXcyjfZjbVrZoqg0CGxPb9VVDOhF2pLyIpjtkFT5gUfuYZp+k
	 rpRSTDz2nVTbPs5QiVRFu/+8TtLhCCZLrMGfOo7C8lpw80rt2GMm6wCD7kci8Mmxw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8f5YjXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F02C606A695;
	Thu,  3 Dec 2026 03:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8f5YjXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9554C1F0092B;
	Thu,  3 Dec 2026 03:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267049;
	bh=1x9eb3CJoR45/PlOhbpgRoSXHLqY7Zpu5B8nCdbunCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S8f5YjXY+evEWtQmRDl86gGG4uRUSnsPyNbYI4H/joN3UCsJJlSk/wYvvDLLQhLzO
	 3y71eGJZwCkaGAlcklvXQrZDBfidtB5GurKAULouUXn2ty69rvIOtfGh2lJBGYKEnC
	 1A+2/drFlI7xpLE0zTrlpwAE+n+VwvNf9f33wsAk9sQrB94/nf0VIgxlGmTkTwJ0Dv
	 3pAcZ50uteVMMDYmunCcnrPqi9oBdKgrCj2NaaXgbLOe7J8J5ibRZzJTsDNX8oMkv7
	 LefcGKpVtPpBFbjMEyjZOFAV68m6XJL/LEHfwmmpdyhfhMvhHyDJhcub43orD9Dr+Z
	 M3CLe3EdfAS+Q==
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
Date: Wed,  2 Dec 2026 21:03:39 -0600
Message-ID: <179626702999.392760.18161245480404818587.b4-ty@b4>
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

[1/3] dt-bindings: soc: qcom: eud: add the QCM2290 EUD
      commit: b990e0cc9a29dae523d903199ffb09d6bbbde409

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
