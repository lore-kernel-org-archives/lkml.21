Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906900;
	b=2Q+taMoj3r8cZw26kbElbGVzIUvrdsOc85nK2kiX47E94qYGFhCJXpKtVeYbK3J87iVE
	 SQvSIb5AdIjPV6iRic2hKobKV7UgvpL66T17Pmf02cSvaBNjFidimX5jLGA1H0wjmyYGN
	 EPGcIHiDNw4eF2U6o8sRe+Apif/OIy0bH658G5mXYx1J3av4YIYLOIF3GQTR5z/E6AtfK
	 +leAQCkfUKDBOyOsQ63LyxnFv8NWqvHqKxqcONINkOAj9JPTTyyJGFX0iFNhK2J6/uSzD
	 bA3fvG4uvu0kpkmfkziG/IGGbQ7W4GDaryYtaHAJirzr06+nTEZGKFvc9jNbs08J7RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906900;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=+Fk5VgLHuScb3Ph0iJi5NdCuUv7bKOoJMlTqjSPR3FI=;
	b=Fe2GBnK8EQekQ4q2AmiW/NxsTdc9r+NV4m4R8zpyogGsK1pVtYk/spiB5CKi4I5NtCEo
	 UTVjPEYwVgm/mc1jSy14JhGMC5STyiNwM3fG5cLkMDHNRfc7HwKS1jBI8LoIr6lBEhCUK
	 lAoN+VNW3yfCDMerKjmwo5bY3RoIWEp8fol5U2NOet3ZDnhYN6FpOuN5Tf1CMxXPXYDbV
	 7mMn5dnaKeUUVfXEtactLJROlMA75Lw0tRyWn22LJ1+TnaqguwvItL5yE7nMBZLUnhfhd
	 XL5qvbCRukjfnRKr7hKUGqP+jXDDegWWkK3Q9Xts67bl+nLTft/henAMFSNcjw/UFKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LWyYWyrx;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E22C606A31A;
	Thu, 10 Dec 2026 12:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E22C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LWyYWyrx
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076b2932;
	Thu, 10 Dec 2026 20:48:15 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: alex.austin@amd.com,
	andy.moreton@amd.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	alexanderduyck@fb.com,
	weiwan@google.com,
	hannes@stressinduktion.org,
	netdev@vger.kernel.org,
	linux-net-drivers@amd.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] sfc: falcon: Fix potential stale NAPI thread references on channel copy
Date: Thu, 10 Dec 2026 20:48:14 +0800
Message-ID: <20261210124815.180097-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179638999274.3305.9536286480057584493@kernel.org>
References: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn> <179638999274.3305.9536286480057584493@kernel.org>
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
X-HM-Tid: 0aa25fff495603a1kunm229994189362f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQ09OVk8fGElPTR1DHUNPHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=LWyYWyrxnFlt92y1+liU/7oeEEDNyT64lIrfEevcvvXoR2VKkuRPxWZ5oF+Y+evcvU0fsYCwxLgqRSWPvxXZ/WrHGJb1qeqAczG3j+MRn0LUpvmeTU3u/smHzGvFHrwbwqYwGRTX8xzDaCJn4cXnjiWb7AEJfZREDmtdn6IXrV4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=+Fk5VgLHuScb3Ph0iJi5NdCuUv7bKOoJMlTqjSPR3FI=;
	h=date:mime-version:subject:message-id:from;

Hi,

Sorry, I don't have access to a Falcon adapter, so I haven't tested
this patch on hardware.

Thanks,
Guangshuo
