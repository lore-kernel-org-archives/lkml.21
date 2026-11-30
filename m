Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022942;
	b=dCls9GW1aj0GzeHNfUmD4AocLLSDDOUydBI7Mt9mI/Vf6TOHWIocYJK2Oo7KEfdVAtJf
	 PYtjNucIKNbfIVJlG/J6y2XFkXnqTURTv5Nn/wV8Q5F1owsVs0fF4hoFOJWI7ks89K2qO
	 Xz5iitih8E4TW3Zzkustga2bxL2OeOWj5IQA060W9BVdiY4MkH1FaN8DHCD7hvh39rCQ4
	 aWsWtEoXzYAWaxc8RyDxzU/ZUv3TytJud681XrCuHu9NJkcLnSzuc/z4WTNWl1Qu9iQbq
	 Q8MJG5kXeJHskFKZQdKEmeu92902zfFzqgJDXDo6hMTExsO7qBYutTJE7GGmjHIfZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022942;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QDW9OHVamAVv8bDrpp58eH/JD8g1YFn2R+RgKsNyYXI=;
	b=EUPTtOv5FzzuAx2l2+g63PBbvIARFWpnQWthppfc2tmxj6gIx+5DDEgJsXa2Map2q5hW
	 j3vgURHKR13CIJUTDkTS6L3CtYmXm8GbyU8JTGl56dTiMYs5WDKy8LSSXZORs5XLUAGiR
	 VmRheBKsmmawS16MiutTu6k0ZThV4YU67AKovPNNtfMWXvPs3DniZnzRmaCPYShiFWyx+
	 C2QdZc9gw23y37Fu9weE5OWksidNzXBpSB8yg4dAMPA41uLFQKZSmCLps6ReadfLx6WP3
	 MpFrzr0TPuGfLdhdigMEmohwPHToBk3jDVUhk1aTELJlATKfc0RZJxL8dm76yQ9fsrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=sa04WPXL;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAAD0606A31C;
	Mon, 30 Nov 2026 07:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAAD0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=sa04WPXL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=sa04WPXLLekTcezXiD+uTpY+HHYmqXe2vb6lio6j4Ru9fmf+JaL3HPI/KR9NXTU6GMolZOKdI9Prb
	 YwYZi2mXKuxmMyoTiQuLUxXc4z5RMh9F48OSnllTI5agdT73Fs5C+1OorD5jfY4kZVZKf2UppDPnhg
	 1E6RSitO2+naIWTk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app01-12001 (RichMail) with SMTP id 2ee16b0d2299b5e-54cdb;
	Mon, 30 Nov 2026 15:15:38 +0800 (CST)
X-RM-TRANSID:2ee16b0d2299b5e-54cdb
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr02-12002 (RichMail) with SMTP id 2ee26b0d22987bb-7329a;
	Mon, 30 Nov 2026 15:15:38 +0800 (CST)
X-RM-TRANSID:2ee26b0d22987bb-7329a
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: netdev-bot+sashiko@kernel.org
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: ethernet: sunplus: spl2sw: fix OF node leak in spl2sw_probe()
Date: Mon, 30 Nov 2026 15:15:35 +0800
Message-ID: <20261130071536.1970-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <179585308901.3135.3807804002976380282@kernel.org>
References: <179585308901.3135.3807804002976380282@kernel.org>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Hi,

Following up on the two pre-existing leaks the review noted:

> - spl2sw_get_eth_child_node() returns early from inside
>   for_each_child_of_node(), and the port_np reference it returns is
>   never released.
> - phy_np leaks on the error exits.

Both confirmed.  To keep v2 focused on the eth_ports_np leak it set
out to fix, I've sent these as a separate follow-up patch
("net: ethernet: sunplus: spl2sw: fix further OF node leaks in probe
and remove"), which additionally drops mac->phy_node in the
out_unregister_dev unwind and in spl2sw_remove().  It applies on top
of v2.

Thanks,
Zhao Feng


