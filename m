Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367185;
	b=Nn5Thft4/f1EuOAKz71+kLbF3/xx+VE5GIju1XmE5NvTyKpnEuu05u18I8nkC1AEnd2C
	 KUzOjBMOlQPyanL1+VkqdE08282gzIORQE/U4VvdBbB8gf/pifrWCBeJTc1fLXTfhD5X6
	 hfIZwplWW0EhNpE0HBN578rIt0KkskO0aY3CyJeylJGKnUvSYatQb/pBIHjTQYCXJH/bm
	 Dp5FUQorQQyfmVsv0I05VAtt/h89E/LB7FtR5Kjt1nU9EMwLcgfScTqZDVz0WlSE9md+f
	 TmofH3uMCX8e6kIUGJVd0aBk5F6D/AS6dbvpDM7PAhJe09N68/kOhMDwi6V0PB16Z/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367185;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status;
	bh=RPRiJWDzUv/4V4G7QPsCYtKIdT/avYRtwH4OivJsfKI=;
	b=bih1BH9QD0DIE61tw0zN21Fkahm94wibjuLtGfiEu1Y5k+0ygAccPPXn9Z/3It6YEJya
	 u3JkC53tfXb0l4lk7hdQhiU3GCw9g87epuiOAQJ5sdYiW9HjcbqwSkOO8GQWNq7S35Mcu
	 O+PJ3sw4aerpimS0nsvJgv4lamYOQBfDZGI41jZYRhC4fXt6p0Dwd3Wt4BSZ/wQ53z+CK
	 hSGtUMadYAEcLhlaEfgY/xtNHrHJ8BYcwGtU/nQSdSaIxAOJfo3OV8KjcnNN1krQkGfYl
	 lSzxVjEMH+HTuwLIPCRgMMKPGXsfojyBWWb4xP7AzFpo15rrOX/4ZE1zFJS7tha27cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jmu.edu.cn;
	spf=pass smtp.mailfrom=jmu.edu.cn;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D073606A322;
	Fri,  4 Dec 2026 06:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D073606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jmu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jmu.edu.cn
Received: from Vostro-3710.lan (unknown [14.220.232.40])
	by smtp.qiye.163.com (Hmail) with ESMTP id 5716640ba;
	Fri, 4 Dec 2026 14:52:57 +0800 (GMT+08:00)
From: Chukun Pan <amadeus@jmu.edu.cn>
To: netdev-bot+sashiko@kernel.org
Cc: Frank.Sae@motor-comm.com,
	amadeus@jmu.edu.cn,
	andrew@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	hkallweit1@gmail.com,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH net-next v3 1/2] net: phy: motorcomm: add led_brightness_set for YT8521
Date: Fri,  4 Dec 2026 14:50:50 +0800
Message-Id: <20261204065050.1106590-1-amadeus@jmu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179612268917.3146.3443593330313080426@kernel.org>
References: <179612268917.3146.3443593330313080426@kernel.org>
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
X-HM-Tid: 0aa23fd3d8a903a2kunm693b678f331b1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGhpJVk5JQ0NIGEhMGU4aT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKT1VJSUtVSUhJVU9LWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG

Hi,

> [Severity: High]
> Is the MDIO bus lock held on this path? ytphy_read_ext() and
> ytphy_write_ext() are both documented with:
>
>  * NOTE:The caller must have taken the MDIO bus lock.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. The
> existing LED hw_control callbacks also access the extended registers
> without the MDIO bus lock.

Actual testing shows that MDIO bus lock is not needed here.
During testing, this error was only triggered when the
LED0/LED1/LED2_CFG registers were written simultaneously.
The current code only writes to one register at a time.
