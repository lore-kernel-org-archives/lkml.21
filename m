Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796540264;
	b=PApGQscIzztArKkUGomyueWyRSp6PSjF0H9y6oCkjyZusjM0XzUEq+zY3oDbW9+IPMzb
	 SIem8c4o3ggcyHMAYnKx7lAqDBi5zE3KJgPBiqwt61cZJXi654nXQohE8Ou7CAFVYBlhp
	 EBv8r4GegO8S5OaA5NhppoHj/PbH+m29tdVPIG2unPUnsQ46VJBLmcK/HQbj98uoi+6A7
	 AunYklZb9gYPoLzcYBe8BzLgsJlWQJ4/46Uz2p5dEbAP6WZIRsG+mfr6dINcVVenqE6i6
	 KbEGWIrDpEfyjS7ikXBA5C/3fhCg1/Yt0EfiVcg6eqbebVr/yCsgjdSalXABr+cOnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EGurHfOf3loR0hF8AXpXAo9PCMC8DOXBcFnQwm8b0Rg=;
	b=V5XyeoDbb+CDpoUr+VF302GrHuyG4NKvJL3XCiIapZCX00P+ey2cSiq9+elZPYZWR7GL
	 glhwcvQqSvIFe1VczDejXA7X7QYGlby900JpZ6VYUcPfUAOenoWVba6UuLLQ5zl/EBoNk
	 jvijYI6un8WCCW0mgsumcrAWfee/3FaGmjB0fHJcUJCTWEylilNdarC7pxI0GiTmGSWq0
	 aFdFc1c8AhOKUQJO9/7zfNP4a797M4X9YvAU87jxUbvcF0gOTWZqIJH3isQQZP4KH9bk3
	 TM7b8/k69xwEhPHpv2jpM+/lvNN79PNDxoYoi6rJYiCBW+T+3e+dJBDFA7jTPKAcfaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhgOCFnz;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73A8606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 06:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhgOCFnz
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2644266c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 22:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540263; x=1797145063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EGurHfOf3loR0hF8AXpXAo9PCMC8DOXBcFnQwm8b0Rg=;
        b=JhgOCFnzXklrpiZXtA5qSmbJknWuE2f6oytok5Q1E4KfCpJuEe5p1IGYkc+wjJi9en
         eACYWOg0F94oOvrKQ1KJskk+mPlk6l1E6Fzorcnn88IL5O6k7K4vVhr6StIHFS7kp+Pe
         iLfm4LGwKChs/5nIBmcD8kYxXK4z0/iPw4zeyiEP2gLzpaB8As64m94jA4GxQYldB2+Z
         cGjAmieWyyXoGlj+O/ZyLlPMETxz2QbtwQQwuTeft+qD8vTIDTk+Maw30l/sL1WTrH4c
         ENqJEv0UPuxfzPG+z5krqcj65Bp5rzc8Tgh8fVCcTHzdTm249BE/nlTn4LZIthKDg2ad
         +lJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540263; x=1797145063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGurHfOf3loR0hF8AXpXAo9PCMC8DOXBcFnQwm8b0Rg=;
        b=KSQSIrkp0nIRLYz4B0Wvn7/pS/TFGhiF8HpKBL1INnAv/bfbBw/qcFj+ri6FW7Sho5
         WAInwOeyA5SPUOcNeIbFf19uZVnAWhmqLazeG+AP0CKOdzhL8G8I2DvyW+/mjIZa03X1
         lZZNhJ1KCBUZ9KO/uav0iGNl6xLpHT0492hBa1nGwWvTxd5u7iX1TSoB1Tao3/F/trG8
         /oc5CqKiGHpC14sX159rBnwQcq+XVLjCpoGMF5nmcfmP5XTGBxxuvbf8x5goxPtv46zE
         y0VzzqnU5YMOM2bZm2XV9HnK/Wc5C/rLCta8xrBsThmex/kuXr4AG+FeFGUDNFL+LLoG
         ZmBA==
X-Forwarded-Encrypted: i=1; AL+hErFWII+QfL7fX82Kltnb4ZCZ98noxmwbA29Qx0Xpux8quxUA3KSpZI5w0I8ypCWatypmBofvy/lVXNngScQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HzWRjMLBYijcguwOaQBQUi0T2c4A8FFUe+VDOjV5wakoghtDQ
	XObBbq2Xl89HKnzfp3Sd0P9+YC9o0I7nGwViovyZT00WOUZVvoOds/B6
X-Gm-Gg: AZFdTZeZovMlyW/bJd4e6biJZBsoti7p4CamsZ1zr0bRGZP4wVfNFoGWQqnyBbTX1eS
	U29TejuwlHVN+65OF0XQ5EpF1pTeM6G51QT/b7kRESencRsGky8D2IEzGqlxtJX116t/AxwS9If
	Xr2o6x6GwFGYTDqmxxbWCX++swDlGL4OPldEqQ88nKdeZ8ytrRg45/ddbbes1Q6GuzW4HueSA4N
	Oa+Rusi1UAQqLFzj+VIYFLGst9p915ba7yR0duiKMiAIwXdzOvwUscL2YzhIIKU4eN0sw+g5Glv
	HuPKy9RtHspJe7AOIuLKy2GzbfrnSRzCK9F6d4LKp3e8SuB5KNL0FBSxFibjhZm3zL/8f37qQgk
	PqzS7Yds3S5j3VDReW7q+lZkK0J/eXuO1kb6eLACUGJw0OykvIney7bBdulFI+CcWTUlNRUuxRq
	6uIxfyfNVTm0WomV5pOvXcVILgQ5Ojd36HqOwaoHfXZMumOhQH6jY0BRezEY1ei6tOy4cCWnysM
	ZSFaGI9nWGQ+L8n7rlrmNlEY8OS6j2Dx/N9pIBKpQuVjAOo8NE379ORFBocKkJKJaT0IFiXKO9k
	baESgwx4K478NRtieJAhEe//txAhG+zLMfmrgDOzR1NN43kQzyMmBKVtn9y8U+wKW3cVu85XdaE
	wZKuLDXKUuEUXEmxhY++UmP/AqSfNwadsSbkWW3L+TNBUMN2PaaU3r7rHmcRrn0bzP6zXQ2K/uX
	xZMw90FWapWWVhN0SbK7YQjQH62kE81jsI/giKsNHcKOVrb7MGcsgMC/QWWPEDJ6UWWmRqdM3FI
	cp4ntaOjvsxe9ukCovvtuTqSu3ZMGs/EQ2VwYoLMiRHR89tB1sgfms=
X-Received: by 2002:a05:701a:c9c1:10b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1b5d70ccb54mr6253106c88.6.1796540262675;
        Sat, 05 Dec 2026 22:57:42 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm24830242c88.0.2026.12.05.22.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 22:57:42 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Jeffin Philip <jeffinphilip14@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] RDMA/iwpm: fix the port-mapper request lifetime
Date: Sun,  6 Dec 2026 17:27:20 +1030
Message-Id: <20261206065723.147-1-danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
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

Patch 1 gives the request a single owner. Patch 2 records which reply
each request expects. Patch 3 uses that to keep the data inside the
request, so no stack address reaches a netlink callback. Patch 3 needs
the field patch 2 adds.

Only patch 1 is tagged for stable.

v1: https://lore.kernel.org/all/20261205144111.8366-1-danjwade95@gmail.com/
v2: document @nl_op, which kernel-doc warns about at W=1;
    new patch 3, which removes the stack pointer raised against
    v1 1/2.


Daniel Wade (3):
  RDMA/iwpm: fix use-after-free of the netlink request object
  RDMA/iwpm: reject a port-mapper reply meant for another request type
  RDMA/iwpm: keep the port-mapper request data inside the request

 drivers/infiniband/core/iwpm_msg.c  | 65 ++++++++++++++++++++---------
 drivers/infiniband/core/iwpm_util.c | 10 ++---
 drivers/infiniband/core/iwpm_util.h | 14 +++++--
 3 files changed, 62 insertions(+), 27 deletions(-)

