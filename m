Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420425;
	b=OyoPkRc9/Dx51yMYMI/ZY2aikwzBSDvgIp5HxiATqO5kZRlXK31hx5YZeWNvGkJR9Yom
	 NW0D6V5wuW1VeozzXaDUTFOIgyzcECtrOIClwOfAGoXocKJphSQwAU/1XU5wDlHMoHzrl
	 dSNDjAR1o7SwPQayex+xbT1DedyoUoZlW5QhusBahDGd40Dsrxna8OQqVoHsqj9RbIf/V
	 nJTwiCcunkNTfq/JTr3hnvsrZrEA/hN9ruEFdaExV0jR1NmKNIzocY1N9fvvTZZ7OCvKU
	 PvTj4CX1+VNri4DX+99Scya6An35pAtaXq0xlZEnv2+d2R8RhBSZvjraqVGUGPM86Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SerV2p1uZUec8JU+Kb5gHKalkcu7E6oyVUpKA0ATIX0=;
	b=J/TQOTSCpelkO1jEEbR4LeF7/ticfoCHITO1nc7xq3SiCMZ1BCu3rzoPvw4f59jwXMMR
	 m8HOHMQgwJwWgQfjPQ4R6FcyM9nuYJAFF5HxWjn4LWlt9PAffROCGLsbXLrEFASdMIe9A
	 rTDcrF2VsXO76OOledNHWb7bE86rYs4Ebkz4BbBDtrpgWaqJRBNA+1Vc8Fxt0o1cMklro
	 8rCeuttvv1ahh68cslISEArfB35j032uRUgGBPecG1bfTnvEC2GSDRP25Qn4zzfRBxrRp
	 g9rX+LCzydGM1+Cx+HQrpxY1xhgdr+mt6c/9jmW6jfQ0F9jVifZKmwMojK/dAzEPGWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceS9cBFt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1B260A2617;
	Fri,  4 Dec 2026 21:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ceS9cBFt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F121F00A12;
	Fri,  4 Dec 2026 21:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420425;
	bh=SerV2p1uZUec8JU+Kb5gHKalkcu7E6oyVUpKA0ATIX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ceS9cBFteHc3jk6Yr4Rpm0RHcxi5ELHNwML4a/SAdwRpUujwnz2Vys+4kAkiXN1cM
	 VT8yv66C9cUsLuLdqQ84Eq4NE5M9dQvqxWCHeKjs+rNTvrqLrTXqFc+YDX32xSUOvn
	 Y7iN7LmE6DV3YGITO0bt39fFem7REYof8/EDfN5yn4LAPFQb+DCHVcHBH7wVcPymUk
	 0Y91HE8GMU3RU9mzZX0gk9xujqAHCl82yBFWSfbjHA6G/qefrzujqqaTChC4ivYgJq
	 Z2YNelunObRQpsXncI+65sL7tAUbYv+2n2tQwrCUqHWv5rsg+Jzt6bMn+LBX4lCCuQ
	 hi6/HQ0LsLrSw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Demeter Barna <me@fromdisposition.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Subject: Re: (subset) [PATCH 0/5] SM8350 GPU: memory bandwidth vote and speed bins
Date: Fri,  4 Dec 2026 15:39:48 -0600
Message-ID: <179642032011.1328189.16604047526040007146.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
References: <20261105-b4-sm8350-gpu-v1-0-a7175cdd6512@fromdisposition.org>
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


On Thu, 05 Nov 2026 13:29:59 +0000, Demeter Barna wrote:
> Two things are missing for the SM8350 GPU in mainline.
> 
> First, the GPU never votes for DDR bandwidth (patch 1). This fix stands
> alone and can be taken on its own.
> 
> Second, the GPU speed bins are not read, so every part runs up to
> 840 MHz: parts validated only up to 738 MHz run above their rating, and
> parts that support 900 MHz never get it (patches 2-5).
> 
> [...]

Applied, thanks!

[1/5] arm64: dts: qcom: sm8350: Vote the GPU memory bandwidth
      commit: 048a28a68999048482bb6834b61112592c472bfb

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
