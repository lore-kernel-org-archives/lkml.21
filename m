Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410020;
	b=RpSWYQESUkroW7+c+vF4buPmMXqCt/aSHyKMGhUzwMYf9f8Z4eC9l+biOTMFzD0TMRXL
	 sbeoey2ARNSQ1+57/hn95MeQdjJQPku0cVvLqoGNxt6wxlhVyAVIJXtzS1BNC4W7rOGbL
	 TA/52vP9WShLbQ23zf8rZBC1Cj8/edvYv8mTM5oOi3eNsDQJcU8LT193nyw4zDa/NcJxp
	 m1SBhGFaZIgCeADw/RqfKkDgs67d6jtHqXa2oxabR4WqvQEMp9tiMMWlDwzVvGPJ/JSxI
	 /fgxiXmrQanxVy0CHev8WBizkkIYXSoXY3qaK9euwpbKyYG4/6/DnxXOPL81+5259yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
	b=KTwG92T+cvDPR6RoktIDJO++FL1oQVis1PUBC7chdLWK1ZFiqOwKAJ7VYPEJNPnPWppC
	 OrFNLnAIVJ0iYzBK9SYxdG4OwxPz/IY1bzUPHnwgWNzWJCWZAIj/cL28TGuuU9ZGiaE4q
	 80J5g6/vYjNQ5DCXzet/Z73JFWhb8WN7WhIutfTtj4R0AdfSlvA019ReX+dqdSvd18skp
	 kcAUac+QMcMcGBPZY0XOCv10JDjTCpt5/PEn0MqXHt6rm85+OW+RnVPkNvEyjEmmlA0GJ
	 vQkqNEeB6JM14UUCjt7JLzfyZ70uRaDxoKqFCNQ8KRdfolaVtQg1UmC5HdirP/EptQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7xs8hvA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D40606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7xs8hvA
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so12050051fa.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:46:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410018; cv=none;
        d=google.com; s=arc-20260327;
        b=TNY7wtgGKJB/Mo3Zg5qVyH+wX5soxd+grvIgI9/HEHa4EAR2zuyT0SqVVUNzbJr+bw
         6F0/afpM7OCpYycb4d32vmSjfVXWH31ZEg3OXtObqK5b9hTSxhGnT00/ZOQ/9ZmW3p+W
         TsLgw2X2/30sFtjOx/5iUtQAIAaDzrAT2IyvUK/JHjVD1xKn9pkbFV094G9PhN2Fg6N9
         d+Q2i/IwRgsjNzbC51qA9dkC0VhT+IiFYrUpoWq3gvRLTICrb78kMC4iIFIZGxCIB3MP
         fyxHud9Mr1P9J1OS+FHELda8dn+BJ5uzxgTBD6UqvkubsPp0f2LC3/gAj37uYdL70Mii
         W4dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
        fh=pfIZP59W2xO3QRJvxPMsrlgWY6kCC2nYR18SocoU4qk=;
        b=M6u3MjeKGui2/zz/VfWK/Uab586WwT0cJrNzflBeRt2FKQf1AgrEC7HmZQDox0nqaJ
         QTwMd73WwklttfT/H8BDDCLZPQbhljRE9xALYVBNFXyRC+I+a82V2lOnILbHPyDTq87x
         wS0LfrVCeOhZ/W0dkVjatqdQfMTAVDiezYcU9+wt47r/Xz5xl7TSlHWa0b+JBivE+dlN
         Fu1wmrarzO3vTz/7yesh/Eat+OLRx307YJLpP7fgFhzauhweNPvljR8/sa5d3BZFwRGT
         Pe6tvJfwPv61zFc8wUR5UFxZ1O+60vpzEJMwmnf/16ILBPHyphX1+i/YJKNii8WaiPR9
         MJMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410018; x=1797014818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
        b=H7xs8hvALhtWKFPrDr+7Jjtw1ETEzcVdbaBMLsPYlx8pijZdbhoXBBC323+R0r1nwm
         1nOdmeuCchDho0bFfyc/KCCmvra1koI1D+GspY63mxm21tH51jw4+AwNFBDCaygsftKc
         NwmX62A6lXLkLA8wNLZ0hPajI+1VPWSnoYLNCW4bdSSQkSjz/ssF9GMYmkH2mPC0c/5d
         RAmopaMppYqs+1odY/IBr5NcSCcIZk5f3cRsURhe1lJmzLWXvfx97Hp5i6sDFqfn7N0i
         71wBsbZOtCYI2ZnLEmHgT4b18aGXkMdqV9A5tEQzWRv99HBN1hwf5Hc8Cu79Twk7nJEd
         Lidw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410018; x=1797014818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB3VN5a+JuxumH9tXLszLXaNmUvB9KN3pEt7iUvvrfY=;
        b=p9PmtUuR5HoeqJu8YoEpYZYyqaVbUuZiozdJw5uU5HFq0mmLSEeT9LvfdcyOO0Ibbq
         BuCc/4/hBJufDzEL1kKBbr/3T/EahwA2hvUN4vqDMtoWOuBxM0XTuogheH1xyROUTfkh
         sbkTeIz1c3/sjp4TWVY7Juws+pl9nb6OiDWxRtVSJhSXyYm+HTVQk3dBa91SFiHZIHbt
         kC6B9tXrsFzsdmDrmzjFkwluUDJgx0P7/02jK4cPKm5EGvQtCrBxu0D3f/uPOUWeREhS
         Sl+fcNoWpTwmcs1yElwALxnM3HI57coI9vKHnPKF6qmGjrQaifNTXMX8MjOo32TPT4e9
         4rog==
X-Forwarded-Encrypted: i=1; AL+hErE/U/SsbXWmu7Fcj66KWYM6CrhmseLR+i4T5LijZ1Oq3jmnnl95Hpb+rsmdxGacCGlmGR515Y97rzd8wSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xXPl/De9grcz4NyVPhtJ+YEa80InG+NwKHEff0cpMHiiNeh4u
	zpBdvnhZSCUKs41NlNP7PixRhHRw1ENVr/9INTK5htKNjeHg9SbVOPrdUlXeZy5J/xZ8XIO+6x6
	I3a4goLtIweXwsixdy1C1Yz9WuU91keU=
X-Gm-Gg: AZFdTZexe+WIsFMCh3oT2+kQY0kFfv2IOs0lMughuhh4f+xjk6qulwy1xSD3Su1cBZL
	c9rZopgWTVPhX+e7ebNwhgeIERZ9emu37pM1mHsv5ppTvYFNX9GmofgbsSRxPDCWDk8qXmuk29z
	jUcVtKat4usFSRk36q63AoDsIIvT5IAq5Bk9OQG6/hbAYYhyw0hfA0IIb9N5jN4oUFS1bwdnQx+
	N9I0/wYtKLEb4mm+jJdoZUt/MsencnVY/wFY6z9eEXOLv+/3bk7LAERAqcgfeyjxq+0LMxMfiws
	IDfgKfRHMKGwajGLkGKLF6HN4WCAZONQm//ZiZuNJoVvaOXxRcZ+EuTqWCFHaYGyRjhjsLK0hpE
	mVfi3JKXBbwNBAfsH6xXYIuLARr6OLvk7/J5rzQ4=
X-Received: by 2002:a05:6512:2310:b0:5c1:4bcd:c31b with SMTP id
 2adb3069b0e04-5c386165ac2mr728679e87.23.1796410017801; Fri, 04 Dec 2026
 10:46:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-u-serial-console-dequeue-v3-0-b47f6e401dc1@gmail.com>
 <20261125-u-serial-console-dequeue-v3-2-b47f6e401dc1@gmail.com> <2026120341-trifle-eardrum-2a1e@gregkh>
In-Reply-To: <2026120341-trifle-eardrum-2a1e@gregkh>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Fri, 4 Dec 2026 15:46:20 -0300
X-Gm-Features: Aa3M54oHRUNAmjT4aedhRLtHe4HKS79iejQb--6YgnU9l1auq3FrigtmlVQU794
Message-ID: <CANxzQdHfL_8N43-zsoRuWe5Qzgyx1S7k7VZefmZDHbMMxJgUWg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] usb: gadget: u_serial: Free the console request
 only once it is back
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neill Kapron <nkapron@google.com>, Krystian Kaniewski <krystianmkaniewski@gmail.com>, 
	Brian Ellis <brianellis@gotenna.com>, Ai Chao <aichao@kylinos.cn>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Prashanth K <prashanth.k@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 07:36:34PM +0100, Greg Kroah-Hartman wrote:
> > +   /*
> > +    * Held across usb_ep_queue(), so that gs_console_disconnect() can wait
[...]
> What is held?  This lock?  Please use normal kernel doc formatting to be
> explicit.

Yes, tx_lock. I will say so in v4 and use kernel-doc.

> > +   bool                    busy;
>
> Why place a bool here in the middle of these?  You now have a hole in
> this structure, right?

Right, this creates a 7-byte hole. I will move it to the end in v4.

> And you have a lock, a state, and a kref.  Are you sure you need them
> all?  Why can't the reference count work on its own?

I could not drop any of them:

- The kref only keeps the console allocated. A request still queued at
  a disconnect is freed by its completion, which takes cons->lock and
  can run after gs_console_exit().
- busy is not new state: it is what req->length != 0 said before, moved
  out of the request, which may not be examined while it is queued.
  The count is not that, for example a disconnect in progress holds a
  reference too.
- tx_lock makes a disconnect wait for a usb_ep_queue() in progress.
  cons->lock cannot be held there, since the controller may print from
  inside usb_ep_queue(), and a reference does not keep the work from
  queueing a request the disconnect has given up.

> guard() please.  Everywhere.  llms don't know about them, but you do :)

I will use guard() in v4 for every lock the console code takes.

The problem is that llms and myself can take the patterns already in
the file as the safe thing to follow when we don't know better, so these
were mostly keeping to the file's style.

Thanks,
Fabricio
