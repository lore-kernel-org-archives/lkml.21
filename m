Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906664;
	b=NBJimJL+RlFiv5iETMUzx+bujX5MXu49rRR+sJdXrIdviTD08h69gpJUt5KLewME0NP3
	 QSv9PK3sn0TN9DYjCKGIDu1jbtpPyXWw5iA+dpMNNG/pUjgEw1CazHT70PThUsTek+cOA
	 MARSPB0aM9Znp+tsq6ma2vb7icD+sNIL1E6T+zgeLKVTqesrDWroschMnYQ+Hv1tLr1uk
	 ke8LbOW6JGTnh4khsyEn0L7JB1bffBtzmeOLEE/ShLpCCi5jIy9B46nDwmUvrbg8hz4q5
	 48cq+xqt6t/gXUpNRZXiCtquI7I7zeKpNAX0/UytdA6DlFqihHphRsJVjnHoA/5LczA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906664;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=I49CeinRHXUKtYQTSwVGHvzcpEzKbIzJBml2Dqz5avE=;
	b=PDYLPYquMQi9wX0xG4lX30oWVtVGXSuGZHb+HywTSKwDY58R2DHhvoODL9BJeJG/ZKGp
	 eQbIFRXzl5izoAg8gOx+p66IREhi76uL5cEHDVyUWubx2M+8y4t10JBOrtEtCtHfRlS0l
	 YeL+Hs1Q3DZJa+vaRofR2qbAhN0ZicEIEZXRNj/nrgpHt3w7C9v69CuidP+BXDeqpvW7M
	 0v8ocRq14l6dIi9fc/zKhIugI3KVdqE82lxqh8fYmD2fZIJrItMeLqB1fa2knqOau9bJQ
	 Hf8j664wOb5FX/tIHqCdQpe6XeElgCsNyuMhofsOB8+gf+sa6rDlJodidVWrNMvSNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yaqz5cor;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37517606A31A;
	Thu, 10 Dec 2026 12:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37517606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yaqz5cor
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70769afd5;
	Thu, 10 Dec 2026 20:44:19 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] iavf: Fix potential QoS capabilities leak on removal
Date: Thu, 10 Dec 2026 20:44:18 +0800
Message-ID: <20261210124418.150360-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179457981690.2168702.12614327056128514312@kernel.org>
References: <20261113-4e14e563a1-net-iavf@mail.sdu.edu.cn> <179457981690.2168702.12614327056128514312@kernel.org>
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
X-HM-Tid: 0aa25ffbac9603a1kunm9073c214932d1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS0hJVktMT0oYTh4fT0hIGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=Yaqz5cordwmGUtgLdiZO7dY7v8jvd4p/0wGFc0HhTvcutARiNw3/HYEt/zsFClH2jYvWBn+KJlt1l1cWkt6sw9jpxdX8sgiyoBxdrSxREI8CaruJXJwZhZbhBSuEtA5g/jYHQKCOV6FhUHHrMfvQhId7vauNMaIAemPLbouS0x0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=I49CeinRHXUKtYQTSwVGHvzcpEzKbIzJBml2Dqz5avE=;
	h=date:mime-version:subject:message-id:from;

Hi,

Sorry, I don't have access to an iavf setup, so I haven't tested this
patch on hardware.

Thanks,
Guangshuo
