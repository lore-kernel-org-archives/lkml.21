Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906841;
	b=srRK7dBSkbUMyt0xfwORbwmv0MDPm7ln4oFZDwlBTrWR5In4z7ZY8Hyx1SNmJbjv+eBm
	 z4NnDE3wQE92OBClyIH69hF7WaLe6PccA5Lv7IIJAbNqrf77yRbNfuTdFZiFUeuNr0B3u
	 j4FLiLSmo1UrrqjTG1uC5JRLvFAL4biYw9OcDQq5wQF9uZlcxKyT6vQJBY/3zQ1pO15bl
	 T02WMWeoSH6opnIiyW4YRtQy93CEMl9YWTayVykrOPO2qXfjlFAZuT1BwDuLd9X4V5CQF
	 mhFRS6w0Cgs9Hx4L6tKjxhl4iU0ASg+RVE+ua2gJwHn9SdcnYeSyGJvFtQk9JC3M2mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906841;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=T3MiZA1MbYSOaqRCsA6dLT3ZxQZ+6iun9yNd6FOEA+c=;
	b=BiepLUvmGTKpxsHJbSajCfk7q5u+hOwzpLQujOmKMOvbzRNPeqG88z1rXFTxXiWMEpec
	 mf/ZD9e6ZRY3UHLAKgRiw7GHdnngMo3oxBYspFBAJKByMIMLsSyhuQ1L9lO7hEEgGulqG
	 aC9jy0K4yvMF0a2kqXjzVBjJV6MQtSo2jPZlA26iaDGmvEcurfhx6pN40SuesRapWSUpN
	 L0HipBWMyXb6KH5rB+io37nU4wwqBl3iNyVXQzqPHDTvGWbTv7NmlH/dS1UEPaQX50JPB
	 T+PZYdFUnX8D4ReTCRWox/nmO9+nm7xewBUltWqPWTQH1dHUsEY1mf3JiiqoyXi8sAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="cjlW1F/0";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15601606A325;
	Thu, 10 Dec 2026 12:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15601606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=cjlW1F/0
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076ac431;
	Thu, 10 Dec 2026 20:47:15 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: fealnx: Fix potential use-after-free during removal
Date: Thu, 10 Dec 2026 20:47:14 +0800
Message-ID: <20261210124714.152409-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179440001109.2168702.9141461927909422219@kernel.org>
References: <20261111-e5624093d6-net-fealnx@mail.sdu.edu.cn> <179440001109.2168702.9141461927909422219@kernel.org>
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
X-HM-Tid: 0aa25ffe5ddc03a1kunmb91e34e89356c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0hKVhlNHhhKH0keSE1PQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=cjlW1F/0nj6uw3/3ww1aIMfQL8RZXKggsT+mYhReQJ1xd1hZe16RQYZvQdgP5IwskYrfLEWklDAe41q6TpH+XjzKUyEUUef0cPXgyXBp7vL63/NCohVemZRFfJaHG27a2kPPFvFFbafzIL2uAAx25QbsKYt6Ix1u0bXM//WFkX0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=T3MiZA1MbYSOaqRCsA6dLT3ZxQZ+6iun9yNd6FOEA+c=;
	h=date:mime-version:subject:message-id:from;

Hi,

Sorry, I don't have access to a fealnx card, so I haven't tested this
patch on hardware.

Thanks,
Guangshuo
