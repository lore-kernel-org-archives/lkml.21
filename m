Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390561;
	b=n0h7ZCPWK/b4TmkWNgVkua/4E7cvR4C6V9zhhj75p+w3SQQ5oCkygHM50bv3jLYhOk4I
	 ti454Jtz7NjJxMmwMbKVbUeKKa+DAcvLuvpeaxYfKpDltQOVWq2Mw/PzPONbMiTJv9Km1
	 fyia32XHSehA50wPwJTtI9EVLj49VPWQi0bKQTvtC519EehOGp05fQN79kwyDJvGTL7x0
	 wQhvRpatU/bfgHGwUkhgaxs7Zeak2kcc+l9m9f1mngEpJkc5QP1u5B072A4wA0JSBhDhT
	 2stzMiuUXLSb9PPpoHovbKykJFtHPDAk7/ZMYKip6N/jhl8G8eiJBRUG5eI4uUOPmgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390561;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/ejWEBd8TUPLrWAxQsr0a8h9v8cCbzUFrBMOtRgAn3c=;
	b=QUeuFmCwGEn8s09jxrHKVvTQy1nctjFxPQ8HeUpSHkH8+qC0YXr2gjOy6DSAm3u45L0P
	 KoMxr1rKWpqS1u8LKGsWH6KgG8wNwA6yUZ+sCcL0R+dIOdymMnXIhCJkjLmQtS2U+bj40
	 0X4rEIDOKxeIQI/I9Ik16NeFFGwGV+ydPOCEKZS4nJFTSvxUn3l3SRQ+jSLRPxo4ZlnCj
	 F/DD7cCfPWSdxbkwTYi1su2J9RviHoohCfDTKk14Vs3woupAe5i9PXsgeKCLh3tcr2j+Y
	 T51YCPVDxRGN2j4w9TPsTb/jS5mKuY2tzMiOa1xEfd+u+2J/qmj2dxQwzYljmXxjdmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QwFJ31G+;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8D5606A32C;
	Fri,  4 Dec 2026 13:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF8D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QwFJ31G+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/ejWEBd8TUPLrWAxQsr0a8h9v8cCbzUFrBMOtRgAn3c=; b=QwFJ31G+fIUmlJY8OD8WpgNcgF
	HcYvn4aSLRcRE1WZx/x9LMjI3AyUXpaPiRMgkISgwfyS85b/Cra2ozq4TKLZwl8DVoYT+Rcz/T+Oz
	PTb8HTPWTtYyn19FKsyEFtaVCrWCxBIvShKKo04wFRmYMNVVWQDWGDoztcfhff/WZKm0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZTF5-003Ev8-Om; Fri, 04 Dec 2026 14:22:27 +0100
Date: Fri, 4 Dec 2026 14:22:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: mv88e6xxx: Fix potential IRQ domain leak
 in polling setup
Message-ID: <04937d75-4fdc-47d7-8717-58963833e998@lunn.ch>
References: <20261204130454.2418852-1-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261204130454.2418852-1-liguangshuo@mail.sdu.edu.cn>

On Fri, Dec 04, 2026 at 09:04:54PM +0800, Guangshuo Li wrote:
> Polling setup creates the common IRQ resources before starting its
> worker. If worker creation fails, probe skips the IRQ cleanup path.
> 
> Release the common IRQ resources before returning the worker error.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 294d711ee8c0 ("net: dsa: mv88e6xxx: Poll when no interrupt defined")

Does this bother anybody? I've not seem any complaints.

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

Please drop the Fixes: tag and target net-next.

https://www.kernel.org/doc/html/latest/process/maintainer-netdev.html

The patch itself looks O.K.

    Andrew

---
pw-bot: cr
