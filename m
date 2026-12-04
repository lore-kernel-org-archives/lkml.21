Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427429;
	b=Pvd+v+l9l54BYFW3bcvKlYh7gRMXZ//BoSFFIgje5FdlrlWmAlks0tBUihcwlT1+7v5f
	 16wsI5edtEz47BhzdfvIiu4OQ2+6cMesNZMPpdVaRXwAGLhT0enSqIhaZdiL0rW0zle3Y
	 YC+0w9YALjMuLbjBcp7tVTQNvvQQO1B6KO8CWQ/Kp8/u+LaA2kQlfzG0xHK0mjOB9TVe2
	 5HCYlziXhhRjfbWwvZrxbZGQ9RPjMcTCu3WVRT9NPMZvAH3Hl3II6oDHe4tcVzV3GEqQq
	 T/3DWolWz9mFwOAA5ao8ZXOKt+2ubbTv5VSk+0SjnkpqY5NX5IEgBq6qwxzgpx9mXfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ntpySXnL5HPcNLQKK0cmaf49CW75nGP/AxaFtRejBbw=;
	b=s3BzK80HMD8q+9bgnuDEoRR+exb8R44J/lEskeRECv7TxKryjayUAd+25lG1j7iwn2wU
	 hlIPqUJCfMeGW+lDvc2Uj5tCmvvGLRHybcEorYMQPy68r0WBnz4/P8O1Bqs+Md+oXihdu
	 FwKFVbGRB5U3vut5ZXNcHEh3VL2xXYZYahsuvEFsLzyEtxvnr9ntWtbOkV4qxMYM8XtDo
	 0UpWctyWenGiboZzIE41Y0EJIed40EpUCrSeMwQGrYj5uXmREjJBM3Tz2yYqur67tYF0U
	 ux3cqlbeY5zRzjlYTiEYaQ7Fy3642oyhALzP0zeGI4QsPSGTKg+fnpy0aIjaDIHWvKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX6FjhjN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B7F606C7AC;
	Fri,  4 Dec 2026 23:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX6FjhjN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1F21F00A13;
	Fri,  4 Dec 2026 23:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427429;
	bh=ntpySXnL5HPcNLQKK0cmaf49CW75nGP/AxaFtRejBbw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fX6FjhjN7r0hxsnyfUm6SFeTwtmmkBS+17UaOVGe+kAYWThiqSaW/yANixwoGHmWI
	 0/n3N+QbXdkX/A4mVTCgRVlOyGxl/wNCdhk5/EdP/XOeEiLpBwBwYemIhIKirQU41m
	 CaYvOtKrzUUQtZWe+RkZyyJCzZLzDm1HkTVcmGHY92RjzFXkWIYCdANxgz1OFvsH3B
	 mR+0quy/+G6s2tShGRIB2k17hqy4Ihc2tgqgttbqyBMe/DIBAF3lbi/UkijJlyN2aJ
	 dYHaa8C+ounDhThcM5QyUwUzM7XhHe3fKwgbRdMif5w7kzPGwjTJA/hrtEgbaE5Rza
	 9tQK850e+zx2A==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Shirong Zhao <shxzhaosr@163.com>
Cc: linux-arm-msm@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: pdr: stop on an empty domain page
Date: Fri,  4 Dec 2026 17:36:27 -0600
Message-ID: <179642739283.1649732.10851094697322744446.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118134627.677805-1-shxzhaosr@163.com>
References: <20261118134627.677805-1-shxzhaosr@163.com>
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


On Wed, 18 Nov 2026 13:46:27 +0800, Shirong Zhao wrote:
> pdr_locate_service() pages through the service registry by adding
> resp->domain_list_len to domains_read until it reaches
> resp->total_domains.  There is a clamp for a page that claims more
> domains than the reply contains, but nothing for an empty one.
> 
> If a reply carries domain_list_len == 0 while total_domains stays
> positive, domains_read never advances and the do-while re-issues the
> same request forever.  Both fields come from the service registry
> reply, so a faulty remote can trigger it.
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: pdr: stop on an empty domain page
      commit: 8ea745991f75bb387aa36f60d07f2e10889af636

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
