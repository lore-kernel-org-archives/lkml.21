Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041972;
	b=DP4Z5EX1mi4q9cR3n69C5tssiKlMfAAq+u8LnjeEsXWwDzEFQe0lOJjZWrie6L72VfjG
	 o1kYBctMv8ZlNBhD9EvXq7n4UdH0X19z/8dJTbRrZy8O7gW5FlGbrw4YKgpJP/2UtcBCI
	 R1wiJBIsa2oeJVyFnNPseUArHZ1fSAuyceiE8RSgVMxyZkwV3wcLsWOcIwE/vYLBIskpG
	 08Q5fSN154ZjrZKGHdpit0Zo9KNu9U+5q1zF+bz2/QDuE26z42fXCPqgM+96FwC10k2Le
	 iiwcTBIg1zJo85JnpKap8zGzPf1Aa/ZzZ5OJR0GobJaFgoQUiekJZBlvAsOUb1fwk7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041972;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=wGwmLLM2t370t2PHMWi5TIKyjD2UqNrUXGxGo+LrDEI=;
	b=EPpSCKYzRyHgRRBmOnemU6n/ZROz23Rhlxlyhq5sCE0igDUcY/dTGmPJVJ98XJ2dPGHG
	 AfkHX/Q8moPCMC9Orhpgje67gdpdmOCvqRCzAuLysEeFNhAlSeSPx5j+LIKd3JdGOJpOQ
	 FKKz0cLv5MFT2lIw+oAMRQ1RQBZ5Te2f7f2pLboiNsr8SlQiKX6KtIQsTLOnHbu0W/WkR
	 wOGUxHX6ZY+PuFTLNMSs6JSVlNeXGH04L2L7ZvssAgaqE07NkYxiPFJBkd4FRh5SRi2HC
	 LuJxSZ0vYD6oQ242MBNs66cQD1CTRoTDJYfSD5G5VlB7FT9Lck0n5tmTUFQShZoBQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RrAkBocr;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB44606A31C;
	Mon, 30 Nov 2026 12:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB44606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RrAkBocr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=wGwmLLM2t370t2PHMWi5TIKyjD2UqNrUXGxGo+LrDEI=;
	b=RrAkBocrYwdhlHM2sJx0ZQwBS9sn1S0zhNFWN+bDvcBIB/eEoO/B4xdoiCY4jI
	ESU+C9SvIRMHFi5MLhTaD8d2155g7k8yYH/1aP57U+CJheZsA5WBFBMZ3JdYgUeF
	8XlHir+XJntjRbAyzLXPpurymYPzSzp/6a40w3xoTh4V8=
From: Bob Hui <bg9oxa@163.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Shawn Lin <shawn.lin@rock-chips.com>,
 Andrew Lunn <andrew@lunn.ch>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v16 0/2] arm64: dts: rockchip: Add ALIENTEK QuarkPi-CA2
In-Reply-To: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
References: <20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com>
 <20261105-quarkpi-ca2-v16-2-b48eacb64a60@163.com>
Date: Mon, 30 Nov 2026 20:31:49 +0800
Message-ID: <179604190992.11631.3111857109020662695@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3v9i2bA1r2LroMA--.10456S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKFy7Jr17CFy3Ww1rtF48Crg_yoW3GFc_ua
	yvyw1UG3WjqrWfJa1S9F47trnrtws3X395Jrs8Wr13Kr93ZF4xXFZ2ywnxGryfJayrArnx
	J3ZIqr4xurWF9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_dWrtUUUUU==
X-CM-SenderInfo: lejz05rd6rljoofrz/xtbC+Rhn1GsNbLi9bgAA3z

Hi Heiko,

a gentle ping on this series.

All eight points from your review of v10 are addressed.  v16 is the current
revision and it also drops the redundant direct LOUT1/ROUT1 headphone
routes that the Sashiko review kept pointing at.  Both changes were
re-tested on the board: Ethernet comes back after the PHY reset was moved
to the MDIO bus, and the jack plays with only the amplifier path in the
DAPM graph.

The bindings patch carries Conor's Acked-by, and Shawn Lin reviewed the
sdmmc, sdhci and PCIe parts.

Is there anything else you would like changed before this can go in?  I am
happy to send another revision.

https://lore.kernel.org/r/20261105-quarkpi-ca2-v16-0-b48eacb64a60@163.com

Thanks,
Bob

-- 
Bob Hui <bg9oxa@163.com>

