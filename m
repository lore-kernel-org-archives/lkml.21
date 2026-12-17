Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515358;
	b=iCL5uwMcezk8B817xIdjEnnMe+PCdI35reVRG++ixUlMwEygnVefIz5cboONfJV+q3jH
	 b3ZOAFj9r/nxbWucepfgXzlR8kKAC4u9zQwQhOtf2tU0wfYE95OtJI2Qq8/LXgwG15Qfu
	 TP75TVehfT77yKQzbBftM/oCBBrQPn2rJ/e+8UY04sp/ctq3wdN9PFYWjwwJ59mbl+b1L
	 DBZGGRarzfQTTrB9NgM1ViMar2MxW1uXRKWI4DVSp5AGksilVJ5HNQFj9A9IFVFhe1L91
	 xJmGf8yWEMLgcaILjJP7PWheRhMI1H0MkTeJBcW3HU7DyZRMmqSpbKDZiJ8n8bXvVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515358;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8GZzieMbkp1C+Wc+DJ5bxZglx9D+9Gaf491BdNGXCAA=;
	b=ZKMQwSasp6h5H4euojMUgLcdqtULT0/UbjquO/YG7YUcbSuz7ucSN1Qrg607Dom0zj6Y
	 6lQZ1jkHLS8p9IC39Mxo1oFOL/3fufRCbA3idWblrYvZWvCqmdaixY+pVbMk7KaYH2WQJ
	 xcIvbWOpMaBqfquMP5KWoz53CBvhlSXte7vVFFIqbmrN7Ag0t+ee5RdwfiWcy8Mhc+8JI
	 OpyJ7r8y6Az1kwRkKcwSO/mo+Wau3b8hhKH6uu4NGyRCXw1QpU+vBzXNDFM2CKWENpwR/
	 8pKScb+SNWQB2H3vD3Du5Qa1tXhHi4zIqACHPhJrPRjOAmrg6qvGI0hb1qHcbbuRBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BCF606A31D;
	Thu, 17 Dec 2026 13:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeAG0-000000005j5-187R;
	Thu, 17 Dec 2026 13:49:04 +0000
Date: Thu, 17 Dec 2026 13:49:01 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Ross Cawston <ross@r-sc.ca>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Carlo Szelinsky <github@szelinsky.de>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Chad Monroe <chad@monroe.io>, John Crispin <john@phrozen.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: pse-pd: do not re-enable the PI being disabled
Message-ID: <179751523683.1861308.10829266586324036051@makrotopia.org>
References: <ffd0ced13f1d9de3e73d8136ec93f890fac80f79.1797334293.git.daniel@makrotopia.org>
 <20261216211125.2152-1-ross@r-sc.ca>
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
In-Reply-To: <20261216211125.2152-1-ross@r-sc.ca>

Hi Ross,

On Wed, Dec 16, 2026 at 02:11:25PM -0700, Ross Cawston wrote:
> I hit the same bug in October, and have a fix for it on the list:
> https://lore.kernel.org/netdev/20261019220835.613-1-ross@r-sc.ca/

I missed that one, sorry.

> Would you be fine with going with that series? A test on your hardware
> would be very welcome then. Which PSE controller do you see this on?

Yes, please go ahead with your series, I'm dropping this patch.

I see it on the SmartRG SDG-9000, which has two Skyworks Si3474, with
interrupt support for the si3474 driver that I'm about to post. With
the interrupt the core controls the power of each PI, and an admin
disable of a port with a PD attached left the port powered, as you
describe. Moving the retry into pse_pi_disable() and the disconnection
branch of pse_set_config_isr(), after they update the PI's state, as
your v2 does, fixed that on the board in admin disable and enable
cycles, unplug and replug, and a disable during power-up.

I'll test v3 on the SDG-9000 once you send it, please Cc me.

pw-bot: rejected

Daniel
