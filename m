Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596780;
	b=JFrVyOJhQi99cHHja0xJWxj7QoXOVqaNG2TtXaEAZRhaPAM/CggnF75wfVVrW2rgWok5
	 vh7w5YWo6EA3UDvmgpAjsoAdIDXE7EXIgRBhFqVOXFd1q9R0SZT6TMIld0r2/rRNLxCZj
	 JmB1WpQaJ1zQULSMwYcxpvCm601n3h75NvFPf45y+ggsMwLAdKjBZcNYa/QkdQJPtLv7F
	 hasuHwuMNH0e7amDA9GIZQiEZuoQDLiBi727JATL1Y20lFj+2cu4EYmMMrPpqW3cEU4sy
	 F6ssEJ+473PXQU7aB5CC02S6lo9EebtuQvMNQRnk2U1nZTRPaKKF/JPp6sH64ANVBTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596780;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=EJCZSe95qaoraoFAiy4R4sKqAZEpgRvZ5yMU/koRfzE=;
	b=3FKObN3K8cPuxFVbBUTo178B4e4bnQ6euqYqCEY4XuA+pEqQofSpNGoHaIOgQqwc8vae
	 csYOPM6fWeFfwpDT411sghWC30jbWUL/8j7ZjJI8/DaKazWXSE6wEzwa/KG8y/v8x8hY4
	 e+20bmK8RJSlCZAGAa65cxNSI3oI7b6M/t4hBDSsHeUoj6QaoSOcJLOfB8mIR/lfjs4HC
	 8HRJqriAJ8b+o6rHXxKrd0CnM+pZ8p18Jrhr6n00r6FiEGQUKxCyyzAVdYFhBcZqMVVrK
	 kl9OnyYelWhSa+iXu1/iguV+zuvgrHB1bh/T7RULR/OAhwNnmbZI1FD1uONTtadDu2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b="JBVTQUL/";
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C5A606A335;
	Wed, 30 Dec 2026 02:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=JBVTQUL/
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU2CRMr83781829, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1798596749;
	bh=EJCZSe95qaoraoFAiy4R4sKqAZEpgRvZ5yMU/koRfzE=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=JBVTQUL/XpR0TS2YRFDobvLJZHKaXa/vhsdTN2KaoNJrlhiwEKTX2IlBOOrbVDfpu
	 Kgv6i2YxbbQ527qngYxjnrWZSDatlaNe9E7XmJvAWK9I1K36OnBHgfq4yUJRKikCFv
	 IFm013g2IcyPH4BvffhuI7OEpJOCusjba/cfGw/eMcwyRzKxb0pqkQADINSysviSMO
	 wXaJFil0CKsWyH2t3dPDmUXQl1AtHnX1/PV8w7bOs7yrB3tFm9zfUrCb3yqQSRJ9YY
	 nV9TgS5Rw+vbWXJPJoDuQE4GK9xVCFO32vkVopRrpSYmmNi2/AJ/p2SvhOqLYwoiUA
	 9zrYIzJ43XP6w==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU2CRMr83781829
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 10:12:28 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 10:12:27 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Wed, 30 Dec 2026 10:12:27 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen
	<javen_xu@realsil.com.cn>
Subject: [Patch net v1 0/2] r8169: fix TD_MSS_MAX overflow and RTL8127a TSO
Date: Wed, 30 Dec 2026 10:12:15 +0800
Message-ID: <20261230021217.2005-1-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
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
Content-Type: text/plain

From: Javen <javen_xu@realsil.com.cn>

This series fixes a TD_MSS_MAX overflow in the r8169 TSO paths and
switches RTL8127a to the new descriptor format for TSO.

Javen (2):
  r8169: disbale TSO when gso_size exceeds TD_MSS_MAX
  r8169: use new Tx descriptor format for TSO on RTL8127A

 drivers/net/ethernet/realtek/r8169_main.c | 54 ++++++++++++++++++++++-
 1 file changed, 52 insertions(+), 2 deletions(-)

-- 
2.43.0

