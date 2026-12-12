Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065328;
	b=FqdCPe144qF/po+a+5ZzIWIf/sfeS8QIp3mZCJXbg3+e4qQaki1ZJA7zrEe1zbADUZze
	 GET8bs+rjGkEbF22Dkk3y7TOAsjQR7sHO0F44b4fkcWPxSD+vDjZEonbH4DnVSiaYAQYl
	 dETKw4pIJZz0Fa32SToO6j+pdEYu7Zza/rCanlmnEEoTfYAg8i6suslWI98xC73oEB/Wf
	 qO7NdQFwchpYQUc96Lg+5L6IimsTIdZcr2/IsfQ1+10Kx47nRAjCT4wjdgdrweHNOpVEA
	 YqhCKj4j2XTCJt+nTcSTpNHeHzRwrLuoxXFfXfKQoz8NRPp5hCSn0CMD7NXRI7SEC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065328;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=xAGPX3xNHvoCqi7dlcEYIdI3cybT0awHheoFjGJhA58=;
	b=xNN1KZxarZcpSFonEbqomP9UY8w+i+2FBc2WqelS+zV2jMglSHOGuRxbhJdk+W2129QH
	 w/6FTpXxyo/DCDaCyvmdE+4XLugZz5BpPP+kugLVSsBKejuWH9X2cHF5tcqlshCftIOlU
	 CIoHhbreHrMZ1QNiSjZDw1NZdJeON2UbSqrxDqPEBN4yXOvpkFImSXJL31x7OYIUAcKat
	 lu9S4GBRDbiRXb34I+j02hGxLoILjzshaUtbUzBWZKy7A5SHc1R6EO0IsC22FuLInHQ5P
	 YRXxsygv7CfqnzzmqjFSKE6Eq8tPusQqirL1if91Agzuz6pUEAt+7tXBv3ozS7J81oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QfU9QZNa;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AC8606A31D;
	Sat, 12 Dec 2026 08:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QfU9QZNa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=xA
	GPX3xNHvoCqi7dlcEYIdI3cybT0awHheoFjGJhA58=; b=QfU9QZNaMccV7p9dje
	8dxJktVEb552fGDrI7JOm6C+TMzeCqz17RVHcY1ENJp4DVcn0dN5le06zsUJwbQx
	6Dn7AtjN3jLbH36KqJHbe8jIpaTpWl7RBwpMsF6vZdcn+EYiWm/xix0qr2HtRriH
	35RPfT1ptutHaWoEDxmyjRklU=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3fydRCh1rtSLsOA--.55376S2;
	Sat, 12 Dec 2026 16:48:18 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: slip: require CAP_NET_ADMIN for SIOCSKEEPALIVE and SIOCSOUTFILL
Date: Sat, 12 Dec 2026 16:48:17 +0800
Message-ID: <20261212084817.58897-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179704364203.3307.15513333354931904950@kernel.org>
References: <179704364203.3307.15513333354931904950@kernel.org>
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
X-CM-TRANSID:_____wD3fydRCh1rtSLsOA--.55376S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKr15Zr1UXryxGw1fuFyUZFb_yoWfXFc_Ar
	s8Wa43JrW8JF47Aa9rGF42vrZrJFy7Zr1rA34kXFsIk3s3A3s5uan5XFyj93WkAFWIvFWD
	tFs0qwnIgw1I9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Dl1PUUUUU==
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RK4CWsdClJT7gAA3d

On Sat, Dec 12, 2026 at 02:47:22AM +0000, netdev-bot+sinfo@kernel.org wrote:
> This series looks like a fix, but its commit messages seem to be
> missing some information:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Hi,

This issue was discovered by LLM-assisted static analysis checking for
missing permission/capability checks on netdev private ioctls, followed
by manual code inspection.

As noted in the commit message, it was verified in QEMU (x86_64) using
an unprivileged user (uid 65534) issuing SIOCSKEEPALIVE and SIOCSOUTFILL
against a slip interface: unpatched kernels allowed uid 65534 to modify
sl->keepalive and sl->outfill, while the patched kernel returns -EPERM
and continues to allow CAP_NET_ADMIN callers.

Thanks,
Ziheng

