Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116391;
	b=EkocARCpaiDNBScxZD+I8LhwBxXiWBDEl1f+qH1RloVHuLuxg8zGVz73w+tffOLaDgOj
	 biMCfmVtE15Fgc5OCcLQIeyCj0YvaMHOaKOjNkvA+fofAirCKGjLeqxLKgag3zI5YdR86
	 N+TPHKT91V+g+2g8YCK8pEVhgXfGrutaPKoTkyEZewarsd6MIPqNMbfqArC2CXEn47F6b
	 Ca/Dulgm1HdNbxcnXpZyIKwcvIQxSjlN8Wevg7vDHy0HVEX5zbUOQEMZpbJOhUrj0dAo/
	 93CxLmXTNOOMU/t5RW+Yt52aMwTf3Q/p1dI5fXD4yi+RH6OiMvskGrKMsGLzXoJQibg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
	b=B4Vt9eaWOYMH9NCtVI8gytLBEpPQGofV3qBXQvB7JYVdqlU57P7pOTtrY+LIZJCQPjmW
	 R3wrvlE1HDr+w5rHgThCHBEcDXrvXBwxtEoT2F95FO/m6LNBxtcedVLuMcKyReseJ507d
	 IbxVPm/P4ckie/6LzDRm1RyXHuZNPgKMB+KN5RnHvEtv4pl1JDAOodm9AU5BdyDzkg/B3
	 /9899XYbmJf49gloh4KN0fu4VYnV4e8blNlaaOYSmKBEgYHDhWPoS+23aA6QFKakw1zfP
	 yO3z+MF9leuqGezunf6KASRIsI3ZUFACddqeLqJtFiEZWhpYWURlC8g6VsEnntz3M8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5D8606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5D8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LRogAXM7
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd69954c755so8295763a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:13:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116391; cv=none;
        d=google.com; s=arc-20260327;
        b=De68YG+Jf09ZLpzXtPzr+5CkeR77UP68H1ZhRqNwoy2lyZHGHpairmyBdARWc3P4J4
         lfv51d7pLPtDoYanyrajAOFLmY4zjzdTjNuHRTqAs68cIpz0fY1Xp4q4o2Hrw+GbNPvc
         iEj6g94CNPy7Pb93/hD0Z8HKASLP4C3npfMv3vvbpW4DhwZwrk4nrwuHwUiDR0txvAGv
         lESW2eaSOCoUAuIbBZ5+4cEYRqhhOdCcbW2JUykXJP3qNOAQvD3Zh5n9oiYOtgWMbCrj
         VmhpMMb7tmTBAParw7NwHMZpWkksdZMCx1uqpGYxv75YwCb+UpUMvCKBkPLmIqMM0nCw
         AqQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        fh=xegnGYGq3Uyo3WgOarrV2JFZLTzA36rerJ9MIsSVAs4=;
        b=he7hHwBfFACFY36zeWIMEr9AFK26mo+xbskyB/t1CH8A8sJml84gbctXlkbqNS70kJ
         vmwpi4QPYDyTJLq5pzGsGlGtZvvM0lRKu5h6kwrvS0HD+BXj+tPe+dglle5qb2RucLlS
         7o57ImwLytyuizZQDotSuvTEljLv/4msm4kKhvbw9vjleOA2sd0uviTkUWC2Wlwyp7ec
         wTnPdy0DV7wnKl5Y5+uQmZArKBeDlUJ9SjRKnwS0+T9Heerf+CUzsqAcFcXFjMZbfU3W
         93vHtC/TNqSEw63zI+46PajUFVzBGG3HRdL+oc7hoa5Fplu31/W4GPczYyK0PfbeEOUr
         ceqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116391; x=1796721191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=LRogAXM7y4a5oQdVqpfHHI0babbOVBQTabVFP/w25at6nur78vXrvFetKFj1INA10r
         3k0L6oXvjBClD31O8RdgQR9Gp2ZE0MKoNzfnhFy2XUoqdYdTx4VOHsl4O7KzAnnjxBwo
         0WdPQcOmJsTXERy3D4/92ReczasCtRTGswgbAiYX/yeu1u0JxWZ4xyhiOfvcZeySKw0c
         fGdwHCoECEvOe1baVqKRYLJG/JSdgzQjh4F4nzwx/tQWc7Yd6H/bcYAfpc790Q6yY6se
         iCjBkZAUid7Njjgf0V7VhsbUuScZJ5TpUS0A6FLslyfrTZwpVfTXCBBXLgj6lmGBJ68t
         7xEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116391; x=1796721191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=UiyF4xK9rC/jDqZD1C29PjXNjaN1vRjJvYrBuyLJ5RsoldopTpOBS727OcJdtT2CZ2
         KR47KgriFUyL3VY/cxCAsVtv8iQknZneK8qEeEAxPhdaysvQiJoXNIqQFncl7gzn+Ud/
         o/9vTwGBftce9xVNBtEd1znbii/HVx9YKaN8K/+9jpvIaPxvRoSL5rv0Jezle7g8aC8U
         u+r5UKMQ8cHs4unJYEOAjbpzkj62L1dFQVGL1R+g6j/BxNBN7TeYN7XbYXPlklQkbw/v
         i85hGD+khqLuBKJM9PWfx3a65Dz1l+oPWBGdIb85gusOCYjaeWbRCZtCr+kUWdTLroXF
         gMSw==
X-Forwarded-Encrypted: i=1; AL+hErEEWZVYVn/iCIA2duBWVkh+TyflB3OJkLOS1VDvhcFKMeM6IguAAWvV9grQSU8FAf1Wo+mANcR/nrd25f8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Egj/cJPVI9kHWxDNMvp+qPiZkGpC6Lym3bqgStFKWsaH85bez
	tvY3mFpwxak2kL5EKyyNyTQo0G5l1ZTvcWgYDJnqLOcRmJnHvrhnzb2FLpQKQC9SX4FV5dpo93O
	/M2UoLAbgxaSVSqHf/O/viNJkH56U9rU=
X-Gm-Gg: AZFdTZcaoAAuboaS09apBZgil8Z8vadZMRXtZIBqY7fKdB1Mp4pIM8iW706rQlUSA65
	Fdur8wRzw71tDW1Xy2rr/H8lJDIy5wXt4yO1QR5ibBKWRQIH/oN7qnJM0/QdPDc8FWwoUydSDz9
	tMyCJGVLZKYfuDFrAjCPUMg7zMtOo9FDyeOKBztqpej5vQDHkkJyT+gN8v3Yjeohic+gG2UxJPx
	8ySky9Wp84E9LvW7kEdFXvm4EUqpp0xeASvW6145rCo1UUpS9hoWHmJlZVmUdC/sRp/wI2tkZrr
	lku1YYS0yWr2oCqZa264j9rmOi2rO8l1czLhOd1w4WokmILCsheNyflgY6toR2HgvsdNP8TSMLX
	cpE4XPi2SuS15zxIOZYDC5cli/kCUduo=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr37601561a91.28.1796116390618; Tue, 01 Dec 2026
 01:13:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
 <aw1NUZlvl3cQdsfJ@hovoldconsulting.com> <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
 <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
In-Reply-To: <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
From: Manuel <naranjo.manuel@gmail.com>
Date: Tue, 1 Dec 2026 10:12:33 +0100
X-Gm-Features: Aa3M54qumt-EW1WNVZXqsS8nU0p-Apxq9Wq_P7lSaQh43XEktWOM_bcYVpvgeok
Message-ID: <CAE+Q+ymwXKYNUF+=Ca5wLmzuP3morC1y0scrpGY2CRgZmnuQFg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Alright up to you. We can ignore the entire list of changes then

Manuel

-----------------------------
Naranjo, Manuel Francisco



On Tue, Dec 1, 2026 at 10:09=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 11:44:21AM +0100, Manuel wrote:
>
> > Because I was part of the company back then and it wasn't a sales succe=
ss,
> > it was used pretty much by us and a few other people who were not reall=
y
> > Linux people.
> >
> > I'm fine with it staying in the kernel as long as it doesn't create any
> > maintenance work for you.
>
> Ok, thanks for the details. I think we can keep it for now, but it's
> good to know this in case anything changes.
>
> Johan
