Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269739;
	b=sRdLjsYOw0mlO8fTMU9jFGF8xbWtIBkSb7C0UTrBYrP+FbEZg5KYSC5eIORk9gYGcVZf
	 dl5x1tGpNVDYCPt70IPMavb8TDgrV67fy/LvYFbl1IuKQP+u7SZXXl1epY6S3JX+uGhRy
	 uZLBEyqf6RZ+9gSDnVrUhVfOBKwWbniWJ6LJ7syOj5/UvctQ8xSp48++DEh/BR6fPxkxD
	 lFY/C2tgLKzFgDdxcaXwx/rsxJ7Xxia5yqzQGiJm9UzWadzYL2+kEooM+oaZVO63EGFe2
	 isHtZYdi4IxzhSbNm0QYaV+joc0/ECuKy0Xkg7RL8c/CXWDuTJ0C4CwbS0eZ65p/GOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dj3b8Q6toqY/LQbklWTWoJ+1wOBe5eh7FcYeeOk4+Gg=;
	b=JMAtB29Z69XKemQ5kdT57gSHPSLCR39XRK9v+XIIsTDeMGN0cvNNnDKAcZMN36+707QT
	 KP3COUwG2jL69PE2UT7mdaqNHf48WPC/vANgoh1c4yIxwiz1wwBTRwa0qfxpVN2/Ko4ot
	 O9rEH8rL99Bi2DbpNPLX2bf9RzfxLuTyeeCHUwlj3By9lACnY4HL9wjWdnEcUEeSPnEtV
	 UYkeypANUQdI64FQuJncxg7nweYzIW88GTeMTKVJhSqT+YA3A49dGPz0dKUMoRpd42KGk
	 Y/FuAB14ChqK5o3SxKZ9OzRNFVO/zt/v+cbKO23K4oW4D0d5zUOLJGFLqejxjYV+R7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR6SFTzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6C2606A332;
	Thu,  3 Dec 2026 03:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR6SFTzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6A21F0089B;
	Thu,  3 Dec 2026 03:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269739;
	bh=dj3b8Q6toqY/LQbklWTWoJ+1wOBe5eh7FcYeeOk4+Gg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RR6SFTzskfuKRCtlL8Ma3jvznOMqGOE86CRWq+sAhCj1GuyM/mpqAnRbFsHhzb9CE
	 3b7SOwhSuO2LuW72uPSiBhwTeCmJSTnX66bRIAC8yiA4W6BhEhKn8CdxSc/405Gx6k
	 GFEDnWFUsXDAduCRizBMXg5X3/3mU/5l9U14VSTLCPhvJzvgqy3exe3uAU6rx5SdhM
	 pyufijWZlrFaQBoT6fpoSG/JdINEyuYseq1xXaSAbJMw28Tk21WMLUL70CUlEdfKxR
	 fJ0//UegkGoXdFP54+1ZthVKlIP8wth6ZWotWbxUv9lxUHWZ7Z6rf8URArchA9PaHZ
	 A+r0yU8usZbQw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH] ARM: dts: qcom: kuno: Add unit address to memory node
Date: Wed,  2 Dec 2026 21:48:27 -0600
Message-ID: <179626972586.564856.10523106150154420547.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-kuno-dts-memory-unit-addr-v1-1-89e965f2c3ac@oss.qualcomm.com>
References: <20261111-kuno-dts-memory-unit-addr-v1-1-89e965f2c3ac@oss.qualcomm.com>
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


On Wed, 11 Nov 2026 21:45:49 +0530, Hardeep Sharma wrote:
> The /memory node has no unit address. The dtschema root node schema
> does not allow a bare "memory" node, and dtc warns about the missing
> unit name with W=1:
> 
>   qcom-kuno.dtsi:89.9-93.4: Warning (unit_address_vs_reg): /memory:
>     node has a reg or ranges property, but no unit name
>   qcom-kuno-idp.dtb: / (qcom,kuno-idp): False schema does not allow
>     {'device_type': ['memory'], 'reg': [[0, 0]]}
> 
> [...]

Applied, thanks!

[1/1] ARM: dts: qcom: kuno: Add unit address to memory node
      commit: e610bb097b5d84dd4e988da2495753bfc67a77a7

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
