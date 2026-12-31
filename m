Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701802;
	b=AZzK2nhDURt8CTkvb10J97UPKUv6J+Oy/mRJ6TYR7TwxUPW24YUUq+5xCpa4QSTc3ySS
	 BkmSCLK+mY0GdsJDKwJx0ka2P0i5MtZlTR6GCArcQl7kv+EK6tf67Yr5hNnkHa1vngrVR
	 r8Gbu6zYxvooFsbcS2J1C9+BTAtcloQ3aa8e8UYhgV+mY367CfZtetZTMcB075tDkf61G
	 Hhqe6xzEbcLS1/1mjQtCqEjUVsfFaQz0ZOrd0jgFCbgXho/GSCzpQvEy5k91LU4+yHDfB
	 +qxnldTNHTkyHrongVxHGt+BJU5XYHJhNNEFB3zBYOrg56YzLqQg4m5ANuMClE60nvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701802;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PnECKdFkTwysYqjjGxUyAcykMnDZuyWYw6W7L5VQ9Qc=;
	b=Zpt1d68r1z5+fDA29fhwjlmcpwmry1wUrowEl6XQ8aQU1riDsquR2JrDMwPpiClvTFdX
	 KoF+qUI70gg43xHPHY/UY3PDC/7+Cj+bRRFt1t3LJlfl7Cu0lwo4mTredvxTZdpJpKKz6
	 5jK9GRCcJApQfaJiumcmCdw8yjAx0SQJP2YRnFFkTsHTGiYnM9x7RzgcARb0OWGT6dD/a
	 akFepHueN75Y1kWXswh0Z4kSB0nvGhd5Z8OL4kOKn2/lKnw7XvYuKaUHjx3322pBRLkTv
	 l5V3AnVIq9eNyGLSbL4GXksKChVYaClwFfv2yObknMoGH9cHRa5QVd12nCN7Dkg1uwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=boaHZbAR;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB2FD606A686;
	Thu, 31 Dec 2026 07:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2FD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=boaHZbAR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=PnECKdFkTwysYqjjGxUyAcykMnDZuyWYw6
	W7L5VQ9Qc=; b=boaHZbARJdvzWKSVPyGkWn5KJsy+itlrWv3rQRnaGMDyRUzq0E
	2ajwxwQ4SY6/5/4uoxVORV3MuPg+bSI1BQv8+RSllNoPgzBv5Nww8aEEnRKCy8sf
	opaJpsEBG/VPG1RJ6lzGFTIa6FElBiVkZsACklET2iAoVkmjDTSGSDAJE=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQAXc7jaAjZreT4yAA--.31881S2;
	Thu, 31 Dec 2026 15:23:06 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Ido Schimmel <idosch@nvidia.com>
Cc: Petr Machata <petrm@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Moshe Shemesh <moshe@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mlxsw: avoid devl_lock deadlock with port mapping and health works
Date: Thu, 31 Dec 2026 15:23:03 +0800
Message-ID: <20261231072303.15939-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261230174130.GA1617628@shredder>
References: <20261229213339.9986-1-wang-p23@mails.tsinghua.edu.cn> <20261230174130.GA1617628@shredder>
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
X-CM-TRANSID:yQQGZQAXc7jaAjZreT4yAA--.31881S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOb7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26w1j
	6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxV
	W0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWl
	e2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI
	8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwAC
	jcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY02Avz4vE14v_GF4l42xK82
	IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_Jw0_GFyl4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17
	CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0
	I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73
	UjIFyTuYvjxU7asjUUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgUSCWs1gzCHEgAAsk

On Wed, Dec 30, 2026 at 07:41:30PM +0200, Ido Schimmel wrote:
> No need for a v2. Will mention you in the Reported-by tag.

Thanks, Ido. With line card support going away, it makes sense to
handle the health reporting issue in net-next.

Best regards,
Pei Wang

