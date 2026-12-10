Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906991;
	b=oW8TP+8QlgiMZYdZsO8YiaUUdM5Aekd/h1wY4TRVIwArjcUqYgWZmMb4PcuMJYCotdyN
	 o24wz8MQpCTgCs4J+TBI1z+okWguYsW/qn8vYtYW65LmZ64u9CmTgHA5qlYS64vBhh9WB
	 cA95KCqphAVc5H/PKE2wtNevIXsayBrsqZq2RfnVh24D25BGriwqJiLwuDa0wu9q1B45v
	 i8C9gEmDeFDhapslGvf+552U+7VE8N4eas9m5z4XLCM5VECTBuj38RqdAnJE5zffNPMUo
	 cHgLa1ZWcs1Us/RNIuWt0iW8wZ1d2caxQsc5JRKNTOlrbu3CaZwdjAN/7vYrRNaURdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906991;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=pVMuH2YL+No4AdVH01hvErkn0/wVKxognAqHdqMaOCQ=;
	b=Kq5P6PSncUPpNe2bZnsRKmnv0kgIAbuC08m2AlDDGLdUAgXeIBPYzNNxnDaceRfAmAhk
	 ll0MV63sRzUjavemVP4KzAp8FFgNNlbxeUTxPsN96l+d/t8daajLn8y43EFsRZQOJMlap
	 6jqTDsbH79ilqaptYc401MP7N+Noe7X/4hVmzIMk+hdFu9CqtzwgkrJ8P143mHFn6uFcQ
	 QJVqBZ9eYzU/B+qSE7S9LJBKzy0YS408NWpGVhiJ6Svy2NyhgjzXcMpZBAQJgQWIsB2xA
	 BAB4QF0++93jm6nFbqrwXaDev5/2YNa/Tr88NjKyePnl+ypxihvLm+tf9CqafIUUlvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=B9dbI3yf;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8189606A31D;
	Thu, 10 Dec 2026 12:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8189606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=B9dbI3yf
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076b93ed;
	Thu, 10 Dec 2026 20:49:46 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: rkannoth@marvell.com
Cc: sgoutham@marvell.com,
	gakula@marvell.com,
	sbhatta@marvell.com,
	bbhushan2@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-pf: Fix potential SQ buffer leaks on allocation failure
Date: Thu, 10 Dec 2026 20:49:45 +0800
Message-ID: <20261210124945.180584-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axZKcF28vTqIr31m@rkannoth-OptiPlex-7090>
References: <20261204130235.2418526-1-liguangshuo@mail.sdu.edu.cn> <axZKcF28vTqIr31m@rkannoth-OptiPlex-7090>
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
X-HM-Tid: 0aa26000aa9c03a1kunm53c89c33937a0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGRlNVh8ZHRpPSkoeGkhJS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=B9dbI3yfJMe0IZiqRb5pmpkszqSmzQc6VbDCdAWc1Id1SSWPotFJeRNT8PqcoeRufeRsNTiOE0mj/iKX5cSrJWybAYGKWNqlT/jYBLtFD0gR2GsTXkHe6j8MS9wg2zN4Etnm5/OpYri1reOoaPrco12raAXnghp8zPdExO2u2kY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=pVMuH2YL+No4AdVH01hvErkn0/wVKxognAqHdqMaOCQ=;
	h=date:mime-version:subject:message-id:from;

Hi Ratheesh,

> We need to handle this at "fail:" label, right ? (for allocated ones).

The two allocation failures in the SQB loop jump to err_mem, so
moving the cleanup to fail alone would miss them. The existing jumps
to fail are all before that loop.

Do you mean to send the allocation failures through a common unwind
path, freeing only the SQBs and arrays allocated so far before the
pool teardown? If so, I'll rework it that way for v2.

Sorry, I don't have OcteonTX2 hardware to test this on.

Thanks,
Guangshuo
