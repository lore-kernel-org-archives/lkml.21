Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358392;
	b=NLI+fSr9ZkIlxwa9CyVK6cNRXrsJlpdSdBLxY3PcRYn0IiXVNtzZS0t73FnyLglO4PVj
	 p24F7GDYGBqOke4zaJrP/fxAFbM4Z/yHOjxsgjl4VkwXhVsAfNA33NNX0wvJvbulFIz1m
	 RfEEoPKqT8w7iatMGiu0tjPvzkYgQu0h1O2N+V738DBYSvmc/6o1sSmIbBFlQlYriKc8Z
	 GYeu1EdDAmQWi4AFo+ESCtH2r+RPtCIRyGdLz+Ocq+ABBn3drtQTPf+JpwD5bAzbsWSLC
	 j3S3MsNqUe8rZOl9gJ8F1lBTu7mp2gQloYPePPaahmHvNmNOhJ4EalXIJdnHKQ6TTCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358392;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZmVenn0psJZwQfmc/acFscFATWql/oJnzHm7vIxAMs4=;
	b=zic34sUW1fgTCr48w6I7xCOA2hm5sNB+XsABDWFDBYkyJ7VON8AqggYE7U4naXOruBxY
	 Wtp4R6ZyxSumv1Eez3oTP1woaDhOOoKXysf0kO2jqEOJeX4gjbRRHkteLzN6vzbKnXWtD
	 teaxKRMyEz/VREkNYqZI6pKjlViH1gd2dGoTc0E1kXfVhYsaJ7v8jyUygFEcF/LLRWD1o
	 2JWjvgNWVRaZ1BCoRBznX2xn4YmDB3PXhmvqPrjvIH2QMUnQy/qWD5vq/cMRTSR+SuR2T
	 bw9Pd/yIVeDHhnWMqu6PdlIzCJjdNWUNfOd3nlKnrrRN2KRQiToXFy1arU24qVrl9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Z0NO6fpe;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D240F606A31D;
	Tue, 15 Dec 2026 18:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D240F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Z0NO6fpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=ZmVenn0psJZwQfmc/acFscFATWql/oJnzH
	m7vIxAMs4=; b=Z0NO6fpeRZHYLKbJqWRgnR5nq5Y2x5BH5rv4fRImZTXxU2f4nN
	qJBLDoxnsgxb+cCipArcNzclztL5/I8re58OP7UKMBZC3a1MFPTPMccaIJVKStX9
	jBDnXZqfXkJM5NEUYxHvkph8dUSvRV0bsVzWj9USB8jjzdaMRuN//TIGU=
Received: from jbt.. (unknown [59.66.223.33])
	by web2 (Coremail) with SMTP id yQQGZQDXAGUYgyFrjnu0AQ--.44898S2;
	Wed, 16 Dec 2026 02:12:50 +0800 (CST)
From: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>,
	netdev@vger.kernel.org,
	Moritz Fischer <mdf@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] net: nixge: fix ring release UAF and TX buffer leak
Date: Wed, 16 Dec 2026 02:12:38 +0800
Message-ID: <20261215181238.3502693-1-jbt24@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214174123.3822696-1-jbt24@mails.tsinghua.edu.cn>
References: <20261214174123.3822696-1-jbt24@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yQQGZQDXAGUYgyFrjnu0AQ--.44898S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYX7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87
	Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwAC
	jI8F5VA0II8E6IAqYI8I648v4I1lc2xSY4AK67AK6ryl42xK82IYc2Ij64vIr41l4c8EcI
	0Ec7CjxVAaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AK
	xVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrx
	kI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v2
	6r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8Jw
	CI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUrpnPUUUUU
	=
X-CM-SenderInfo: hmewjko6pdxz3vow2x5qjk3toohg3hdfq/1tbiAgECDGshAaW7CwAAsT

Sorry for the noise, please ignore and drop this series.

As the Sashiko review [1] pointed out, nixge_stop() does not wait for
the AXI DMA engine to halt or reset before releasing buffers, so freeing
in-flight TX skbs there is unsafe without fixing nixge_stop() first.
Fixing the teardown and error paths properly involves several coupled
issues in this driver and is not straightforward to do safely without
NI XGE hardware for testing, so I am withdrawing this series.

[1] https://sashiko.dev/#/patchset/20261214174123.3822696-1-jbt24%40mails.tsinghua.edu.cn

pw-bot: rejected

