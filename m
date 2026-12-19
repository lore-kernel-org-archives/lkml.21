Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691666;
	b=GGdv6yulPpoPsJPBjnlU/IoILL//xXfcSajEqDqQKFTIG5rmJ3LHPZhODCM0ZKvulIUL
	 VaL8n5on0kwRV+0uJjTqfV6TrhGASbYcjLhTfpjOPxkIGAXHfA/2De6GzeGYS+I3RHcG4
	 iWXikrREhVfsk1/tRnKSOu35tCKimraJ7XBVT0ppL/q+wajDTcBCpPqVhQiiWYQIFnIQE
	 Az2jgjTMS91dTx5TCKHU9zTod8KP1ynoAWbntNU5JlGG76LivrIPCYrJJ7My3hiz9hJgh
	 X3MyXZRw7AwTbiRlm6r8azxpMYSONpYmlYUfcwunJ5qnf7FONW0kqcQS6PtrGuOFZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691666;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Of51ro3ojjF7nRAE+M735oRSJg2IkdV5HPDuSp+UFgI=;
	b=3MFw/qx2bwu99w9DESIUVaS7ObVVUXn3Sph+GJN6ORG0oZmk6ZuPaZKjl0v5ev1J3zJC
	 Z24eCldBgP6DJ8VInofwiA8PgxYK5EMmHUvqnB+bO5H26dQ/3F99e/bRFrjgi1/d2/fEM
	 md8XPjmPK6+5XhrBR3cchgJrbCyGyAna7cPPWI6xEKKXI4pY65iFUJjS1XpnC5k5kQkAg
	 sFhrDsydEDLJD3nZgPBT30WdC5f1vf1JMBK+mlGYZ5jTauIoUtIBoKdE6USUurpLbXHGv
	 Pv8A+J/VLuYoTNdI543RwoLlq4JPYhGUipDjriqcUeHiKxGTM3qyts/MQ6EgOHJKcpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSYRYM5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B53D606A32F;
	Sat, 19 Dec 2026 14:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSYRYM5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768541F000D9;
	Sat, 19 Dec 2026 14:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691665;
	bh=Of51ro3ojjF7nRAE+M735oRSJg2IkdV5HPDuSp+UFgI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MSYRYM5VImACzdOVh0VCCFbgfoY5fNq7Gnq928V4pHjNf1lor23knRO34XOS152bm
	 rKcPHTu5IT7M/RbLc3J4TSZLg0hsO+i6+QsVG/JrPbKASo+ki559P6biLdufYjDon4
	 NPkH4vdCxX199ifbtqVpaZKJdlMwYTg63iUZipAE28JOjl1dFXpI6Ge1PZlgUX9Ood
	 3E5E3jzfrgQhCZJcj/BvubU48rMr/R9cvdykCuijFaXQi6Ndkl6iM+9YFGl4UqsoGl
	 fJP2SLLH/sPQYofT/vX8i76mFM1k67RpeGdmv2fTQPoWAbVcggEzBlnsWYwxRfZRU3
	 jzIv6pkBMbpaw==
Date: Sat, 19 Dec 2026 06:47:44 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Potnuri Bharat Teja <bharat@chelsio.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, richardcochran@gmail.com,
 ayush.sawal@chelsio.com, willemdebruijn.kernel@gmail.com, horms@kernel.org,
 linux-kernel@vger.kernel.org, harshitha.vr@chelsio.com
Subject: Re: [PATCH net-next v7 00/15] cxgb4: Add T7 adapter support
Message-ID: <20261219064744.0828289b@kernel.org>
In-Reply-To: <20261219004042.1464496-1-bharat@chelsio.com>
References: <20261219004042.1464496-1-bharat@chelsio.com>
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

On Fri, 18 Dec 2026 19:40:27 -0500 Potnuri Bharat Teja wrote:
> This series adds support for Chelsio T7 adapters to the cxgb4 driver.

Sorry but net-next is closed already:
https://lore.kernel.org/all/20261218131216.75238d79@kernel.org/
-- 
pw-bot: defer
