Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588510;
	b=T1ZzWFeLt6d4D9FWBd0AdUUOdGjXjNd2iTjm8YcCF1z3RT+zZwXxve6qWXinhA6efmoA
	 dSN/kzgqIxu3VchPEQxwf8PrS2u3gZqdY+Cgsdp1562haWeBj5N5tmNhYR6c6NHjYLo2Y
	 k5NRtjcdYbABkCqLoSuKcFnCUMqkp+k/zWIKV1b9TynEjWpmO2Kq7omCwLzfezHjltMXL
	 ceB7kdWRVGWP/RWulWNDe2gI/ICT9RQcJCeD8lT+oDK8RU6O4whcPbDd96+9Boxrtg/Zn
	 v7oMQvYpApmtu8UxdmZOKXIfnOVZQb6zCHM1pXwxepygbTkjSEa02MSbuNAh7n5Ezhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Bh/UOaj1IPz6uLw27o6DpY3SR2pONd9G21qdLKf0x7k=;
	b=grSCn7ZYqCCzqhLViS2VzKDF1llNU0A44W/Bdp1svIJISdxswtwaaUO+U39IiC7SBBjC
	 c+f0d1ZTD8VfqYVhTybbViM0ZWaDyEqcoj34biXyReZLWyE27PbNwBW9lbqfQXIQjYBqe
	 XTcVQYMCfdutkAs7KAE/boWMZnBdy/U3O9f72LeYghLNaUqPozyexbZsbs9RzkJPSV0ci
	 94dBqQEwzor+9RbiTF0ErxPXZIX3dqCD4FlwMehXTWkOwQnL9ppwawqymAbyuQ8bg5ZBC
	 uFEBIputaFlkW5PfxADBBY3SeTqVtpKlMzATKgAAvcg4XmH2jlSn4H26Mtbyz2BueKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGAFx51v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCC5606A31F;
	Tue, 29 Dec 2026 23:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGAFx51v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824531F000D9;
	Tue, 29 Dec 2026 23:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588509;
	bh=Bh/UOaj1IPz6uLw27o6DpY3SR2pONd9G21qdLKf0x7k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kGAFx51vQhcqJcURJNnAJ/e3PG71gzNiMc4X4y7DKxH+fqYKZ9zUVX9rnfdVFGfkp
	 oGvRWWO15eKXnI9vng5MTa0sqLXkb7pLqQ0HCKGn36HojVpcS88L5KUhXFmayWnw9m
	 FPOR5nguzy9DNXpkicQUTK29tWBo+CtSOf3SA3QNB2RrOpTYFXGqnXejvXogNDIFou
	 JG2yResZrSpZBl/RCq+z3VpgBPPxIO4fHnaIuLFo77BJSl7bqIgjRqdsOa+zl5oyMV
	 ZQKVHB8RJrusTM2r5njJcRX8HSN/o4Qf73Nk5L/bO6NjCffN1uK9YWVASGMd3hm8yg
	 NUJP4ggx555Dg==
Date: Tue, 29 Dec 2026 15:55:08 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI
 deletion in dpaa2_switch_probe()
Message-ID: <20261229155508.71539cb3@kernel.org>
In-Reply-To: <20261219225729.31587-1-davemadmaxxx@gmail.com>
References: <20261219225729.31587-1-davemadmaxxx@gmail.com>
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

On Sat, 19 Dec 2026 22:57:29 +0000 David Maximiliano Hermitte wrote:
> In dpaa2_switch_probe(), the loop variable 'i' is reused across the port
> probe loop, the NAPI setup loop, and the netdev registration loop, which
> breaks error-path cleanup in two ways:

Patch does not apply, please rebase & repost.
-- 
pw-bot: cr
