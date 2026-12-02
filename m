Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234863;
	b=AQvPLpre7rMdNa6l+3MOb9A4Hs2RAN3FIgJ70/U89yuYeDa9YlwAKoGAR1WssbqE5UDw
	 HqUgUzWdsakfdX0iRcXTJNAYuj/eEPi0y8w9I/CZvlHqAiYyvctT4WIjrBgB4mZzQL4Fh
	 RSv41BOg626y8DQJJ7tjzkBU3Wf1CDGQEPEgisKLIcVgsLc4AyuBAKFOCq3+4dg/TJo9x
	 esZqKMamAZb1tc8uyYPE3SAl6qnxR+jegdjg9PzThK9P5IwqiPeY9uPT3w+lYRwmAxF1M
	 L0uTwA8QskEg0j2FGEkaPRyzkabxac4yBpTR8V5xH9stpDz207YlEaVVQkB0VRdWS6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
	b=eLka/iMC80Wo7jw0paF/ya5031ahCF9+NA5HTrf+7yc3tlTrvH956T6MPP18jU6Iudwg
	 86mjBIDee/ONCZD5MYb8mbV2ZcWy6hoOVfDEsQmuXekgjy+DHoSMqJIfGDXUrrB+dMjlG
	 YMZNeO0iX4N+UH5eUo+/Rr221+svSEMymx19aditMRrVaGWxHRj3kvm/QAX5t0/NZnDpK
	 PJKmjY2iwiuBVRbtb25qu4l1g3RMNvWS1hyhCk7wLyaGbZXg6hmcemIUhT9pXL8Vq1DCl
	 spAWw1ZDqeFQug7N+djet748Lc2h/2hysU1YFDYITWSljTAljSdIv3k8AYd8zptN4Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meCaSVDh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2F0606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2F0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=meCaSVDh
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4efdc8c20so81254317b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:07:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796234861; cv=none;
        d=google.com; s=arc-20260327;
        b=MXIsHOpIdEXsy4b9cFTp9fHPY8H9WRaZR+3VCzBkVNIIyNke8Ui+BxUx794sJuwGiB
         uvQz8DnZf+l3x/GBKT58EaQq3vicRDxdCj3LSvlZjJlGTLZNFfjJZ2kQlHyvmUicvts5
         Wjoy6KwK5TeiHbUGHF7tZmOzQPoSnLNiQo4xTWt+/+nCLl9owM9BmssJVe1H3A6bVQWU
         bIstFy5yu84haR2VUxCvr5qivszdgwECju/T0VGwCHPGX0DZNlIYrmJd83TXha9y6I10
         aPx0IA1BtB9noVTJ0/sUvpn+YIbt7yVA6aFUQtp9DytgDde+xliw9oJKbabsZGUNUAR3
         sHBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
        fh=F/vq+tnCr8EQBDklQnCrJlwaurNIg+xgfBINQKnP8Qs=;
        b=aReyNEvo+LMm9rEeOacyP0/FdiEg+7R56fXRhkk6rtQk90Txh75knqdO/y+w+lgyzl
         jLyhr7MFDjFlpjMcnfXrdqsN3Kti8VJYqeOkr1QT2dYXF8STP8gi16IP6XGARRaQy3ZY
         14l/gfGW3bfdQyvFya0r1Jjs3fTH3sIw1zDo1/P33WAB39/vdfL32ibZ0SWnLqt0x7yu
         SXt3ZePM+ERRDekx4WleqZAZIU3jd72H3/Mmp2RptkNSrIissNNTvMKb56IRHb/pJAeH
         3Yro0V3YbRlzAfKPFMDAL36k3K8KO2cfWg39J/0YDT45CzwkIVObF6Go48uIEVS+tKEN
         /SiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234861; x=1796839661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
        b=meCaSVDhXD64c9B5ZfZWjMcJs9BhDQjEulIbPYUI3f5L0ivIQTfnJzMYcIb5qRDdgs
         r5/c/yeLFm3Z+bUSqQINtQm67LV6iji+pC/q02g0NNYHry8nw+0zBUVfZUF8rcqCZsCi
         w4OhTXgTVapPMpebP7/mZe671hu6IeEwtnbOuxgi/cy4TwST4oYPbDfjIOi2onlUSKDV
         mpnJOOwAo7uBUVmqbDS38hcUNz56qNixyHL//2CN2NskC7aZhQT/a8vZj/tcHfcxpzgq
         4eVkeI9ThUfjCSymWfjMTb4uw3JcCTLEzIs4Rh7tJmtcq7VRDwrOLOKjZNmVHL5kTRM0
         LHKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234861; x=1796839661;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QVslJpLZva28iWjxK0IdLDZCzCOEKpJikU189i2tO5w=;
        b=deIhYuW6gp2pxRXfrUZXPoYNySfAWaMFyuf3KeT3PMuiFqgxF7j7rMno3XctHz4cuR
         hsoash5Kg0gdpFx8yrAgbh5UB+qSgvWRi0OBIBv7XztKg7hY/Wm90nLXMnbRrvo7mZJ7
         ADccACkvhCNNsv4YRSBaiZIRoNvP9uZEx5jh/4dUsKSeGMigluBOHiD1CdJu9Ut3AraR
         rK0IniP1OMHogDgS0zUhlt5tLgQFANy0EoMz2s1OAEvE0ncoPuerSsdnc8mPVyf3pxdy
         xzMT48jngKOAWJehiafuKx2fmecSgL9nw9Q2541ldq0UdFCDhK2UhDzKfAZqK1ZCexxE
         2btA==
X-Forwarded-Encrypted: i=1; AL+hErH0arv++7iPoUbHfuckJdIyEDEfg5rG2P7H8Hqv9LZb/ZI1ybfHRArZ8ZHNnrXllsB7i9yKs1Bb78LVie4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GIl8hfydxVV/eeqjrsLmckH64mZR+9J/Tv9gHRg9ExqQOqPu/
	ghcNEX9SiNS+HsehEmyT/iIur1XqsY5Gv7Fb7CLs2aMMyk2xyH83A9yfNHK2PLcvCrsBoyD5hKi
	uODj7a0Vdc9iLw6YbTrxXCEiXuu/qLXU=
X-Gm-Gg: AZFdTZcdmu0Uaz06GL/X2CzW/EA2dlfrFqFmUJ7WKLXwbTWvipSaZUIgsfvSOp+Wuyu
	2FI+RYKJXMtZVW9NMpuriF4TxLh8BVxJYBN3c4rNlmZ4d+Q/EZLl/++JIEz5PNanaKc+GN+oU92
	6s+kB2h/yiPF7Qe/xttBpvv1CvZKTPXlFFeYDspTqaNLBQ2hdok8lLGqpHdzgkdesPinIaL63jr
	j1ZKbXDFWx9gXR4MBQroM1BNylPOZIPJScsxmFo5vpckA9HAghvAv7kUX3iD2M1ketyyom9icnl
	aBZYaEbwCkqPl7AjPR7Eue5zQ9IYmX+yP8fqxOZ4eyjPeWXnKUQBf0cY7qyrW0LUvFiWY4b9FIJ
	0ZJ2SO0sLwfIpDIumua3UJc4ORxHgaPKCLiTIsQ==
X-Received: by 2002:a05:690c:f0d:b0:8b4:ca74:6f6b with SMTP id
 00721157ae682-8b5204ab28dmr173919367b3.36.1796234861023; Wed, 02 Dec 2026
 10:07:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125134013.2692510-1-congnt264@gmail.com> <20261202162158.GJ43081@kernel.org>
In-Reply-To: <20261202162158.GJ43081@kernel.org>
From: =?UTF-8?B?Tmd1eeG7hW4gQ8O0bmc=?= <congnt264@gmail.com>
Date: Thu, 3 Dec 2026 01:07:29 +0700
X-Gm-Features: Aa3M54ql2XiVa18Tr5Ex1IRMSVEuNMozWhmKjoNiQRO6vLmp1H-vi74uHI953fk
Message-ID: <CAJpJ=GuJiOSNL0xrhuYMDnWygdX882g3bvHarZf6ApiN6c0RCg@mail.gmail.com>
Subject: Re: [PATCH] leds: sgm3140: Put the child node reference on success
To: Lee Jones <lee@kernel.org>
Cc: Pavel Machek <pavel@kernel.org>, Luca Weiss <luca@lucaweiss.eu>, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:22=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> On Wed, 25 Nov 2026, Cong Nguyen wrote:
>
> > sgm3140_probe() gets the LED child node with device_get_next_child_node=
(),
> > which returns it with its reference count raised. The error path puts t=
he
> > reference, but a successful probe returns before reaching that code, so=
 the
> > reference is never dropped. The v4l2 flash sub-device takes its own
> > reference on the node, and the LED class device only stores the pointer=
,
> > so nothing else needs the probe's reference after probe returns.
> >
> > Put the reference before returning success.
> >
> > Fixes: cef8ec8cbd21 ("leds: add sgm3140 driver")
> > Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> > ---
> >  drivers/leds/flash/leds-sgm3140.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/leds/flash/leds-sgm3140.c b/drivers/leds/flash/led=
s-sgm3140.c
> > index 107d02c3137f..5bc21b192d74 100644
> > --- a/drivers/leds/flash/leds-sgm3140.c
> > +++ b/drivers/leds/flash/leds-sgm3140.c
> > @@ -273,7 +273,8 @@ static int sgm3140_probe(struct platform_device *pd=
ev)
> >               goto err;
> >       }
> >
> > -     return ret;
> > +     fwnode_handle_put(child_node);
> > +     return 0;
> >
> >  err:
> >       fwnode_handle_put(child_node);
>
> Why not simply:
>
> -       return ret;
> -
>  err:
>         fwnode_handle_put(child_node);
>         return ret;
>
> --
> Lee Jones

Hi Lee,

That is what v3 does. It drops "return ret;" and the redundant goto,
so success falls
through to the common err: label that puts the node once:
https://lore.kernel.org/r/20261127071831.136694-1-congnt264@gmail.com

Please take v3 instead of this version.

Thanks,
Cong
