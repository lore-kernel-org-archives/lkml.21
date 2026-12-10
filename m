Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918867;
	b=LJXC9GO14KRIACERv3H1ntLw0Od6MjBPQISGdVICQnwA5Zw0bY5E5Rqa1Jg/ebtyVkJJ
	 dQa2clJLTEIW529YRYuvzXMtCs3Mui47llIAsseXiqYVZrzmITufrJOL5s1+3hF10BVmU
	 NJjuvyWe1EWsrPNb7goCt4/572ff4QF1yfXYwEwnxrRLX/ekYAGS4gfPAtYk40MvyhDrh
	 9OSed2YnTf43UhQH1rw/XFIxtlY+3/fKnZ5vq1ShE+ay3Muusx0KjMZQxld6MNlt4g8ti
	 viyjebul8xQJrv2Rmp4LMqitoQTyAcEue9EYd9BmI3JtHkp4kfxRYfi8xYjhsEk1ctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=AAEa4IRu3giTkDRlS117Qm5W7LjZfJxq5dJ3wmxehZQ=;
	b=PEcm1K3BhfWNkbpSW0p+X+er566Px5AvIk1XllV6Z0oMHglZ6kMPu++UWCwkt7JvLuIe
	 zjVepBD1oEGLU9C1mYATniS3SJ4sKDVaFHuvCplzb8LFVfkVoc2PQ30V80i0szW2AMm1f
	 v/6lAJuMNQAg+dNQ55MAeoQh/knWnDoY5npSMB49XsZjsvSRSnm7ypMJi+KccR3KoKK0I
	 Sf/WwCqxtnTHNxXfSKTNVPP75q4zryXh2SpEOOCN+bAcIhBYzvNjUnX0oiGVivkbvBLOl
	 e8QsT4dYUaOKL52UEz4C8N1IOw2QZNPLEuyA4vXdKN031dlTxGDstFLXDfesUPN7xKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=CR5B2KHM;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26597606A31D;
	Thu, 10 Dec 2026 16:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26597606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=CR5B2KHM
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFr7g009814;
	Thu, 10 Dec 2026 08:07:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=AAEa4IRu3giTkDRlS117Qm5
	W7LjZfJxq5dJ3wmxehZQ=; b=CR5B2KHMMesjFPmeqgYugOnmxJkD8jUCpbtV7hk
	Yr9V1c8wNKM5fbzckcisCWTFrfJv+jTana0B78qUgILa+oTQN011jFlJDZ2g3jmg
	tS544U4+F9+3O4HFAKY2JFAmlfeB2mjsLAHzYoA6WPha6jykryc1VXHvqGK2D11Q
	OtuaGNkX+beDAVwRQC/76RpZ/NcznRSdzbOQOfK53cFzwJmJgGCvC8r/fDf0XoV+
	yNxEOliuhT8wddR2yuCpB7nOuW1njjKCdyiVY7D08fL3JHdolHUXSSn22VGKxJuW
	/n+ga/D2pcQhBSGWGV7WyNlA/S7SvhArRIT13j7TZQcoxtw==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5usd1s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:07:45 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 08:07:14 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 08:07:14 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 9989B3F70BB;
	Thu, 10 Dec 2026 08:07:12 -0800 (PST)
From: <nshettyj@marvell.com>
To: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Nitin Shetty J <nshettyj@marvell.com>
Subject: [PATCH net v6 0/4] octeontx2-af: Fix BPID handling in NIX backpressure enable/disable
Date: Thu, 10 Dec 2026 21:37:07 +0530
Message-ID: <20261210160712.2112829-1-nshettyj@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX/45/b4wg+OYf
 bmYg+xIKnWLtzREgY0vlTIcaPCvc+BhhfaAB+390u2X3sXv9mARVY4eCmDxZKrbq5gF9Hmmm6DT
 lN5fIqNbtDai0AQgAl9Mm5w//o2aUhskueWD2z9tdf93zU4g+/HpBy4HyCfHT/qdAb66yNxtDdz
 3pE1bX9aC48+3tFvSVU/baOyyxRf+8n51H7rNxS9S/vtfRUXX//FzE19qB6GTZCS8mT75HM54Y4
 lkNPpni6Jx+pwfZTOXxn0fxnMqIihGf+5XO5sHKl8PzTdKxUZ7SowHDHsh0b0z8dRqmFKLgsUNb
 p9zgFcWgTLprwNRvxoVYneRryDF+hWOOa1FZqn79RDVGwPFllEgFtH6f7sEogGP1IoYDhi0epgk
 +9V7Pa4cQ80I2T3oC69Vdypb1jKiaDUMDuSrrf+41ltDwD0mAS4E8tZIh+5HNDI4yMyTR71CsNo
 y8Tgzubhpq7D9x3+btw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX1l/uR1SIVnxx
 Neylg8ze7gp62LAFDC4WfihzOSIqby5sy8iV9O2kgfrmhTsC17gXoC+4DS801W5f8hz7cNcKpWn
 KvDVFjLzwGaB0K6+5geTMdKJ6UZdI7I=
X-Proofpoint-GUID: Mf86hX1tBHC21c4qSP0iNEn-vXyNK1An
X-Proofpoint-ORIG-GUID: Mf86hX1tBHC21c4qSP0iNEn-vXyNK1An
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ace51 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=VwQbUJbxAAAA:8 a=M5GUcnROAAAA:8
 a=HFNB8qcpI7WvX6FMGkoA:9 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

For LBK interfaces, nix_bp_enable() allocates a BPID from the shared
free pool on every call to rvu_nix_get_bpid(), including one call after
the last channel is programmed whose result is never used, so every
NIX_BP_ENABLE request leaks one BPID. While fixing this, several
related problems in nix_bp_enable() and nix_bp_disable() were found.

This series fixes them as independent patches, each with its own
subject and Fixes tag, so that they can be reviewed and backported
separately:

Patch 1 checks the result of the NIX block lookup in nix_bp_enable().
Patch 2 fixes an endless loop in the mailbox handlers when the u16
        channel number wraps past 0xFFFF.
Patch 3 validates the requested channel range against the channels
        owned by the function.
Patch 4 fixes the BPID leak, the out-of-bounds __clear_bit() in
        nix_bp_disable() and the release of BPIDs that a channel does
        not hold.

The code changes are validated on CN10K silicon.

Changes in v6:
- Split the single v5 patch into four patches, as requested in the
  review of v5:
  https://patchwork.kernel.org/project/netdevbpf/patch/20261207035221.1170815-1-nshettyj@marvell.com/
- Patch 4: release a BPID in nix_bp_disable() only if backpressure
  was enabled on the channel (BIT(16) set in NIX_AF_RX_CHANX_CFG), so
  a redundant disable cannot free a BPID that is in use by another
  channel
- Patch 4: retitled to cover BPID allocation and release, and dropped
  the reference to FLR reclaiming BPIDs from the commit message

Rakesh Kudurumalla (4):
  octeontx2-af: Check NIX block lookup in nix_bp_enable()
  octeontx2-af: Fix channel loop wrap in NIX backpressure handlers
  octeontx2-af: Validate channel range in NIX backpressure requests
  octeontx2-af: Fix BPID allocation and release in NIX backpressure

 .../ethernet/marvell/octeontx2/af/rvu_nix.c   | 172 ++++++++++++------
 1 file changed, 120 insertions(+), 52 deletions(-)


base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.53.0

