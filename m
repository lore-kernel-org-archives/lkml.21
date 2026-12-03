Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267097;
	b=BXnq3/tu9m3Jk3cQLB5aQhkGJG9SU4KkE20+X0sNHAXLZXT84qglOZ6tU94Zzs7YXcdi
	 nW+uuR3BUJa0QE7kA9rE6AwZrFzMYLgbHbofVY63VOLn2MeUEUuBO2fdsBR+TEECNJImf
	 aLzHo9Xg3rjntX73/v6ExR5K8uVAr9XDkM0xUEL4UlFjKAXXT0dA1dSAyn/+Otsz5jvOx
	 hvyC1+aUFTUeQZ/Uvumhz+DLz475AgwSUBXEgQbqS4v5S/OtrwQyjJbofjG3aznZjWX2W
	 n7YAKgOSrw1sQ6AfmSiGprOWMeWzSFKPt2VryyPFek8xKCjiMK/jTTmCFXaOqmMTBkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267097;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=NX9q+zBOMXgx73vsCig7khAQ3sGTiMthJvty2ziOwq8=;
	b=dqhBj2WHuHPrf6wC0PtTXaND4Jyhlh19D7UMGKMjFxzu0mZcdQwmv+7WiacCgjI3fuyz
	 xIDaGKS+kt+fBBj2yjqcnO/JI1m7Ono1SQSL2Z1w4QCxocUF/+wryDu8xCBCsZBLjLcvN
	 JAOPQMhJsSN4DmUUQuhiL6dTukayCon1SbPpOl7R/DF/8PIkH5vboGqrBzpFpva1Km8I5
	 cRy1FNN+Vn5kRHpKcFwW6Gv79b1eCohFBv/Ett1z+G2ReJIBBWHzOMDVe/11RTM+Zto79
	 UEMqmh6nzQbtvWUkqppk5lWnEwsZ8AnW13qEupluvQsDGyq40LdoyVj+geNJHNZ+1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA036606A322;
	Thu,  3 Dec 2026 03:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA036606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAXIZJF3BBr9TtFAg--.6071S2;
	Thu, 03 Dec 2026 11:04:37 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: pch_gbe: return errors from MIIM accesses
Date: Thu,  3 Dec 2026 11:04:20 +0800
Message-ID: <20261203030435.42045-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <6ce97e2c-ed90-46e7-ad7b-0f520736c3d2@lunn.ch>
References: <20260625030503.93588-1-pengpeng@iscas.ac.cn> <6ce97e2c-ed90-46e7-ad7b-0f520736c3d2@lunn.ch>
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
X-CM-TRANSID:rQCowAAXIZJF3BBr9TtFAg--.6071S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYx7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87
	Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIda
	VFxhVjvjDU0xZFpf9x0JUdHUDUUUUU=
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Andrew,

No, I don't have this hardware. My report was based on reading the
MIIM polling code. I also missed the contract
on the other side: the generic MII callers use the result of
mdio_read() as register data, not as an errno.

Changing the driver's return path alone doesn't make that safe.
I'll drop this version.

Thanks,
Pengpeng

