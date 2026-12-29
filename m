Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585735;
	b=lq5xOf76QkIw8FJdXOR/5f6sG21uKAJ7S1k6G/7xybg9tafv7iuqt3xl38bFbF2+PsVE
	 FsflR38UxBhK404+XPPe6LSrnUdtCot5K5hJJFCb/LIvs00xEbe6p15UVyBuWjaIHdxdq
	 CRCaI7VWQtvoNEmPfYsrZSpBpw3ZvKqvZTFowYTump+malicQyCQMeRG2bxCskExQkha5
	 QiJSsKxY6x2/It8Or2cFCqW8nf4haYBBXM5kSfLMQJ0fbmBUfgPxzpBw8WMdqQvWMxcOq
	 nizVmOXCmgcEAIbo10N3Zm+llK0omjdU6vSiaxjChY2dFjcoen8PBsBXtHp3VT52EBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585735;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=otLsNqtDi0mkmXyugG8ml/UBmlXuzThnhjeTKUeuoIM=;
	b=pJmsXbCORHDkbT6IaR7Fuwxk5b+enhgAiPjpbfLqw7jU1Uv20RkXNrKDWsZq8UgZnlMv
	 sgwXu1uaerg1kRic+S9bUnfdY3rgDoChdsfj4YyREv2LqUabSTmFkSDRXbQnmQZ/XC/pp
	 rsOF2yv+Ju+05rI70CVC/0YE22GpLwcWy8SHSyWcJuAwtE5u21a3y6UI7MpgE2w7ZKzTb
	 biJDDs+Vaai7uVQY8c8lc24aRXhiyZTLPRGqXkWuAUbxkCyX7hUrQM7JRl3mlAl2IDfvy
	 v2tYDwNEWss8CGkn3VTczcQigzjIpTyfsfr1IvjYTY2Wr1VR2glgEcorAEHSE9YlezQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=YEP5rwDB;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA012606A31F;
	Tue, 29 Dec 2026 23:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA012606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=YEP5rwDB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=otLsNqtDi0mkmXyugG8ml/UBmlXuzThnhj
	eTKUeuoIM=; b=YEP5rwDBoWVOdfDu+YKZdjtg3vprNsvtMV0RCMQC2o2/CcNRnU
	1UKdPgiuC/NNMpDHUoKrXwv9C91npQ/mKU1SYpaElyA5+ssWnpLEn9VzKq4eqVl2
	uksWmNQy6+xqWPqDdruQuPYxPFBw25eGx9f9Vx1DTL2rkAICtSQtyP/3M=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQBHzbhyPTRrmLZYAA--.45549S2;
	Wed, 30 Dec 2026 07:08:35 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Petr Machata <petrm@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Moshe Shemesh <moshe@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mlxsw: avoid devl_lock deadlock with port mapping and health works
Date: Wed, 30 Dec 2026 07:08:31 +0800
Message-ID: <20261229230831.23853-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229141612.40029b41@kernel.org>
References: <20261229213339.9986-1-wang-p23@mails.tsinghua.edu.cn> <20261229141612.40029b41@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQBHzbhyPTRrmLZYAA--.45549S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO17k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I
	6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr
	1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Cr1j6rxdM2vYz4IE04k24VAvwVAKI4Ir
	M2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjx
	v20xvE14v26r1j6r18McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1l
	F7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc2xSY4AK67AK6FWl42xK82
	IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU0ksqtUUUUU==
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgEQCWs0MbAFWAAAsZ

On Tue, 29 Dec 2026 14:16:12 -0800 Jakub Kicinski wrote:
> Please do not submit more patches than you already have gotten accepted
> upstream + 1. please tell your colleagues this.

Understood, sorry for sending too many patches at once.

I will stop submitting new patches until my existing ones are reviewed
within the accepted + 1 limit, and I will pass this rule on to my
colleagues right away.

Thanks,
Pei

