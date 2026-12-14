Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286741;
	b=Qiz44SC9ZZJRBXInOJPxCMUhhdPdAlRlwsDINrY6qIVp8VSju0f3iGKVPE0Kd7+vgTYy
	 p7mRO3HWnyuETMTwiVJBV0MufEE5QU7P+xW1QOXbyGpsQ9u4YHtvTS8Uhpk3xben3H4XW
	 D+U21i/kON6OdDh+EsEVEF+xJGZ39ajGyshLNh3TSTVLpFh5LIbxG2pHvKL5fCL88KHpK
	 nKqGM8a6sz747jHQcxAbQNxR0CEtNhTPgDu5GxdK5ILGgJVmF5dRQY8FVh2LDnIoutZc2
	 HtRsxiqPo6wj9AhXrrE84pIg9rVeVehjgdLpghsBjm5W7XLqLPYArWoqXf8IT1OBH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286741;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dPP2mu2M8AgccUSE853D3B1QiXIBlCC7wFhAVPVcI2E=;
	b=WjgagFIr6yDE4Ofa22yk2TTnyU9r9l+sJT4mr45K5RBQMVnUzSi5VZmiobvu/YELs5wb
	 mezU4bQPaprRGsY8STjYD34s43hAPhhUY9RPUF40HXbuW7IoSD5LFyNYrmKAoxtM3KBfz
	 gPh3PdJSl3U2MsnOT2IcvsE0wMt5of5Qtx9Yj/cvN98ukPcWSKyjrjybWRxUfgQ4GedXB
	 RsArRSzjV++64mIW1JhCjbV9yYks4Pr0w+JfRhgqLvJedeVt2XYaqkZzp9mSosyoEQaxM
	 V5mR8vDUwVnJVd1iQ/WzBkmPgXS5lG+0JZKkgI4jGA/x7UC2JRvFXx+UGVyTC0glPDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=fw3WAoEF;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B733606A31D;
	Mon, 14 Dec 2026 22:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B733606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=fw3WAoEF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=dPP2mu2M8AgccUSE853D3B1QiXIBlCC7wFhAVPVcI2E=; b=fw3WAoEFPJe8Ra5KNS7thgXaLH
	MYWuh6VGAm55SoZETqXfwxtyrYkCE9VuvVKivX8jh+043n4Ei0cx3H3Pq6aY9qUuxmRMWoCx/jzGc
	3wJ4ijeeINx4+a7+mJb+d81fH7xA10QcV5SWB6cf0uUv8cvo0pYYmq2ZRZ1QIx1Fl6iA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdENc-005AXy-LE; Mon, 14 Dec 2026 23:18:48 +0100
Date: Mon, 14 Dec 2026 23:18:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Weiting Lee <weiting.lee@airoha.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, hkallweit1@gmail.com,
	linux@armlinux.org.uk, davem@davemloft.net, kuba@kernel.org,
	edumazet@kernel.org, pabeni@redhat.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@mork.no, ericwouds@gmail.com,
	frank-w@public-files.de, joseph.lin@airoha.com,
	wenshin.chung@airoha.com, lucien.jheng@airoha.com,
	albert-al.lee@airoha.com
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: airoha,en8811h: add
 AN8811HB and airoha,surge-5r
Message-ID: <e5e1695c-9ae8-45a1-9ba8-600808e51204@lunn.ch>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
 <20261214015912.4000720-2-weiting.lee@airoha.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214015912.4000720-2-weiting.lee@airoha.com>

> +  airoha,surge-5r:
> +    type: boolean
> +    description:
> +      Enable the 5R surge protection mode of the AN8811HB PHY.

What is 5R surge protection?

How is this describing hardware? DT should not describe the
configuration of hardware. Does surge protection require a different
PCB layout for example?

    Andrew
