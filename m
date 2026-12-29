Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544333;
	b=Ao8upeR731t1n9d7RXzNYfUwnsvf1tKImFCYHlWujngxoZjZJMXxRnh/9W03ktXR5Azm
	 VnKL4p/sqzPIxypkZBk4VjMy42R/22i/CnsTTGlE2OZGnve/dfLy+QuW8g7fM7o08IDdv
	 l6hGmF6VQNDZwPQY4NVnOBXW1nw3yiZ3pTL8WERza224QAZWASxDDM3EPwxZ5CWbMZLe5
	 fuBaKbXkJocBMc/d5OybAfh9rMISiOkOu+SaPnwm55I9E22PUZlkPeTVzTb0irFB2G0Ay
	 aXEaZlit9U5uhDo0+s9oNm3RZBZLh9o4BWrUZCnR7k2f0QPHqT0IaPSJyNHIr1ytKJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544333;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=nkKk3BL8m00d89t6w5NOEINUH2M6fmMfEH3+28wOd70=;
	b=wlBSgiDDD9ikstTgXPKv0hu3mEsIec7bOXulbGgXVtHD4ElecnGyfAieJ6YnUa0ppiT5
	 kf+0MLufZO68el0xy4kyt45C2vo+94PPKFdmUYB/3+7SzsU54A8oEPtMSKOJH2MC20qdC
	 lH3PW2FDs6qYVG9IqvBKw6s2UZ1HpY0XZ8ba13CgI96jXQ+GhdC3Vx8Stxc4vMzjaKIfF
	 AFlsAFh5r1P88grYrVjI8T80maZqMwMRFsTL8DwiE21FDUxlOOw3kDRNia3N85PkTGQIc
	 xcgB/65OkFfylKSnMifjngnxqE0UofjeI17E8+AX4Wgj++SGmmm+juB4FJurt+lgPqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=JVVmgopA;
	arc=none smtp.remote-ip=188.68.63.162
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2716E606A31F;
	Tue, 29 Dec 2026 11:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2716E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=JVVmgopA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798544321; bh=QxaMMrANP4gdDOuTzoluEjgbIX61NRCNnVsJ5DN0jsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JVVmgopAcUplB8AHNRECm3BBaXYWf4n1wEyFDL7YgwKo+p/lEJntORM1xQYUdotKH
	 eQyfeSWAmknqEI2uPUdVePkEuUtWDG94CuP5xZ/HpUi+4T2L7Po8AeDC+PPY4rOTZt
	 mN7+5moYUF3GNbqiPxDuPSB9cEs4XfqZwLM7VouDqZgMT0PxQR5ewWfxJQnQAMzvdC
	 uOAkXcp+7ea0dOoCeKKtDKN5s1GtxaR1KDtT35KZ0YPMbO1gmiXtHalFTW0Sov4e/X
	 oc2cmwZ+JfkP1aZm2kWDU5avBttNX3hlT1oWmgwOOPTN3YlJR/n22SquLsn+YNFRpY
	 RoqvBL/rknCXw==
Received: from mors-relay-8201.netcup.net (localhost [127.0.0.1])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jzB6n2lfpz49bJ;
	Tue, 29 Dec 2026 12:38:41 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8201.netcup.net (Postfix) with ESMTPS id 4jzB666nNFz4Bcj;
	Tue, 29 Dec 2026 12:38:06 +0100 (CET)
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jzB635xKbz8sdn;
	Tue, 29 Dec 2026 12:38:03 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id 331B980168;
	Tue, 29 Dec 2026 12:37:59 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Christopher Griffin <christophergriffin05@gmail.com>
Cc: Alex Elder <elder@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 3/4] net: ipa: Make room for a full
 INDICATION_REGISTER request
Date: Tue, 29 Dec 2026 12:37:43 +0100
Message-ID: <20261229113745.322359-1-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228-ipa-four-fixes-v1-3-644f89377e7d@gmail.com>
References: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
 <20261228-ipa-four-fixes-v1-3-644f89377e7d@gmail.com>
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
X-PPP-Message-ID: <179854427948.2669795.9965938360091769410@mxe95c.netcup.net>
X-Rspamd-Queue-Id: 331B980168
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: EmMS8OlEq7R2WQzoS9yU0tjGOJqd7rxfa34URxO8vg==

Hi Christopher,

On Mon, 28 Dec 2026 09:46:58 -0600, Christopher Griffin wrote:
> The impact is small: it takes a modem that sends more than three of the
> fields, and none is known to do so.

I think the impact is a bit larger, because this also works without a modem.
The QMI server in the driver doesn't check who sends a request, so any local
process can send it through QRTR. When an unprivileged process sends a
request with all five fields, I get

  BUG: KASAN: slab-out-of-bounds in qmi_decode+0x166/0x7f0
  Read of size 2 at addr ffff888003b10194 by task kworker/u8:0/12

With your patch, the request is answered and there is no report. Maybe the
changelog can mention this, and Cc: stable would make sense too.

I also have tests for the bugs in patches 1 and 2. Both bugs are gone with
your patches. My tests don't cover patch 4.

All of this was tested in QEMU with a simulated GSI and test code in the
driver, not on hardware.

Thanks,
Philipp
