Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178520;
	b=ABNx1Ksd4VHid0y+bFD6g6c9Sg74vUDdMUEkBMdESsT781uP+EebOMpP8EGmwNzjN+Yh
	 9Uy1knbt/NRa1uJNh2UPb7kAdUvkCs5YqjAXupcfA9gXH3WuE/WHN/19WkXTZ0/BjucmB
	 GfcrQRIxMR9LOVTKySnolU8EZlaTNKGjyEi74rVtWoAlkCG980GmBRH6sFXTE9OIaXIn3
	 DuG/KXfNacZfd32Ya8ltdOgBX4kicimK+E+BhJ3HavfSarHlHBjV53Fm7E6KZOQgh1QQ7
	 5yv12b6UpmfCvbASF6pPwH0ZNstkLgXvqtLsF+Kl6mQrBn8pDon7hkxILnM5MNwFEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c3fv9H5Es89MAayjAKJ09xI121pJaW3iIvf++WRYjV8=;
	b=M7EV162wtXZUMYlSPVcFQXkePgjPR55a1h5NpQYTb+xmXoZjXEV23ntaWz2JYZN5UpaS
	 GrPlSx2olQIIkns7MHDyMngsbasGDD4z+lbD87oxaEi+h/22BSuntQCUU/7Vl57GrzG05
	 wLhzMcIUj9Fm1roJqZEMtPytCfA8xZpZku+e4ZPiAbMRAshK2XrBImIqkJyr3WXHYr8Aj
	 7u6JE4A1fRT2IdpVP/9EiXO/DkuXdy5d1P7arX9bR1xGjFrQksfOr8/Q25UksCgsW1PSQ
	 kolPXYQBF2NjEhlnFIysiWpkJCSJhIvEZuHAJlpZg3BjsjaQVeLfnBxq3UfJJK8xj6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jzq/8LiW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F0860A3816;
	Sun, 13 Dec 2026 16:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzq/8LiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E17B1F01570;
	Sun, 13 Dec 2026 16:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178520;
	bh=c3fv9H5Es89MAayjAKJ09xI121pJaW3iIvf++WRYjV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jzq/8LiWSHcdSj1UNXmB5SSwSmeiph+2Q4R8dNxmPjgjOg5YLmCFk8YZ5OfP5staA
	 tgbfvulVvRSK0eZfupsW39po7KYkXluHHbVWtDV22NQ8CST5GRg498/PR/hVHSYgdd
	 5vtcB9m8vAAXFOsNwVo22LDBDmEStFOTGyVgV/KaEcHk9DQDEXM801hGH3CCLpFLJP
	 iUKQSQdCkO/cO0kDrXh0e/Gl9/huHrEh9DEZR3o59ch1zCyF8zLFno7xUwf9qp62W/
	 nFu3r2LIZnF0fiWNtPvpUB8zcPxfGZXWwzNV6jbF4q8EZ1A4r6mY8dN296VgAo+nC7
	 Wko86NYIvIypQ==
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
Date: Sun, 13 Dec 2026 10:14:51 -0600
Message-ID: <179717849255.1234987.8441852682855894291.b4-ty@b4>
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

[5/5] arm64: dts: qcom: nord-rrd: Add sound support
      commit: 4675b47ac0a76cd302b0b19a56e84fa3967b90de

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
