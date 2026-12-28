Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463690;
	b=FC9tNUmm6tV/Lca5Vm864q6K4f9DgadprMziB6hgKY+1LVG1XpEZz1oP6hMrFrJ5qDKt
	 aOg0JUTRA7Q9zy1RnNf8ySZm0psg+dzlSbUYx3ue5d2YLQWNFVlG8i6eWWZaNZTpQVWCl
	 6L44hPmnerL059RWH4m/+LCzsZRuFqWIodJSVQVNcjzvpegK3x9P65zd/8wdceiuwKQkU
	 GP3QzOJFeIDLEuPDiNs8Z84gTFfTtHxXfO0KJzqnkR0zHxIPy65wXKLodYzjtw6cHopGY
	 Iv7QADH9EqjL5UmyO8qCe2yD30RAfLxsCuvNy/fraaFlMb97AImZEx0Ys4ZdgcCCr0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463690;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=m277VDZJGXcV4IOYC6kJeyUGkMcctPLvnIrnU1wDLjE=;
	b=Z1pBdwy/AnhKFBkpWYheqGPnEYPztw39RuwQZrIJ2RBN7UsRhEF+N/ndAOxflqfs6ifd
	 VzjAV6kPr3pzscJ4rKENz3ocg9M4SqXoIvAo9XkTPP9EnZHGBIXH9T9w7/VHGA626wjme
	 8JntKvaUu3gfgd1jk2fH20KSlLJng7YCGijTjGBxuzTo2Ssg7OO6XizGOmYrjXSwXvsVc
	 eirJVMPOpP4g3YodrznHmuc+8JFevb7evP74xkeUBKCWHkJJVOMYwri2vGRIO9GYT8Hcr
	 EwkUuWbu/s0eCJNS11t2zZTpLqcSe4h9yWNyTgPN8n3acrnphpeSSGVXrN33Cp5apOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Qr3ASyTJ;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2089D606A31F;
	Mon, 28 Dec 2026 13:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Qr3ASyTJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=m277VDZJGXcV4IOYC6kJeyUGkMcctPLvnIrnU1wDLjE=;
	t=1798463689; x=1799673289; b=Qr3ASyTJxeaM1C8gcyQt5cz/S0rhPB13n8cxzeFGAHk0bA8
	bxTAq8fvfMBR2fcSHS0Rh7rEZxoH+kCZIbGLYr8zxuxGkS2hvuATV0uaWTR84rkEBOnSFwXOA57Fv
	78ZqXBxixAG+Gkj8buikKHBoA3rCqrCo5tHeXEUbWqj3dFf8bTFKYh/TMnZofZQVIUjzxCQcLe9uu
	nGqxssocTs6svcYi63XBXJWqHofsxV6mrKAdz5IuE0DL6BnRN6R5GSxKBGs3ZplWtb1S4Vf7JewSa
	Fkuf09gl/fQQJiCimHcLJZa3yA/mYWZqKoo8BrmXdIo5UHkaGWFGbAqazMDi84xg==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiAYo-0000000BJ4v-3BJG;
	Mon, 28 Dec 2026 14:14:47 +0100
Message-ID: <bfd682c9d50cc17cdabc1b2251a27a10dff751a3.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in
 wlc_phy_compute_dB()
From: Johannes Berg <johannes@sipsolutions.net>
To: Yogesh Gaur <yogeshgaur.83@gmail.com>, Arend van Spriel
	 <arend.vanspriel@broadcom.com>
Cc: linux-wireless@vger.kernel.org, brcm80211@lists.linux.dev, 
	linux-kernel@vger.kernel.org, brcm80211-dev-list.pdl@broadcom.com
Date: Mon, 28 Dec 2026 14:14:44 +0100
In-Reply-To: <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com> (sfid-20261221_050122_600170_D3BFA0F5)
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
	 <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
	 <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
	 (sfid-20261221_050122_600170_D3BFA0F5)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

Hi Arend,

> > This long-standing issue should target wireless-next rather than wirele=
ss.

> Johannes, could you please take this via wireless-next. Thanks.

Until we decide that it's OK to let LLMs apply patches unsupervised,
this really doesn't work any more, it still means I have to read and
review every patch thread related to the Broadcom drivers.

I think there are two choices:

 1) you make your own git tree(s) and send a couple of pull requests
    every once a while

 2) I only apply Broadcom driver patches you ACKed to wireless-next,
    without reading the emails. I might apply the wrong versions too, in
    this case, since occasionally I saw you ACK multiple versions.

Yes, I could do that reading with a prompt, but it still costs time and
I have to review it, and it all just adds up.

I'd really like you to have a git tree, I'm not convinced option (2)
would be very long-lived either given the amount of activity.

johannes
