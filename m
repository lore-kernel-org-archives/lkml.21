Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428690;
	b=J/ImRE6ln67svAfoW7WnpOuhm4mivPAsWyUWWogVr9Bnvb1auhXjq2NhHtp/NqSmChBC
	 hOwIywf67iSrgnfK1fOv0XfHWERimQMMUsOHNO+79WqMJgArRtXcRElvAwryO1f6q5Elc
	 WcBRT9BlI/wwkpAPET2dVxzxSWZJk3Sh/5JWgQRIragx3IWDc3Ipa2PXOtEIicdNYZdpH
	 GXzZ6YpN+IW3DLLKAwxOJLQeI/3Iyv4+2BxRjFiUFvaR4tqXpwcHRmTNpk5+5Ii8poPBR
	 JQWACQArRcoap+nVucEebpxkjIQ+VUGio7VhEN1MEj6rRLkqqcDNSvvxe4k3g27VH8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428690;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QNag6edBmwYjo4ziMjb7ac4mzgFOz/0RULdOmLjpdCw=;
	b=wBwY3wFsE645UBrY+pdRXcEPQZg+yTosFLPzVHCbCWScWb2JS8+OkHaxJl6RN10GszoG
	 T1Rk077LcRNCxDi2EHpMgHIYMo7ymjw3P46QaEaO5WO1HAQzgtBcLniAb02fNIKC4syeY
	 SXxiyW7SiNOWn/9m5VdtnZjFUDO6IDpOB7Gw3GdYiBPhJALPNv2yqU63SAYZRZDNhrJqH
	 Uxcpuxzh0p1lPzXPGFNiOoosV9xh+w1dLPbKv9iOcCWbLlfdb8QAatsuqH2JSFeLZ6hSN
	 0h5HIdCXAEfnMH08Nl6ZxpDX+Qpogd8izJS6murfTEBwDY3jCKz2lc635IjqIwedZTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=k5aCs4Q0;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAA4606A31D;
	Wed, 16 Dec 2026 13:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=k5aCs4Q0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=QNag6edBmwYjo4ziMjb7ac4mzgFOz/0RULdOmLjpdCw=; b=k5
	aCs4Q02ynjVUS1b0aX9z9I6dai/TNi93p9o9LH+bo8J1WEbuPMD14QDEx/lZIm9077sfzKgRIU8nm
	oL/tV5mCIgRFj1eU6DaL54zGC7uUNkVJ6okvziwbR0xj0he9w8w16LlrpZCZTl2GTKE5ktW6alc5S
	YcxRyszk+6D2qcQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdpJ9-005V0K-Pn; Wed, 16 Dec 2026 14:44:39 +0100
Date: Wed, 16 Dec 2026 14:44:39 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: WeiTing Lee =?utf-8?B?KOadjuWogemchik=?= <weiting.lee@airoha.com>
Cc: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bjorn@mork.no" <bjorn@mork.no>,
	"ericwouds@gmail.com" <ericwouds@gmail.com>,
	"frank-w@public-files.de" <frank-w@public-files.de>,
	Joseph Lin =?utf-8?B?KOael+iUmueFjCk=?= <Joseph.Lin@airoha.com>,
	Wenshin Chung =?utf-8?B?KOmNvuWVj+aYnyk=?= <wenshin.chung@airoha.com>,
	Lucien Jheng =?utf-8?B?KOmEreelpemInik=?= <lucien.jheng@airoha.com>,
	Albert-AL Lee =?utf-8?B?KOadjuWutuWujyk=?= <albert-al.lee@airoha.com>
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: airoha,en8811h: add
 AN8811HB and airoha,surge-5r
Message-ID: <ff206227-59ae-46b2-8c4b-03a47734138d@lunn.ch>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
 <20261214015912.4000720-2-weiting.lee@airoha.com>
 <e5e1695c-9ae8-45a1-9ba8-600808e51204@lunn.ch>
 <SEZPR03MB78992F5C9470A1A69916FB2D845E2@SEZPR03MB7899.apcprd03.prod.outlook.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <SEZPR03MB78992F5C9470A1A69916FB2D845E2@SEZPR03MB7899.apcprd03.prod.outlook.com>

On Wed, Dec 16, 2026 at 09:36:44AM +0000, WeiTing Lee (李威霆) wrote:
> On Tue, Dec 15, 2026 at 06:19 +0800, Andrew Lunn wrote:
> > > +  airoha,surge-5r:
> > > +    type: boolean
> > > +    description:
> > > +      Enable the 5R surge protection mode of the AN8811HB PHY.
> >
> > What is 5R surge protection?
> >
> > How is this describing hardware? DT should not describe the
> > configuration of hardware. Does surge protection require a different
> > PCB layout for example?
> >
> >     Andrew
> 
> It is a PHY setting that improves surge immunity. Whether it is needed
> depends on the board: some board layouts cannot meet the surge
> protection requirements on their own, so this setting is used to
> provide additional surge protection on such boards. 

It is not clear this is a hardware property, rather than
configuration. You can maybe turn it into a hardware property by
describing the board is badly designed and does not provide sufficient
surge protection.

Also, consider what i said in my other reply. Why not just enable this
all the time? Does it reduce the sensitivity of the PHY? You need to
give information about why you might not want to enable this.

Maybe it should be a PHY tunable? That is a valid API for
configuration.

	Andrew
