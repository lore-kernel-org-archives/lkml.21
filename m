Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269750;
	b=rxSX7gHTWiZYu0QiQwWi1/UCKvZGUcfZHe6VwAh65CIuB57nCZWAqYczokv1myeA5D+D
	 2Y6EEWV8XjExikZHd6VXY7LUBUjfX1AuwSB8sTVu4fGTqwrOKmMqhsZsGzX6US+o4NyAC
	 GMEqiZPQCwGydbUwWwO/vIhZcnzDIx/cmW96cPMRNv4PfqhCnrQqH7EceO54GogvJDXN/
	 7DKzAc5IDc3oS34uvTm6GbxIXAhm2li9xvuaPjUK8TLIvWgdx6D0H/t5TeynhYb7WRV+X
	 EOsyG9/IkxQoBql6z2rj/Gxc4ep4A2p7ebLs91xBqxL67A2nN7/6mUdiDMABMq2cLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269750;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WPnyqoMDDSFhu3hiuXsIZWmLwfmrj54ynFIURj6+Dp0=;
	b=tPGx5quaoEf/7KyEHkCH9YIk61o60flT/HHCCHNBXS1ogHqIzn6XvOvcF4l67+JFuirW
	 bPrCB4pLXZMwn7YIHGM8jCw7M7iNG4YsT5JaNU/yrMHXhw9Z9yCrz+s60ctHfXu5zntPD
	 BP2utaAIb/NCKP8HdWPUP/CIRlufpPzKyrBm0OTCrZC5qvx3wZQQIbgyKWImOkeHRNcd2
	 cPIPE4tg69HsXOEQAf5T1NXfn7vxzR8KvMN22NcUDbecHGayMICRUDj4vtg1ki7TzbMnO
	 yJt4mad7BFPouM6q/ZaaPQ3CJOXO4I72WR4F49pGjdt81iMxjFwJCnDhW2O/Yz+0Y/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdKzthOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E4B606A68A;
	Thu,  3 Dec 2026 03:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdKzthOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83CB1F0092C;
	Thu,  3 Dec 2026 03:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269750;
	bh=WPnyqoMDDSFhu3hiuXsIZWmLwfmrj54ynFIURj6+Dp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdKzthOmwUHYppb2VkeFXvUvJPeEFEksoQwS1eLb97bJ8HwoT+I8MN8H9R7fLiy/0
	 Mz16T2+Po0n5fMrxOHHOCljPuBsI3vRMeaCJL5ZUMdwR1bKRodMUMgahbQO5WXPI8t
	 N7cMf5a/dEngaGDPIkI2tfwC19Wnb0wWW9wyZbDHVGVzckeSvOERQ4BOPiygxWQE5Z
	 L06MPixMXPmxLcMkGejDy+F19Udoa6wUfmgWj+u+jfIgyiWQyeseuehQ1/QH2in1yc
	 FV9LHO7WLobhZiFiH3k8+51fR2Rfa50AMlo1DgFXjnwW0iOgpsrNntF2g/Skv7jN1d
	 jqiDYa27j7iCA==
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v3 0/5] arm64: dts: qcom: Add audio support for Nord platform
Date: Wed,  2 Dec 2026 21:48:39 -0600
Message-ID: <179626972588.564856.8470778934196181612.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
References: <20261111073121.3707030-1-shengchao.guo@oss.qualcomm.com>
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


On Wed, 11 Nov 2026 15:31:16 +0800, Shawn Guo wrote:
> This series enables audio playback and capture on the Nord RRD and
> Nord Ride (nord-ride-embedded) boards.
> 
> Changes in v3:
> - Rebase on next-20261110
> - Drop RFC tag as dependencies are cleared
> - pd-mapper: Add adsp2 root PD (instance 124)
> - pd-mapper: Add missing NULL terminator to nord_domains[]
> - pd-mapper: Explain ADSP root PD and shared CDSP root PD in commit
>   message (Konrad, Bjorn)
> - gpr: s/nord/Nord/ in commit message (Abel)
> - ride-embedded: Add missing space in vcc-supply (Konrad)
> - Link to v2: https://lore.kernel.org/all/20261021073633.2163128-1-shengchao.guo@oss.qualcomm.com/
> 
> [...]

Applied, thanks!

[1/5] soc: qcom: pd-mapper: Add support for Nord
      commit: 6efbc32fc895c62709113d489f20dbc6f638155c

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
