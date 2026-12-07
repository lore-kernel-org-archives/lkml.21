Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685557;
	b=iNEBt48frntMAXGnnSZtRMkndq4/CpuX/IFVRSdlM20lA9ijRm08MRNvCghfOf6wOvkt
	 1T4B6ruE+bYWeWcoE6QOqBbhFhGFD+FXRDiC+zanrFqMjq7nI3Y1yIX0tJneynZPl0JQ7
	 0DPt0TJ+aLHvxIJHFl5EPLBA6X7S6ZKNVb5S36KnYtdunjVFt56MDVTkloaWmmReB+z76
	 B6OxHidwOVgVrVvXoVG/gMCHt2cOTjWaIFgyuBW0w0dZnsJUbm1O4QAS8yUeQuDuqtkrI
	 /w2h/alyvICE18APft9qqFBHi2T5CQXxUfiFlF2SvNK04jiRbDwV3QOV75tOxG4viJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ret+IJTRhenkVGbtCNctYPhfRnNyNacu/sTSDnkpyyo=;
	b=N4XXby0MSb1yZiVV00L1iX3M0ayTb1hBgiCtZxm4d0rzqpwTDVbWys2Xfd5aYZ9kTa2z
	 pMbkvQTDGBSMsTYSsCMcthmkbOgJ0oAjaBSx9r2QT8LfBC/kXi4R73JRbqL2iLwmbWx2Q
	 QyyL7Z0BOSYNS6OXJZsghsMlXGwsn12DuOZOK6JI1cgn7QYr8YRZcYPh4KUrUmQruxp9m
	 HKhbH2KPisYPFJCG4hKJ8O6XTxloZfyvBRuXnEdC4/crYEPvl1e7N23LKptt+MvMBvGny
	 gqp50nlk/w9VlAmHuwP2fHJoa52x02f1fCbI74SqXd9bAWsZWh+pEoTUgOt3a6cjCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBb622TP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A808B606A33B;
	Mon,  7 Dec 2026 23:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IBb622TP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BAD61F01559;
	Mon,  7 Dec 2026 23:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685557;
	bh=Ret+IJTRhenkVGbtCNctYPhfRnNyNacu/sTSDnkpyyo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IBb622TPGeFQXnZ6gLcNVpnbuWmlrvmbfhtRGhS8w9UAKKF+Dutn17xF8GhjBBjlL
	 70rGqOgfggEkKj8Xpz0DId5zUD4/J99EVaDP+1XoUIx3hU6gFwNCzxVLXUEvpzbv1Q
	 FqBsId/H8CN4+Nq7NURO6C0MORPBqUwIybJ2DDbkn6ofOHkuBZIwt6YRJa914VTq2U
	 IN4SGgrFAuo7w4sUtyGh3KbRZvxILHS6VVfy4j/csJom71amAovLqBC6x+HvatSIyb
	 EYsDLQUQGJs0h4RK3mKb/l05bvyLOuqUfeWTlf3TH53e//Xyg5ApUopeXXoSzfQQCP
	 nlTLr/b6jXapw==
From: Bjorn Andersson <andersson@kernel.org>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Maxim Storetvedt <mstoretv@cern.ch>
Cc: lkml@antheas.dev,
	marcus@nazgul.ch,
	marijn.suijten@somainline.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abel.vesa@oss.qualcomm.com,
	johan@kernel.org,
	konradybcio@kernel.org,
	kirill@korins.ky
Subject: Re: (subset) [PATCH v9 0/3] Add initial DTS for Samsung Galaxy Book4 Edge
Date: Mon,  7 Dec 2026 17:18:50 -0600
Message-ID: <179668553346.339392.12743589397536273577.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261122184337.6551-1-mstoretv@cern.ch>
References: <20261122184337.6551-1-mstoretv@cern.ch>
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


On Sun, 22 Nov 2026 19:43:17 +0100, Maxim Storetvedt wrote:
> This patch introduces devicetrees to support the hamoa Samsung Galaxy Book4
> Edge, and includes the X1E80100 14-inch SKU and X1E84100 16-inch SKU.
> 
> It continues the earlier patch series started by Marcus Glocker, and the
> previously submitted v8 [1].
> 
> Supported:
> - Keyboard
> - Touchpad
> - USB C (as init by firmware only)
> - USB A (on 16 inch)
> - Display
> - HDMI
> - WiFi
> - Bluetooth
> - ADSP / CDSP
> - GPU
> - UFS
> - Suspend
> - Touchscreen
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: Add hamoa Samsung Galaxy Book4 Edge devicetrees
      commit: 05bfe94e74fc45d6a42266600a6f7861ce1cafa7

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
