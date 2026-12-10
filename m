Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906925;
	b=sbn7ZBANevBij13mYOl195v4NERLLK3BrDajb4QzrjPyrF/M93vPKAkJvy0/qUl7pZU0
	 bS+Z0ysHZDjO15Q1/IWQMQngZHd8i04diecqUb3N7cK7HZLiD842Xkwi6+lZtzDGhumBX
	 VSev0408QaK2osn8oyBAOkxJnqXDiO+JrrUBUCN4i7gvPIvyHsOrN8koKjYwTO4uZbgkL
	 rZkpgklcF4vcFzWTa1xC+FM9oi7Jjy6ekEGV5t7J7YwyG/3NZSUUuiSKLfNwb3opoUnVy
	 1lOvNrIkntAxcfxL+h3aCRWxq7WNDXFE3TOTT/Fe1z6Nl0jQssFkCpjcsi3FwnNxLAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906925;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=tFQ2xMQcrlsc87IZZ/QT10+WzflqiRFCRib4GIcJKso=;
	b=QemwSuKYjp6QZ5wa9B93UkXhOkfLEqO8lOhxQZcrv334WHlUqSfl1Lq4djF8VWgbZzcJ
	 t0CVn04S78zLSZLuAT0PO9foqLT8+j8eRDc42KtBK8MMHrDf1XImEuUZm/r46422s5Xzp
	 HgEXqDbf4AmtzTGHlax84RP662fbaoMN7w0qLTmPWDPHOCz+Thpn5VkeD2PVH0+bQLujD
	 q1E5cLmisOVO0tLMjNMIUw9MJJtT1kn4RUwswur80YHHj4CYWG1qwyyCMd7wG+23kyx8h
	 T1mvOfInryNBx/RbEkrIVscbtSGsl73+sfBnIifaXo5fsAZxWD52prLwcopBPqGLqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MtZ0HeaH;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95108606A31A;
	Thu, 10 Dec 2026 12:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95108606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=MtZ0HeaH
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076b4139;
	Thu, 10 Dec 2026 20:48:40 +0800 (GMT+08:00)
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
Subject: Re: [PATCH net] igb: Fix potential I2C adapter leak on probe failure
Date: Thu, 10 Dec 2026 20:48:39 +0800
Message-ID: <20261210124839.180177-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179483892696.3291.3267390747514422182@kernel.org>
References: <20261116-c29ba55625-net-igb@mail.sdu.edu.cn> <179483892696.3291.3267390747514422182@kernel.org>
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
X-HM-Tid: 0aa25fffa86603a1kunm6b784e2693689
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSE1JVh5MGR5NSUNKHh4ZSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=MtZ0HeaH+uLCWT1rQzH9/CLYyauyskcOqU2G6f0DPJmPl1O0TSFYwo3aPwaAzxhai23oItV4D1KB/4+BYBpWGRvMZpsjpmMkON9YyahxDVXCLMWAwjebEVpN1BxebB9zaPI9qWzAd582tpeYBVQJVJFCWENZZpZgnN14uo1h/Do=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=tFQ2xMQcrlsc87IZZ/QT10+WzflqiRFCRib4GIcJKso=;
	h=date:mime-version:subject:message-id:from;

Hi,

Sorry, I don't have access to an igb adapter, so I haven't tested this
patch on hardware.

Thanks,
Guangshuo
