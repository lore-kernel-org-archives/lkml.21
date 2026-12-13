Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194093;
	b=rpl6ENBdTlu26A5PmuZs8IP0BtvkgohGA2moPJoOy4nhWoNnLq51YgxPiCQIiOJbKGg0
	 DzOFB79m+diu2YcX3G4vIJ7zWuwSjwAKQgWsnkrpu67xaob3FQl7dZfHKCl9rj3KxDQIm
	 SWBG/QXbq9G+k2b06CqWYP7cxPHTzXxegWVsUUw5Wtp+HjXS8vbdo1wskNLDYNHpw4g6P
	 SZX7pmQyxX4MD8ccO9yTqxtj0lkzVnGDwO6sJPqEEJFLGzICNNb04pe5SJm7MSTV9oz71
	 7eefGoua5E9AEFrR8ZgAShjFjbpNcwWdKEVctovJMLoeXw2x1s7KvUJpl70zxiwErTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194093;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=FXbtj4QR3J2KeTYcHJvqxhhz3LZuXqbHzZQbriirty8=;
	b=2NuPs46guNKG9axf+m2mRFvbswYBRRaGAznGODkAl3SmifOwmKRfZ+J1t44qrxTcRh/n
	 L+EST9ZcaAYT88Q0lzPv0fFlJLqqGlettEwk1W0Uiu9gfbaWRZFU/OZnSz482ppkWOPiU
	 UpeSxSySm46/tZevXz2Nqn+s6ZmTRvR7fdYvgpz69+B/MAQwg+ltXkEAQZGV/7e+BIPFm
	 sb1/NkzSsLmd/Qb5bi1MdzwLmMGnWx0mkQYuuzo7NQCMWq1Z+r0J1u5awKwlH45kxfPHw
	 aTjL6tjgGCn5X9NKO48+VWiGfGJGdn0nF2Jp6zbh0HNELe/2ZgtKdNdGeU9U200WO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KDEXzgDt;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835D1606A32C;
	Sun, 13 Dec 2026 20:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KDEXzgDt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=FX
	btj4QR3J2KeTYcHJvqxhhz3LZuXqbHzZQbriirty8=; b=KDEXzgDtE1KM0zudbR
	TvlZhXLrD7nsC4VqtSPtugkn7uedV0fic58K6cJLMDDCcEf2dAFsj5pPaKEKPDrK
	/3Veik8351/rHkrK0BTxC5cFqke/81x2rBBLO1Rv8NmrkGwf6aEm43IVKzS8mF0S
	20G454pBz3QX99/Qa+K5GxdZg=
Received: from localhost (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnh01gAR9rd4gaLw--.47375S2;
	Mon, 14 Dec 2026 04:34:41 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: Re: [PATCH] arm64: dts: qcom: reparent the DSI link clocks at runtime
Date: Mon, 14 Dec 2026 04:34:39 +0800
Message-ID: <20261213203439.27414-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-267190@kernel.org>
References: <sashiko-outbox-267190@kernel.org>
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
X-CM-TRANSID:PigvCgCnh01gAR9rd4gaLw--.47375S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZrWfWr18KrykGF13KFy7Awb_yoWfZrgE9r
	90yryDGw45Jr9xtw13CwnFqrZ8AFWUuryUJrW0vw42kryjvr4UXrWvywsIkw12ga9Iv3ZI
	kr93KayxWrn7ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUjksqPUUUUU==
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gH6AGsfAWHtfQAA3V

Hi,

The driver support is in a separate patch of the same series, "drm/msm/dsi:
reparent the DISPCC link clocks at runtime", which the review did not
include:

- dsi_link_clk_set_rate_6g() prepares the PHY PLL clocks, reparents the
  byte and pixel source clocks and releases the PLLs again, so the mux
  update happens while the PLLs are running.
- A bonded slave records the clock master and reparents to the master's
  PLLs; the reference is cleared when a host is unregistered.

The dtbs_check problem is real and fixed by the binding patch that goes
with this change ("dt-bindings: display/msm: dsi-controller: allow runtime
reparenting").

The DT ABI point is a deliberate trade-off: while the parents are assigned
from DT, the mux update runs before the PLL is started and the RCG stays on
the wrong parent.  Keeping the properties would keep the bug, so new DTBs
require a kernel with the runtime reparenting.

Yong

