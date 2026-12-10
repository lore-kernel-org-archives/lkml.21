Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906811;
	b=xEXIBy7zaiOKLHi/IeArCAa8Qbo88FnqOgiCG5QZDPSW4lmBFciEqFHiKnSAPP+8pNzl
	 8QE6sCx4aLb3Oy+NAEbgfjnFQgCMTJ7zc81UoijI1daVlINPqviu/0XiLyeZknYq3OGk5
	 8cE5baH/wvhEyhSyMV1rp8ROvvnZVF9fue744p0H/bD9IeWYVKNIIiGld4UisabHknARp
	 ELvUDapAQkLXTa3lej32slFg+JzS0HqV+d3Ha33o5qB7b+CrgA/oBOpUN0T4jJXqY1OF+
	 16eOq0OAVU5kPlyn9DT+pMyPsObqh4oEJYEeIGPFMQBPlgBFkaMUBbQ3l5X/Qy68Zug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906811;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=9rhLcR6+tp3+1oHUvZ+5PW70C/qyIqWiSC6cic+5uHY=;
	b=iE3hHEyUBcEvJFJQZfkhNRy4kKvhVtuqfN1WL/SuU8Sb+OLdW6XrEMLxMEyUackYqtuH
	 JLmXTN/J9vRgaKoUBf/B58Jo6QNeN1/Vg2eNM9MbsJsyqf1qum0i6Sff4T6mBxGdVPNYU
	 PqRprLlxSXZWbm5gXTYzh0f1aiIz7rSHwoDpdQHNqIPdWchOcFSAhUQL4dJAiYogmnDZT
	 t5kuFG0Q4n7cPTJjFMTX5/6zpnewuHrZ/bm7mbBruvO3hsIqtI2Tq461CmZfmKth7TJF7
	 WMc7w0U0K8Bei+KDAwJj2jEGa9Bi2xBp7X51XX5eVozCkyORS1HZAgh/Q9cpdSJOkjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="hSERH/gY";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2845A606A31A;
	Thu, 10 Dec 2026 12:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2845A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hSERH/gY
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076aa778;
	Thu, 10 Dec 2026 20:46:46 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: shshaikh@marvell.com,
	manishc@marvell.com,
	gr-linux-nic-dev@marvell.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	himanshu.madhani@qlogic.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] qlcnic: Fix potential interrupt table leak on setup failure
Date: Thu, 10 Dec 2026 20:46:45 +0800
Message-ID: <20261210124645.152106-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179638963962.3305.15427604240882223802@kernel.org>
References: <20261204130344.2418717-1-liguangshuo@mail.sdu.edu.cn> <179638963962.3305.15427604240882223802@kernel.org>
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
X-HM-Tid: 0aa25ffdea6403a1kunm7f1bd41a9350c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUhNVkwfHR4ZHkMfTE9DS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=hSERH/gYa7Jy058i6p4zyV7bZqhWXZszVZS7tlUn5sL3QciPdqkjjfnoae690HVTZSk22wAGKN24mIg+UA94n8yxaa6z6OHF7IeqUAL0rqeGXH0d2STC87dPc2UnFf7bEtI3rALg70XE+n9tRW5X31iyoEa2ZSk5u8DxyF6la8g=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=9rhLcR6+tp3+1oHUvZ+5PW70C/qyIqWiSC6cic+5uHY=;
	h=date:mime-version:subject:message-id:from;

Hi,

Sorry, I don't have access to a qlcnic adapter, so I haven't tested
this patch on hardware.

Thanks,
Guangshuo
