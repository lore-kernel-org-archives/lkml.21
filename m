Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696116;
	b=FT+kaa47siyGpkiQPprid/F6ueVej91v36UKP9Y9puGEeKPBuiptAzy14ty5SgMsEjWE
	 f/ccPIfkVWG/hnU7OPvGBbKmR8rVIgQ/1WY3yElGXmboBkIUeuTcFVXWEGeo8EPQ4RMzn
	 T0qGm7Rw7sKHBXMZiLBqFCTXr2i/SQ0az6Ft57TvUla4p5NoalltGsT5Zo2RrEBR3idtm
	 6PTEASmEdjFHHVk3Yxvz/mR0g/p2OdGDpEEfJ1KszB5n3S/mZnEcT3aaf+vIbtj+imJZR
	 OjNPTug2igNN0gRU+fFv/Hhv69sFMEsHvsEwQIEFxVePnJeIu3KkWFLPVS7NnbIgY8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	b=jqlII7WeoHLzNL8KXzwjsRB/X5yO4XTjvucvs167MPiYZo4InXK2ES7Rg2S+bFXR4P9n
	 ziCyEVKil2+x7qci5bH73GTyWoA4AcYlTzrta4c1lPcZlFdtXFYNzyOxvfghWCM6K0JyY
	 C9XmKK73RiGIa/sB2Zjrz+OE4wXnmy2kKTnwGYSXOdK20Ix6bPal1f0fAvXAKaB8Xl76W
	 V0p28MZam/phHPKTdkDK8LmvziBMoilTIrsIdwTsAcJOFKkbFa7lv1xrVo4OMHAnMVgEt
	 ygqbtSXhbyLqIdGJPTOfGq7cWAsYdAbJtoeE7tJl7KGJB8JB1/AdW5i0ZySvM4ME4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf3jy9nY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D250F606A684;
	Sat, 19 Dec 2026 16:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hf3jy9nY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43DB01F000DC;
	Sat, 19 Dec 2026 16:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696116;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hf3jy9nY+q+mgH/QEdG0j7KdIGBoRIKZZYV1+0hLNqkW6nFVj4ZSBP6yBUUIqEVsp
	 SheXs0lEeNHpXeue04mLt0J41UsmTnRCrTbSbjfRupanWYjw2VQkM47N9SfC0VaeoR
	 WNuBolGBSRexQOx2MFn8UgtqfuVn2of3xIDPCP4gRApb+aQQnt6Yt2vjKr1lyRHnmj
	 af9oB+hr9ocReawhjjCjbO4Motpvt12415yIcSGkBT8CAmMSZvencHfh1CfwodfLDx
	 eUNRMb37jKSlyLtkJtgneuay+ct0kcO6Qp5v+qEffKa5I+kQ8cTljPUNhTWycvjv+M
	 VOMOJvxuf+p5Q==
From: Sasha Levin <sashal@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/msm: clean up GPU devfreq when msm_drm_init() fails
Date: Sat, 19 Dec 2026 11:01:54 -0500
Message-ID: <20261219160154.4153197-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209021204.3741704-1-sashal@kernel.org>
References: <20261209021204.3741704-1-sashal@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Ping?

-- 
Thanks,
Sasha
