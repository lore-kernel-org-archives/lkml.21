Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119591;
	b=lOU6yKxg9zwqXmdfT8RjjmKdt7Wu2nKarMyO5n0pyNDnD2/YGS8nrRfF9JlUqEHJpgYc
	 1VdJV4KDXmIP9mkxptekXleCW3ZsLzapaWv3MZVaS+KYzEjUOJmo/8/h8aMFCNv3U9TxM
	 2M3JUKktw9Z34yq86au9cya6J5LUtt42jtCvVPlosGuO/HJZ0RfFTQjeBDjgcr1FaEjzz
	 P4PEjjS/kz3TU+1X+OLeThlHimVOcyfi1rZBQrC73Cijqm4URBVZl1GZQs++1xtMrLP8/
	 xTBKYncjQQuvAWXAzEF+3Bk/vWuxUtnGu5jseP2oQYVplOhHJmT/Rtt6votDX9ZGSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119591;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=/YpSMhFpubngXfVwhVCCAW3pOF5kQSh+jh9X5//vXqA=;
	b=LDve4+PkZtw57TfGO8FilCTWko2ugnKaTr4ZaxvlHHPYD/JwAMd4v9oUAfJ+EYIVEjkS
	 k5DLskh/m8CrDhS7m9wNSdJ4FahSMcO4fOoHY27MiSky0jKrhZCCKe1avNwgL+2OBcOy5
	 6rgFO24HhiyaKMQbLkKdiUY9M6eqJNij/0ETQIgUYK1ja7XOxzDCthgM07fB1H2E2VqVB
	 /D+CjlqFLTtU1YPf0Oql/LJjBKdJbizboLW5IwArXeEG5pW5Jt0vpfudWM1NLfB4xllnP
	 sdLqTOYf4jE7OzKY04c4ejPs1uVozJzNB2lPzfSVp4uslgRF5va8IysKS9+Dr9mYCJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=HiTI39U9;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72942606A31A;
	Tue,  1 Dec 2026 10:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72942606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=HiTI39U9
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EEB96A166D;
	Tue, 01 Dec 2026 11:06:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796119587; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/YpSMhFpubngXfVwhVCCAW3pOF5kQSh+jh9X5//vXqA=;
	b=HiTI39U9J3yGOmco0aFUVDHWWRRmw+2CmTK6U/A3rZ9eqnZ2eEl8Hznh75wwMob34y3RrL
	CzbAw7x+LT9OSdUGVNk5RhZXUv7OcZ7t5EPZyN98S5ioDntyGRfrEkwV2gUQZqN92c9mo1
	6+u2zSTqXTzbjAPrzlIWtTPqki14auazrKr/XVWB3klKQjojtT/iD+foB/d7LzDgt2Oy9h
	V4PvH4eEMhBwENxemVnjqlnmrjYkzv0fgFpny6VNdif90Oe5oCx84bJn+JAcSGzYTAQtEQ
	QwF4Qds8N2IAl6JscHZBbeF+hUdgwFFRAVHG2S7reS0CzYCkgXD13n4y+LxvcA==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 11:06:24 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: javen <javen_xu@realsil.com.cn>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, daniel@makrotopia.org, vladimir.oltean@nxp.com
Subject: Re: [PATCH net-next v5 1/4] net: ethtool: tsconfig: allow selecting a
 provider
In-Reply-To: <20261201094454.1150-2-javen_xu@realsil.com.cn>
References: <20261201094454.1150-1-javen_xu@realsil.com.cn>
 <20261201094454.1150-2-javen_xu@realsil.com.cn>
Message-ID: <675cc6c212760e5f668b024ce78e8d85@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Javen

On 1.12.2026 10:44, javen wrote:
> From: Javen <javen_xu@realsil.com.cn>
> 
> A hwtstamp provider can obly ne selected with ETHTOOL_MSG_TSCONFIG_SET

nit: obly ne -> only be

> when the device already has an active time stamping source: a MAC
> implementing ndo_hwtstamp_set(), a PHY flagged as default_timestamp, or
> a previously selected dev->hwprov.
> 
> This patch makes it possible to select a PHY time stamper on a MAC
> without time stamping support. New phy drivers are expected to reply on

nit: reply on -> rely on

> dev->hwprov rather than default_timestamp.
> 
> Signed-off-by: Javen <javen_xu@realsil.com.cn>

Please use your full name in the trailer and From (as in the other 
patches).

> [...]

With the above fixed:

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>

Thanks,
Nicolai
