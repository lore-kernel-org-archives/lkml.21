Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420407;
	b=XKfbNULPxvjqZobU+89Kv1BDnmidTZuR0sr8R/Nwkwy4qN7VgDAExPcvsiw9HE7P2n7c
	 Cv1/kdfCpq/gULoYzOvzdqrMiDHMwgYzBgQqTeZT5znDiKrAODsfifjM6wfQFNkVsiR3k
	 H/D3pQQUKi8S4/LA+YYZkcS+a0LwKoeeoeUyrZc7zbYJDpmS1OAzMDyzDdup5sKoun2QD
	 b0ZNowwzB6D64WNsFgaXumPV9egPmak7Xsg64BnCDqDu2HsgS+tsoJ7ahQhALrEyY3+X7
	 KxjCWihPNaeEwl0fe9smuGubFLmIc15YcbN4tBiaKqVyvr1DFMZKmR+Fc7BxV+/wlOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TtVWtHJti++PI72Y7RtENtILqt2XrBzON1ySF3Z6M/o=;
	b=XflTFJ9fkLWZW9go7KFxIk+zUt0Xgin+g0kMaZBnyRSJHRHvsiKIf+osJV7Ye0AepQb0
	 yardECagTG1c9HvrU6nB2DQh1unoHRODeMB01XNksr4ZfQZWp9aj6g2YIcLCu+8Xwag0f
	 l2tSUpYYgKnRZwQ8rXOMVpn0NqFWYdXafyurjtzQ7DoHIqzvy+OCRAP48zp8hVE0IAgaf
	 TAoEyAEBL1NLfTFE0YSAoGie3XApdKSrkEQFNvDGl/mIZhgXgOVuIpeJzyfHQNZBOBN76
	 0H/4ZoA9uXxM884nIeo43pye8Lbwx36TDOfDClWNsfXg20tcpydeRTXa7+HqI91XwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz+RFnb6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB1D606A322;
	Fri,  4 Dec 2026 21:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz+RFnb6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BFA1F0093B;
	Fri,  4 Dec 2026 21:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420407;
	bh=TtVWtHJti++PI72Y7RtENtILqt2XrBzON1ySF3Z6M/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rz+RFnb6s0M7CfMOEV5E+dSQfjFbynplvdwy6rXyQug8jDDdBDfDgB/isEyx7azP2
	 xyNqdVKIDQbGGrSxLEZmF/13FEJAUqtCMNNd/FRdr7OfNQyIqPcO41KDBEjHNBd1Xh
	 ktApx8H0dtVtg7Tf9ByWwTlT2oQdgTFP+YONQO1EDdgl5pUPbcbaFOv6xEQbLjOkE3
	 GWqgLxcFY08TA3XIqsxzmp28vMLkBYidZOG2fvoqu8Uz+KpRr0sg/pmgmESnDXqbhv
	 2TtFwKgAsV7rstwyEtMN01jWXRAYLfexPhSJQeSY/wP37cumlq6y2jXrqXjaN2paKB
	 LV9vx7SCutRYg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe the HDMI port
Date: Fri,  4 Dec 2026 15:39:34 -0600
Message-ID: <179642032020.1328189.2611373806334607229.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261109-t14s-gen7-hdmi-port-v1-1-1a691e6c180e@oss.qualcomm.com>
References: <20261109-t14s-gen7-hdmi-port-v1-1-1a691e6c180e@oss.qualcomm.com>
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


On Mon, 09 Nov 2026 11:06:39 +0200, Abel Vesa wrote:
> The HDMI port is driven by the third DisplayPort controller through the
> DP lanes of the third USB/DP combo PHY and a Realtek RTD2171A DP to HDMI
> bridge, with the HPD signal on GPIO 126. The USB3 lanes of this PHY are
> not connected, the third USB controller only serves the eUSB2 port of
> the fingerprint reader.
> 
> Describe all of this so the HDMI port works.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Describe the HDMI port
      commit: 30208f5a3806bdbb6ff237aa166a5b11f552b67d

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
