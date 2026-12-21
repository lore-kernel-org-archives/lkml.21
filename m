Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867979;
	b=jm5KpC62C0hx0ejS8o2hnv9sNaNztF+tiVegWUyBsOdV67QE476B/5tgGjB0b1LghSxV
	 k+ZeMZBJRb3zmRxjIdjYJfnaPQYCRzbZLfUXv7g+Bgy82imztSjqpdAvvEXJlPOMCiY++
	 3jKkyCfLPO1ouA1rKWwLNBXu3lsm7wJc+O343YPPsqEYICVdbf0nrbL3fLVcKVEkiHvDM
	 eit3pYyC+LBLv49XL7M8e5nAjB3/nydygIxw8Fk/lACWjpd1iWyTL9/QJOKO08Aw+j5IX
	 rqM1jX5ylV2yHefz3XtE0RevjZCBvOsSc29qGGBO8xvvNmyurwuaHLlENtpsnh2umnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867979;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=MxKKQJ0Wqf/oVH/E72dYRJm6Bq9jOcYfLhSyhHMpmnQ=;
	b=E6eOuFsqmgjc8nqENi1E4mljFXbu8ncDkEk5zBkpy/Lq4vFyCuJkcsftWWTSecDwSaNW
	 3fetmtdmKuf9vuQq48Buq0bX7k3hpAbimU2jrTfF2om62W8sLvvDabKwAzH3i2+rpcKWh
	 jtdabZbDZWHO1PR1WUOjkXaZzpZmTYAIfq2ycNNfEIOWjmlR16QfhiUpiM9XvtABLuFYE
	 uU0YMtWfgc6Y6v20iKK0KZS/tWrEj68E/aGTslbxp4G5Ekw/MA1+0K394mjU9td1IhEYJ
	 wesGaUFQ3Kf1tlMKWQsLrW9R46YCPCpiX7Ie4dbJTnn0M+UfOCLMqy029z5ylnfvxmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wQkpUb6W;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E6D606A31A;
	Mon, 21 Dec 2026 15:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=wQkpUb6W
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=MxKKQJ0Wqf/oVH/E72dYRJm6Bq9jOcYfLhSyhHMpmnQ=;
	b=wQkpUb6WMLCsq3CcnzIkaLt4SwH0bve2zjZXNOw85ptHMbQWrd8JEkIlXQRfmweLR8C9/EgxZ
	0kJlfkcw+r+omyMc0fovB71MmD4e0xqCWAU/jarDnb0ZONtrWVt5tp/Vs5O8CGwz+aJeN+XCD8q
	61wegAOuCsJR1IKBl9BaZ0E=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jtMy60hS7zLlTK;
	Mon, 21 Dec 2026 23:44:30 +0800 (CST)
Received: from dggpemr500008.china.huawei.com (unknown [7.185.36.219])
	by mail.maildlp.com (Postfix) with ESMTPS id 3A4FD4056C;
	Mon, 21 Dec 2026 23:46:12 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500008.china.huawei.com (7.185.36.219) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:46:11 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 23:46:09 +0800
From: Fan Gong <gongfan1@huawei.com>
To: <willemb@google.com>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>,
	<dimitri.daskalakis1@gmail.com>, <edumazet@google.com>,
	<gongfan1@huawei.com>, <horms@kernel.org>, <hramamurthy@google.com>,
	<ioana.ciornei@nxp.com>, <kuba@kernel.org>, <larysa.zaremba@intel.com>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<maxime.chevallier@bootlin.com>, <mohsin.bashr@gmail.com>,
	<netdev@vger.kernel.org>, <pabeni@redhat.com>, <tengpeisen@huawei.com>,
	<vadim.fedorenko@linux.dev>, <wudi234@huawei.com>, <wulike1@huawei.com>,
	<zhoushuai28@huawei.com>
Subject: Re: [PATCH net-next v21 0/4] net: hinic3: Support ethtool ops
Date: Mon, 21 Dec 2026 23:46:05 +0800
Message-ID: <20261221154605.5432-1-gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <willemb.2e964707e95fb@google.com>
References: <willemb.2e964707e95fb@google.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemq100015.china.huawei.com (7.152.185.230)

> The sashiko medium findings looks real, valid cause for a respin.=0D
>=0D
> Particularly patch 4's hinic3_cfg_hw_pause() leaking positive firmware=0D
> status codes to ethtool core and patch 1's double-counting in both=0D
> rx_packets and rx_errors.=0D
>=0D
> Please always try to respond to or address such findings.=0D
>=0D
> pw-bot: cr=0D
=0D
Thanks for your feedback. These issues will be fixed in the next version=0D
when the net-next submission window opens.=0D
