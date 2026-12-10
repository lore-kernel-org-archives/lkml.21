Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906771;
	b=T2CtXIFKhaxHpz1LAsq83AiFR7pyjeufDceWJCd0691u+PUt0is1a3KI3vdLv+XW3sLD
	 KttUgTPMTeHb7VBz4l0tmKWe1TavBJaANerpMqUJ396Zpkwkbm2/IzDsm1GEGjVyL+kc0
	 90u7qOl8sZ4rOwq2j+vQt5HnO02+Z9NO1Fc2UY7ndOrd7tL/H9r9CDnzIN78I+f5suv9u
	 AeIppSBEyAy6ZcHAGweZq86anJP8ck50l6Kh6iRXGPOjbSkBGuNqS5y/f4Nf3nPz7yZRZ
	 7a3QjpHV81pOPpeYb10lAGiLc+IjUtXlBPewtoLxFjkeyBGjXkNiu/0JIiXzYY2k8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906771;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=Eg7sNRv2Ry1CGYMrbcTTSifuT5UcnZTWXcfszRk5cd4=;
	b=hVzBNRKzb9eEjOzcwmMJHtNExtPanNDvYSYhORWKItdYHPNWZCAljrvUQkwCzeGidlKV
	 hbat1OR3RFRxqG0qV20n6RwiBSHGQfhqbIrTXc2s1qWkMEVq5X3OFE6lvaK35RPW5TcJ3
	 15cDMy3Cq5GVTFtV0t62teJJYTPMpBHHyWRysU2kH/KkUZJNBWhwM9RrZPoQv5bKtv/mr
	 +YHlJz5Gw2vh0FWPntk9VFfFkEm+VQjEQO0KMu5sbHU5Rr0bdA9ckW70pqXMMxgurVgIX
	 PujNlaZDsj079Bu+zEe9k5hnIL0nD9SQVkcdO2dHK/yMi0IWtjA6dqxgJg8GC15Vtdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="ZvFO/YZg";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4280606A31D;
	Thu, 10 Dec 2026 12:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4280606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ZvFO/YZg
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a6992;
	Thu, 10 Dec 2026 20:46:06 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: boon.khai.ng@altera.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	michal.simek@amd.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net 0/2] net: Keep MDIO resources until netdev removal completes
Date: Thu, 10 Dec 2026 20:46:05 +0800
Message-ID: <20261210124605.151740-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179492685179.3291.7664135046736995469@kernel.org>
References: <20261117-571e631490-net-0@mail.sdu.edu.cn> <179492685179.3291.7664135046736995469@kernel.org>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa25ffd519b03a1kunm81904ac993476
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQx9LVklJHRhDHRlISU9NHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=ZvFO/YZggv1X5rn87zzfcdsHQ+wZz3txrYY+EozrMkCb0FXFwtkM4GF1s+Qt0/JSq83yOeQe+MYwidZff094D6MjcYTOVpZiaDSEPaLXh3KtMCCgCmF7xcf/ChYodydw4cBFI4HEZ0NlfpXNiBxgxOO0hVPI6BehPEJWz3mCYlM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Eg7sNRv2Ry1CGYMrbcTTSifuT5UcnZTWXcfszRk5cd4=;
	h=date:mime-version:subject:message-id:from;

Hi,

Sorry, I don't have the Altera or EmacLite hardware here. I haven't
tested either patch on a board.

Thanks,
Guangshuo
