Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562128;
	b=qUwn7VMvEto+9AHzV90YwJ5AC6ZGK1TxAj11eRzulI3APqVUCMk32M7pH/aq13ncJbA0
	 cmmn4UMNsJiMA77ivW3IFrtCHWc82lXE/ALI5+5zqOGWEpIsaEd3R+90Or5PDKvql22rh
	 GTngQ++kclwRT+S5BxCPA2UtZ+uk+Gq3J3XDD8YAmqq14ayjOxV2xi5drLPa9fl55umwg
	 fbyZOaNZKAhp3fxZC5cwpZtBBeQPMBHjmlRKF6hb+Ar+JOEMdu+TGDaiwur6uiLX0Fw+H
	 B8vZNryLkFsAGXmrRVJMItBbNCT5dPkCYh3QWaP8XARHszdXl1I3zt5W+0a6qOGotOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562128;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1dwoMoj0gS0eL7JS60C7a/0dWphQ3C5BDjTd4iGotv0=;
	b=34WSo+5GIOKhnmJ2cAV8iI4b3MLrSmbOOq93GhKx91b5brPEg1SLJzIXmPf0f7vgvRoO
	 6q1C0/w/6vlveaIl9Ma0QH3tSdQZBYyx7ymwJMWvVX53OKVtqe/KZrRyRNA0VHPSDjq6s
	 mcMe5j2HkbGgyQlCamUWa2VE2PXJQ51h/m2TFpiR4NmEv8Wokt+zdOcT3QA6B1Hk94ylI
	 VKlUMbmPQGFVohlS7tKQqdEg1ItgGzH2fMASWneGfFK2YCVMejnf87ynGArPVBWp8vtKt
	 OemRqGnS+x2Z17FqDoxUV272CFMOrpmWcqzYfxjHkYDVJUOessoAxF2UfTennMpog+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=g4CYDT0w;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB9C606A31F;
	Tue, 29 Dec 2026 16:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=g4CYDT0w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=1dwoMoj0gS0eL7JS60C7a/0dWphQ3C5BDjTd4iGotv0=; b=g4CYDT0wQh+9hua0zzMItZDJhp
	Lme9qLnmCYlF6jq/riOzPWwT3vyYrYbiEv7rjtKAyGmLkEzS6gmXuSeRrj3hZOhv7a/3BteY1x1Qe
	VrN8QVAkrnrfGQVDE5aZvuj/s8ns6OAyWUN5Sd3XgpMmHuFh8Ur1VRkpgH2VBEf+Yfe8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xiaAS-007U3H-B9; Tue, 29 Dec 2026 17:35:20 +0100
Date: Tue, 29 Dec 2026 17:35:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: krzk@kernel.org, olteanv@gmail.com, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	linusw@kernel.org, luizluca@gmail.com, alvin.sipraga@analog.com,
	robh@kernel.org, conor+dt@kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] dt-bindings: net: dsa: realtek: require the mdio
 node on MDIO switches
Message-ID: <908a95cb-e4ff-434c-a4fa-ec11ff30ba2b@lunn.ch>
References: <4f7a5e450a6191302547c1118cf10e5a645cb217.1798035621.git.julius@bairaktaris.de>
 <72aafd2e-9742-4b07-9d9f-54e748e9a867@kernel.org>
 <20261229131939.6748-1-julius@bairaktaris.de>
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
In-Reply-To: <20261229131939.6748-1-julius@bairaktaris.de>

On Tue, Dec 29, 2026 at 02:19:39PM +0100, Julius Bairaktaris wrote:
> On Tue, 29 Dec 2026 09:53:33 +0100, Krzysztof Kozlowski wrote:
> > > I found this with dtbs_check on OpenWrt's boards with such a switch. With
> > > the change dtbs_check of the E54C is clean and dt_binding_check passes.
> >
> > No, stop using downstream arguments for upstream changes.
> 
> I will drop that sentence in v2. The user is in mainline: the dtbs_check
> error in the commit message is from
> arch/arm64/boot/dts/rockchip/rk3582-radxa-e54c.dts.

Please also look at it from the other direction. You need to confirm
it does not create any new warnings from other boards in mainline.

   Andrew
