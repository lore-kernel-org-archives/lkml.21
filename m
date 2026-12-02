Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251657;
	b=R4qAeSXe6IusnhJxMIloxvcL/jwa3WMWLigTqE7EEVqgfqT58MHRQK+O76QV/PPaAXAb
	 Ce+w3mrIAjHJMv7TQPdWBUN5C/j/BDDtpcfL0a8z/ZpICKYd902R0tMB2YgaZsly2RGXD
	 Y9j78R5P65u5DmpnBQVPTUc9XtdT6/bjhwEL/8JtnGcwgZx5BQmS45QxHrNK7A8JmGrrN
	 YatowsTdKkUuD4p9BK0y8W2l2FMUbMaICZIIXBlaHfQNpxMIi3JPWCLzXklgrAegQHIpI
	 vLadNrQCjtTHbQ1qMY9xPr4NcpLMaDrHhOJOoSeZQmuXJFKyTnNEzFM2Pkt1qQbMfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AwOPpWzrCP4N0PowQLZ3t/zbFC2VghYKPLeOAyYiTNs=;
	b=YR+50cO9Tq0NUYNa/kUPyaNS48liwUFft9uRcFWP/LxCxkbCbqq4CvRgJ1FNYHsYbcsG
	 YZ9iDGQy253fLAhUElNmPlawnZok3PAPqIw3lVrGW1jf7f6i3B5uNsMrNHWVfvuq0LHoa
	 U6UpH9hOfLY0oT8lsZ7oI6qARMQfOFedjh49y9JIZREzutE2k5MpaC7ML86x/N6cPgLZr
	 mxD742t1Y8O59gRm64cSbHPa/B/d8Xi3r4BoItU6gVNwqXsvJF0GQpXNbkBDrGsq1v2gH
	 V9QqQMlt9PQtb8hMd8mNXm93TdtwQcLoe1sqQp2AukJPORNVOM7ewheuWuQyR+JSIcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8xhwwDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777E160A2609;
	Wed,  2 Dec 2026 22:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8xhwwDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242651F0089C;
	Wed,  2 Dec 2026 22:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251656;
	bh=AwOPpWzrCP4N0PowQLZ3t/zbFC2VghYKPLeOAyYiTNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D8xhwwDEd1KqhCE90YpRH7vEjlcsoQ563UGpZqmmUZG3lY+mHL6p34vvfTCn/S4IM
	 nHh0/c1XtCQrFCjuzNd7kSelKXmXRzaeBZ3WXe5wUam0b6K9c9NoeqAl3NXQemclrV
	 +4fr7O5yq281n4NiQHn5QYaE6pTZbcfzmB/dssNDVmv5Cq2phjiJVPoozxv1s2UJyI
	 wzSlcACcX8Zh/pNZSiiyc7zu3uzXS649g8hYcsjuoIRHOEiDkEruBzlajS9yhD9mqq
	 7v85+ESf9+cMFCzt/X6N4G+JbKtLOlmlEWveDZJ4IYnpiUTN2rZTCnA9ALip6aQYSX
	 H/g8Stm5Jq2VA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] arm64: dts: qcom: agatti: EL2 overlay and QUP firmware for the Arduino UNO Q
Date: Wed,  2 Dec 2026 16:47:16 -0600
Message-ID: <179625164026.296460.11874656919936324316.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126-agatti-el2-v2-0-1ed468b4c52b@oss.qualcomm.com>
References: <20261126-agatti-el2-v2-0-1ed468b4c52b@oss.qualcomm.com>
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


On Thu, 26 Nov 2026 13:11:38 +0100, Igor Opaniuk wrote:
> The Arduino UNO Q (QRB2210) can boot an open firmware chain: TF-A and
> OP-TEE in place of QTEE, no hypervisor, so Linux runs at EL2. These
> two patches are the DT side that this chain needs and that does not
> belong in the base board file.
> 
> - Patch 1 names the GENI QUP firmware, so geni-se loads it when the
>   boot firmware has not. Where the engines are already programmed, as
>   with QTEE, the drivers do not read the property.
> - Patch 2 adds agatti-el2.dtso, following the existing -el2 overlays:
>   zap shader off, SMMU streams for the ADSP remoteproc and for the
>   WLAN firmware (as kodiak-el2.dtso has it).
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: qrb2210-arduino-imola: name the QUP firmware
      commit: 24b61c1b77237eafa52b3a1b4e184d3103092f88
[2/2] arm64: dts: qcom: agatti: add an EL2 overlay
      commit: 646e4caca4432df3dc96fa71edb43b4ec1cf2f44

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
