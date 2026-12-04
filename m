Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420431;
	b=PfD7biTWujNmk407ahYx/sNtURdLOO/8+KygKMrE/X+ugMZjx9ZawPRB0h6JF06je9hz
	 +ATvdgsNO58/RSDpHLznz2leP86Ta+29mmX2CHPj9u3AxrVncqvyHgIOkCo1PJjXIx2oC
	 fESD5q4cP4VuP5H2+jO9u4YBCB+h51Qi6G9xMnDeFOJGNXwilwp3ZF2FpvOFjawkW+6sE
	 ynZNa+RG5k6BI8NgEmD/X1qfxj4KWIS3S5WyLGcRmncsU2Ik79ssAdLnIx0QE32Nx5jLe
	 t9qbY0w3js6ac4dOXHEx0TND+ZK/zqfbV45CB2bShQpVXe3RsUwqDxgXlD0gBemrOtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kdib5ea/ubnaLab9lkNJm9T7zuZRznvnFCyt1MWB0hY=;
	b=rK2pXZHbQ6eQj0zWvFtOQSfyRmMXXRngXQISVoX3gc63oRFB+NqwnzBWot8ZJXnqf6Kk
	 /N/XSLbgzn7yc+SNNOVQ/9XYfYY/xR8G4551FcFuj2O5D7YEP/8r4IvMZcVXYVK9bhDot
	 pi5Ot6rsmCw4IklbuybH84gm6N+/bFhlvwdOLSkjE3gcs3QuxZehxNcdYnma8pQVRADWc
	 QzrR9uTpvxS2t+qAvMxc3YB5X1nHz8spOQWsBTMIgb9/JsZ8cctx6pu9xnroie4+9PLPF
	 oEzxRBYUap1LJQ9C7iQbW59M+SAdzKiqo87mq//YP7fX1/ENXRsLS60GmPYBavbR69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGkby0x4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBF260A3819;
	Fri,  4 Dec 2026 21:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGkby0x4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E79B1F0093B;
	Fri,  4 Dec 2026 21:40:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420431;
	bh=Kdib5ea/ubnaLab9lkNJm9T7zuZRznvnFCyt1MWB0hY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IGkby0x4kQ1cUV39RgUZi136f+IuYDiPIx1xIOh+SiLNJAcAreghgum3u4DTY72YU
	 tSKlcNY+ld2cab8+esS0MmjSZXsvEPebdWfvzblPhrp/1hClcCINE/UvvTHH9FO8/S
	 VqF/LhW/BJKf6S+k76eZmPw/s+IMmRhFJ4z3dWMCO2/ZtLphYqHQZZYnHGJvDJFnU9
	 mEQjLadpZSbEOqndsT+DkUGc+OIKvakef0D6mvPgNrbOzghbJpEUY5RVJVdJGucEZo
	 EeOPkFcipPjkNnu1phl+A8gjL2jFgKYSRTWWhldmBSfyj1+i1LPKttqgmUjoQyh77i
	 /sKhnVuoz7TgA==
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
Date: Fri,  4 Dec 2026 15:39:53 -0600
Message-ID: <179642032024.1328189.5485563339807586111.b4-ty@b4>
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

[2/5] arm64: dts: qcom: nord: Add gpr node
      commit: b8a7c8c8d80b4ced0b5bfb908125f8dd4f3cc749
[3/5] arm64: dts: qcom: nord-embedded: Raise i2c18 pad drive strength
      commit: 16769b10934b091529c15c8157f30c79e88f0017
[4/5] arm64: dts: qcom: nord-ride-embedded: Add sound support
      commit: df7d97ce02430e3bafe2b6a2bf5c214de22e5859
[5/5] arm64: dts: qcom: nord-rrd: Add sound support
      (no commit info)

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
