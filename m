Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808080;
	b=3IECl8HpmEWeA0oteUmnT+2oTZACi7TRNathh0OiQxjbPlbyQ+XbB6XE6etQxJPCmoSr
	 7mMbSMPelVRkzKwBFP/P/G8FuPYI4iemM10SWmZQGPivs2wC+eYaNoEO/VrTbMXbo7y/z
	 NHdFUUGp4EfQfCKX6t5SQGWsqxCv3PwuPJ1AoLD+CgHRrNdTFAZUCDjp2D3jlKdVCI5rC
	 Oa9wdMAPLMgSqdqq9sxg+QmARW5CocFI7HrIGZ3Giz7mLwL5tr5LtaR6/rwnV9tcJn/pz
	 LGPjLXcuuOM+eUksJNAmFp3R/toU+IsWrGNth6vu7ezymuK6k+1zc82HeecZZzoIy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808080;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+DMAJQW2329Bf6MOzbiB9KQmCsXnX83p6Dt0V1AHN0c=;
	b=r2Kg814nlqClRVFZlTStLTwe0igTlXxQnYBTqx3W6mK6oPq4On0FF7GEwOUaHaPrsuRY
	 Y8xb9TzFk2e6PhU4HgKVfve0yTeMKJPm2APfmajjv9pSuKGdjaleJ96s8r7r2F+8XsEaE
	 DQF80zc8hNLyAlkQUHYnzl2jDgXRQYFH9X/62s9mr+FJY/VyV5KBfMZyV2KmmsiVYrMgD
	 7wdN8vC3B65A/FoFP6tZMrYxFMM5iqebSXm6axVw8LRvcAu1x+vXtYdhfGm+dl19I3OGe
	 gG3tWr8Fxcqa1qzHkOoYDFaDrqKexH3s5vKjxi30IE/cJ/+JiWnRKYd77Da28J72Suw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=P0iDgUay;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3E59606A330;
	Wed,  9 Dec 2026 09:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E59606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=P0iDgUay
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=P0iDgUayLsAfPlc1MwEiAJFt5bvrPenr8SrcGUWQWAHQZd/EiI29L6kMny6SFItEGayp0umJWKCHW
	 /tWijL18UAG8kvvFE/LVwOXtLnJSuBSE26ZqeYRuoEITXtHeVC1kFI+qQkbnoL0s/ILZCwEaOGcS9Q
	 RvdyZm8bx+g28ZV4=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b191d8baed-ad415;
	Wed, 09 Dec 2026 17:21:15 +0800 (CST)
X-RM-TRANSID:2ee16b191d8baed-ad415
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b191d73fd2-512c6;
	Wed, 09 Dec 2026 17:21:15 +0800 (CST)
X-RM-TRANSID:2ee76b191d73fd2-512c6
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] net: reject oversized skb head allocations
Date: Wed,  9 Dec 2026 01:20:47 -0800
Message-ID: <20261209092050.4451-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208064041.21819-1-zhaogongyi@bytedance.com>
References: <20261208064041.21819-1-zhaogongyi@bytedance.com>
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

On Tue, Dec 08, 2026 at 02:40:38PM +0800, Zhao Gongyi wrote:
> tun, tap and AF_PACKET can move payload beyond the page-fragment
> capacity into the linear head. Check the final aligned head size after
> choosing the layout and reject oversized allocations with -EMSGSIZE.

Reviewed-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Tested-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>


