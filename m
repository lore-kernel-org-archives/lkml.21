Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685546;
	b=LPTFpezTVAWDHTqnbEQ8J99ds1XbVraRU6KWMbJBRpBe471/01Qxjo+tqvAyv3sd2lwB
	 t1ze9K5bShW2/zV34LNCjmqignCs5irnuwukhVWwaq74LbitmE9/LmQgoi4GbqmKyZLtO
	 5sTRjRVDBpu73Q6aGmHrucez+UVSwldrtvxIH2vdC9d/Bij3rE7pds7DlmgS4aPIjNlJr
	 pycmiQfZiS92qWU9ryIoGH8tvJOBVusR5MNplEDsQlK+XVzSyLFK9bjLhuEK4x5Ag5sjZ
	 uNRRjWljLsJ+HcwdUwtGAwZ7ePlvyZlH4d5bvnrA65WSadGTNLKor86fW8xWubdOspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UePeS4IexUoz2JaDhsgkQmLyN8MwCHHRkZkv7BJXink=;
	b=jR45gHxmmzu1Q89Z/ozGSjpcfuo4KhvrOv2oPlAYfVQqxmP1Exwb0l6Vf2IW+L2uEX0c
	 v3pX06zR3ixEn7vBXdMIIAAPbVX7cN1yyfHD4HCvzr7dbtdwEMfQHidUKHeQ6aNRWgtoM
	 ID4yQgw5ttya1gZiS1jeH04GuBq4+83gZf/vViHAcITwmU0qMItRdM4BDdtAMZ+ccyy7Z
	 DkzIIUu4SrJDe7c9AHlS/Q7yNLYrIAnk1Ri1fvnRoxF9Nw5AjHrxRcaE4Ti+8KRePCiXk
	 xJRgxb1n+4naxuixKwnk5IZdLZcSigDCCTec5/DY/N1cYaMmjilz0wAcDmfmIsIgPiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnqkOv63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA81606A333;
	Mon,  7 Dec 2026 23:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnqkOv63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F4B1F00A06;
	Mon,  7 Dec 2026 23:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685545;
	bh=UePeS4IexUoz2JaDhsgkQmLyN8MwCHHRkZkv7BJXink=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CnqkOv63hkOuDYwRkf6MXI3eteOtKDcDQeQ8dJu4gFktMwjKWsn5BOdUob/ScSp+3
	 Op5RiP/tRwr9OjRRw51jpS0TzBh0c1NM4sbOgCciORYsfW9bNOIrGct1Xhm9hhk2Cp
	 Tq6Ai0fB3vwsYbjRrIiug/Dx4saWowAkg4bkDpKLY7YELsXpkN3jz7Ls5PazZ/nX8o
	 xKJOGKlcwUR5Vjq90SJPBXOdKyQErlzJ/0rwybdb+9wqI8HvdgxeFPeeeUAEE6fwsd
	 Og0sePTmkb8KrD8U/m1QGdZL34CQAOcghTaOFYeLGdZu+ClNcWRM6p9x67HVKr2ErG
	 nXa7F8jRqKiyA==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	Joonhoe Kim <26rote@gmail.com>
Cc: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
Date: Mon,  7 Dec 2026 17:18:41 -0600
Message-ID: <179668553333.339392.17225658739919980028.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204202341.1456-1-26rote@gmail.com>
References: <20261204202341.1456-1-26rote@gmail.com>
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


On Sat, 05 Dec 2026 05:23:41 +0900, Joonhoe Kim wrote:
> On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
> CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
> AMBA bus reads them to match a driver, so the boot stops there and the
> watchdog resets the board. Older firmware on the same device allows the
> read and returns 0x001f0e04.
> 
> Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
> device is created for it. Boards whose firmware allows the access can
> set it to "okay".
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
      commit: 6e58db6893b4625ed360e79c9d05c69a40a5561f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
