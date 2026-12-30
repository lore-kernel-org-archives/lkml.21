Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595962;
	b=tkydyH7aDXapUuyfqOIk06NnDjPQ8r0UrAgpoFlHBsIMqHEyp4SL9puStj0g4uD1dm3m
	 lI2b6e+kLAsPFBfO7ipw7+gecK44zX7mexLGM96BAonBApgSsNGhuL4xJ3QWl0+S/ioQL
	 0uZRH+M0I72GR5zDdu4u1xs1a97oDVUCFm195hyiZUX+T1BOABRBdCB02Jr047DbSgtJW
	 Pj90nvzfYQUcOlsq7XHolK3tF/Rxjq79/UwBWQaDJ+e+gffcSUxF9gP7xgdMQsI6oVZes
	 UNvJw3jAbnEBZxI8mpCI1tQMfiryhBp1iEjt+eTEllsT5AT8Yu7SVnCNsGLVMa7tTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PCPU41y2aSN+SzctI/uvSV6AaWbq1JuvgGL5osf2Pto=;
	b=qVKGIGJhiGpJb9g5bJtEPoY38lqqmPFCfisZfkI/Lh15Jl/aCSr3I5uKPLpIh9Kxyn7b
	 Jx8pxZGZOddWWSdZ6YmhT6BGzh1yxwVE1SpKO80QLIWFnGtl93YseljLvZJN2SENScXT7
	 KLCI1nmXP39kLqmxqiIj7ejet635C9DiYAXj4ylY14lV5pRhDKLsuuWdVaowICjkGhI8x
	 B2O6CMT5gBXO1qFeH+6Zcx/n4DqFlA4ECqvvTdP+sLyr+Lp4RoicHTRnEAM15zP61LEmT
	 l7hbdf/z8LCZ0WVeR/djaU8bmasHpZV8oeQkxktDeTbPuznKybGlEffXDtzWX0UTXMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSaWDnA0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC91606A31F;
	Wed, 30 Dec 2026 01:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSaWDnA0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8CE1F000DA;
	Wed, 30 Dec 2026 01:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595961;
	bh=PCPU41y2aSN+SzctI/uvSV6AaWbq1JuvgGL5osf2Pto=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aSaWDnA0PtFa009Rkvysiuip9CRL9cfbSwCurak7PsP4SsnOko4E690OBuFKiWYry
	 UBhVnqZfFpM3yZfF3l+VtBIjnaHZ3+3j3CR52UuepzBdksq8rSstjL3E+PB98Wcnk9
	 HcZRwhubA8Y1pUKdXaIeI3l6CZTD2wnhl20u4h7eklj788EO9CfV8T+bFz7fTGI6Uq
	 DhPCYwQA31B0SDTjNEZ8diS1K3PD3slpC+m0+/om2zqUTi/qZJMytWGFaFVmWnIC4i
	 LZKvzAPlwioFGqafU4AJndYHe4RQ/N1r0e4H9j7wOKu2xUtQGlheJ+Be7xMoyefTbP
	 GUUIw7a4Pmw2A==
Date: Tue, 29 Dec 2026 17:59:20 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen
 <tung.quang.nguyen@est.tech>, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] tipc: order bearer initialization before b->up
 publication
Message-ID: <20261229175920.50d3f795@kernel.org>
In-Reply-To: <179790806013.1290947.9229574274759559325@otcaix.iscas.ac.cn>
References: <179782992660.3852368.13184417298145808980@otcaix.iscas.ac.cn>
	<DU0P189MB2369D0407FA3E06AE8758C26C6592@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
	<179790806013.1290947.9229574274759559325@otcaix.iscas.ac.cn>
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

On Tue, 22 Dec 2026 02:54:20 +0000 Yang Wang wrote:
> tipc_enable_bearer() initializes the bearer fields and publishes b->up
> with test_and_set_bit_lock(), which provides acquire ordering rather
> than release ordering. On weakly ordered architectures, a concurrent
> reader checking b->up can observe the bit set before seeing the
> initialized bearer fields.

Please address the AI review comments and make sure you do _not_
send v3 in the same thread, start a new thread. I almost missed
this patch :S
