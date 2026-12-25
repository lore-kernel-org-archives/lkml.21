Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185183;
	b=Bftxp+MO2pHQ2CdXp8MYbcqNQryikn3BbDnnnqTnVJ6tTDWkZsWX0PvfVi0BO43wmxpU
	 V2gukAwOHjc0AqrI7KQT1NSKkEkFyZzCIcA5StcyW3Pu7tqiyuruE7pqkmtykTPOAhtq3
	 35EIefmXcXIN8c3nLtn+lHH3qgXHoWOa8m+nQhDfEpfClc3MNzQ88ku6EFAFczv62o06Z
	 33XIUCtOmftHmZ8PflUIKrBH1ucou7pCxLPAw/fSi3v5KjxvzWpUEsGIBhsXP94tlPKXr
	 QmR9h8R2n2rFyVcxfNOrnU1woDsQVP60mCx1oo40+tpT83mIFD12TmqBSwbe1LEt7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185183;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=oxvJpCbI7/s3J12wH5XeFmTjjqdHaPuYByGlrNKVPfs=;
	b=jq0zJp7qUnYJKCKefIuROqBuFNZ3lUdDRHfh0ks9PPjBMH0yfMKEtzKThwrHvaaDHgSI
	 WcjCmTMwqjzKS5hKeiyA4yA8Lftbfj9UZeQlusFVzN3ebk23QJBJ9V6j/zeVRObxsWKwW
	 fx3heZsV8hWpuYx6C8O0mT2OkKPIUh0esqI/uhI7mNcYCQ2TKPXC3eK5j/fiXx3qwSXsN
	 fYkhdrBhdhXtL/II8HV8afq8aVwXFswAKtNQM7yfZBj09FkuFVu18SdT83vpSPJFoz79M
	 6Cph5rCqRe80vUYEAEiG7xLwoSvCPYtAIqna9KhMeLdMXYMTwpuICgmxIrQO9rDUqaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=dZg0jZ6b;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54209606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54209606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=dZg0jZ6b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798185175; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=oxvJpCbI7/s3J12wH5XeFmTjjqdHaPuYByGlrNKVPfs=;
 b=dZg0jZ6bVUUnWvQ62q7mSkrs9xh62KvzcCMSTwidxJSeNc6zSsRLoiFcXzPLfk9IvG/7f
 0Q10i6k2WCj5to/5RB38x1Oa+4HjVY++MXV+I+cU/rRz/dyxlmqXOmq3Xovi2X9gyLnwYvi
 UKuk5LCzrjIHoghIn230D8hrmKk9ND1HB7eXo8Tiqx3By+d3ywYNpMpCCHjRuTXvTkWzWVx
 gCQ2JpvER4ElAZei9meME6ljZfgQXuQye2QfyNYi6EYeFcrAHeQvq/+j/lPzaOh5cYu+SfI
 yng6L/kEFtkJVvW1G3zDUxKbc7DKb1SY4RYjKswlC2P5vsqMSDHOgid67JZA==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xh06e-FnQW0hPvLrG-mxem;
	Fri, 25 Dec 2026 07:52:52 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 04:52:49 -0300
Message-Id: <DNTNFYK9YAQR.1EIVDINKTMU1A@schn.dev>
Cc: <brian@bmak.me>, <linux-input@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] HID: hp: Do not report a battery level before the
 headset sends one
From: "Sofia Schneider" <sofia@schn.dev>
To: <stefan.ghetu@nxp.com>, <jikos@kernel.org>, <bentiss@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261224161627.2452003-1-stefan.ghetu@nxp.com>
In-Reply-To: <20261224161627.2452003-1-stefan.ghetu@nxp.com>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540s2DwT6HdiC
X-smtpcorp-track: 7qL2tgbsCEHX.iGJV8yxV9k50.aMFY-AR0JFd

Tested on the HyperX Cloud III Wireless. Looks good to me, thanks!

Reviewed-by: Sofia Schneider <sofia@schn.dev>
Tested-by: Sofia Schneider <sofia@schn.dev>
