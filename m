Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622632;
	b=bl+3nPfa7FR0jy16RX0u+sA0R1JQqXXjYF6A5nQRzyNR9e+bxnOUhfK57IvCpn5bAOZ+
	 xl7QAatOLMtyH/W5B8POz4eJTC0syoelnDqIWGtvZwt6/1AWtGItkxXwKqU7Lsz5QlEch
	 xE7E1unnQ7FN0sKpdi4spjuNJ9L9NPZMoHyJZtCGqH3q7I5JyiT97i8+m3Q52ATqH59AO
	 HZ7O5IKQw/l4O0j2IRKvJSUVrpgt786nqcPIFn76g52/JgUHAcSnFaE/E8Lreq4c/myUv
	 rKSQTSuis731VWNmouqlpeGUhCZ34Y9blpaHzfQGTXBg4Dhei/6Jpxq8qNBsUQYXGJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
	b=VB9kr0LxDMUagnFjXW3f3yEBt7+6tHj+qEqSE/vK2hXTmDlt3e5hlkWfZA+yOecbJisP
	 4W/gof53VPDjgPcgUuEnbM+XguUjEm0CULLK/Uo64qMk8Jzl6I6R9jPD/bfXShk0M2JlW
	 eAY9FWMPUH2Y5gyhfV/h0wJaiIYdsvdONaFumU3GdRyKWo1isHJeeivhqiROUwpIuVHUQ
	 bt9w4ouWizj+GLo19SdJ9OS/9LEg1fHNpF+8argxska/aMCNbqK2swZJYYkbpa2roBz0j
	 TmfsdtbE5u357YXH+fZFYzhoZaQxDrSQ4pUbbMtEDUuufWGi8/B8wOqxVAp6LFjPL4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5116C606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5116C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Vb1HqdzB
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04e3bf46dso16233295ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:37:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622632; cv=none;
        d=google.com; s=arc-20260327;
        b=KnoiP6n9hNfJqR4OFEhi4mzAdVfeUN1IVnZHOKQ12MoTMjySy0Fx3SAKYBEoEIkxk+
         oeDRYe4kJaWcB7+jlYF1R5n+CKD/KUtfxp1HpQoDAXzrmnoMAjPlANnwkXnxC5rpfRL6
         I45QeZt7idi4NWa8EzerIJOqgYyAegMbW6J3LoIDriS3crEDYVzVbP+Rtlc7/NOzcXr8
         a3qVXTatpYFLDoGgVSg7/rWUomxKPynjyL/Oz9rsiZBhCjNaZQTZH5trIwP7qmHMcUS1
         RnKWKuX5yXFusfXYQ/pZHtIK58Fu0909hJnx7Im4CV2QZlceU9mmpItyEHcPu9Eq9TsQ
         U5yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        fh=KdCNomTijrGI73c96EfnkFWNF8D6vMussf4tfiSOcM4=;
        b=Oh7iBywxpIaDeH+hTk5kiJ22dc1U9zgDCfDJL6MOzGQ+SrB5kLtZLT03FNRctmH0nm
         GLYnnv40BDxDfBgvhhsKsX/iSgYvOAp4gffFTa0IDtr+o/OCl+P+Z91zxGGBSqzaK4O5
         Ei3Jjf/7S4NGbkqsvg2UQsQ+jiqhNaEWyn0XM14LajOUBHuo6SznpjfGw6zi8/OyJW9J
         aYZUMyjiALsf3vMuQLEBBHQSav8faCyjXS6FpgbnHRnVuawlAxFhThQnNi2WFYhFKHMD
         0x9+nHU5uGg9+sFBV5urGrsCp99taHrW3CQZWdAY/wK5z7bfCJQpyl2g/SKjtxMi3pSf
         Hnfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622632; x=1798227432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=Vb1HqdzBj/vDc1hL5G/sBy0Mw1mF/T5Chbcy6PKizBh7DaikavFzJxyvbNbyxMeoRI
         txhxWYDViIU8lAJpjf5jS9ValZoGv8GfOaCeO4A+H2kfxP+fZIfHbadstbf0N3UaEQhZ
         Q6wPIEiHbzYD2iWStLGab8KquqgEx8o3DiLQ37tNEu/crGv+H4UP40MW9TAd7Lm9vGDm
         vS8QKKR5alkeKThgKcAbjpVool/1grecB4Vnu5S/EtHbOo/Tzjf7ql7YoVmMnFtauXNn
         TzsLTShgJIzcWkLz76gUkwT1KG4Z8EImUWmTXDSMoZ4RluchPsbTW4jpfiXQAbo65xx7
         l5Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622632; x=1798227432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cTKu1KdDhGnbYebbXVc7TeJuv2SoU2tvcWkJajUMKFY=;
        b=HRBdjDuz66HZzeEhCKIp5dlOwzbY5uQZF0Db0Id9Wd7mPOK1Xg+XWGbvJvsokg3muQ
         wyobahLTFqqfiQ7fwH4XrYkptIgbDTK4/ocLe2Wz9JcMIJCxv2qIQZT3bqllvTsnNuRv
         9S+KTLTPnFAHvXlcPjhRMPM8rYDHjvJXBAlFPbTreA/gnjSNy4//nAWU4yM9PlvdXbg3
         8Tl4Z69dgyDw/bqRcF9osk7wrG5q9f9p8pG76Pl4EMOB1O1CIEsr0XQjusu3udh+HYn6
         IWwWAdzRepZ8s+42mAZGw0Hjuu09Glsm7iaflpc1cVh77y/DpJZJD4qRykYKtxSXpnf0
         OtCQ==
X-Forwarded-Encrypted: i=1; AL+hErF6KJnrqBDnOIr1l7uigQrAedcaBYpb0fbIc0i2CBGJgrim8k8O7nqiQChONLQ0v3TrJsGVf3lnHn3MUzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1j8pygdyqvG6/fM790PAo7IzH+4GKwstsrx+eTTLuElHD/MzP
	bz3pOBtghEZvAirdH03i2UlEK+y/w2T+5knzWB2EoP1gd8VWnUzQM01ozofD3j0/YYJLF35l8VK
	+uYJyvE2FFpSsghw6kYUts4zG5vsK2oUJ03lZ8FYV
X-Gm-Gg: AZFdTZezT0MjAthwAtHRtWots6sPRPpiw5f4L1Ed6WOVtaWM3Nfe91bYF+J0yREDgkI
	rPPCT6fFrNxKagDXpO2MjOL1C72e4ajsvjhVHumz41IbcA8xz8xaBKunEEGDae2oBHuT94DlgG5
	Rz7LTYurLJiQiru6KVT53U1IgteugOIH9CPfKsu/oKWaTawj7zDk8dJFbVHhEVH0jZ8oUpUSfvo
	LO1uY4d0olk789nnz2OGqgwxXmVKJOVb7e0mmfsFXTgOUAydx5JgdeZZCw3U4AOZnBhma3xRRjc
	2kQRXVvLxli+P+rJw76C7D3IQ0veCEkqbUMTrvYoCTBx2Ugf26hKTASBK5hsdwYSFu3zG2ecFfm
	PBwmWrIdE9rUHnAHgCneiF+K/r/uBHIykOwRQ5odjZgUNtpuPGqObn8ht65bNoCPd2OMh8iDdCD
	cl0AtQqZzzGqFA
X-Received: by 2002:a17:903:3245:b0:2ef:cf8a:622f with SMTP id
 d9443c01a7336-2f548b6ea15mr61250205ad.17.1797622631697; Fri, 18 Dec 2026
 11:37:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218071613.496639-1-xmei5@asu.edu> <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
In-Reply-To: <9652d2cd-43b9-418d-b443-092c9796fccd@lunn.ch>
From: Xiang Mei <xmei5@asu.edu>
Date: Fri, 18 Dec 2026 12:36:59 -0700
X-Gm-Features: Aa3M54p8LvGvwefeFlNf-ThNmuyBz8q06VMrXokvwySvXFn24K7qLK5EHClMuAw
Message-ID: <CAPpSM+SdY5BQTN+08PDN_6_YgpCo5KcnAeU9eVD477asa4tZNg@mail.gmail.com>
Subject: Re: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an
 ethernet header
To: Andrew Lunn <andrew@lunn.ch>
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, co+aeef9ea503bbb0ee@bugs.sh, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:44=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000=
 Ethernet device driver")
>
> How did you decide on this commit?
>
>         Andrew

Thanks so much for your review.

Sorry for the wrong fixes tag.  I blamed the touched line, got
7f247f5a2c18, discarded it as only a partial check, and fell back to the
initial commit.

At 55d7de9de6c3 the frame is skb_clone'd into the URB buffer, so the
over-read hits device bytes so no uninitialised slab.  The leak needs the
fresh allocation from ec4c7e12396b.

v2 was sent at:

https://lore.kernel.org/netdev/20261218193514.1371508-1-xmei5@asu.edu/T/#u

with only the fix tag change.

Thanks again,
Xiang
