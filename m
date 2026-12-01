Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092003;
	b=rz2xRAmuqXwE6qpZTK/NU5hSIfxyC8b1lGESiqs/X6kp7Y6Prj5shXkFdBqkXFjPwIk+
	 2XPL8FTDku9w6cgi5KOH0VmBbxWgA5w6fCJVwmT1uF6Bhifo7rFPyM4yVIbZzzcBQssfC
	 NyA/Vo78gLaUmAYuJXUd+vtC3JKh3khh1D8wCWkM0hmq93JNrS/kDFjJl8X5G4MGahEOt
	 KyIlPqHYPXP9HE3xYZ9ggQjLmEHuJkpr2HW11GZct7dkZQbkcFzM1dw11jeGdzEhdwOws
	 zbLJ1qOJXOVFXgXRqi7T4dcuP/SDVhrKnulTNnsB0fQCbBt7zmirFnTLLpgy9JgYV+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092003;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SnVF/ka0OeCZQ8Hin8kTM4mbqkjniWQ0TTIssfsHBmE=;
	b=K640Cz/z3SMbuZmiKB4lwSw64sxvjEnHWIC27JA2Oeogo/ceRI8SkoaqDaJ+dAMh9ObX
	 9k5HDAGsFep6ceP8Yjv+2CTFVqQ9V6sg66sqWjqsohUCCSPEJS5lgB7fmJBPK7ySS6KfT
	 G5Pei/3Yg+Cta3vVMZR18jRBrpnTTjkWsWqXF4QINahoMqNyZk8uIeJUONHVfMgmAHi2P
	 AN3LOaw7/6WDNSwGzXaBg4cUAE0Lnv9DsdFlUQmy9xUlUprPYyhJyP3Geau6eE0Brshjp
	 /yHo/CqieCX980iqugrW22n3lZ9JMmXWK1jAOZAAAbkU5ekpWxpe2RxtlHmcb5mLx6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Vi6AjnOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2A1606A31A;
	Tue,  1 Dec 2026 02:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=Vi6AjnOo
ARC-Seal: i=1; a=rsa-sha256; t=1796091976; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ajXQw1fcZM3fW5XccOT+TFv3np4JeymUhTqLaD/w14xMDXmokfabEyWC5zKUXa1vcJnpxF5/ddcniZO/Zo75upvJkt7IXZH1/7Dw+jFxJyE44VNqfN18BCe1YGmqk1tWDWJaXW5HnSzHjwK9cVNGEl+1fnBJ2CfUHjZThDMDDdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796091976; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SnVF/ka0OeCZQ8Hin8kTM4mbqkjniWQ0TTIssfsHBmE=; 
	b=DTqmcVUtQSDivMzvmeHODtxPY26VjFNPAKgy9E+inhzsTaR9lpj/OAgSiZBnAgfG8EIOYeIGTKHATxUlnM1fNg9Xugi2pPEUs30StM34gFpaCn6W01j55O+iwqZC2wooj/HOlFDVOM86zd3O6fIEmZhbKGrdmM0hnAn8PRtxZ1Q=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=Vi6AjnOoNpy/o/UYE32Hnr52V9maQQaT7CqVWdJJAkUPJ3ANXwibzRmOmcvCVcT1UAYTtNs6RYqLyVQ3U6LCGLakuWgk3NQsjMDczxWYAfzy+dkio/yynh3KFml9LhTiCDMK0TqKCup7jwM4YvVZzNtt5t3aqlLzXbITNVO5Wfs=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=SnVF/ka0OeCZQ8Hin8kTM4mbqkjniWQ0TTIssfsHBmE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179609197447361.65503287139245;
	Tue, 1 Dec 2026 03:26:14 +0100 (CET)
Date: Tue, 01 Dec 2026 02:26:13 +0000
From: Igor Velkov <iav@iav.lv>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt
Message-ID: <20261201-ping-hc4-rtc-phy-1@iav.lv>
In-Reply-To: <7ccd519c-9c45-4a3c-a0d4-2a082c4c0306@linaro.org>
References: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv> <7ccd519c-9c45-4a3c-a0d4-2a082c4c0306@linaro.org>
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
Content-Transfer-Encoding: 8bit

Hi Neil,

Gentle ping on this one and on "arm64: dts: amlogic: meson-sm1-odroid:
mark the Ethernet PHY as a wakeup source" [1]. Both have your
Reviewed-by; could they still make it into v7.5?

[1] https://lore.kernel.org/r/20261109-hc4-phy-wakeup-v1-1-d98784ecac88@iav.lv

Thanks,
Igor
