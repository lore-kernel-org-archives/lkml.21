Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736455;
	b=Dx71YbLNK9IeX8vhh6+A2CNZ2hjFgK8d6ADtThkGPpJ7Qaca4FpYRj4yAll5PJYoYydB
	 pJYJWpU1dGfdTs1O0GM1CmNfFLbzMSQ1zlN8gT/lN7/GMqSUf+b0L4AQDxCCSITv9HQ0q
	 7WV4I91eBkONlRyTjwnDLFC95OjMkYeNAP23WG8jbobUTRsDJ2ukH0TcRQ7bppBxgNfiu
	 zJXOLM3sXkujFSwlgd0l2KNfTgb7UGEdQoXDFuoVt5cazRpakoz+vnO1h+YCRM/ohilIs
	 Gt8YxYjMBeNAjrHq3cuw0fNAcHzhrH3DY7B68w1x1A04okY1FfuieSTFDTx0wi8T1VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
	b=lcBDFz5UatDJwVJRIJHE2fqEE6f7/CFiz8I0ucmAVkF3PtUjcYSsbYAqY50OjY5v0vhn
	 9CHljPBflR5Y7BmNewCjwIf6wTGydk087qRFxTS6L19eTA7mO4spRkAotDUeFrUYvy6dx
	 RUKEbitBMLz1NFEa2Al/LrHGQJrl/W39THin1cOuechBCvo12S18sbibR2lrNs6OmB+Qs
	 UY2Qhp86BcViExNI7kP0GlboZ/8ALb7jlHeWtiVPHvfP+mCAg12altcdN0+rIy6guYUe7
	 q2I3AEzFV8ppSgD7trlbo/BLjLpmwOQwVpAT7KrjNq+ZLUMePe/2AJRCgdXd3Ri7AJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMRQQDsm;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5C0606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMRQQDsm
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efb90d8790so5284481f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798736453; x=1799341253; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=WMRQQDsmXGMwUBEnzm67WByrSfRZk50pdvk4Ip8htBDZ8UnvVtZvga+uvPHVf0QT10
         px0G8lL+XNI9kAJyN5tuRFZQdu/ibXDNhMoSX9ap35hr6xMzI6l23HLRrOSc9jpxvuz3
         hKD1yuNxo5A/IkkJEdP3GLRRIAMEc7J904tAgDCbNCqnIgb2czV57gyGZlv390wbI/B1
         27/auk8NDfHG2IgKmQGSvXlAc7w8QE/MUbjhGa6YGJsx80rP7OyDzT1muuCMmvnr8smI
         +PFiTkCiqYL0ajs8VoRUPi2ZyP3dLfcWIcpNPtwrbhGd53gYTnKh7dB2/eCeMDOAv+uL
         RTwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736453; x=1799341253;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BV2Z7LtYPs/3NVpVV74k5mguGOE2H40OVwit8vElBHY=;
        b=ormVdlaJtr0DZgyfNPx+ygbFOLd4bGW6USSsNdqEjM/y0b1gyFNRzMZbO4Cly3vs9i
         OBxYnIxyKkdI3mz6FFWy3eIF7GVApq9jhfEeibVXtqwhroEgtr2m1G8Msxx3j6vPgTqZ
         H5L4d3iS9TzDF2dPXpjlsIYv1YvdK853kOFZmfWF4f4/okTr2AqfRWkMSuc3eenmh9+N
         Ki6dnx851A46djSc6rP+sM3pWvAfyrNtbLG6I1Gjbl+Ee14CQ15rTozz0KAr1rThrTka
         ZvjPVkcpRnhPNLJtNOKk4JfSLLZzw1wTMiN8WRw1Wwcu2a3XBFU1yhJdMindU5CBcTuL
         qasw==
X-Forwarded-Encrypted: i=1; AL+hErG5PHaTtABoJxs5wnH/Ae4PNl/c5BMgzHLJCwcwcQ6A7W6esFeKhPex+aQ+J9leByNux3Nw+BECmzLQSLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Q1JIStVWnDHyGmwg+SGN3SIOgL99sQwQ3uNz95tOGHVpH0Fq
	Y7VLmQBfC9aYqn9tzIWS2KRQ4DrQ9kzwrotr32om1BA5BWctN9qfIu0=
X-Gm-Gg: AZFdTZc674JZiQK9owmbBzDoFvhAHWZgzJZ18lyE7AlvGTIkJAkx71RgCSx3WfwU+VM
	L4gbi59jPE/1dlf4CBXVxkcqqgXbPpj0LgujTV5AEiJnO4hwyC3D5hGd4ogRXOjpLIwXu8C2Ycm
	es0owdxx6qOdT2FnVSREiHsa/I1sBmMTTNp5AYTcuD9mIqw78T8VnBjin8TVxS0ZYWI8P9kGX9q
	jiSGPscVzoQmNhf9dkYa9/VMofbz6rwAqbqqtXU9eTmZU5rvH89aeIPY3pIY+/2fIout1xd/7aP
	Hnl6JxtavniHT8VAGk2PlWsFwuzfurPVpIglm+ywVIWz+9LwoGLAwXpOPc5IBhZvSS2gBbuUCcO
	PGSiP4v8pJf5JOLJKAcoSCewD/uVjKjij76v29vIfpegF7IqZnhaVRFnNVbS/NzNGml2eOvLDeG
	7EK/bLW8GMuYRNzOj2X+bD1oVpc9u5K4kQkWjlnWzrh7vpLmsgRwZs8BeCeFHfineAJFdVAF0+p
	dy7bepGq2kBGAWrC9nFp8P3O8JFD964xYuLVuwJN56KIxXWIOGWO/WzW5BHCS0DuIEjomHNXiar
	Q0OZvVHFi6HuGzzsBvQFS/HP+xcx3cdBS/YunLgUJxgj8XZGfOs8QqHKoPA2SjBT/VMdz7SBwdP
	8soB4cnk84P0vJtVEOT4shlejOUch/6A=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr496935795e9.20.1798736452759;
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm57236723f8f.51.2026.12.31.09.00.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:00:52 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261230-062009-re-ef6aebf6@iav.lv>
Date: Thu, 31 Dec 2026 18:00:39 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

You're right, I missed that path. If the committed state has scrambling =
or FRL, the reconnect already does the modeset, so my hunk isn't needed =
for the case I described.
The only gap I still see is a mode that runs on TMDS at 340 MHz or less, =
without scrambling. drm_connector_hdmi_sync_scdc() returns early there. =
If the new sink supports FRL and its max TMDS clock is below that rate, =
the next commit with the same mode switches the config to FRL without a =
modeset. This is again from reading the code, and I don't know of a =
display like that, so it probably belongs with your theoretical cases.
I can test the next version on my ROCK 5B+ with an LG C1.

Happy new year!

Sav

> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>=20
> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>=20
> Thanks for tracking this down. Please send the DTS and binding change, =
and
> mark the DTS part for stable too.
>=20
>> Since this is marked for stable,
>> could you hold it until that is in, or keep the clocks on from probe =
for
>> the RK3576?
>=20
> Holding it is fine with me: it should not reach a release or stable =
before
> the DTS change.
>=20
> Igor

