Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413361;
	b=vpU3Fe1TezQtsjf3HxGPVjP+aUDUPnI33zVkAx5GXKTEVZ5o3N6uVOHGT4Qx4RIWPOFA
	 Uz7QtlZoIAeJBrQ0JSY8bmPDE7v/vsH5sR5YYy/loMMIX3b2OfpN0hyEAnBJQbp9g2ipO
	 NpuBHsRDM2JCyJxQi4z3UVII6jGj4BPhTBMg+nps+bE4AWhtH/3dZ+L0Hm9/LpYLbyF4f
	 VxDjcZu1guM9otEjLOdVTFgrr0Jn4igrPc73TttZ5rZL3/kjnsKnu9MXOiKLgx4SB5Yts
	 wqcj9rbC5Yn3aXf1RJkdBPDjmV3eJta4CGtxmgVoulKP2P64Fue6sykoeMcbFJMHYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MMVkRDjf2RLt1RU4xGLzef+La7mwF8w9uUAb6aY3X9E=;
	b=4K60NkbGFbRstYKlDPMTiuesbUhmSuMOZFNS9nfJrcVofBUnRaHCQCCenQE2nwbRmcD2
	 FZmfMcynlhDX03/WxxSzDX+T4YmDWO/bAEh1eU6uOS/fQn7nLgiuXCVqemJ+wfZ4gSJoB
	 vcccAGKuT/GglBJvN+X/9NWCnZ4LFro8hN+1Bb38cvJs+gpNlPZrwFr3fBWRN03bGx7pE
	 kBcnIuQWb+e2RbTnxOEWrQUQQHuHs1AI332Z3s25NHePWrSVTzEATPrtNzVVY97botQuO
	 mKFRuiSysPsMBSRlJDsfh1ew7dZ3T1P8ADku62PY2zJrkNRxvoA7LXo9Tb9AqVor7Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDkHp57x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B2160A3813;
	Fri,  4 Dec 2026 19:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDkHp57x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842C01F00AD8;
	Fri,  4 Dec 2026 19:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413360;
	bh=MMVkRDjf2RLt1RU4xGLzef+La7mwF8w9uUAb6aY3X9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDkHp57xD+8UrgxovzsCNnrLzk3EyMavlH/MHuMVAXmKIsvFpCxrev6LRg9pB2Xjd
	 hfhWEc8B02e9zgodsKGGIvxNKoEiZLkpyKLnywrWiy5LzIzdCAlmFgbWWC6WdHcv0X
	 ptDfNoS/u8NS+a9I4so5Zs/Azzh7a1awq5J8k9aEXhhIk57cx2mf57eWODxuOc/i73
	 +04cVC2PPX7H/1R/UcnXohi1IyKh4KdpwEB7eu8TsfRmH7/aztY6GwHvB59EEMNlq+
	 /LtuKEkICLUkbnMU3kLeuhjn/X104Oi3k6LxsR0M+9LOD1uVCXYCF4PpIRbA8CZAye
	 TPktR684FuvVA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Michael McAllister <me@michaelmcallister.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Adam Skladowski <a39.skl@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Fix SM6115 MDSS register access during runtime resume
Date: Fri,  4 Dec 2026 13:42:15 -0600
Message-ID: <179641334366.1124094.17405318477473446125.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
References: <179305118390.93309.15055947565850813746.sm6115-mdss-ahb-v2-0@michaelmcallister.org>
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


On Mon, 26 Oct 2026 21:46:23 +0000, Michael McAllister wrote:
> This fixes garbled compressed scanout on my device (Moto G10, SM4250)
> after display power cycling. MDSS needs the DISPCC AHB clock before the
> DPU child resumes, so this adds it to the binding and shared SM6115 clock
> list. I tested this on 7.2.9 and power-cycled the display 20 times.
> 
> Changes in v2:
> - Remove blank lines between commit trailers.
> - Add the received review tags.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: display: msm: sm6115-mdss: Add missing AHB clock
      commit: 0079f4470dcc97b6698aa3d4c9a120011e8965ae
[2/2] arm64: dts: qcom: sm6115: Add missing MDSS AHB clock
      commit: 2f5435d556858431d887d1850df1b19a6944f8f5

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
