Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914325;
	b=4DVNzk4FAWM3WH1XK+UqFG6wCcDccNmb0WABZBMUdnr7RTnObG5LiKnJCrCm6Rht3ly8
	 COKt4ai2kFLl8iPaAx2s9lBD8Wj/te7T2p/8jjsn5EwQvkNZ52/nzVzBjqCChj9dtugta
	 xX1DAcmngjbK5wcqZ2NMlApxZvdy0tVzmptn+Lk00g/bfirVrzA8U9aVILTYoUW0GuWuk
	 xN2SZlbwTeq2qHqEnh7hFNcrVpRG0rhf6MEGNHkhAdz4dofGzGYQGUAOWGtXKAoV8JJG7
	 1OpoyETPKPQH5dJEiNPY1pdBxnly85l3DUOZc6eWiROJXKuWBgqfm1aCZioFRQ8D4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914325;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YYt5KKrGJ9uDgQpqdRxI9WvUpV7KEDsezzke4F8Ah7A=;
	b=LOKPDRpXUHijnL+xZomLstbqfvPH2xlJYQ78PR7d16FTNF9T39cQKIov5XC7wCM/c/Ce
	 hUGhs02HALENg7vZnX05xD7lB7zANLSdLLVcXPfNZBFKmwZUlw/fYHopXCU+0KXEAIaRD
	 LpBNWzq7uDNZiyg6mx6JtdLLvwU25vId1XJUdoZCAspD/xaAWERnKf9aud11hT9fzfAV+
	 9feabxiDqFtXfSXJ0W52DdlSPa7fs5dx3Ed7pMRGJlDckA+BmVrsUdFBBfa/DCcyAgnTu
	 JWmbx6doqaML+Uz66kPfBVJOpPIJpKJKAJMfBnAdn4Hr2v7QLLAiqvNsaMpg5h6lDEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=huPGFtLN;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059BC606A327;
	Thu, 10 Dec 2026 14:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059BC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=huPGFtLN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=YYt5KKrGJ9uDgQpqdRxI9WvUpV7KEDsezzke4F8Ah7A=; b=huPGFtLNpFjoBK6hXYQkRiKdR6
	9DzJXoFzJ2y8uzAqxVYDKNoNca3k9WjInoUR0D/+BPCKOowqdPmvW3sP3Scx3Pcsq61WzIUxziyRo
	O0eFLcclihpXDZHZ1GRX/AkTXGrLzd4nR8lfnqp85cGU3DLg49EJCX0LUjn3jX0XC8hY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbfUn-004PEG-UM; Thu, 10 Dec 2026 15:51:45 +0100
Date: Thu, 10 Dec 2026 15:51:45 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Qingfang Deng <dqfext@gmail.com>, Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	"David S . Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Message-ID: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
References: <20261210100000.332060-1-amadeus@jmu.edu.cn>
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
In-Reply-To: <20261210100000.332060-1-amadeus@jmu.edu.cn>

On Thu, Dec 10, 2026 at 06:00:00PM +0800, Chukun Pan wrote:
> Some devices do not connect the LED to the PHY, therefore the
> LED's pinctrl does not exist. Ignore error logs in such cases.

Doesn't this mean the DT blob is broken, declaring an LED without
matching pinctl. So we do want the error, so that the broken DT blob
gets fixed.

     Andrew
