Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179669;
	b=ye7l6s0oO5FA1OY+ujpv2KjPQV/Lj5r/nLhi61pm/4P7eTGQxsiikkuR+Y/31McMP2L0
	 P3yIAseaJFHzEUY9H4ojxenbSlP86kViwbZWYVN45XvybrUs6m/MkFDDbPS1o4pwhTQYq
	 vDALVcWWgnfrb3pkHyPeWoL4/o34GZZsTH/G8HwI5Lx7M3s5q450rydW/cya89TZeWtcw
	 n2m3Bm0j9d81/7A2HHA6pvPzVKUc8fqWxhSmcuNwVrbwQkGvaHXtMffGVo9MYZ7XhlUDZ
	 k745G09xgi24UlQhTv0QrcUc+Kzo7jinN1MdDlVcoM9l68xCeab6ezriZazgYeewtyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B0xwmGc0qGt1Lb2LTmI5NPfixwjEmdKBRO/pcNTOJr0=;
	b=VYfiZxIlTcr3LAFB1TGvcsmYOh/Wm0vTwzpQNr/Uc2IlvlyLxktFHKSphz/HCJ47mPQs
	 mAOnfZsvfo2wECdLGRsfZLRWuWOmAEn/l74NPe68JGR0K/qfnJVYFGxEEQG1Dpt7jyeFE
	 hv/dOoEYfenNTkzICtasCr5naxcDzPe+pFOe6TLTA0YMQt+bdfirT5f0hEGsBKTWuLPf3
	 WHWvbrf3RRKEwx1EFmuRi8KLZFTM+1otjsNS9wyeZewXvukm7jLAXjTWsJnG8/bESungQ
	 TmtLB22f59RYohZhGjeDlhncqrzZZMIll2LtH8SM6ik6Q3+NnRKobGP0tp4nqr7PeBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVMXJmit;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEDE606A31D;
	Sun, 13 Dec 2026 16:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVMXJmit
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C51A1F00936;
	Sun, 13 Dec 2026 16:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179669;
	bh=B0xwmGc0qGt1Lb2LTmI5NPfixwjEmdKBRO/pcNTOJr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KVMXJmitH5ONeqJwIn1G7GqY7tE0gZMCp925YLkFMTl6lo83d28DxGvUe1zmwwu8u
	 d0gAcAAleGvisggBI9jnGB5b4F1g3Lclyra8C9TgEQmFNnXpJQ1SyVAPJDpy/fDYVE
	 Q0+9Qf0osVlS9e612WJYpSUmHqOykrkPHrt/oXGPbCQsFX2waFvtICWRPhij20E4DX
	 XszNBfv7xfT2AxpkSemTveSL+Qrshi22DkLCb9nh56TbqFmpFAXJmSj/9wORHbmRm2
	 ubV3jYH0tIxvQKQ4ETnXOXTrN1btw90cq5wuAvPg2Y1A/Ad+tVNmKVHCzScvyIBEmp
	 mwmoNm4KJdB9Q==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Xilin Wu <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Shigeaki Asai <asai.6265@gmail.com>,
	Kel Modderman <kelvmod@gmail.com>,
	dragon@radxa.com,
	Stephen Chen <stephen@radxa.com>
Subject: Re: (subset) [PATCH v3 00/10] arm64: dts: qcom: qcs6490: Radxa Dragon Q6A feature enablement and fixes
Date: Sun, 13 Dec 2026 10:34:20 -0600
Message-ID: <179717965810.1278047.16618580165410203912.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
References: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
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


On Sun, 13 Dec 2026 17:48:58 +0800, Xilin Wu wrote:
> This series brings the Radxa Dragon Q6A (QCS6490) board support up to
> date with the latest official firmware and enables additional hardware.
> 
> Fixes and alignment with latest firmware:
> 
> - Allow QSEECOM for UEFI/efivars support
> - Align reserved-memory with the latest firmware memory map
> - Drop QSPI node now restricted by TrustZone
> - Switch to board-specific CDSP firmware matching new WP boot firmware
> - Correct GPIO_27 label
> 
> [...]

Applied, thanks!

[02/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable UFS controller
        commit: c8f2f271aacebaf498ff321038649e8f70c9b8f2
[03/10] arm64: dts: qcom: kodiak: Add sound DAI prefix for DP
        commit: 1f7dc8e13205ca79999bb01d4b15c267a87cdaa2
[04/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Enable USB 3.0 and HDMI ports
        commit: bef49a275ce737ead007f2829f2e28b2115d57db
[05/10] arm64: dts: qcom: kodiak: Add I2C aliases for CCI
        commit: 958015d54e2dfb991f8842b38cd274e74b1705c6
[06/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Use board-specific CDSP firmware
        commit: 38354e1e3a25d2adada131e76689eddd56a7922f
[07/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Drop QSPI node and reserve its pins
        commit: c0407944fc761e7518d1baaeeaf7c87d8e774cb5
[08/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Correct GPIO_27 label
        commit: 6f6f6dd4e8d882e53974d186d860679c9bd394b9
[09/10] arm64: dts: qcom: kodiak: Mark secondary USB controller as wakeup source
        commit: 2dc6e9dd32353907f79f8641a1ab0d7f50516bd1
[10/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a: Align reserved-memory with latest firmware map
        commit: 1f50819aee742e41d88a5fe7e4e3f87108e0eb40

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
