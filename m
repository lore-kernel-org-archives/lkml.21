Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453245;
	b=zgwROLbBYkQv7/KwPYy5i/H+m4x6ZpuqJbXP2eB9hdagck9riWthoVOqbSCSsTNNamhP
	 6AZyA7HLNHJ2U3JgkU2WRHP+uld3WJBFs0YgaeoMgoo27fMratJhNG0os8jC//V6TmkD2
	 lN+7a9GNkBL8O5BKLtH+nrxkL82DyzTRKBCr1noq0Gfp206VIAuOZPQiJaK08chBrQwIJ
	 jnRwO5Mbn88eHolAu3Yb8qZh9dXAnSKDq81zkJmUeZ1ADBiU64yWlz+QWfou0ezW6WUl0
	 2MFdcdf+FcB4zpr4bGDWa0DP8PoDvMprcsFUVqK0E/4Y3dK8PEC5xGAF5xMQboNaf9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453245;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3XSM1CaHDmDl/3Tew0fwFNyfKb6+WP891wQP8mS8jLw=;
	b=OUwhkqAY9hwlVMX173PoD/vItbFDF4/6KXq455Qneiy1oWRgysSNb+ABpX0hc/1QwBgs
	 JSQP6TYBesqG2vN/bCA9srGo93hDpl1hwNVrc8SWTjFQLPe/0JpYKzMmlQUItUe10sePh
	 E3E7nG75/9fYaXCcNo1w0PS7eXOcp0f5olW+IBfRxfR8wxPS4iv6qRQwTTvNExMBthpat
	 hi+hQ7e7V3ahk8Yil4fQr93G+DBdkN6vylpkb8E/F/4V46I4Kosz9YdsgTM9cx8ev62AU
	 WjI0PQfnXac9HPLm8r98MK898kUU2e2+jn02mhqIJTJ4k5xCSWOg63Tvkp8gN+1fhew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=iEZTL70Y;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0830606A322;
	Sat,  5 Dec 2026 06:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0830606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=iEZTL70Y
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3XSM1CaHDmDl/3Tew0fwFNyfKb6+WP891wQP8mS8jLw=;
	b=iEZTL70Yw2jb08hPjKIa7E4yCAcVc9VCIT1u4CTQr6R+Z03I8AKT+P3/ifyxSP0YojlNyddyW
	r2rFb0o2XsdKlg8DechY+4bhwNHvUZrA2ZL+dWpfku/wEvg81x8zR4l558f+QiCwjuOwP2X700A
	MgUWBEJh4hDF1tHeE2sPbW0=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jhJlz0TZdzcZyJ;
	Sat,  5 Dec 2026 14:45:51 +0800 (CST)
Received: from dggpemr100003.china.huawei.com (unknown [7.185.36.150])
	by mail.maildlp.com (Postfix) with ESMTPS id C4F3E40538;
	Sat,  5 Dec 2026 14:47:14 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100003.china.huawei.com (7.185.36.150) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 5 Dec 2026 14:47:14 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 5 Dec 2026 14:47:12 +0800
From: Fan Gong <gongfan1@huawei.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<dimitri.daskalakis1@gmail.com>, <edumazet@google.com>,
	<gongfan1@huawei.com>, <horms@kernel.org>, <hramamurthy@google.com>,
	<ioana.ciornei@nxp.com>, <kuba@kernel.org>, <larysa.zaremba@intel.com>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<maxime.chevallier@bootlin.com>, <mohsin.bashr@gmail.com>,
	<netdev@vger.kernel.org>, <pabeni@redhat.com>, <tengpeisen@huawei.com>,
	<vadim.fedorenko@linux.dev>, <wudi234@huawei.com>, <wulike1@huawei.com>,
	<zhoushuai28@huawei.com>
Subject: Re: [PATCH net-next v19 1/4] hinic3: Add ethtool statistic ops part(1/2)
Date: Sat, 5 Dec 2026 14:47:06 +0800
Message-ID: <20261205064707.19205-1-gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <179644427340.3146.10918636683400261151@kernel.org>
References: <179644427340.3146.10918636683400261151@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)

Thanks for the review. These issues will be fixed in next version.=0D
=0D
pw-bot: cr=
