Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701797;
	b=dkpBVPletYSMQBS7qG8OdgD3sq1chkXRHVds6f8W9uJ/+4uHrghshxY2jQ8JMRbHcYwf
	 vup6wZJhncHPLqPHkn56uNhTdR1GIz3eAmqno2RzQa45As3oQRsagLMPKz0mAeZydNAk2
	 41CeuxyqTnUvk/p524EUmAGyHdFwhTZtyKoeZO+YbMWBRMdmnqhTGkpjpE2J4FK+pcwik
	 AcriiYQ5sLRQRphL6cHoqrguvG1MqE7LCNXBkbSmJPAv4jvoshLIBnyn81YwUQZUKFtvS
	 UK36UJ+4lXlKKxQ0syBW+e4bdubO8udBa2F7nLBs1nGIKIZ0XKVM/ZA1KZeC7Qv65Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701797;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Abeu5ARO8UDvZoLnaRoWFw/zB5/eWu5rIiDy6nineiU=;
	b=kKHE5u/i2wK3419fRz9OADj6lqef9mB2K+vgFFNnzZIJ0O+9Zer5gbAK8qCmCFtTHG+6
	 mzvq7yuCYlceqT2wFjtKObNPgAMXaH1M3QehccrpFH8CwrYkVfFuYtJIXxME4cnZKJw+L
	 LyXX/GwPtu2sKtd5g++0re6eP/w001ayT4+qS22BPwqueAZWQ8CFW6oNZq1w7v5nIlwlV
	 XGBMdZdKvsMK6IqGc7j+D2DcNtgP/KManQOqzlEJiCO643Kchgso4XcfHd6URHWQlyqCi
	 YzipEYlQrW7zfH6cARlDzsAxHkxnLBj4jVGoxIPiysGQOjnDXyvwG0iFkplL0kwhrBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Zx0VDArA;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61A4E606A684;
	Thu, 31 Dec 2026 07:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A4E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Zx0VDArA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=Abeu5ARO8UDvZoLnaRoWFw/zB5/eWu5rIi
	Dy6nineiU=; b=Zx0VDArAkOUGSKH3OUIHwi19gdgkfBpIT+DP5t9zRxA0GRWuDn
	OnmIfLhhm5ERrvxSm5dBSeVcbYiJYm76HtHHd1kfIxIBezGtkHzo1X31zMnGlT/w
	lVYHlxbxwo4kBvdR4p+F+EV9esctv/DZRAp0YI8q5Q/DAu1cf5mNaw9eY=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQCX8LXRAjZrYz4yAA--.31886S2;
	Thu, 31 Dec 2026 15:22:57 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Arthur Kiyanovski <akiyano@amazon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	ena-linux-upstream-maintainers@amazon.com,
	David Arinzon <darinzon@amazon.com>,
	Frank Liang <xiliang@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ena: fix devl_lock deadlocks with PHC devlink param updates
Date: Thu, 31 Dec 2026 15:22:52 +0800
Message-ID: <20261231072252.15899-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179863814902.2933.15545353804064224483.b4-review@b4>
References: <20261229213255.9878-1-wang-p23@mails.tsinghua.edu.cn> <179863814902.2933.15545353804064224483.b4-review@b4>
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
X-CM-TRANSID:yQQGZQCX8LXRAjZrYz4yAA--.31886S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOb7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26w1j
	6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
	W0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWl
	e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI
	8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwAC
	jcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY02Avz4vE14v_GF4l42xK82
	IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73
	UjIFyTuYvjxU2BOJUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQERCWs1GdUqJgACsE

On Wed, Dec 30, 2026 at 01:42:29PM +0000, Arthur Kiyanovski wrote:
> We will send our own fix and add you as "Reported-by:".

Dropping the write-back looks like a simpler fix for both deadlocks.
Thanks for taking this on, Arthur.

Best regards,
Pei Wang

