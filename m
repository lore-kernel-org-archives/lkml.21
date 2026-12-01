Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104716;
	b=qMLMEww81AMyPCKsgU9S5KVCE0e/F8Y5uTVpTw67ddZVyBFxrse41XPdBpTvB1C9wKwe
	 w+HgtsWMNvK7Ogecf3BfUQuaZe1N5UQqWMibH0BVyFG4c/FG6Si4yyiY+KjICGux7mVFA
	 DlYVqjQEj/JNmLpXl08h/zhHHaHWNKHjaSyv1ijCdcceCCgEjcp/h2iz9IrEkpgnpSXDH
	 122a0o6eGJEjFZd005xEWNSQuZEST9LqQgS+JP6QcCi3JB8B5BmAquTRClxeg2X9q20bm
	 JnLCauQ2Ja6w8MdiWEKmSj6r/VvaMeuVmL8rL+WwbX/d+REQORCLBQNElO/GHWFHoow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104716;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V9wwRCTsk1FMOpty56Y/Bpxq3bIiEskj6e6bBkLbau8=;
	b=sSCKN+tpBZFntOpmP62+HTPWsmefd1jMz1Ig/v57yckkfrdsiXtEzmrJhhxymFY6NV39
	 uviNl6r4dtC/Q6RQvotLgCrH5vpKVju8o9pzvcomY0FxzrREhoG3z6P3KV0Hn4DSjk7XL
	 MXXjPZ69fjdUNNePb09TegTfbeWAU9/tjEynY+oc8HbSY3hpN/jNj+knQGPWpGjvVhzFW
	 BZydYC++MeAa9HTCQUx/MpIlG42s6bgJvQ5lMxEuVhcfljyCQPJqaGSAN+KjfiBk6rQeZ
	 1Yy6BxY/3hyoH1/KYKBj+xFQUyzOR/HWef4iO/QJnQAw8CZYYDmGExkI9PKzoz8lQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dalOgTrA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B52606A31A;
	Tue,  1 Dec 2026 05:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dalOgTrA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB631F000C1;
	Tue,  1 Dec 2026 05:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104716;
	bh=V9wwRCTsk1FMOpty56Y/Bpxq3bIiEskj6e6bBkLbau8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dalOgTrAf+8CAtpEq6nSmmRQi/ULetAKTrHVPggT/fBVKZ7w3FWvge+j3q71eQ4t3
	 C5S+yX38CsezkfFJpPkJdi8QTJVHO+pqdMI6OzrYE4xNJzSvtsFLz315ljZW9CyjGR
	 Qhf2q+uz2HTcKQAJ1FaL/YLpB2oeC+fPKpbwg1sM5Z70NyNCNBdowiWs+cQCGuUw7C
	 pPVxnS6QstcUkbpwMlQdo9UitVceOQyXmiRfkD3JVHBHu+tOdTlFsNHgkipOCKzJHw
	 391xvuRvTbAMVzOcohNzKoweA/pD827UUmBEeLYkZn974A6Mov4KDdMGcbjPHIZw/V
	 FmDxdq9nmANyA==
Date: Tue, 1 Dec 2026 06:58:33 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: mailbox: add Marvell MHU
Message-ID: <20261201-keen-fantastic-falcon-dee5fd@quoll>
References: <20261123125257.111219-1-paul.cercueil@bootlin.com>
 <20261123125257.111219-2-paul.cercueil@bootlin.com>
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
In-Reply-To: <20261123125257.111219-2-paul.cercueil@bootlin.com>

On Mon, Nov 23, 2026 at 01:52:56PM +0100, Paul Cercueil wrote:
> +properties:
> +  compatible:
> +    enum:
> +      - marvell,octeontx-mhu
> +      - marvell,octeontx2-mhu

Driver suggests these all three compatible, so why isn't this expressed? If
they are not compatible, this should be explained.

Best regards,
Krzysztof

