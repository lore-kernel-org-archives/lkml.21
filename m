Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178503;
	b=N/vM99bsrzEi2w2795jFrZtT1mJLBAK3S0y9iZV2gX2n4UvwjcPyQXOBejx5Qx2CW3Gs
	 zNBSl+0kMdqkWr7bD0N5KBFzWOVhs9q8+4qj4zKqxx8WThegw6+hKAQvUTdrBgH111M8s
	 n2I1xbx2fV7hHXLoit5PPgOuxzfY9WISF1hK0Ceco0sd4KIoWatV0/u9boCPakPNkCgmO
	 oDX/W1iu91K0G2UK67B3XCSVfcHQaJG679Fre6TAbthLNcbWFepHJwgsILMnpsDvhX2Gc
	 H8HI7sxY1A+jeK0D2z6tgheqXlz9GAsU77HanXihd8A6e+PJro19/VZEhguzLjbHTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o8eiIfOCkcTp1vABJdIM2fp32JE2z5AIMJXOB2zCzLA=;
	b=ymh1VQvFxpWfFSgUQA8vysisf6rQhbkmYVEqlqB1R1+lLea8ipQ5rLn0cq3D3/MJ3IFV
	 AirRf2QWoaapA2ESxxHCYM6cF9J9fJVo7iS++T1v7g4gDAxGGUm3ZifgHQaOqqZANboiy
	 hTzVtOb1dvj0kM9FOTDN6hSVZtx0Jv3rgMRa6FegQMg0wLHZVDx74T918j3MTkLzHOOVM
	 KgYvYU279+R5RxB1VGqP/Hj8HRvRh80k9S/VctTpnZKzp67gybdYqJ1WidCQ/i6xm1neK
	 IoAJw5lwrWxZZRpolilcg4VvHt7f2afXlqoJMl6yMyv2wKx9H68VdKvm10Zid7aGUkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z34ezq/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8BA606A696;
	Sun, 13 Dec 2026 16:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z34ezq/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440921F01566;
	Sun, 13 Dec 2026 16:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178503;
	bh=o8eiIfOCkcTp1vABJdIM2fp32JE2z5AIMJXOB2zCzLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z34ezq/LNADlDUMamHoSW11zPx1AgYyPSqg8Ty4U1z949Bge0//ieZJ27JG/dXbMO
	 aVAKTHJ+nTqFI30YX9C4Sfo/mDdonL7Y9BvuVPtkm8YEze99CD2VwVG3miyaeczODJ
	 Rvp9274/KsbzmufxmyIw+IJOFCXGBfwQmgHCDprDDWZe679fsUh7WWa66s7weoLg3u
	 a5GfelqIoxATaFQD2GItWBtkrMx2eTURhhEhyyqHQIYXIRhA/puzShEcyn6wVcrJm0
	 0+891e+VL5zAwAbPeuB2leZ23YcthhPKkKtop8cWJXMC9qpmbMRBcjSY12DcV5Tgv8
	 BNhIRP36HihmQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mahadevan.p@oss.qualcomm.com,
	rajeevny@qti.qualcomm.com,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Ayushi Makhija <ayushi.makhija@oss.qualcomm.com>
Subject: Re: [PATCH v4] arm64: dts: qcom: sm8750-mtp: Set sufficient voltage for panel nt37801
Date: Sun, 13 Dec 2026 10:14:37 -0600
Message-ID: <179717849261.1234987.11550067062684835080.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117-resend-upstream-attention-v4-1-3f11ab312d2f@oss.qualcomm.com>
References: <20261117-resend-upstream-attention-v4-1-3f11ab312d2f@oss.qualcomm.com>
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


On Tue, 17 Nov 2026 11:24:44 +0530, Arpit Saini wrote:
> The NT37801 Spec V1.0 chapter "5.7.1 Power On Sequence" states
> VDDI=1.65V~1.95V, so set sufficient voltage for panel nt37801.
> 
> While 1.65V is within the range accepted by the panel, the power grid
> documentation specifies L12B as a 1.8V rail, so set the minimum to 1.8V
> to match what the hardware is expected to use.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8750-mtp: Set sufficient voltage for panel nt37801
      commit: bf48271e14a32b44a0c287a41a54264f583e0902

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
