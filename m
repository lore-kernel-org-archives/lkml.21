Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747265;
	b=zJ+UwczTk64c0JAZGJu5ReJG7K4Q957X8NUX7vUBfuHHdJPFK5Uf69eLGMO+rt/pTQSs
	 uOrcQJZiL7MKszOJuTezMTizF7Nf9z4AyUUcigcom5DSzDGoIdiuB+5D33flrsRoL6AcC
	 25dDONX2/b4CC6eV/ASYfkjD5i1Z9InEJiGPjT5awI4V6tCI6+8at1tmhmhH5seZO6v0u
	 e9SMDrE+uxZodPjST0kPREz5AL/apxhD5/jjp/RvTmBsBAQKeo6q8Mm2CXwBLXmgTgNhS
	 eHI8t4p6H7Zv6bHbqboBhg9rRydxKqgkDojvmsxgDtMBgJuODse/dR3QK3vwfkyPkzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
	b=RD8zAVrPQ7ocux/Usv2fInZIV/Brxn9+D4Ff+JMpbnRvRAwccfjDaUuFwFm+gvAog0RE
	 2PeaXTu6vkK+Cl+80ZUpCl7IAjTSfb8DZYKYDZqiszpAYC96baB9/maCsJ30iYaNukqk1
	 3r/+0+OzTc0MUsAu8SS9A+ahE5NrX57q02oRSLRQNHwzMHBiFQ/GliQh0c4MAh4ILYkyd
	 v2+dZcBybnIYI1kV9ACY4FE0+sDNow8DlpaELp6dArKnPMnqkYUZKo3SGBXhzJsfW5csB
	 2svagaO3gAYHvTnAHBdWBrF4WGkYvm9HNYFNvHcH4SgZMhZIvY3ioH+5DRrmyYS6bww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn9U9JwV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F175606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F175606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wn9U9JwV
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e5a699464so26616371cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747264; cv=none;
        d=google.com; s=arc-20260327;
        b=IY9Ctr7iYpDu8GABVY5SjnfJ61EtyHmvZaoruUyYj8wcif8NWiMYixIUfZ1igEKHrq
         4sBp3T2heOt2PRhVLrNMdSF440nICHhKPkoItCW/YJmlWTcoRXIiHKw0WPiVot053cOs
         RpVi9s7Hy6DXqsgNxryOd5QJA6Ls+9XcGKSdSYSPexN5hXSoFs3fuOsez7ES2RK65IAI
         7leMp42/3HWR2Z5Ap7AKYG68vGxRpxok4Je7m0zphJ6XluzRy6qEpFXtIJ5k1Ash3KUm
         oXiaOTflU6FMwSevfs6OnLQRTlXlj1GtGKvbf2r7AwKo05d6/LGNQgRjAQd43k05cRnG
         e7vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
        fh=Q6yhNYg1u7+dBmW0UEYcfh2LBRs8p4GoEnSjoSQp4UM=;
        b=UG1Te76GNp9pktUM/gp+J4Ki50w5GoTr8NVS89C0f1NqF8rGn4EBC6B67pdsZ0RUcy
         SXM8MjEQArnOXYSrTp9Nfli656RNTTSfWgHPsBA0xka+fPoTR3j5r6dEJAtwqiTlj3RI
         iy+MH5hvXhhuZyQwPYMF5ehkT/3GEXPxc1AOP4EH0cagGKcMXsct8On5uuGBfEmqjeUo
         IaPnnDRUBdCuVHy5f843znaVgmuiK/w7iCnE31Rik0vacDsV/1KGGdVv7kXVNuir1Fvl
         7yQu7HWRulCkcNVfSTFQWfNKu/2yeitVHGjbmj5AOBETZsU5/XNQehA+SZ2OCFu5jJJ0
         Nkkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747264; x=1797352064; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
        b=wn9U9JwVUILNgdzFU2DT9cZemIGcNdyybuFc6d5/D+7d3byCXpdf8Gc3Cadkrh/a6U
         JbSsK2QUDbpgumoYuxc7SKod9R4gAQY7e8xXY9D/Qs+dVO/tSWTNMgSeFJaF0sl8p2rD
         BJmutitbcZqdIXdBcUWmPdbuLfMBTYUfHqaz727/hPZ1ltiFdqk4FkUIagsrtmr3g2EW
         WkqqTsBhyetWvu79p83rEuay5GD4vYE8aVzNBWaOFGjKQe7aLdPqOkmUZs0FyCqpqh1d
         02fipXVX44mncajq1lIBpWHZEWplelfg5+g+sBNP6eO9gVbxOO1xydF8tqD3Y2U8Ytgh
         bVSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747264; x=1797352064;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fdQVTzkxdTDh4iGEmTiB0iU7rCQUJgacoW0eJcPGtAA=;
        b=TOpFmIoqzhWJ6Sru24YiJPAafAGxGNiUpg01mljXdwOn9CXG1NbKo2DbavIyjdtGaN
         d0Gk9vajyeBDO/99QctJeJjH4q3ZLBW9Ss+DhVoJMbaPaiourxRAItZPQDWTVbxzgMUj
         0ZlbQ2K30+6yKueEADyyd4mDwHN+NuVQ2stl3MnZG+gi5UO0rSN8W2FJn5hRrdl6aoyp
         bDLkiEEjMdrgpMQO4gWpFSD6Zj8Trt4JTdWRsrHG9vhF55rdz92iyq/sa5v+9XGTkyyl
         ZEkLLaTnbm3Sy7p66Q1SqLSCNSPdNqdSQSD3pjiUpJ/aabytElLNWb1ybiTj8fX+udI0
         HY0A==
X-Forwarded-Encrypted: i=1; AL+hErEo1rLmY4U7MgQiyEhrSZBp9IOjOYFoLRs7oVPp/Os+sNsC4unFpbbPaRCkZ+DAjlJTUXrsi5bekMCXvPw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9MjA81+Fi+eq1oKlCKFGlGzD4iqQyB1ylQlTCXTRrKjtstamjZ
	3B+INJDHuB0PS55GRkCgFlTEH5iAXqyDSshPpeCDP6V2REupYFkmcPj64oxWqIRUlneEc1UaESv
	c6Ipym59z0ojAD45zo00kONNZ/1jkmzQ=
X-Gm-Gg: AZFdTZd1SBHH50PwFfcDcHp6DrbNa9Lm+CjTqcnFTe4nyUniBZ4RcWCEg9RLEeI8WjV
	3C6f14mUBSOsUcZFT39PxGBIVOODeNQQeoHXsRTZerHDtMpDmib89r3xyk3i79zYoHrxLVtPI69
	rbceBoYZvJrPUtfkt8yKdVnQNeN8i/dmxHuqAfthndqHG6yqGoNQB8OpoO/bNG+9MleN562MdH+
	WrxoQRhYdmcWQCShuMBzkb1MoJelU4fikhr5ezRL0Gk/W6boa1RUsqIwx1EjQouB3+U90nb13PI
	6ILfp7vk31z1OsU4V6IoxROpCQOKsinBe1mqjMDN0Sr+767cRea+TzenjEKqUCzEzvsmq9bx5OP
	SRDBry2Vr5JVN/+lV3w3ta/0ikSPsJrP5Xsg44Q+K7P69ejGDKFUgS/dBWqH54Rc7HycdRjBAHB
	oT31Kr8c0t9EHAEksgii5R4sUEXPk419j01UDV663niPUd+AramF853TLBEMzjoNejyqEtGLEiV
	Xgu4FR59C4AAhxJWbQlPZiSgJJX9ha9KBbB
X-Received: by 2002:a05:622a:453:b0:537:af99:b562 with SMTP id
 d75a77b69052e-55e38d7e885mr215019331cf.47.1796747264516; Tue, 08 Dec 2026
 08:27:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
In-Reply-To: <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 17:27:32 +0100
X-Gm-Features: Aa3M54om5YeH3bdswm_F760V3a0auu3wLaQip_kLorNndKlyk4HzDz_xdjTifgQ
Message-ID: <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:18:58AM -0500, Alan Stern wrote:
> On Tue, Dec 08, 2026 at 05:06:22PM +0100, Mateusz Sikora wrote:
> > + for (i = 0; i < count; i++)
> > + usb_block_urb(urbs[i]);
>
> Does the order matter here?  I don't know; I haven't given much thought
> to the question.

I don't think so. Blocking only makes a resubmission fail with -EPERM,
and nothing is unlinked until all of them are blocked. An urb that is
resubmitted before its block is in flight again and gets unlinked in
the next loop.

> > + if (urb && urb->dev && urb->ep)
> > + usb_hcd_unlink_urb(urb, -ENOENT);
>
> But it certainly does matter here.  URBs should be unlinked in reverse
> order.

You're right, thanks. v4 will unlink them from the last one in the
array to the first, as usb_kill_anchored_urbs() does, and the
kernel-doc will say so.

For the two users in this series it narrows the problem rather than
closing it: their read urbs are resubmitted as they complete, so the
array order is not the order on the endpoint. With 32-byte urbs as in
ch341 nothing can be cut, but cdc-acm reads two packets per urb. Killing
them one at a time, as now, has the same problem with a frame per urb
as the window. I'll wait a few days for other comments before sending
v4.

Mateusz
