Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124748;
	b=e7ecTeIR50pi98VQNb0yGE+cfPy2VskanrulJOGQnWELDQEIhT2xkKIUc6sbvL8VFyui
	 APXS1dBFKYmER2HXFvXrzp86GLYayQ+qKlydhkMA9xIqOtU6pCrmsV0GRZhxruvPKaZFa
	 +7z0gZi94pGO3fK3sSI+CfzBYu23HKF4DaDw4aMoUgXaeVno/BS6364FW1gnanctBplVU
	 lNcDZmJTfN0HAkJ1G1AMeH+Q7GBml1uioNtHPXIRTa4F+dqwETtJQGsYotra8VM31UiBa
	 +Sr99KPTPFc/+KzJxFC5i+12Su0KU6G0sppWe8TWkC/7wYsYOzcvtnSvVTcGRyAv5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124748;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Mime-Version:Content-Transfer-Encoding:Content-Type:Date:
	 Message-Id:From:To:Cc:Subject:X-Mailer:References:In-Reply-To:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:
	 X-Source-Dir:X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:
	 X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=DCqB6Aol65UsllUb4x2pxD16IbEYzKn51iSZrlv8iSM=;
	b=ODoCaRf43GgalAgb7lp6PWtDjCzW2s5NDHp8NGd2jTKTJYooQB3TbMA3EqvRhunCY/Aq
	 f1k8paR1NLjiXwGv3fQhvX8LWuWqp8c8acWYV3MezUIvrtiwyReEl53jSDN+9erlsktzi
	 mXAik7A0JtImC+VsRWYuxjeqG1qtFFOgsM8poAm1IePC6NeFay90dHc9GovytuYLaJ0xX
	 plKFTdBVwkTqYbWN8Rx2uinPQ7BjI/hi0Pc8va34FwIYr3zriv0oWsQqB0BpQKlHLJVHw
	 S2HTH22lJhTWxK+sG1JTbhwDFeEhe2ukxT0YzevXOsD2pVOHV3AR/k7I0S6EwrvYxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cetola.net;
	spf=pass smtp.mailfrom=cetola.net;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D02606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cetola.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cetola.net
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id c7cDxa9Ro4vCDcYEvxrOu0; Sun, 13 Dec 2026 01:19:01 +0000
Received: from box2192.bluehost.com ([50.87.253.143])
	by cmsmtp with ESMTPS
	id cYEuxj44AYsqScYEuxJFFy; Sun, 13 Dec 2026 01:19:01 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1df285
 a=j14/dPpTP3/5aO8YB4ELDw==:117 a=j14/dPpTP3/5aO8YB4ELDw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=jNmq5YGq058A:10 a=wTo936TsAAAA:8
 a=wSxkZPFN328fUzPZB_4A:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zZCYzV9kfG8A:10 a=J3I8QpufI4RFOXkfet32:22 a=dWMlSAZEh1Dptg_Be0X5:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=cetola.net;
	s=default; h=In-Reply-To:References:Subject:Cc:To:From:Message-Id:Date:
	Content-Type:Content-Transfer-Encoding:Mime-Version:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DCqB6Aol65UsllUb4x2pxD16IbEYzKn51iSZrlv8iSM=; b=bJjRIfMXxCRKIMq++GJ+NQBYCK
	tabTna1j1ocRV2HfhUu+y1BfmOHW+Afpzxd5tWMz3KTA/Ghrb6ngcA0Y7i6BTXJxX1l5IQ3Gbugi1
	3I+dC0nXQn5NR2jsKaPWKh/jrlYQjlVjuVJd07BLxwpiKSJvpS0htel2ewtP2QuO/NYU=;
Received: from [71.238.14.13] (port=56550 helo=localhost)
	by box2192.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <stephano@cetola.net>)
	id 1xcYEs-00000004BRN-238f;
	Sat, 12 Dec 2026 18:18:58 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 17:18:53 -0800
Message-Id: <DNJ7JSZ35XPD.1GI4BEOO41C7Q@cetola.net>
From: "Stephano Cetola" <stephano@cetola.net>
To: "Yixun Lan" <dlan@kernel.org>, "Adrian Hunter"
 <adrian.hunter@intel.com>, "Ulf Hansson" <ulfh@kernel.org>
Cc: "Long Wan" <long.wan@linux.spacemit.com>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, "Hung-Chun Tseng"
 <alan.tseng.cs@gmail.com>, "Iker Pedrosa" <ikerpedrosam@gmail.com>, "Anand
 Moon" <linux.amoon@gmail.com>, "Trevor Gamblin" <tgamblin@baylibre.com>,
 "Vincent Legoll" <legoll@online.fr>, <linux-mmc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - box2192.bluehost.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - cetola.net
X-BWhitelist: no
X-Source-IP: 71.238.14.13
X-Source-L: No
X-Exim-ID: 1xcYEs-00000004BRN-238f
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: (localhost) [71.238.14.13]:56550
X-Source-Auth: stephano@cetola.net
X-Email-Count: 3
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: Y2V0b2xhbmU7Y2V0b2xhbmU7Ym94MjE5Mi5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHAopgduaFh4LR2bzK9tVfivQm64f0tt1oo9hZ31VZOuGswWsudEz545jLAjcWvVnCiY+zYgALlcKk+ig5TMbBO+o1Y8A3ZY/Ov1qAEFcfey1fmHCnG9
 y7DyaRveAwOaabT2gDPy+6K8KOPDtBmuEgU0o1iwiw5P8BMeXq6zjFyByYM122SsfWHr7vmZkr93ivvvgQWwj354CDFbsTc2QU0=

Hi Yixun,

Tested this series on a BPI-CM6 (K1) with a v7.4-rc6 kernel and a device tr=
ee
node added for the onboard Realtek RTL8852BS on sdhci1.

Without the series the kernel panics at boot with a load access fault in
spacemit_sdhci_set_uhs_signaling(). With it, the card enumerates as UHS-I
SDR104, and the SD card keeps working.

Tested-by: Stephano Cetola <stephano@cetola.net>
