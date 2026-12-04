Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420416;
	b=4sLzGLJV3khSMsB7qeEmwo3TFRvjG0wsuPHKjOdvLokbG1YDW4a11GTP0JY6Cho2RD3X
	 MT2NuSxJdIP0twHkRL4H5ncS1V56DkJq+7xn04X4cbM1Xd10on3Utt6O7qkRDbot5n4Vu
	 8um8Yb3dYGDLuQdPZLPB4xQnZH2w08SbSKhNvQ41JD/oAOwNplCr93EDlPEBa5Iz5qT0G
	 +6E0QQXJMt6P0x0MzpImGw5wv2cK4B6+R9vngERXPr9t03Pe5L+h7bzd9YERf2FSVFhXu
	 qfGnraqezJVBIfr2Mq+uoEYlte0u/32924p05C4Z2Seu3S6ch4I4UfN+9eS+aWxYO8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lqulUJVyweg4nPtpLEwFzlzaKHmqirhJ9SCkeRU5hfc=;
	b=BvmQ/+qhfTOINFs7EtkDmfhbWQMFFrVcKyEj04vEbCNRYF4ME3FZeyVN9tB1g+TBt1KN
	 ud7XLdB4eN3E32VPdZjsoE6ClC6FJR8qc/Mb1FdZzb0FXgcmmQ2G/cZsAeb0HA3XSHS5f
	 Yg+B6h0GmY+0yuuwxMqk/1bFFyPQv1S5PkHxx2gX11uP7bisiMRj1l1q63DskEwh07yuH
	 xuSmDa6NaxsWhBZFJ9UMoP0VpMeuISQMRDGageqE+mEVHcYshtnZ2BlcnGunUYzZ2IPSG
	 NNVJxULlPWfS/fmPAOPPRDyUDpMtzN/xlb87Uc9p86cKx50C38rnSOsyIWeBblmsZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CoGC9/Pn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD8860A260F;
	Fri,  4 Dec 2026 21:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoGC9/Pn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE51B1F00ADD;
	Fri,  4 Dec 2026 21:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420416;
	bh=lqulUJVyweg4nPtpLEwFzlzaKHmqirhJ9SCkeRU5hfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CoGC9/PnlOVrxtJ5BYvcOH56ootTmYa67LS6U7d5cTy1kWFRxcr/9a5sFoq5Bp/yq
	 n5R3lp+d5uKV0MMJe4Qlk0MTI+vAwIWJ5B7EL3UKSCHXdFtivCpuhd9Ja/L03WevFG
	 3fcFve0QQi6zdozDMtxBOUquTghtFTTi0LOtxniwZs6/5h64jb2gODTl2Sf6Gbp/4O
	 SZ4t23pWTbMqFaPXUiNrGLPvidDoDaPjicMEwWKxF/ueDOKrLGgphxvJtRRcxPrigO
	 bWwf7K2iy3EVk892xBsChDWmJ4m8sD3ue1KgGNBs/EUBFEfLQ2+JkT63DwhMxnLjVp
	 mUa7QwFJrcC5A==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Melody Olvera <melody.olvera@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yzddMr6 <yzddmr6@gmail.com>
Subject: Re: [PATCH] soc: qcom: llcc-qcom Fix SM8750 settings
Date: Fri,  4 Dec 2026 15:39:42 -0600
Message-ID: <179642032045.1328189.6282587808492996622.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113-topic-8750_llcc-v1-1-6536cb46d7fe@oss.qualcomm.com>
References: <20261113-topic-8750_llcc-v1-1-6536cb46d7fe@oss.qualcomm.com>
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


On Fri, 13 Nov 2026 10:01:27 +0100, Konrad Dybcio wrote:
> Bring the settings in line with the with the recommendations (and also
> with the downstream kernel).

Applied, thanks!

[1/1] soc: qcom: llcc-qcom Fix SM8750 settings
      commit: b30e0cbc96fdce04dc865b4f0f9dda9e58582de9

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
