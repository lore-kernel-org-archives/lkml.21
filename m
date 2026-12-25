Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.38.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228168;
	b=3gEXaqXYGHocvPcoz56008MLTVHGSIOUXc8UVZ/Tdq1sLuSbhrWJECMm4A+lw/rrIYSJ
	 Ga+HzIVm3beVpkbSc6iSb2VbVuWiZX2m1/6KhKnYH8EKVXOhIFFNECyypAmTebsAe2vU6
	 QQw1TLgXq+pqnC2/WqMh2ycfTU+q9eN/wbb+Mn00m45QwG1tPEwfwaOcBv42Gk/4wV17R
	 sCTW4alH3tY+ek6yNcF6BbQgzMRFieIG80vaOypu/h7ZwyiBRFs9Lv11w2AhONL9cv48/
	 P/f2IDWRjjNdPyz2/Pdvv/LAFr5c3z765tlljWC3yLBuiCmYxNXTOxHnxw+sCJIb6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228168;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Cc:Cc:Cc:Cc:Cc:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type;
	bh=zi3UKPl66TXQFdT2QLn63XFz5QPuszBn+W/5hQ9NHlg=;
	b=M3Eq4vJBnPeQUav7WeNjSR68kScwOpHL4BdJBSetfNL85W995SfTqMj02V/TxUvCKEHP
	 fUcio2SCsgpAm7IHq6hgdxBRoaKKCdamjoSgn7JjoBXzdUC24MYF/GgmKTeuzgV4p2TP3
	 7bgMUCZlSM2r70l1Q5sa8rH4FDomTGG3nUuD+A8DmK0bkHkhQpqJ4fgen67Exi+qjwX+k
	 hTtjHayI8dgzY4SRDhObuVyOdWxmFsVr/WNA1AxanuYz8SYrq8Iowmxo/T1U3eBxp6/Iy
	 zu4ov/q/Nwuabd4aTXYFdB0Gf/11/vJgt/mQGVPUQIHUbbG1v+xhJMdWMzyIrzwLX1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=loljews.com;
	spf=pass smtp.mailfrom=loljews.com;
	dkim=pass header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=j2VVqA8N;
	arc=none smtp.remote-ip=54.38.221.178
Received: from mnc015mcc432.ss7-reroute.local (hss.epc.mnc015.mcc432.3gppnetwork.pp.ua [54.38.221.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD31606A31F;
	Fri, 25 Dec 2026 19:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=loljews.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loljews.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=j2VVqA8N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=loljews.com; s=mail;
	t=1798228156; bh=zi3UKPl66TXQFdT2QLn63XFz5QPuszBn+W/5hQ9NHlg=;
	h=From:To:Cc:Cc:Cc:Cc:Cc:Cc:Cc:Subject:Date:In-Reply-To:References;
	b=j2VVqA8N3/HyCitBty+p8UNFKfvmgmZbrMjNKkScJo05wlbtFDhzdeD7MxsbHSi3J
	 KFq3//KJyIXjFuRERkFfaJGRCfh4EUoRwsU1AFINFEwHnGpSVXuJbyB42QvzyDH6Wl
	 acdspSJs8AiveW3Bw6u0XDtwinTN0y1p+NoV+FWTv2mwOmMyhpTghHIgFxlII+IXjH
	 8WBN0NfxlcJvlSds0agRYCJYrjpga8vu4ss3o82/uHhqcs51eShBmtM5Z17wW5+r4O
	 N2XEq1TibNA/xRC93+mYkAMGwboRFELFND6NFRRFoIwkk2+2bMeYYh5Aq1og1ACZLa
	 jeSAK78UwpC5w==
Received: from loljews.com (localhost [127.0.0.1])
	by postfix (Postfix) with ESMTP id 8696727A0E99;
	Fri, 25 Dec 2026 21:49:16 +0200 (EET)
From: Sandeep Haemoon <sandeeph@loljews.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: netdev@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Daniel Golle <daniel@makrotopia.org>
Subject: Re: [PATCH net-next v10 0/2] net: ethernet: mtk_eth_soc: 9K jumbo frame support
Date: Fri, 25 Dec 2026 21:49:05 +0200
Message-Id: <reply-a04396eeedc5f4c38fdba3b3aa3b210f@loljews.com>
In-Reply-To: <5ECDAC31-D6D9-4780-8617-94C680847707@public-files.de>
References: <patch-c389a2c7359fa031d97b153db89af4c8@loljews.com> <5ECDAC31-D6D9-4780-8617-94C680847707@public-files.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Frank,

Thanks - this is the same point you raised on the v9 post, and the answer
has not changed in v10: yes, an increase that needs bigger buffers is
refused with -EBUSY while DMA is running and takes effect at the next
open, while a decrease is applied live.  The rings are shared by every
netdev of the controller, so the buffers cannot be swapped under a
running NAPI.

The fix you point at is the follow-up this series deliberately leaves
out: Mihai's commit builds on Mason's netdev restart and dynamic rx
buffer adjustment work, which are in your tree but not upstream yet.  The
natural order is to get that machinery in first and the ring stop/start
reallocation on top, after which the -EBUSY rule here can go away.  If
that is still the plan on your side, I would rather coordinate than
reimplement it.

On the buffer footprint: agreed, it is the smaller of the two problems.

One timing note: net-next is closed for the holidays, so nothing will
move on the list before January; I will come back to this series and
the follow-up next year.

regards
Sandeep

