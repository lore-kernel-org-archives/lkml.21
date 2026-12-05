Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505071;
	b=VV58PwaftPRqIC+KgH5AGxNfuNmZtAWnV2DSHePxvNatmDnxjRRC9e1jIjbAlpccvIHN
	 odJVghW3GR9gdfWPUW+aziAHb4Spb6fk6vdyu2vm/DLWazW5/el/8+TuZZgEhWGXzVNzU
	 Kue8NkwFS1RyaSDeZaLBhaelDSZLqIL1Mc5LuDdqZMmK96gCNovCzW5/9EFcRUHXAOiwn
	 tke3M6KcPaKtMw9pa77FWIjZXIZJO/7XzM+o8zW19huRPpjQwemrZtWFaEza0uP+ZQMHR
	 YnaaUy9S1AzcyOx6r7S+hOkgMKc4uE50L4fIsOoQUHSSNeDFzFXV49aPAmT9INpKIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505071;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:X-Mailer:
	 References;
	bh=KfpOmhxK2r8MDhqyk3FIDy3qziWU3o7uqOuvCbtnhyc=;
	b=Xs7yT+MM5PpuuSPr64AlHt+g0vNVDkiYnGOynlNuuJG5eoCaataYUpw+pn+NX5zlZjwd
	 yOfP8qMyCDNB9BUPpkzkawScCABjflSEdb4z++cr+s1vntH1BbLSdURcREh+ZDwXI+MAX
	 9xw/v6cahVmEkt4WZav1g/iotB7VKhpddcRiQSUiKvR0kAhG5EzDEx9MLEYbfeJrtXGEJ
	 pUP9IRQEOV1Mwz268yUMJ9BLYFE4hHdXBeU395bAcGW6dnYgEBo/diKwqgdN3VlZZyy/E
	 ScfxsLXmdoEZzgOJ9BrtzpbJIO2ckoUwvlZWPdjy15b7a22D2aC6PW78c2XNzMUBahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail1 header.b=iONvQJcc;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MuA8nyvI;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F275606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F275606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail1 header.b=iONvQJcc;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MuA8nyvI
DKIM-Signature: a=rsa-sha256; b=iONvQJccMkfV2XOJC2ejZpMmNaQWGfAgcTDFgc0lOulaoUXA6baMJ6qs800VjHKId98EeCC4TRQ9pytlleC8z3mlFmBqEtawBwHa5T9rs2ecouhxQ1KEVg+eHyLs+TVmAUl2sB9rhwJV1Z6EhaWum1iDU46l/HqmXovliiEmmQFX5wh0AX/SOUed/sHQiKuQL+pJw4GuiGBJ46UNRHQDv2dbWhmwDC9FoYEBRGMPnmkGlaoFZylM7SeWOz0QqeJI6Jr6B5hpAfYDoA4Cbf5I+sp/3on1D0BEa0alRbcMpPDJy4X82S1vOH2+RuB/ZwzMSl29kERUC1i2ik0tm6YP0A==; s=purelymail1; d=maxwelld.cc; v=1; bh=nEthfTZXe7g+h/8kBQ6VnPSgiimM1loYzNA4QCPVuuY=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=MuA8nyvIPf5nCg811C1KT0FR+EjP1Yn2pq8HlFr3meSIUbItzPP2hzGcJJSGzdChFQMHMSSuka7bkM3cW0k1ul3Q7eIR1WS/ywR2XYdf2487CLkEpnrVn0hT3tWX1G6g4ydI1B404t8zzmTEaU89opk405u7YvK6caZgFbAYX1mixPG5r274fzjL9m3Ht7tdvbwUH+iXcEthXHxd7nKSNH7FuKYmYfPqS0rKVv8j2lSyocq9wfSbbPKww74VJhjfmB9+H978ppkMndU4M7baL5Z8A811xEH3xoxRae3OTLLZlZKV07Cn58zi02BYEgDyUrG2LukbO5dcLHIQqzEeOw==; s=purelymail1; d=purelymail.com; v=1; bh=nEthfTZXe7g+h/8kBQ6VnPSgiimM1loYzNA4QCPVuuY=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 134268609;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 05 Dec 2026 21:10:43 +0000 (UTC)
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
Date: Sat, 05 Dec 2026 15:10:43 -0600
Message-Id: <DND3VZN0CLU4.1UGVAPOOKHAM4@maxwelld.cc>
Subject: Re: [PATCH 10/14] iio: chemical: scd30: poll own trigger from
 interrupt handler
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: "Jonathan Cameron" <jic23@kernel.org>, <iio@vger.kernel.org>, "Miquel
 Raynal" <miquel.raynal@bootlin.com>, "Nicolas Ferre"
 <nicolas.ferre@microchip.com>, "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>, "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>, "Song Qiang" <songqiang1304521@gmail.com>,
 "Radu Sabau" <radu.sabau@analog.com>, "Maxwell Doose"
 <maxwell@maxwelld.cc>, "Tomasz Duszynski" <tduszyns@gmail.com>, "Erikas
 Bitovtas" <xerikasxx@gmail.com>, "Waqar Hameed" <waqar.hameed@axis.com>
Cc: "David Lechner" <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>,
 <linux-kernel@vger.kernel.org>, "Jonathan Cameron"
 <jonathan.cameron@oss.qualcomm.com>
In-Reply-To: <20261109035252.1295926-11-jic23@kernel.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261109035252.1295926-1-jic23@kernel.org>
 <20261109035252.1295926-11-jic23@kernel.org>

On Sun Nov 8, 2026 at 9:52 PM CST
Jonathan Cameron <jic23@kernel.org> wrote:

> From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
>
> Keep a pointer to the driver's trigger in struct scd30_state and poll
> that from scd30_irq_handler() rather than indio_dev->trig. With the
> buffer enabled, the interrupt is only enabled by the trigger's
> set_trigger_state() callback, so it is the driver's own trigger that is
> in use.
>
> This removes a dependency on the trig field of struct iio_dev, which
> is to become private to the IIO core.
>
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---
>  drivers/iio/chemical/scd30.h      | 2 ++
>  drivers/iio/chemical/scd30_core.c | 4 +++-
>  2 files changed, 5 insertions(+), 1 deletion(-)
>

Not sure how this got buried in my email. Sorry!

Acked-by: Maxwell Doose <maxwell@maxwelld.cc>

Thanks,
Max
