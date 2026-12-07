Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608586;
	b=JRijV2aPPysdb6CUbacfeTZ84eGU3vBdIZLnyFBrVS0KjQx6uR3+5HfytW+BkW+x1rm6
	 aHaJC4yviI6HEE5ns559v39RzCllsITDuyQMl62eSSvrwJuYDsyoVViHXOa8eM6+RdYuW
	 RnW4KanCJN4dA0+x9gx2GvHX8rL/e4A0TgE+9ouvQWcbmrL3s0I6mQI1Glb/G744pmavg
	 //ogubtmkWc+cG3yf/wgV0CJk9ParpWgB3LrxcX0BG06LxUoB63+fzY+gDWDWZRjV4eNV
	 l/g2mijeYmNqf1Ic5RsNrwOE5fJVlEnZsJWAZyreu3C1R07w1H866DbN5dTEnPHwcZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608586;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=;
	b=EbOiNuLLB1vRNdcFaEZqvT5g23hlLefpJATkE3DNABERBukMF8u+ZMhLb73jYmDHDQd6
	 h2epvxRzMETt6Q/3YJ5noITf50Xs+ViMuNIq8s768cyo2WD7MLGLjak42nkbEfhHP8Ack
	 NcsgCDiOfpthkGKmfm7/LNjsP8puwiEZXVHIV3bhmAXIanMu1JXrujgrNjrHTqPstoX0C
	 VnZ56lAOUDF1gzDtAsCSpgrrHolVhtTDPqFAjiawwXd93PqKP1wrdWKd2iZe5EL6ZyAXM
	 NzPvbN7kWibH/VEKcmwFbehJXoHvfEclSfvYwcaNMve5UzCos1/NiKZyBV0MczH69zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JQzrI53k;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B526606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B526606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=JQzrI53k
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B71tbfeF547393, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796608537; bh=0Zhdw7M2hnDZG2X9DX7mlly6qSxCcxXLE3xZD8vt9/A=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=JQzrI53kFyiwNSDIRkyEf3G1bYx2Ju9n89mIjdb4I7wCjL/9B5/mGUz6HDrgLjfG1
	 ww/9jlavL8mktYStiyVcVBpqN4HasGRA2IK+Lqt4hOycow/BFgusak8UEQJJiXVWk3
	 shUacL9cXeu8JRUj/3kFL4QC9LUILJCHv+Mdkd9IefeChCusXyx+ltvA7PkhO2SH0O
	 IibrXSAk5qjpHWLQLg+418zBbAQCKjgf9/c8dNnbkQORdcIWFlGdvqCH0GFlfozK/x
	 MGexFmqBl9LfXGhk3BeZV6T7PhVWTKiAkbnahjMZOJjm8jIO/AF3J01DIWKRRrywnU
	 U88x7lbV04eOQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B71tbfeF547393
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 09:55:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:55:37 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 09:55:37 +0800
Received: from cn1dhc-k02 (172.21.252.101) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Mon, 7 Dec 2026 09:55:36 +0800
From: Yu-Chun Lin <eleanor.lin@realtek.com>
To: <soc@kernel.org>
CC: <james.tai@realtek.com>, <eleanor.lin@realtek.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-realtek-soc@lists.infradead.org>
Subject: [GIT PULL] arm64: realtek: Device tree updates for v7.5
Date: Mon, 7 Dec 2026 09:55:36 +0800
Message-ID: <20261207015536.3176338-1-eleanor.lin@realtek.com>
X-Mailer: git-send-email 2.50.1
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/yu_chun/linux.git/ tags/realtek-dt-v7.5

for you to fetch changes up to fab8c0658782454266d6cae725b6683b23590608:

  arm64: dts: realtek: Add RTD syscon compatibles (2026-11-06 15:04:25 +0800)

----------------------------------------------------------------
arm64: realtek: Device tree updates for v7.5

This pull request contains a single patch from Rob Herring that adds
SoC-specific syscon compatible strings to the RTD1295, RTD1395, and
RTD1619 device trees, as already defined in the bindings.

----------------------------------------------------------------
Rob Herring (Arm) (1):
      arm64: dts: realtek: Add RTD syscon compatibles

 arch/arm64/boot/dts/realtek/rtd129x.dtsi | 11 ++++++-----
 arch/arm64/boot/dts/realtek/rtd139x.dtsi | 11 ++++++-----
 arch/arm64/boot/dts/realtek/rtd16xx.dtsi | 11 ++++++-----
 3 files changed, 18 insertions(+), 15 deletions(-)
