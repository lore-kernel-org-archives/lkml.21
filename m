Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456457;
	b=AI71BmWfaVTzbm2u9i/W6E5wREYIZ39Y82zXCvribByKP9CQ+Vz9/tk/hQYpMXXjlZXF
	 uQun3IDjiczo+7DUH9mCsisNu9O7Qv0YSElQTmG75ZbkHr3fpWpbdWIhPwjC2b5Dtf0YC
	 8bhcGy/iP8cEYWAwj1oz/OICo7a4nYcECpfhjZQP5DziUD5DOJQAo9LX+7wbU8cO+snLr
	 0CZCknBV8xxUw7hZEcwbHDg0VAaAqN8G7bPnVlVlscU/lpEiK3Xufzrtxm5Sa/w+cY7BX
	 y7BPdCC1mD4fxwM3vuYa6w/ilYlqJ2amOOjBK3PPoRX3tjZjBD/sHYnD3zVdgfrjzmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456457;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=tYpVLRiiPHfCAQtD0sa8tZbiy0be7zuwZSQ67kIGcuc=;
	b=lEtWgiG99z4d0yXfVo/Uc3iOUAv8fEDIukR9CBztUB9HuyUjcz98JLozkwrJ1lj3b0FQ
	 nofDnRgyhzWb5ZKOzmfY4N5u2RjKfdxw6puBsR0JLVuOAr2XCR2kzmfxuaJhDmDlz4EIP
	 sYmvNICKQHDqokFXSAnBfS83+hqOhv/CItD03nDaRunnCco5ScoEhXOZ4yzccGOlzzI4a
	 Wqu2U4xCrJwOTM2zj0KhCrOAO6+Rm0lIDVWRRMmnvPxXt36ccYZj4m+pW2AXY/zUM5yCJ
	 zuHfh7DR/y3E64v/ntYtlAu9y1Lp6F0L0ZIz8VuVcSFUO3Ffdx6MjYfV7aPJKedLfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=JKlv9aEe;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27732606A31F;
	Mon, 28 Dec 2026 11:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=JKlv9aEe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=tYpVLRiiPHfCAQtD0sa8tZbiy0be7zuwZSQ67kIGcuc=;
	t=1798456456; x=1799666056; b=JKlv9aEepfy3lQ5Lkjjm6ktvt8ZGGwQC8CVEmlj61Yruzg/
	L6wQHoOGWjTiqN2vbO0Bd+XnZ8YFY3/29fT6fklRd3oiM74KcMvHi9x5RbgxO28ngNPx13lW2JjFA
	BUnadf2X1VM5j5im3HfMC76NUcVp2sjJhAL9wPCPNRn79NV70bkla+f/i1Zte90kEWxVggL4mHZkX
	8jcDdWv/31j3L0MXB2oaR4rObDBF2oY6F4CTRxiQH0HcfyTIWTwA+BYQkjyUe+uwosfcsWOHYrDDV
	QWFhpqOZb/mrhBAP16lTdQUosyKzHeB28OKPA5SJqwOobN7gydXj3+EwMjojpaxQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xi8g8-00000009wBi-3tlw;
	Mon, 28 Dec 2026 12:14:13 +0100
Message-ID: <e226d04e3810277ebcc9b7977099586d4a0bb678.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: mac80211: fix debugfs
 use-after-free after interface removal
From: Johannes Berg <johannes@sipsolutions.net>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Benjamin Berg <benjamin.berg@intel.com>, Gregory Greenman	
 <gregory.greenman@intel.com>, Miri Korenblit
 <miriam.rachel.korenblit@intel.com>,  Ben Greear <greearb@candelatech.com>,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 12:14:11 +0100
In-Reply-To: <20261222225302.1830374-1-julius@bairaktaris.de>
References: <20261222225302.1830374-1-julius@bairaktaris.de>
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

On Tue, 2026-12-22 at 23:53 +0100, Julius Bairaktaris wrote:
> drv_remove_interface() recreates the debugfs directory of the interface
> to get rid of the driver's files. That also removes what the links,
> stations and default keys have in there, but not the pointers to it. If
> the interface is only removed for suspend, or because a restart failed,
> they can still exist, and removing one of them then removes its freed
> directory again, e.g. for a link of an AP MLD after resume:
>=20
>  BUG: KASAN: slab-use-after-free in _raw_spin_lock+0x2c/0x40
>  Call Trace:
>   debugfs_remove+0x3f/0x60
>   ieee80211_link_debugfs_remove+0x99/0x160
>   ieee80211_vif_update_links+0x103a/0x2280
>   ieee80211_vif_set_links+0x8e/0x110
>   cfg80211_remove_link+0x146/0x4f0
>=20
> Clear the pointers when the directory is removed, and add the link
> directories again. A station can then be without a directory, don't warn
> about that. An MLD doesn't use deflink, so don't add debugfs files for
> it when an MLD is added to the driver again on resume.

This would seem to never restore key symlinks.

pw-bot: cr
