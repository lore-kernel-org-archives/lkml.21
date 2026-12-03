Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269759;
	b=ouAXBZJNyEhcXTaPFlzzk9qTH/G4a7k7LxGIRLzvPS4Ogg+K5yR+noddbORpEQLBdkDa
	 CCp9R0P38GaJXdpn8BSLUnWdOqMOUarITu2M6e9OkU9kPfExXIzL/ov/RAkVZ6rcp1uOr
	 Kn832HOANVRMxt3Ap2nCOk67HVByFrgYBWRntc1Z1OjEmOHSv9h8gTX6ybGrIgG0/Tksv
	 KSqP2gW/c6NAbul+GqM+qJf3XIc8ukIz8APY9/xsmHTv/AEkwMeMXFfiI4hYpZ/BKBmUj
	 WmaPZwv7O2nMIxXNSG73LrqX96hKEYJEkNY6xrY6gYetmBvCcNb/a7eiS+zbSlF7qog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ON7Aw0JT1XaOu54+iCXXwNjAt8aa4OxwTZcWWGZ0ZaA=;
	b=K8pSsbDCsWLQI4/i+u5EYfWPtv5uYUFCy6/LTioopo1I6kfgTCvf3q08OCuvCVVffvn1
	 JtNbaJoDDDVvh5PbK3ofwli5nnVrWjKBdlLoy6ytX5yDXJ4ALK4rKOuya2aMvhocn/0lG
	 A1jk+uCJlCudoQycD9jNedjWeytgqq/625zAuTPLlGx+JxTvZKxbrG46Omlf2ee9zmfKa
	 gnnfrDVDRtBr1fxTZAR3Qx1R86Wr0vbUgMcp6GP1ET1OCSTMH4PBao0MvygCtPRYIs//j
	 3dfKjCeZuvElMv5OEYygGjFnszkz+oPr+intkVb7a0jO3ihZIF2LdxSqKzQmHSR7n2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPLMFCIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769D9606A687;
	Thu,  3 Dec 2026 03:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPLMFCIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06EF31F00919;
	Thu,  3 Dec 2026 03:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269759;
	bh=ON7Aw0JT1XaOu54+iCXXwNjAt8aa4OxwTZcWWGZ0ZaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DPLMFCIfe0RsOreSBKuNVscavw1bym5rX0wcE1x640ziwWcFrmHDVQYMhhL267iae
	 8bVvJYqDwLwE0Kxygm8jYoQfZ+ITwFeJi+tfxqSrAnVuqUYKWtdMCAwxjv176PaKYy
	 ZBuLYa0bFvaYnZjiWC854dXMOdfsJAFhvAoAUEaikTbM71VXFjevTiOzpSTxeGH1lf
	 EWC9VwUElZySpXevtqMUh5/s9MgKJhnV0tubdejtb2dyLXUx6Z3fRAtCAvHNPaXmOY
	 056DFJlTy5K9NxxPw3+z30oqE4ttx0MJJOKuYcmVqx1uPXlGAKOUg4Lok3X5x8yroI
	 qO2ubtlu1XUtw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Raviteja Laggyshetty <raviteja.laggyshetty@oss.qualcomm.com>,
	Imran Shaik <imran.shaik@oss.qualcomm.com>,
	Xueyao An <xueyao.an@oss.qualcomm.com>,
	Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
	Monish Chunara <quic_mchunara@quicinc.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Cc: Komal Bajaj <komal.bajaj@oss.qualcomm.com>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Kumar Patro <bibek.patro@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] arm64: dts: qcom: Mark RPM message RAM as no-memory-wc
Date: Wed,  2 Dec 2026 21:48:46 -0600
Message-ID: <179626972553.564856.12483502755112208181.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-rpm-memory-non-wc-v2-0-3e868b4bfa48@oss.qualcomm.com>
References: <20261123-rpm-memory-non-wc-v2-0-3e868b4bfa48@oss.qualcomm.com>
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


On Mon, 23 Nov 2026 11:48:55 +0530, Vishnu Santhosh wrote:
> The RPM message RAM is shared with other subsystems, and parts of it
> are not accessible to the APSS. On SoCs where it is described with the
> "mmio-sram" compatible, the SRAM driver maps it as write-combined
> (Normal Non-cacheable) memory. This allows speculative reads into the
> protected parts, which results in XPU violations when Linux runs at
> EL2 (KVM with VHE), where there is no stage-2 translation. When Linux
> runs at EL1 under Gunyah, Gunyah maps the region as Device memory at
> stage-2, and the stricter stage-2 memory type hides the issue.
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: qcom: shikra: Mark RPM message RAM as no-memory-wc
      commit: cfd161cc44d24591c96d4c81933c9fa81dbc32fe
[2/3] arm64: dts: qcom: agatti: Mark RPM message RAM as no-memory-wc
      commit: 9c3a8192cfc74fe4e7534501364ed9f3d68adc59
[3/3] arm64: dts: qcom: sm6375: Mark RPM message RAM as no-memory-wc
      commit: 9fbbc736d3e9c7bcb930b0b0546c7af367f11fe3

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
