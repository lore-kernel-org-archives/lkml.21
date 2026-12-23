Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035385;
	b=cEjAJp1/vXsWwzJ/1jIlSO6/wWLZzRMjoWZzjJQ8fRwaqQGg6S5ICKiAgtEWPeOPWJT2
	 5y1DhSVSxnSHeYeCV6tB/W1yGm2v9I8/obNetu7RBHMABb26wgzfy7Sum7dfVCEfwMfwK
	 p4YUj4ndX+DriU8FdazjFd1gIjh7qLYZw70xm5CdRQLkNgcthsRux+s9B9sfTYdrIlofe
	 OL0ikzyDTE8qhttUE1HoHNexMXK2HLISrPH7fd2jFaN/jqRCAHcnU52ja/NIRE16AJbrn
	 TsNWSHpshp98vlX7tPRNkJUQ4r7BFebIn8ki0bDqPrEu5lkBC+PaZaKiaglQpDBV/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=hwFHgU9H71o0JO5+CH8sSba9V3AKZeHQkhoD5uwdOlQ=;
	b=xeQmwc5u78QMjDXqPgCP83LMFa+74UW6mmflAPh+Omp3H3UBbQJallDEDtYzvi+3Rin3
	 /OvoW8O6J8HB20WLcSGaq3wvRrhwSzCCbg5Shyvaaic2YW+15WISAfquURZMQEhUw0qoe
	 ODo3tMHzHGuhUpvaVjAenXsMJ2x2gp5v52HdJeIUiVHV55CUlMhKLaQzH/jyqlyAM1UKK
	 3GSdQbPLVbVUDXu0ompHcqM0ZiQaD7Ahg+JJh8NeWLvU2Xy2ewf6cm5ykQJ7qMs1mSm8J
	 nFVEwsICT8Kgj06JmZEqLogkbOO3d3BqEU5XKyzEsddFsK+Ws+kGNIz6LIT8/34fxlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=b7pnWFKx;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF9B606A31F;
	Wed, 23 Dec 2026 14:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=b7pnWFKx
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCZkEB2983205;
	Wed, 23 Dec 2026 06:16:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=hwFHgU9H71o0JO5+CH8sSba
	9V3AKZeHQkhoD5uwdOlQ=; b=b7pnWFKxki77SZrS0IzQvOvcOlKgjGNFrIB7dR8
	C2fva13qWN7+lie+WaXx46j2pBvSr6JBQhAZvfKqdEIvQcED065SNFDT5fYSCMNC
	yguGNSyR6xCOHFapvBv8R3rNL9QdR+YqxmScNa3Qbq/GGJ3aAck2TduQtdk1E63k
	Sy1wJAeWFR/qmU045WAQeABXUdjCUnxIUA3y1dcptiiuGEho9fYUn9l1J3tE9+xQ
	NWA4tSCukCwmAVWeZdLf8nWCbhddg9rWu3Ld0WmCveYJTyS+N+JHbGq8GKuqjrBN
	d4SeLPNtwJMD4hTfiuMxLhAnDEnZQDTrhMZwD2rzvGRdquw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jqpcdvsfd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:16:16 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 23 Dec 2026 06:16:15 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 23 Dec 2026 06:16:15 -0800
Received: from hyd11181.caveonetworks.com (unknown [10.29.36.134])
	by maili.marvell.com (Postfix) with ESMTP id 9CEEE5E686C;
	Wed, 23 Dec 2026 06:16:11 -0800 (PST)
From: Nishok A <na@marvell.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <sgoutham@marvell.com>,
        <rkannoth@marvell.com>, <gakula@marvell.com>, <bbhushan2@marvell.com>
CC: Nishok A <na@marvell.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>,
        Subbaraya Sundeep <sbhatta@marvell.com>
Subject: [net-next PATCH v7 0/4] octeontx2: CN20K NPA Halo context support
Date: Wed, 23 Dec 2026 19:45:57 +0530
Message-ID: <20261223141607.2146054-1-na@marvell.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX8e1DPaevXBnB
 uK/MYrdZo1crhcDxn+nG8sJTBONI9+ly0nmAtLRgEZzL9mDKQ/1YT8qEDRcLz/GJV/JLw1JVTAT
 R0TrtUmF53NbkLbFrkXHzATA6TNxRIPYbuDfF80Kqc+OmLGqOSQj6IVo0KHCfBsNU0yZKLDNjkV
 I+LHlIgrAWk4cszdIySpDRKifCmqpmlPWlHZGWNkyIX0W3JkHQqBB1HSBnVb2D1H1LBbzayIlMK
 LlONLuU6e+4EvPJyT9Xhy4NnJiqd+kICX2XBhJVAfYFIW/y7S2vfAdFa8D5wYPsL5fe2/NHcO4f
 Ry3tDaM8Y5IHu1uXtTsWxgjxxEe2l8sNkQrW5dKwnSwn0HhtsYNp5CfrcXokpiw2i97DXKWocwf
 fWYcc9XI8jFq8kPMtykBGNlkfJtuJxsJXXLFoNIP2GOKPY6io8B1uryeVJp7RHUzz4XhG8QbgYH
 Ybjx6kNS0/oV/8/ZD6A==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b2bd7b0 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=VwQbUJbxAAAA:8 a=M5GUcnROAAAA:8
 a=NpmGLKcmrR6cRFjrAQgA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: UKr2YI4J1qUsnlBmMlXxIGAEhd5i25iX
X-Proofpoint-GUID: UKr2YI4J1qUsnlBmMlXxIGAEhd5i25iX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfXyIb5X51BtDyR
 s9VCnNepOXNdoJtAS015vjaHwmtX9uRK80gXsi8lHGj/IZEJFlarMcZ9zOTgjOYxwlUTqsfTkv3
 nTZxkSCWpVsIlYJCS9DzaS3/ciiDrao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01

This series adds NPA Halo support for CN20K in the octeontx2 AF and
PF drivers. On CN20K, NPA supports a unified "Halo" context that combines
aura and pool contexts in a single structure. This is a simplification
in hardware so that there is no need to initialize both Aura and Pool
contexts for queues. Separate Aura and Pool contexts are needed say if
we have to point many Auras to a single pool but we always use 1:1 Aura
and Pool map in Octeontx2 netdev driver. Hence for CN20K use Halo
context for netdevs.

The series:

  1) Simplifies NPA context reading and writing by using the hardware
     maximum context size for all context types.
  2) Adds Halo context type, mbox handling, and halo_bmap tracking in AF.
  3) Adds debugfs for Halo (halo_ctx file and NPA context display/write
     for HALO ctype).
  4) Switches the CN20K PF driver to use the unified Halo context.

Previous version (v6):
https://lore.kernel.org/lkml/1779792447-5593-1-git-send-email-sbhatta@marvell.com/

This series was previously posted by Subbaraya Sundeep. I am taking it
over from v7 onwards, with his agreement.

Changes for v7:
 Dropped the NPA DPC (diagnostic/performance counters) patches. The
 Halo context is now initialized without a DPC counter.
 Fixed issues found in Sashiko reviews:
  - Halo enable tracking uses the typed Halo fields, with layout
    asserts for the request structures
  - Disabling a Halo context also clears its bp_ena bits
  - Context lock and disable failure messages report Halo correctly,
    and one helper updates the aura, pool and Halo enable bitmaps
  - debugfs keeps the upper case AURA and POOL banners and the Halo
    print function takes the cn20k response like its siblings
  - PF frees pool->stack on the error paths of cn20k_halo_aq_init()
  - The PFC BPID update no longer writes an Aura layout context to a
    Halo on CN20K
  - Updated the commit messages of patches 1, 2 and 3
Changes for v6:
 Fixed possibility of stack corruption and double free
 errors as per Sashiko reviews.
Changes for v5:
 Fixed double free of DPC counter in error path as per AI review
 Modified commit message to state that backpressure
 is not supported currently
Changes for v4:
 Fixed DPC counter leak as per AI review
Changes for v3:
 Fixed all AI reviews
 Removed inline for npa_ctype_invalid(as per Simon)

Changes for v2:
 Fixed all AI reviews
 Removed inline and added const for npa_ctype_str(as per Simon)
 Fixed build warning flagged with W=1

Linu Cherian (2):
  octeontx2-af: npa: cn20k: Add NPA Halo support
  octeontx2-af: npa: cn20k: Add debugfs for Halo

Subbaraya Sundeep (2):
  octeontx2-af: Simplify NPA context writing and reading
  octeontx2-pf: cn20k: Use unified Halo context

 .../marvell/octeontx2/af/cn20k/debugfs.c      |  57 +++++++
 .../marvell/octeontx2/af/cn20k/debugfs.h      |   2 +
 .../marvell/octeontx2/af/cn20k/struct.h       |  81 +++++++++
 .../net/ethernet/marvell/octeontx2/af/mbox.h  |   6 +
 .../net/ethernet/marvell/octeontx2/af/rvu.h   |   2 +
 .../marvell/octeontx2/af/rvu_debugfs.c        |  83 ++++++++-
 .../ethernet/marvell/octeontx2/af/rvu_npa.c   | 142 +++++++++++-----
 .../marvell/octeontx2/af/rvu_struct.h         |   7 +
 .../ethernet/marvell/octeontx2/nic/cn20k.c    | 157 ++++++------------
 .../marvell/octeontx2/nic/otx2_common.c       |  12 ++
 .../marvell/octeontx2/nic/otx2_dcbnl.c        |   6 +
 .../ethernet/marvell/octeontx2/nic/otx2_pf.c  |   6 +
 .../ethernet/marvell/octeontx2/nic/otx2_xsk.c |  18 ++
 .../ethernet/marvell/octeontx2/nic/qos_sq.c   |  20 +++
 14 files changed, 446 insertions(+), 153 deletions(-)

-- 
2.43.0

