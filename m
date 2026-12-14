Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226814;
	b=uhzoUQc2aBD0Nxe4tKQHLm1TUGd//5t0NMNUiTgfyxYGXedOv3tu/iQDf+raBx9g+g42
	 Y3f7kowQVjn8MMtiStJtJ5BSnnEv3yoHJCXuTKXqJiLXrKipiaC8oFFwDrLXZNBOpZSil
	 lqrvht1PzC+SNI9o4WhHSCIvOHM24fiSn07i82sx+OCaxI2Ylni6+pEFlJUCLpZHtKv30
	 b7apveUV9UAsdve7MSAy1lj/YqETCPKKMQwCPgXd70hyTczZocUZ3/7Bza5NIR+0ZN8wk
	 jdyEANyo6MrhePZU5NE1cg06KlSMcaEYWWJSeamXiTiTrJFZbjch5XA/lfySXnCgCoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=DlS2P6k+dEn7PABFK4YIOF+2J4HW41r2dpB5TikkD6o=;
	b=5ovF9bBS16PJqGSadSp8j0PUGTyDTyIrD7jLnk2/dfYbJknrQ0DIBb2l35EYgLu0YOCh
	 UsdzvgkOwRYzyANOUqiZr41XhjdWwH4BSX8C1UtTBdYqgK+fDqKeKOy0vVZjEx9c4Juuw
	 C81jlUCnEkPVprZJdybfRRziMJTt2hl/9Kzf2vSSV2Mh2i20WA1UfRUUuQ3gkwThwLpFs
	 e3zjxMkhKjwChoxNDQ9hNMp/k3M5Cxg1U7gSHBTR2zp5uxOvLZ/2VLC62MS5mpp5SaZy7
	 6042pqFvaWPRYQZ1I9ep1ySyqSs8iIeMaG7z1LyskV0MDEVz+8aza+YrIzxIbQb0QrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=BaNDKVpG;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E212E606A31D;
	Mon, 14 Dec 2026 05:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E212E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=BaNDKVpG
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3dZaJ422365;
	Sun, 13 Dec 2026 21:39:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=DlS2P6k+dEn7PABFK4YIOF+
	2J4HW41r2dpB5TikkD6o=; b=BaNDKVpGtzqQaRsYBfyZBuMFIDBf2IjLwjEbMb6
	B8LOWiOEhgPUP8sb/PAnwd8IFGzKFMURQhpCPZqk8JB2sv6iqaoR1IVHz3RBdQRm
	RChHhJ4V6maW1jlurz6IpmiIoABr/BFqYB9IDLWshaev52esEDWgfbY7amM2oYlO
	SQfRH0cudUsDSKQnjWk/ZKaPGlPQZn1wzFqMkLkomzMnorKCBLeJyFdEQypA7BgD
	UjBmPBEkE4mTUXCwQYevjrWkTJP1bk+BmSYNyAtTqscp2h9HASlCgfpDDVrQZJaY
	eVYVUmgCBYvY5QnFD34GniP/HpsbfIww41RX3oAS02PYPnw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jhudcsv5t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:39:37 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 21:39:36 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 21:39:36 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 682D63F7054;
	Sun, 13 Dec 2026 21:39:33 -0800 (PST)
From: <nshettyj@marvell.com>
To: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Nitin Shetty J <nshettyj@marvell.com>,
        Alexei Starovoitov
	<ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>,
        "Jesper Dangaard
 Brouer" <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH net 0/5] octeontx2-pf: fix AF_XDP zero-copy bugs
Date: Tue, 15 Dec 2026 05:08:03 +0530
Message-ID: <20261214233809.55946-1-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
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
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=Dp/Da2/+ c=1 sm=1 tr=0 ts=6b1f8119 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=Y9BGDECANb6CfkpyTt4A:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: X_iTXPeGRjEAyi_1XSy9nlOmpnXdma1d
X-Proofpoint-GUID: X_iTXPeGRjEAyi_1XSy9nlOmpnXdma1d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfXxzC19YaiAsZR
 eW9gubTC+VoBrtCXZELgIhY6V9SgHGhWTdSDDUs33tICGRKZeWmX4lV6xwo5Xfz0VRbpbYioWWD
 u9stiRNbSxFZwUPguoL0uft4V1MLs3o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX7EULadVBRoyx
 iA4DNQHiiNFOJDkWLOupkY5mF5h1OC+tP7NwLkZCsiyewdCZPDPqErorP3VS+bzsUO0yrIBt75G
 /MH3SO/1Oqbs1kofXX6WcllG22OVkbDjfOfSGP60hvSwAU6OChu2XRUVeFZDzqa6JMXiA/95K0+
 D0EUGh1zx/I5PFqi+qWfe+3gK+s6Mk+DXA2Noj0hBYOkM0Q3o2+mp+6s+BpvD3msuYKPZQh5Cag
 tdVodmTuN5JkPHkTm6WTSuPIootqebRZoeptzLyk4GNIhwsr+vSAm+b3EYjjoFdpz6CIixhUbLk
 bHE+T6xViK1AFdMOyhLDkSQ50PBY2MZwT189HvMqmrCGeiUwZ62f7ZCdZJV20IlYeSlAZJr6P+W
 4Wkg/ECLtqR55+8VhbWpPEMDO7ptW1FHnGR7os+kVjbyH3JGrGagJWPFcW/x36noklpzmKDcXKb
 B5DKH1d1ILutfI9taRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

This series fixes five bugs in the AF_XDP zero-copy support of the
octeontx2 PF driver.

Patch 1 attaches the XSK pool only to send queues in the XDP range.
Regular TX and QoS send queues could pick up the pool of an unrelated
RX queue.

Patch 2 completes pending XDP TX completions properly at teardown.
They were freed as skbs, which leaked AF_XDP frames and DMA mappings
and freed xdp_frames with the wrong helper.

Patch 3 stops freeing already consumed XSK buffers a second time when
the RX buffers are released.

Patch 4 programs the RQ buffer size from the XSK frame size on
zero-copy queues. The default size was larger than the real frame, so
a long frame could be written into the next UMEM chunk.

Patch 5 unregisters the RX queue XDP info only if it is registered,
which avoids a "Missing register, driver bug" warning on interface
stop.

The issues were discovered during LLM assisted code review. The fixes
were tested on CN10K silicon.

Nitin Shetty J (5):
  octeontx2-pf: fix XSK buffer pool attach for XDP send queues
  octeontx2-pf: fix teardown of pending XDP TX completions
  octeontx2-pf: do not free consumed XSK buffers twice
  octeontx2-pf: size the RQ buffers to the XSK frame for zero-copy
    queues
  octeontx2-pf: unregister the RX queue XDP info only if it is
    registered

 .../marvell/octeontx2/nic/otx2_common.c       | 21 ++++++++++++++-----
 .../marvell/octeontx2/nic/otx2_txrx.c         | 19 ++++++++++++-----
 .../marvell/octeontx2/nic/otx2_txrx.h         |  1 -
 3 files changed, 30 insertions(+), 11 deletions(-)

-- 
2.53.0

