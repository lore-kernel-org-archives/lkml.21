Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465312;
	b=GXfYhYJXFrb3BoJho3vesX0cXVyJ6bYwhzwwP3a1xmFnCW6Rs2zW6KbW5WoIPU9kp3o0
	 OjcadNteHkF/UZnCbThDbbaaJvsdEL88xnrMZn8OLmC4aAG1g3eSd44+v0RWmvVohGTWT
	 5/IxDUikP7tIcVMwp7OAaVQC6ZtdDQDFrgkbFosIoaAortzJmvLprbOQ1wYALPVC5h/Kf
	 N9bb0r5Zg5TDNKfaHiP7x3bp227N2uxDyvr3ArFEkG3Nfu3UPBdu9twG2MlB1WQELkfnm
	 mNAg0uo0ZCuKW41AjsIMMDgbulc7xnZ5n8bXe8H5CNHdmCgD1CUxDs8N4nm2fiMN07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465312;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=in+ybClQxCNfe6GGCou8XndhaDR8bT5o3FqeCrJ8zRg=;
	b=2Bvf4zH8b/vOaOQ3SUsX/4Iy5PNtlVaxkUcXIvJ8ORLhmE6cpTEIhf7alvENPubWN+kO
	 PYUam73bBvETomvfnJ+ck/peM4dqMsKQjIiTKRxW7gFoFh+Evl9Y0mEaRtt6wwyp1RrX/
	 GjMM8ROmCChgMC4IT3QORcYPokLSpyTT6gUxcJxD5RJGcBh8JHaO8dmm4qyzMMvdaA7py
	 IX3/bzDAC3w3xKElW6p7GU6JCdnGQ3+aBXTmagOgEpZgGWGz+L2F0tAO3iYXmwsXqcuAv
	 3ZJJeLgLANH/zxh68d5SyHIdJ/KoZreAsURc7kaeEkAvw44tVCbntUSe126/WJdxGFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXZd0Frz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D45606A31D;
	Wed, 16 Dec 2026 23:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXZd0Frz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75BE1F00936;
	Wed, 16 Dec 2026 23:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465312;
	bh=in+ybClQxCNfe6GGCou8XndhaDR8bT5o3FqeCrJ8zRg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=UXZd0Frz9/16zxCRjtFWAIqhVXgSd4yPeZ2xPVLpBR6eFqhPvZ9XUfs0r8xxb1UJG
	 GJ/FxrPpQvbNDPPMswwoHiF1Ou2ci/IuuCtHwtAFGcDPrsTnJf3MN2Fn3xhip54mll
	 A2LF2zuUzRWxqzF/qZc+gx8H+QOaM8uF1p3RQ26QRzQZ3lxHtpedY9zWxgp+NfnjLW
	 4+a1yJhh3DOzrymno7br0ayF0UHZohyT/N0J7Z3RMrKNV1rfkes8XdRH4mh+BPxBq+
	 dwjU3o5FTnqMc8y48rP7X36nJPr8pKAThWNTMF9Z3goXTdr0NfTOGLj678Hts76kIr
	 UzVTBWWaVDN6w==
Date: Wed, 16 Dec 2026 15:55:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "illusion.wang" <illusion.wang@nebula-matrix.com>
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 pabeni@redhat.com, edumazet@google.com, horms@kernel.org,
 linux-kernel@vger.kernel.org (open list)
Subject: Re: [PATCH v35 net-next 2/8] net/nebula-matrix: add common resource
 implementation
Message-ID: <20261216155511.38ca962e@kernel.org>
In-Reply-To: <20261119113530.32107-3-illusion.wang@nebula-matrix.com>
References: <20261119113530.32107-1-illusion.wang@nebula-matrix.com>
	<20261119113530.32107-3-illusion.wang@nebula-matrix.com>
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

On Thu, 19 Nov 2026 19:35:15 +0800 illusion.wang wrote:
>  struct nbl_hw_ops {
> +	/**

Please stop adding to the abstraction layers. You have one
implementation of these ops, just call the functions directly.
