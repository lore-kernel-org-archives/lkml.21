Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420434;
	b=JRW/Ur97edV03UKzSqZpXxc03iQQmSUbytqUU7w7d4UjUUTSfhd+Qt4ZpQA7517FdE1f
	 HnQrrgzkptAY5Dmy6/N4glGa1JxEastRWWYpjRoixeLnwydYNPOlUoRWju+D3u44TllpK
	 6P8C/N1iZ6iFefWuPJuoW6dHdK1vXk1JlC772cdSRo+rv5b0HMNWF4ASV6866vOlIOoec
	 NwZ7bumzc0iI+pUsxaiuENaWdtzY+C48oa2ZeSqjUXlM1Nwy2i+Q007CJyX6YbFUM2EmS
	 MZgXQvprB1v09zMwnh7U0ZSprewk/ld+nv4maVJ4XOle1rV+flBu57RvH3Fh8hM2QkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fb2ZhB5EsuZRd64RHF6s1jUSg90xzjEMmkIF4/DQGnI=;
	b=arOMDbSG4FSUWyHcOePF+ccORch2KiMTWMoReRYcZJPfjySXNQD5axDY/RvjSWWpNfFY
	 9MXHDU9uYfxQFcJA+OKRB1GbR6MKe2nkS6FklmrgKJa09Nhgu8u10hRLJuIksrxRlveVu
	 DLUJegTXOGedm8bAmKBSgwkRENH87TATgAqoXspsH6fdETNBegOMXta3jWGg1JrVjDr/9
	 5JekfWDkHk7QGdEcBvrVCN1JFM0YaT+wxI2RO9UCZ+P64rBuYEpIxzlAzg7R/LptPb5dY
	 lNF4QIETlURpUo2q1MM7fE+uhk2WHMvqCDSadr07zg3kleOPIw+ORYeelsVoe8YvYNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTrHkRr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66129606A6BC;
	Fri,  4 Dec 2026 21:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTrHkRr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 150621F00AC9;
	Fri,  4 Dec 2026 21:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420434;
	bh=fb2ZhB5EsuZRd64RHF6s1jUSg90xzjEMmkIF4/DQGnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RTrHkRr817uL1DBI64UnZ2QC2u9U0B7gJIjYGSefUTv2o3+DaY/uVuY2iN1SkEy5y
	 Lw3VmVYnyxTByIDLDpMIkyjL/YX4NWQA2Mlq7YL5sbIb0PKBjsgqCgobW92TkPoesZ
	 NJfqzDC8WZYy4/NmKYPrRWlfRyMSnintOjkC+L+XtekFOoMGPqZ7ILJodlR+5/YHTV
	 Ack7+9ZEb5ZJRYM+X9F/YdCjq9ONdT3wJHXBsrExmkRNeMPEeIGwEiOhu1CE5fdKjf
	 Xhss9VJE4uGR+l4tzObzhZ7fImDcVGEcVo3+sjicN5AWfRNvSXQwZg5t03PApgdm/X
	 0VjwLVliG6EUg==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	Vishal Balasubramanian <vishal.bala.nps@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH v2 0/2] Add Samsung Galaxy Tab S7 FE LTE (gts7xllite)
Date: Fri,  4 Dec 2026 15:39:55 -0600
Message-ID: <179642032026.1328189.16598236331360817079.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111-master-v2-0-5eb864e9f38d@gmail.com>
References: <20261111-master-v2-0-5eb864e9f38d@gmail.com>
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


On Wed, 11 Nov 2026 17:54:49 +0530, Vishal Balasubramanian wrote:
> This series adds initial support for the Samsung Galaxy Tab S7 FE LTE
> (SM-T735), a tablet based on the Qualcomm SM7225 SoC.
> 
> Supported in this initial version:
> - Display via simple-framebuffer
> - Volume keys and power button
> - UFS and microSD
> - USB
> - Wi-Fi and Bluetooth (WCN3991)
> - ADSP, CDSP and modem, including mobile data
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: qcom: Add Samsung Galaxy Tab S7 FE LTE
      commit: 25f33fcb8358e160bee2ea3f0f127ca2871ecd9b

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
