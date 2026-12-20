Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734068;
	b=RoZxJVFtWrRkpLaacFUS+it5mTSEjWHEIG0+K7aY6alqa838zZpYjR1y6nOf9Ct4lmQi
	 ZD+T4ojb6zsH5SC02ubsHbYot0/PmewEqY4rvwuErrthiyTrKCHoMRR3qAlWksjkPp3z4
	 j/2dItMBAqP2fjLSKUvhV9grsZxGjOFQEWYHHH8yQ5YhxiP0NARYzZInu8UT77iFT95am
	 lQqRE+n6Rf22hsnMXuC/DfsvZDDz7y4iAVLRNZkn8k+9CsX/phIu6MN54xb5vITsG3Z6i
	 j9CIEqlXhVxH2wmNq0K7agCiFcPmbpGqiArz6/tKMrPJkVOEL8eUNARNPHnFxEYP2Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734068;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3oC+XGlxFjeMEI8sxj1pGSuyTMfHIuBHpfAN1H+Pr8w=;
	b=Y61gXdlgkuzseMQURyXzRNs7I8jAH+7eJsFzF/uQhT/7YaTZw5SweTw0AOaudn84F5pj
	 uOU85DdqFCvVH385blpxXY1t9Spxd0DyM6NnbxY/FgslKQnWFfhGAB3X+mEAjTNatojZJ
	 MEv/QM8tG1ZmbHVjyNrHby1XbdfwjCCrJwItBNcBFEgeiWsv2PGt5V5MlhPRaO3G9HdbW
	 b5knOEWeZp7SXCy/c98M0FbwD3Y22fUjyye6sE6z4aclq41Po64TlV0MHNU9pw3kSZ7RI
	 fjVO/N9MF+ctszsk4zYH2WxEWYppH2Q09UzQt1BMaa7D4vbxJrBObEYaq4g9/7MmmfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vr/dmJto";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4F5606A31A;
	Sun, 20 Dec 2026 02:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr/dmJto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DABF1F000D9;
	Sun, 20 Dec 2026 02:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797734067;
	bh=3oC+XGlxFjeMEI8sxj1pGSuyTMfHIuBHpfAN1H+Pr8w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Vr/dmJtoSzmaGw/QFYrhHvdaCPws437PP/dkreVE2njE7SG1tN3inz3hjtue6s/LZ
	 dop/1umcNG44KUKHHQOn4eaAuhUkldZZ5CwnOBERnbE3TJrIlQURKawjm7utFrap99
	 49ytonUoWBJaG+y+RFTAQazedqbRfk4GAxqgW6MOAYLo1GJxYC/8AIFS5I8Xp6id+s
	 HX0DNROKN4UH2ryb9DgLZBMIxzyG3hsvzn776IwuRFd0uc8JKyeNK2JrERJNU6Cpia
	 NJCPBMoAd25LTF78Q5FeQSuVqni0uw1xGR0GhgmGeQGTrsiaMNa9qkLLtyfBi7Pbmh
	 mVh9+U4zTFe2g==
Date: Sat, 19 Dec 2026 18:34:26 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "illusion.wang" <illusion.wang@nebula-matrix.com>
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org (open list)
Subject: Re: [PATCH v36 net-next 0/8] nbl driver for Nebulamatrix NICs
Message-ID: <20261219183426.3f2f75ac@kernel.org>
In-Reply-To: <20261218010807.4605-1-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-1-illusion.wang@nebula-matrix.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 09:07:55 +0800 illusion.wang wrote:
> This series continues and refines the previous v28 NBL NIC driver patch
> set for Nebula-matrix m18110/m18000 (SNIC s1000) Ethernet adapters.

I'll find the time to look at the code during the merge window but
since we can't apply a new driver right now let's drop this from
patchwork already:

pw-bot: defer
