Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293489;
	b=23xSJGx51ldeOYW3CJtqmROqDesfYghoJh29UABwcbFqxTKXAj8HkS/b22UWRbko8dMH
	 xGILolGVW5zw48sJbDkC7KJUZ30wAByRFOY4JcKzafwigbPcfHGnv9JQywGrnM+z4Xzcx
	 +DFk0PBhYWreqyYSEM43rNqewX8kob5ePAX3rfHO1P3o2tuRUCU+6kC2FOtaxLIYPMGrU
	 UFoSTl7qzx/vLl4SZfc18WV4vp893g0u3ZClZ1EjmeecYbhqOql27SsUCz76h7yi5GCP8
	 FYO/DtIdpDr6qfM+JeyhTT7k6VpFPBtgS92OOB4F2UM1AyQiXABYft9s6n6Sp1AAGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293489;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=hinwiTc2w+I2xhfue4v340PPhmePl/JPEF5MNqUh/34=;
	b=P+mt9fzkAQ4xqbHl4pP0th3qTjkLeAABmEBvl9DS0jdCFVp63XeOFzODNozztjg6RCog
	 6OcuIEwWQqsAjlyWdX/a/sKGC+XQQ+sEP9Dsm9kVQNoXckNSXgFmC2i++H9q4+2tmUiD4
	 QRHMnL+hqKc8O5OdHgweOyEPcxOlzGae1/qco/lF15d/oF/SccaeXIpITsMT0jY9IicJA
	 1jx8HQ+s1w/GsMeiaVDW4zB1l0FAWtjJo8SkdNkFr8X/FMGlk4svTM0l9ayqFCL2HqLPp
	 WWyl3ksTV4C5EvcnR/Ib4TGivBFRVxvzQpQ4yQUqrFQt+z2x1spO0PNDHkjKr9wJD9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=CPeEJ0+E;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D10606A334;
	Thu,  3 Dec 2026 10:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3D10606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=CPeEJ0+E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=hinwiTc2w+I2xhfue4v340PPhmePl/JPEF5MNqUh/34=; b=CPeEJ0
	+Ed9RxnhDIOsWSRiCOJGAwVSmectBmsGi+GgaVnuKD37VoCbQTRc1DVTPn8AiTKOoGOa2V6kR6gek
	VI/IIwME03k/CVsqrAF6Ao7BiVwLTLMmGuUTTW8VsImr8fW9nTZaLN4XKFOSisfBGQq/qeOVhWm5o
	pLegea9ysh09Ho0IylKWOAP8FPbOaJTQAjIvECFuxvR6a1WE5ClA4swrURdmaP13ZLpC3607nBqVL
	dZsSEyFkIrb2sBk1BpHqJAE3hj94Rs/kS6i7Hl01Nr/yTQh/F3BvllRA3Fc747lSA3zirGWFbgOIn
	NExy12n9gA3Tp0KSjMbuYALhq4Gw==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ3zZ-0001he-1H;
	Thu, 03 Dec 2026 11:24:45 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xZ3zZ-000MOp-02;
	Thu, 03 Dec 2026 11:24:45 +0100
Date: Thu, 03 Dec 2026 11:24:44 +0100
Message-ID: <20261203112444.Horde.1o9NGb-XDAOf2W2fLuDCpb7@mail.your-server.de>
From: martin@rfdeck.de
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org, Luka Gejak <luka.gejak@linux.dev>,
 Bitterblue Smith <rtl8821cerfe2@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: restore channel when leaving
 idle in monitor mode
References: <20261203084644.39269-1-martin@rfdeck.de>
 <60d55dcb7aeb4767ae3106478f51d84e@realtek.com>
In-Reply-To: <60d55dcb7aeb4767ae3106478f51d84e@realtek.com>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.7/28200/Thu Dec  3 07:26:44 2026)

Ping-Ke Shih <pkshih@realtek.com> wrote:
> Please use your full name. I can edit it during committing if you can
> share.

Sorry about that. Please use

Signed-off-by: Martin Roessler <martin@rfdeck.de>

and the same name for the author. Thanks for the ack, and thanks Luka
for the review.

Martin

