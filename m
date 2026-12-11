Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025140;
	b=3L3uXdzQMSfJTjHbTdS17i5Ic//CcBEzhBaeU5tmRCIE8UYTUfmyhTw4PkXyWT1I6NQ4
	 hEO6oMZuz3hWICsm/Q9qcdyquAQSrtXofrDzKCQztH2uLpMHWPkq1i1UDrzkFBSbhQ9wQ
	 AHDJUCzLaJg1l6FkoDajE2wAQD1ItTkB8DDvT2Zt1UM1QLKdzy2FONHXmi6M+f/uJinCQ
	 fLn/weP8EBrnzh1mlPooitKjk1pEDyRB2+9onCw7sujYyAgFCv18KDCzXjypSxqrVhiDQ
	 VZmyiXmOX0QhsRVv0Zv5XaP9UNFxvu3YHgDoPtpwl8wV9IJKVgat3m9GXk+lwT+Ypwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
	b=I8PJ8PH9+Fc2rI2ShxztpIwSWCjBFLmHVvyNL9e23/gtRK69d0jJO7a6mYtBoGsWuZ/g
	 Jd5TTtrWFvgsPm0x8CwOruvuNw7TYH8uVvxDC+Idd++hUI/2VK+bObg1Hw2IVuRZsJKuG
	 qF4SQfDdQUFOXaO96PZLAOwAe0KTXvx+G4+H3um7fJkWvGiuvXvOjmo7N00w7Ev+nj7EF
	 vVpG///aCbGY9gHf5r1EfcWMF6hqIwp0p9nid0LmA308qORSdu9A9UNlZ6N2JEMFSY8uL
	 zGqn7RDSo2E8wQ7e1015AcTMsZWq0yhvM3c2CfLVkJgw1C5zck6m6Ihxt2QytT5C1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly39tLRZ;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6481606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6481606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ly39tLRZ
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6b1afdf5196so625712eaf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797025139; x=1797629939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
        b=Ly39tLRZL5H4oo1EB6yTI3qcEewJNULxKSCgmbmqfU5PEOTT+gwgzkg3ZUHOW848Mj
         54gwXWJEXSOY7nE8+yym12ZgzVJv7r1K5SnyDwIkGuwdFziDZwnM136QoZ58ODQAh+tf
         NRiDWuudWuqHpQGdg7DP9nc65MNHALT5NkW+zLO2MA+A90kZEM6TcrEu+sFz1fXzQ8p2
         roE0nIjJkoEmgA1FCipng/0YJRVX7H964EAsIutRR7R33mPFBweWzNqEqicrpzCVjW6K
         0ChjZxECrNR40eL2EFYxsYUh+4nRyrDASMTfDsWT7E0NVu9z45BlzAQNIXwQSAxVASx7
         pYqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025139; x=1797629939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2aoONwPvYYD07Wp74Fk+31sI1qaIhjenlLwCRqtXdc=;
        b=CZwdiO/zMszHVisNDmT1h0oyjlQygntieb1Wp6rVtizyniWfkN+yV9/zOXoj8QpgX/
         Ruzba3SR21f8o793uG1V7zhS+Ea2s0YrzC65wieSNfwLYQSUs4Eq6kYiY7vRxFK1ZdTu
         Cy/Ys69X/xDi5bBuhubX4gZRfcK+BWD6k1rNkrpK504FThshJuvGFUcK02abUn1qayGN
         Mh6lA41xNH+ewziSl92abVQuCSXxzaoV2QA0KGGqXHhFqHVmNN0HZQAecmnZExreLYhT
         L9D9fDzEPde1SwyGoq7LrTIxlxzm65RT+f2hiJPG3BUBMyBntqP4j6kRvhPyR9fWj/rb
         5MPg==
X-Forwarded-Encrypted: i=1; AL+hErGTT409NGaYFeQWiRZHyxDnNFzw00XtXpQ/K26R0KW9BxtDR/hkdr+dRI/4z2Zy5+YO05nF1HcItSceBNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ho9AHvRrJsum0EyHv8WRxemOOx2qHVr+UNxsUWaYB09jx+blQ
	jAshPP9TAWB3FdMqjqb5BI8krSDuTFk+d7UDCb0DostYXi/lIkSw/5e3
X-Gm-Gg: AZFdTZfEPE85GJgta8SaTLO0SiqfvPJg7u3BNNN/ulCInYC2NbHt40SL7iQ6u/HVVNX
	1maNvhLY3fdESuPCq6qUTgveFRoALKs8rBMZZ/7myEjhZdZ+CSG9F1S4W4jAxYc51evo4RVwpx0
	VZoLL7puCoPNvAfuERWtWWL3wYFJ9GuLSCey48LjLtrFedpZ5G0slmXlk3CBaRe4oVvIH5tuLYj
	CfmViWeL2suNXIyLSLCYHfxTaqG+u9oeaT4yrRz8qre+TPRmXPl/nfCQapZw7eQnZdquoXtNUVF
	8CsyO1+1Od2fuwP0R+FdfLlQVfAteYMtO/XbW56YSTYZ8gc62HyZMQhs08+a4QAK90f93JkR6DR
	SaI49i5a4f1UE81ZQx5g/sLG9eF3sIetOwLJFxELEACxYNWycVHfTOufu9rUOx7sNnQ9hEfJnJb
	by3Bo01T4rJJmVeImv/QUV3Zp/jDL4jjS//GYh60S4rToT6Q09raFPQY2Aoce4ocbBPCsSFiskW
	zTtIciN4ufFdg/RFnc1TDvHqg5+IBquErXycT72eUmhgkjJZrHYVLFwURW8DfMUBrGxrkrUzPl3
	VI0pFhZLTzGlOUk3Yqm9wEg3xQvwidooK8QlNLoJXkrq4Ztcw2ltWc+z4Pa4eLrAlzPoG3gfA8q
	FfCiWjmFzUu1gXYeMkX/rKHX48w6ilDJ15qY1Rm1YHHXVVhyj9W001WIXwayhSDQTcQ4=
X-Received: by 2002:a05:6820:609:b0:71b:7f8a:be6a with SMTP id 006d021491bc7-71c4cf09fcfmr3341959eaf.19.1797025138871;
        Fri, 11 Dec 2026 13:38:58 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5aae08d3sm517988eaf.4.2026.12.11.13.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:38:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	Jan Beulich <jbeulich@suse.com>,
	xen-devel@lists.xenproject.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH net 0/2] xen-netfront: release TX grants safely on disconnect
Date: Fri, 11 Dec 2026 21:38:30 +0000
Message-ID: <20261211213852.642577-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for TX slots whose grant the backend still uses.

Patch 1 makes xennet_release_tx_bufs() free a TX skb only after its
grant has been ended. The skb head is usually slab memory, which
get_page() cannot pin, so today the head can be freed while the backend
still maps it, and get_page() warns about it since v6.14.

Patch 2 keeps a TX slot in place when xennet_tx_buf_gc() fails to end
its grant, so that the disconnect path can still release it instead of
losing track of the skb. It relies on patch 1.

An LLM helped me write these patches. I did not run a test: there is no
Xen guest setup here, and the bug needs a backend that keeps a TX grant
mapped. They are compile-tested only (x86_64 defconfig + xen.config +
XEN_NETDEV_FRONTEND=y, W=1) on net 035e85510185.

Yuho Choi (2):
  xen-netfront: don't free a TX skb whose grant is still in use
  xen-netfront: keep the TX slot until its grant has been ended

 drivers/net/xen-netfront.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.56.1

