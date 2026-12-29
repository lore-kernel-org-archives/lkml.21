Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508962;
	b=C5YW53feohZT5SuhXMs+/1mcF8ooyGrUvNu14HTFYikX8hznOwcHHPe1hf0CZJTJqj7s
	 Ldj8J6k9NJ2J736B27wRfkrdheTXg2sPmRAUtG+OrGYoFi/ZzLdv9Nqg/MNWMRb7m5zhs
	 +lVmrscM28Z4RQg8aEQ8eZTbGsjEGNuNPD9R/8GBcViAgg9hLG4wIe1K3TFGJ10SRP3/L
	 pMfhKU2J1jfvtO1lsLZ8akXNL6DhQPlCgVSd7g/3Wi9WAvu6ZnhLGUcgmfR8D2ZwY2Qp6
	 9fQLdf7TPT/nBZds1NFNEhiBjYJoKBgbko9IYiTyxw3oLRkpehaP33xUIDvjsTksfqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vAOjv+tVauKr/k+buIkA9oJjhaSVe9MMYBq+ajyZ7cU=;
	b=BfH2MJAr1NXfS7HzPj0ahwoetedr3Q1W5n9VL2h7IAqf8i/vDt+iyT9tpIGK4S9pq8qV
	 pLYtYSUwzIlLJvzBUCw3RSL5lTz4zWAaHWjvMHd0cge/Zlee8Gjh70UAGBqE3J45dhlQv
	 MOVAdwgZbK9IGyGYsC/MSRF0aDIEt3zd/V/Lpx68zeT2N3T16r66NA+tXLRywcqO+BdKz
	 pSKZ71kLZcXlCVrwc5ydgycHRnim75iGPDmt4EStJlWv3sPrrAIRM43GYR5rP2lvKwa/4
	 ubNygbIhp2pTdqUkktvNpYjc3uCf1yCaH4U8Tl/Lew1wkI/KNtmOa5iYMnPUGZb5oqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdAiQQJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD2A606A31F;
	Tue, 29 Dec 2026 01:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdAiQQJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9D91F000DA;
	Tue, 29 Dec 2026 01:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798508962;
	bh=vAOjv+tVauKr/k+buIkA9oJjhaSVe9MMYBq+ajyZ7cU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fdAiQQJkQ6g5mzp+NGN/AwrVau21blfEilqzYe9k7dLtIu/A14uukoY7TvSRnAayu
	 BCK+7O0erHEBBeTnQuFM4tNgO9tION+wgaVszRShD/cjGtv9x5RWbf8rrtn3Ib2kR/
	 Ls5cxorvvmOhEjjeUBVcIhtYJDitUj7G71IlO2bMe7KFxrscCKhhWANbNiFsLpRDtr
	 NKr8TpbyV6nHkwBQEXOorNAUutJPOJ2bGiGzmjFwKSh6ivO7EgTF5W6NG3LBjgF55R
	 XUMhUjD4B3nuGZ8s6vK4x6gVsPNN9Tj96Fwxpy2sfWKpA3AzzqJN/F9V/BZMqsX6uN
	 7PQWaCDNKz60A==
Date: Mon, 28 Dec 2026 17:49:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: javen <javen_xu@realsil.com.cn>
Cc: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@google.com>, <pabeni@redhat.com>,
 <horms@kernel.org>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net v3] r8169: use new Tx descriptor format for TSO on
 RTL8127A
Message-ID: <20261228174921.1cb36ef7@kernel.org>
In-Reply-To: <20261218033916.588-1-javen_xu@realsil.com.cn>
References: <20261218033916.588-1-javen_xu@realsil.com.cn>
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

On Fri, 18 Dec 2026 11:39:16 +0800 javen wrote:
> Running iperf3 with the legacy TX desc format caused heavy TCP
> retransmissions and abrupt system hangs/shutdowns under 10G load with
> ASPM enabled. Switching RTL8127 to the new TX desc format resolved
> the issue by setting MAC OCP register 0xeb58[1:0] to 0x02.
> 
> Also disable TSO in rtl8169_features_check() when gso_size exceeds
> TD_MSS_MAX so the 11-bit MSS field cannot overflow into the opts2 TSO
> flags.

Like sashiko says - you seem to be fixing two separate things in one
patch, please split
-- 
pw-bot: cr
