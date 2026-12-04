Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427417;
	b=x6CWAorVp+YmTQXgVaVOhrGvwYLsYR6rlJPuDVB0DDMZ5aFWFA4suwm1ZFzKaCMAuZL9
	 /yZbYCwMpEY34hm8epnD0vVUlRIzFNTvCFvWzsmM6F9LqTNV9CLTdmQWSqp9bTkY/kkNV
	 ynMH8b04YoEKpzNLIBAR9mshNdSL/tU5BkdNdUQejumnSpPOQGIN0hnDK/cRz1vhKWeMP
	 wjh0G4jvSGTKjluK+hRnFmBGyXEr5Q7024gSoR6zGDova6SD5N1sK0DNy4h0YQm2+AMZe
	 8eu5S4LzoZW9DoFVu7Xy2bHe52YS0O1PERG3t95pSbBOuzQ+DWQtOkbINoN8cD6dmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kVFUMRYByN9DFZNIuxC56Jd6vINn4kNOyrDM//WrGUg=;
	b=T7PRlJRBi+JkvP9S2GnCG6hrcOcxUhPHHOWyrGbKMOTje+RYhVTwFhOndAWGlcSLj0E6
	 APC5a2tQRsXrePDWrWfI2Y/boA8bS6MzZpdl0X9PrqXwFMYNDoaazOS+A1yj2TBVWOExj
	 usqS7n57/gT7fbf7D6jTkjjOUcwQpt9nLHPeUAGfrj81KNeUVHQquB8wOeqOdOk7qMTyh
	 DIvsp5INQFDFKYhQqFGCV9qIgBcTGwkR3KaYD3DxOgvHGopRdPS3Tj1f4HGVoCxmkOPaC
	 hogkJ0qw/kgaO2wwiyl5ZBxKHlBst438zBVQch5LesAnCcq1BicISS8YuXDIE8FlapA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD7+uYFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D83860A2605;
	Fri,  4 Dec 2026 23:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD7+uYFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920EE1F00A06;
	Fri,  4 Dec 2026 23:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427417;
	bh=kVFUMRYByN9DFZNIuxC56Jd6vINn4kNOyrDM//WrGUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mD7+uYFxS94Zh2ZvpdTYa9iJsEQrbdVcLK7egZ58Q6nXTrEja1jAn3o1DoP7IWCvU
	 uEtDJJZMesq/TbVS4T0FqiSC5UHj/0eDqT+O/CioTu8fm9cNmp1WT+lNfAQSMSrsr/
	 CNQW42BFotHZJMgP1bFj2LHxEUMC37WAWckCVpUfB7pM7BPGakCyaqYLXKZ/XFg9zc
	 sxSW9MaFVLdreMUpPp7ahRl8bY4NrwN2XFwK6105mH/juPnir0POciDAcT8s6yjGwT
	 DFH0923zu/jn/3azSG37CqETsCbKT+G/X+EdA+awE4wWpxOzOjtvGWQEyHiGatpdpO
	 t+6O3KQE6MUUw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Melody Olvera <melody.olvera@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yzddMr6 <yzddmr6@gmail.com>
Subject: Re: [PATCH v2] soc: qcom: llcc-qcom: Fix SM8750 settings
Date: Fri,  4 Dec 2026 17:36:15 -0600
Message-ID: <179642739321.1649732.9346032492753354577.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261125-topic-8750_llcc-v2-1-6171584d929c@oss.qualcomm.com>
References: <20261125-topic-8750_llcc-v2-1-6171584d929c@oss.qualcomm.com>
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


On Wed, 25 Nov 2026 10:50:03 +0100, Konrad Dybcio wrote:
> Bring the settings in line with the recommendations (and also with the
> downstream kernel).

Applied, thanks!

[1/1] soc: qcom: llcc-qcom: Fix SM8750 settings
      commit: b30e0cbc96fdce04dc865b4f0f9dda9e58582de9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
