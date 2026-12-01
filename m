Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796092003;
	b=O2WDxClU7OL314HtqmLDt7ExGtfUqG1vaucSWteiDlak9Wdsq7UM/6Zm1yy8JPsoXBvZ
	 j6ojADHnNew3t3OeFY1BmpJkBoktjMktr7CZpMMFF/FVe8o9MtpbENR86CXanRSdLFxZc
	 VYQs3hpCj8ZZ6N0tvF6xJIHM3XfNzPCE7FJzdpzF+Q4cNFU1/SlW4FMq2j/4AYvp30i05
	 MUxu7O/d1t/gJ85vvVzwXoxgT09SBbDwc19ZMmCdlrPoDIdjXyKFkKp2IHzYT2yUAJphA
	 6RN3d9nsmrbrYdk88NKR3lDFX06n9ghwg/ae24kMY6jI/jK5sESrv6ka0RJS/sW4bEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092003;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2PewWsb8hatbBr1t7cHZqtbLDJGjUM4cS0yy/9kij54=;
	b=APrkjXjRCxm4Z2M3F6G5O/m3USM75uBwrOtWCm3up93tsIHNBGA05x0F27f1/RlcjIW8
	 V6+TimCwFhJEiBRYz9cOFjR1TNNVQyIbtSoTSyDwzxRTlWKNQpEQp5RSWOmBwgqzr8TyG
	 ifToGMmVVAF1rY2DwichkSfQCbZRhbaRB6bgnyqOLiAX72QoeFHFnujGsRPGPPVQhB9S8
	 A1E7jhHj7HR7EsNtoKJMCWwSgpocQowrtdoi42Grb8WJqTX1qK3x6aTBf7olirNpZQ3UC
	 cakot6hc7FzjBJADm/r0nPI8XBOf0Yk1YLsQGV6Lg+9V5MWAs/xpqe4ycMzMJaYH8ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=dhQav7US;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA44D606A320;
	Tue,  1 Dec 2026 02:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA44D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=dhQav7US
ARC-Seal: i=1; a=rsa-sha256; t=1796091978; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=PFzVzEHDflOfGqPZadOeCAQdl9FM1VFsLZsC2EiqD7QCy5AAM7v9kTTOuUeZtKLg+9TQ4odfTiK19SA8t69xpmzwc3G5dsiZPwRrJKIVGPYLaxxW6XECekRnSUCG/XDOSCdTwb8oTWZaixnZk0VtBoFXPU6dPHzkPw8UmpK4wbA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796091978; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=2PewWsb8hatbBr1t7cHZqtbLDJGjUM4cS0yy/9kij54=; 
	b=Uk96LWv0VmAOiWsq5OsulQp/PTtB7umpU2sZ8eF5rswZW9I/TowpVd2uCTs0Dn5A16Ul4vkFtaFIs3XNkdLZy6AqHAMEuUI86VN2kQB9KWtZaqy2Dtl7t5W4TROv+TVN0g+U2QQuoU6kbJdwuZT70+o37Ew/IZl61c0IBb8d+Wg=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=dhQav7USPHmtum38HgN08cGyzUKJNoFHNCGmpl7Dc4c09fGEri6GlINv5n0/ngkwHqckIHE1fWZ2iotSqbGJe6LfBJeHnbiTFdLZ8cgRafJ60anPCb4s4Y0OCWEJGDnOdugAcqdPn71Gpt0AkDCVG/fORnB5KdRBmg9crRCWFvs=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=2PewWsb8hatbBr1t7cHZqtbLDJGjUM4cS0yy/9kij54=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796091977697495.742800409889;
	Tue, 1 Dec 2026 03:26:17 +0100 (CET)
Date: Tue, 01 Dec 2026 02:26:16 +0000
From: Igor Velkov <iav@iav.lv>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
Message-ID: <20261201-ping-m1-sdr104-1@iav.lv>
In-Reply-To: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
References: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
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

Hi Heiko,

Gentle ping. v2 keeps sd-uhs-sdr50 and adds sd-uhs-sdr104, as you
suggested on v1.

Thanks,
Igor
