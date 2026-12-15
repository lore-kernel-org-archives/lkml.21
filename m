Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348647;
	b=bdBO2mxCH8C+IWDZay5yFdggb28cg8Imau3xMnufTyjeEzZcx/YkKeRZGAVzShcfUV1C
	 rrTohDyvEenQJmhS55wSNaJbQmYDEFBlFVcYIUIBYtjMJNtaWDlQEYUDKiTQSk43zaTGd
	 PBQIErc9gSxpQ4bCsS8vRVLAVxkxyt2ud5DjDSRn4GZ7SOnNebPlIr1YTEMaFUqO+zn9n
	 dDVuFneY7o3S8NoHs1lTizCBTtmPrL7Iy8lAuLraHcMST2IjoGOC/VkZEsP5oxralD1gA
	 giKQODfzyOOaukL0HVwhDRMaCXlo1+TyL31TBs0ZZOE05D4uvQPDd2GRQYkk2ZDnQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348647;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=W9BOHb5de49MstwF/AA2iNC/sVP2MOpbEOT8JkvOQY0=;
	b=PX6r6tyPgqJNJp7wGCZvZfjUVpgUMUfg9HPboqY/C02IjV/tf6fqaREDfAbxa0oni5VB
	 y8mot9MhEM2QFPID1xQ30R6D5hl4MKbe0HDeK0BRo2cY93+cHYNVfs7/mluF20KvEf9zD
	 LhdlhYWQYTkxWq/MQ1bB5rkXEG1Tptw5ifQUVNcSTo8EgMeLzdW+eWzpSnTi6kYofFrcN
	 eMG8hsl4462BdT2SfjsS1VqMBuXaDFIHFcrkP5QCFROt+HJzm8+vBBBXQfbDPgBpIGFO3
	 BBlScDt6fwZFYPV9hhfXdro/DIwTeO2V20eku8rzTK7ynXGQ6wS+pzXdGb/N89p7ggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=3e352Vvs;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59214606A31D;
	Tue, 15 Dec 2026 15:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59214606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=3e352Vvs
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B6494A15A1;
	Tue, 15 Dec 2026 16:30:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797348645; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=W9BOHb5de49MstwF/AA2iNC/sVP2MOpbEOT8JkvOQY0=;
	b=3e352VvsVt6wT15bBKBhYncIby2wnyuzw/1dCxJb0b74XtdqQLL2i5GdE3j9ccJhO6jV8Z
	wfCYmAmSjPINCuwKTVOFdX61w6vH53zHc9EcOvhWFp27P/aXCbsfVqyBHseDSALwaM/Eov
	WkZYuZAPUEHliSkIYi5ahexMNdosdK62ohNXaDsUTCmfI214sHbTSkx3WUjrkb3PZrY6SJ
	IVOTF1aTL24hgNAcmS6gaQVH9psILUFJr3K/D3d8QjpT9sayotzsKeAbwziw8uypRc7vXF
	W+yyVe16MV7Nd/U7ft67FjLQMTKmMZGpDMp8E6xqUeqdn3BBa4E/t1WrMEQT5g==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 16:30:44 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Conor Dooley <conor.dooley@microchip.com>, Russell King
 <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause
 frame transmission support for GEM
In-Reply-To: <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
Message-ID: <e560ffe61265043d63dcf6c504b2a5f8@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 15.12.2026 11:31, Tarun Maddipatla wrote:

> [...]

> Enable this support for Versal using a pause quantum of 0x7fff
> and RX watermark thresholds of 90% and 50%. These values were
> selected through platform validation to provide sufficient
> hysteresis and avoid excessive pause frame generation under
> traffic.

Is a zero quantum pause sent at the low watermark? Otherwise each
pause stalls the partner for up to 1.7 s at 10M.

> [...]

Regards
Nicolai
