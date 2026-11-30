Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013627;
	b=b8oADYH2Fh6d/6eD25p3UhLt4bckKYU0VPMEb3OusN64WkjxxUqKXBaZ+zloXvNyrjF3
	 EHDvq7OxblcF3U31qzqDux9Pqj2nTC62pVxUjUGph048G4BeUYCtB1JWHFlMoA1WsUnny
	 ATa1dil6XDKq9KDn0nH8I9sQEBGuM6ayhHx2ltlh2hfWHEmt0xHedM1lQ2gX3VwVBLTdU
	 42OXjjQHh4AcPOZNdqp2EjlacwLfEvphU3DMsqruHGuyUj44TIoLmWntbV19L0pvX94Wm
	 AszEg0WmO80o03h8ZDd+BIDVMnVGHqFzR6tUtviLNwHcSZfSkreQTOXWGSKvTtq5V0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013627;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FeZUk5Bd4rHMzqZL/pDmu+h68PWSw8PeqRlfF0vTPaY=;
	b=ksqWSsgd/xF+r/ROQvxz5ZpbX09LXIP7ictzeXriK+i102KPF7T26taVq9hkJ7F6Nw1w
	 xvIfw+pkvR9OOzTSycEocnrCRkGgkySFBnsEbYjTt2J52Q1GCGjXy5OFCBPWbcJ5iJSqf
	 YTO4fM+nYQH1EnYxLpuz0C6uRlEk4ni6CQ05D2JEg1yEFyzOP8uRNWZtfdjXl3bWQzcTt
	 wrYrGJBRKAb/dvbL6psiVI+p6JK73KNdGZOEvb5nHaMpiq77VDhIecCD064HemMoH2JYT
	 vjiwt7RXkr2w2CqZ4OaB6+Iap7uF44n+FWY6OzWVJ1HzE1jkGdYGWmx0VBjPIlxIkqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=RCrIvNCn;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C79F7606A31C;
	Mon, 30 Nov 2026 04:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79F7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=RCrIvNCn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=RCrIvNCnshGVe0xGT2U3YoW3Fu+2tda+UEEKx5Fqap/0xF2m1FIng6pq9ijfR+QoUSVO+mO6OVY5v
	 k50MigTQskO7FtaAfQqFVjw+FwYlkiIvr45svh3/CCdxhN0fAm/IIwCwCA6KCI9JeiVAovTLiKrR65
	 U6GW5jeWALFBwqD8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b0cfe37d29-78291;
	Mon, 30 Nov 2026 12:40:24 +0800 (CST)
X-RM-TRANSID:2ee76b0cfe37d29-78291
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0cfe36199-e663f;
	Mon, 30 Nov 2026 12:40:24 +0800 (CST)
X-RM-TRANSID:2ee96b0cfe36199-e663f
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: netdev-bot+sinfo@kernel.org
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: ethernet: sunplus: spl2sw: fix OF node leak in spl2sw_probe()
Date: Mon, 30 Nov 2026 12:40:22 +0800
Message-ID: <20261130044022.1484-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <179576579633.3294.1181547324454104776@kernel.org>
References: <179576579633.3294.1181547324454104776@kernel.org>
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

> - Whether the issue was actually triggered, or is only theoretical
>   (e.g. found by code inspection).

The issue was found by code inspection: an OF reference-counting
audit of spl2sw_probe().  of_get_child_by_name() returns the
"ethernet-ports" node with an elevated reference count, and the
probe path never drops it.  It was not observed at runtime.

> - What hardware the change was tested on.

The change was not tested on real hardware - I do not have Sunplus
SP7021 hardware.  The patch only adds the missing of_node_put()
calls; it was verified against current upstream master.

Thanks,
Zhao Feng


