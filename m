Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029186;
	b=a0P26e4JB4bMx8rp9+1A2eCWm4D/KeJbJvth6YGGPMu28/t+89Lenvb7C5jEoEM+7Opl
	 L9beliP80Yf8Zpim9cPeNwcebZBNIGUPFIHf7H4+0ExUB+8uamOKCp5YH9+s9wbvfnnCX
	 /VrbxegcmJnFKBh1lpk8b73SMhkoiLp4wDhxGeX+UH2DfGwQ7hVqogkNhiiWrWaXd41q3
	 YhnXodiD6GJcWOgCDk02FVV78yqVRwvTtGJLzksdSbE3uFdI3OQy3VmgLlURCG2o5NQAv
	 dStT51x8WhVZMvL5qnwErSYD7ZHU/QP8bDCi1xmSmX+MgwAHZooCrZBAQy0sbMYqDHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029186;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2B1YGAc05Gkg4In0hlBRfJlYwFYTuyB7eQ8p6RzlzHs=;
	b=GxD+T1NuTU4J24TgMIdbQ2Q41VgWZQ+/0IdM7LdmGq2Dr2J7WRSRCUPfy6cnPkV4a/aJ
	 ZlfIjjICeuw9dfgVID2ZXuXPknb0aN+QsK8Aep1sgXFfKpKdj2vfUzM6yFczrBXkIfj+n
	 q2Ic7Kot1VwMHMMB/WET1JZWz3zFsMiiC7LSuZxcdIg9zTvfQxUR9efDOC8A9ugdXn7kK
	 ZsnY2cYgcUCh1teu7/r0VIJLinYglOuoWxj6vAnCMJZnkVF06OpPVJcnSY7iNnAlF5BEx
	 f0wEGVBQZfnbze4mQ3rCivP44zYsAv3EfidG192IcIR3+T2i1RmKgd5pAn13zeItjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmCQygIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D454606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lmCQygIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8C41F000DA;
	Wed, 23 Dec 2026 12:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029185;
	bh=2B1YGAc05Gkg4In0hlBRfJlYwFYTuyB7eQ8p6RzlzHs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lmCQygItMPbiv/nZticO962vMKpsvKR2tEpWNkdw1ofE7PHwLUS7F9Cvibdnd7tut
	 6ObvtS+eDHZ53f8tMSIBdkMLp6CcjCiDV5OZUrPXkt6QYERr9oJC9R+D+tePrIjZ7y
	 NnApSqifXKdeAMcAsj7m6kAYDthZFP18tJuTyu8kqkaY436RO+uO57bF3S+JfFh9Ba
	 BGc5AZkIztzieKwMTtMin/oLMhZmzaZ2Vds5uAorXeC2cNaXp+5ojO/A7di9UtRuh+
	 tgYh56TKH0IAZjhNvaxmZxMzl1fBZmkV93sEwvSzFu+pIZWn/v3g2JpASVnex1wZ8W
	 GHUShLai5dhlA==
Date: Wed, 23 Dec 2026 18:02:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, 
	chunfeng.yun@mediatek.com, vkoul@kernel.org, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, jie.qiu@mediatek.com, junzhi.zhao@mediatek.com, 
	neil.armstrong@linaro.org, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH v2] phy: mediatek: hdmi: Fix potential stale PLL provider
 on unbind
Message-ID: <ayu_QHX37fvT1UW9@debian>
References: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261126130622.4073620-1-202300460064@mail.sdu.edu.cn>

On Thu, Nov 26, 2026 at 09:06:22PM +0800, Tian Xuechen wrote:
> The HDMI PHY registers its PLL with devres but leaves the OF clock
> provider registered on unbind. Publish the PLL hardware through a
> managed provider so it is withdrawn before the PLL is unregistered.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்
