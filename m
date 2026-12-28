Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500078;
	b=WPeQbVbSGENqy8THxJszSXp1ki5nxLx69fOC1UPekxQlBeizAzph+VMoefQ0ruM6LELT
	 CGpiUS6+mdYnSCLvn6vYmTcNfsxKjVTiVEfWJ7M58fgOlsXBM8mLB5H+e0DU8B/uFOYWv
	 oYpY/1X37sUroBjfVICPrWs6Jgxwd1n87/lAbU/Fc5K+rmp4tW9Q52ly0cl17167FFG8x
	 P/M5TEQvNPw1e9jwy82e7noeWin2DekiKZaBLV9lU60KVIM/RU5JxlqR5UpNPYyLJtM/k
	 Lenps6AszsN9XIfC5aACCHbgVw0JMKwapj9F5SIQYW320i1/PDWaCTQYaN3+v8WJtLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500078;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=e4YvZQNZFXeE1GBVDiFBsrTf5vxAumyScsfHvkBgiQE=;
	b=QyrOG1YiAxio3fOhDSrTDijz5s3N027ngWGvEJIGGQKYCbqpu86idNmnCvUTvkh/P+cK
	 RpXo4hwhZmCiqcAiYPgMLA8HEYDUx9/l2SInJSKfAoi1/gGy/lZw/E4rCWayX9AgAo451
	 in8T9mMVt8cTfkuoVJqZHvDucBeIH3gWFqUGtjQWQ4sVYtsTARasyrKLX6Bfj96Ev3h4v
	 1Ud82BN/wTaQts42sgjXSlToIpWF8VfZ4CPV9xufPmnH+7qBEhviUhbGOJ0CaRNCZdn3v
	 2ZotehnI3jKGtyYNmXaYB6K44tuek7y5nIOsG27xMvIS484thg42jhlqZXYaD9gQYRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=IXfkLjrV;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C214606A31F;
	Mon, 28 Dec 2026 23:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=IXfkLjrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=e4YvZQNZFXeE1GBVDiFBsrTf5vxAumyScsfHvkBgiQE=;
	t=1798500077; x=1799709677; b=IXfkLjrVBbiimFU7oMHFSxnna0d1TEd9/n7sp4LfUMt6RdS
	qCIV2H7Wy9RSl+KS2n8QkjOPAJA8Y0SxAD8gdwZqbMqBJzFNGqhxZdyToid4/x6Kk0OwusQmj3Mn2
	UnzxGPwJ0b6aTcPx3UlJ2f1+YX2fPYsFiZIKgwljafQCvf+E2/u6706UCgxH0nNL1RdzNvKfEYZZ+
	ho0+r5Bgi0Z+nloEjoEVvVH8F3JGmQNDjFbzTvdiuf5bTGpWy3OJwsE0rXhHl5ljk9/NQOkXNuB0L
	Z5HFcL0/JptE7Wvd0hvAakoAh+7NYi7oMdR/PpHNGeEdt+ecGHFJW8PqgmnfdpqA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiK1i-0000000FxRB-2gmn;
	Tue, 29 Dec 2026 00:21:14 +0100
Message-ID: <eb45f122666560ebf5e93fe5c9e847939ccdd922.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 11/19] wifi: nl80211/cfg80211: define
 API to notify ST Drain completion
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:21:13 +0100
In-Reply-To: <20261202-smd-v5-11-1b020be65c7c@oss.qualcomm.com> (sfid-20261202_112931_498423_FD8F04BE)
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-11-1b020be65c7c@oss.qualcomm.com>
	 (sfid-20261202_112931_498423_FD8F04BE)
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

On Wed, 2026-12-02 at 15:58 +0530, Pooventhiran G wrote:
>=20
> +void cfg80211_notify_st_drain_completion(struct wireless_dev *wdev,
> +					 const u8 *sta_addr)
>=20

maybe that should have tracing?

johannes
