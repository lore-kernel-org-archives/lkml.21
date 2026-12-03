Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269749;
	b=rxFoP4J1nGZup3UkhxnyOMKjc1iSf3aXWF6HqYWs3vpJEYv+oxAxBe8oXCQZiwE+n3Gs
	 1NhJm4CSZlyshe6xZG3S8pkgqVZBoWUc9vjfs4Ptsy/Twuol1uSPLdbPUM2Hg2Cqss9Jw
	 k0DwO+pix9HV+AW1ZqIve+jEfJUbJ0383xu0euJZTOrk1cXeB11Ds+kxvihxPBLc3T0oE
	 rL2fEUsm0uw99ER7FKNwj0zPsJS1XLa19CYCpogEQcAV/US3zI6cNfqJ4gaZ7yyhmiXVP
	 f8HjzK8ku0oQ3/Q7OnGtHpJ0ICBKj8q7VzUHa65akBWLyhvUeRHgNMg3qLB6kw0HZrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6V1sZDA5oPI9DSeaH7eWf3FFYdes/lHaRoGgKO5gsJE=;
	b=yqyVVd6n7VZJ3Pg/swAMDnh4cf3f34X2UI8Ot2ItHm3cXFjnvLMCoZS3j/EsTsjmqjBF
	 UCaUQmtpnUVHFVforYWnbkIgOH1JdWkUlCQ79c6bvtiT6Ofkz9QJOuNqHMREkSqPQisOq
	 dIy6F/kmjfFivEEyuZHe61d7ovdth02fIBC20VEe0Btjv+sheq9YI0wV0PezeAMNbcPNc
	 q0BbNXd15mu3vx/RuaIExIz1CkGszCQhL84Xh2g7r6B6USMLAr8BLUD3wLL+DiI6evNYU
	 NYNHqV+G7cUzF8DPLU4U6DO5znrmHdREzwAhf4sGzRbTVzSxSAA7lzRlJUCkohG1sNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCVd1KOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A341D606A6A2;
	Thu,  3 Dec 2026 03:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCVd1KOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1C11F0089C;
	Thu,  3 Dec 2026 03:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269749;
	bh=6V1sZDA5oPI9DSeaH7eWf3FFYdes/lHaRoGgKO5gsJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BCVd1KOFm4UtSbosIGoe+xZZ3B1JOllRsR+9jehjNYO2A6Fh7R/lJAJbssR/910Hf
	 a3S7sHlw6oDSyC9DcqPoiB+RG2xHnmuUTRI0vLfTH1bPOMakam8Gehy8z4o9ul3VQS
	 aT4Xme5SmvMcvTJ3UVmRszzV5hQ0BcTAAfOCw7r+FvvvZq8sfhRhmu+5rnFYppndqP
	 0aLqm008mGrCFShn+7pwbUQoXcCcJ43dSYi4tLdlA/8dLkMrmAG0BDjbczol9ESdD+
	 pYTsUkElZanlQN50fPnAr6WK6Xz4I4GTcngsnhw7nR3jn3+XaKTnuiUwsceddKb3Wf
	 hp5AxT0o32f8w==
From: Bjorn Andersson <andersson@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: Sort adreno_smmu_0 node by unit address
Date: Wed,  2 Dec 2026 21:48:38 -0600
Message-ID: <179626972590.564856.1611803740061353084.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111034756.3632469-1-shengchao.guo@oss.qualcomm.com>
References: <20261111034756.3632469-1-shengchao.guo@oss.qualcomm.com>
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


On Wed, 11 Nov 2026 11:47:56 +0800, Shawn Guo wrote:
> The adreno_smmu_0 node at 0x3da0000 was placed after ipcc0 at 0x9007000,
> breaking the unit address ordering of nodes under /soc.
> 
> Move it between syscon@1f60000 and remoteproc@4c00000.

Applied, thanks!

[1/1] arm64: dts: qcom: nord: Sort adreno_smmu_0 node by unit address
      commit: a58191ccc1cca3d68be82b2093054845da5e9c64

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
