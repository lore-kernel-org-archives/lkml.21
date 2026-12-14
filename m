Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286838;
	b=b3PEuZu56b/eDiaXBGLbfpLzNTzGB40X+ixyAb4M9YawgUzNEQ/XVxyNkfM79gjn1roS
	 j/6PprIZzuJqTrsVKsjZ0jmQ9am1qnTy7Ht2iyEGGN0hdFx6DBNsigXg0Z0tf2tKHwVPT
	 /R7GvWdD7pPjX3XylVAxoGuZL7hR7dGRxex8xmjoWj6Xm9sIcQ6g1yViCHuX/ecLgRMLs
	 j+qzTYv+Hfr2k3JNGAOCru+Cn1Joj4Sb5dZVc9e3yrsKOHTCyOsLSOQC1jsTcD8xlDjXe
	 UFfEWw5pqnBHprx6+Lmt3KNza+VpMhSp43o/9bhA44ba1a1DXf6SJZHUqR58JPaYX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286838;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=oFH/K0yc6XnYT0n+eQaPN7sSSMrc3VTMwj1mt/lsiMA=;
	b=Tlw4mozNz8LIiqijAKmK9s9K2mqICSxjKCca6XVnICIudBqXVYmCR3PkPG2Q8KvvGGuG
	 xfCt7duTmdvxm3tnRp2Q/VWLzLWc0d0oHl5kFxUAHPkXOYqCjG7+ZIG46qdz/oBwtuP0w
	 /GQT7BVH7zJ/hLncYkI3SrgUW+A2FddWmLwxK/Uo+RmeFg1IyMOX4pOJywaug1jG9f3ZB
	 R4Fu9OdfxwI43jHkD5iQ8jyMEls/0CTcimqpwcykJts3Nb0ryiWlvSN3GJQCS9bWV8qd5
	 QsYE+Jl7i2KPp2y7GJ3kxogXknzf0H+WXcMThC67s0f3ZSwN91MxFzcjWJnAx9CQ7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=mKTTNaHJ;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B68606A31D;
	Mon, 14 Dec 2026 22:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=mKTTNaHJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=oFH/K0yc6XnYT0n+eQaPN7sSSMrc3VTMwj1mt/lsiMA=; b=mKTTNaHJTR6hBUdQpi6x1n4eED
	/m9Q7nPdkuKLaKiI8zaUPN02tSfeUlp0wBsY/kIdWtZoatTKqsNdPqCMlyG4UXZdvdcX072u/u+oo
	1MtUHnQKex7gLONhvPgDUaLl5uzA3hz6orcLGJEw+dgaB05ATY7wDBW/Kjc7vnPYznNg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdEPH-005AZP-Rm; Mon, 14 Dec 2026 23:20:31 +0100
Date: Mon, 14 Dec 2026 23:20:31 +0100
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
Subject: Re: [PATCH net-next 2/2] net: phy: air_en8811h: add surge protection
 5R option for AN8811HB
Message-ID: <c8091de7-5e90-47f2-b5d5-a073d878ac08@lunn.ch>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
 <20261214015912.4000720-3-weiting.lee@airoha.com>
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
In-Reply-To: <20261214015912.4000720-3-weiting.lee@airoha.com>

On Mon, Dec 14, 2026 at 09:59:12AM +0800, Weiting Lee wrote:
> Add an optional "airoha,surge-5r" property to enable the 5R surge
> protection mode of the AN8811HB, which helps protect the PHY against
> voltage surges. The default behaviour is unchanged.

So the default behaviour is to let the magic smoke escape? Why not
just always enable it to protect the magic smoke?

     Andrew
