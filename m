Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797718477;
	b=UuDcuL+9gzY2ERCpFfcae1oek8msukDKIFtH7JLGGiw2zBM4dNkO0JdW2RNY22ZVrLIo
	 BwQpeeAZYUcEEQ8UX8hG20Xvclo890AXoa6jIi+objsUw0OZxNkKj6fdU0P4TDqklRDBR
	 5h4Le4hkgG/Lm9anu4t9E9aP8usEnJmWP3qws7hWA2wi8r8cbz5IROQl6i9ugywbQYfB6
	 fRHlYzZXSBYSe4en2btfyFhiUyEQogbn6sntBVNDEFfj8bkD8jePfYJ14DjWXzr0saeIm
	 RyrLMgJbVrAJD/yd2fDy071jwpw1INj1thpHT4aJEV+JXFW/UP7uJtdMRLkLT+7D+sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gnll4kT1NRrLAZifQuqFkDQco9iigkOo5+6M56KyBS8=;
	b=hlS6ozlPLt9ugjnTl5kYLAEh2WRIvUL/dXaA8stBaukJ1bz5YAlVTFCZNuEU8gzqwUbc
	 O1NsjvW/6xAtnHFck3ovZhaxwPX3AEzkK8yklMX+3MM2XGYjAAMApw/hkVlmoehlFT3S0
	 wHjhGgveMxnSnBOJDRWzZdjTr8wM5xxsNkpvncu0edrMubTeTQxcV3uK/Wiv//72Hv2zF
	 eiMnF9nCXBXHAsJSVhXavnaS9Ak2LUVvWxlKpKG3I1bki2CvG7yPyQCBzjvlt9/ZLZQLx
	 EMwTOwWiQffEPFiz6kJVuWXT2T5lWA0+lTa3be6Se1pTkPSTN4T0sdR7b7Ucbibieig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=selfexam.org;
	spf=pass smtp.mailfrom=selfexam.org;
	dkim=pass header.d=selfexam-org.20260707.gappssmtp.com header.i=@selfexam-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VdabYNPv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F188606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F188606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=selfexam.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=selfexam.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=selfexam-org.20260707.gappssmtp.com header.i=@selfexam-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VdabYNPv
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681db4ba033so543071d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:14:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797718476; cv=none;
        d=google.com; s=arc-20260327;
        b=FjJ0x4Zb0Hs+LUmkv58tecADT8lnBiFropQRGIclTEYvuo43wPKATfMFEBQ9MZR/AU
         lrcoJnF2plH8qWClEOmSfOpA3MdYyPV6pkjTbUnQTK832UEvGUWmVygtIAtxfCfXA+wD
         bGi4dq/RH+vB0oDYeU5gWw6y5mZFZVNboQP3l30O1zR7N4ZauPKk8HOLi5R/vP27Cd3y
         +hqq8mbXIRRjQmFU7ckhXij2B8fcIQDUyQXN+SaIjcvvRmvPmtSH4VkEaw1n1QRPpdse
         /NBqCvrDCqdxBZKQp+1yuFbE+b5mBhPTRO/zOP0E2ZV6pFuftWDfeGenAc7xdYkxiULB
         G+ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=gnll4kT1NRrLAZifQuqFkDQco9iigkOo5+6M56KyBS8=;
        fh=V9AeBafJgTW96HdC48wsxGAfd7Fe9P2uAL8tLCjpUN4=;
        b=QGheL7ERhB++oAxZbMFAg8dWqTTfMeWY/YY89NW5b60Z5/w1jVX8WaNO0i00aeqU19
         k+y13NjZbXgw4yIOdDwkf99sXIKdlgS5vV7GxQbybWrGret6fhUsqXAvt+0g6J437al1
         eIWb3hMWgn9l3ABbthNXeP0WqgZ2xx2qgAR1luJW5kT7wPm49sJ6+T9GRcofWzvLasxY
         ubOCotmbCPOn+ALgErmRgl+es/Z+Z/++ihHsDa3wpdExgG871yUa+dxWFrJUI5OZIbTN
         h6dnHXM55qPobrjlHPOWuO92QYJeUI4lgol+JVAZyFW4m3BxYemnYNWVxpmH2RBeB5op
         /QGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=selfexam-org.20260707.gappssmtp.com; s=20260707; t=1797718476; x=1798323276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gnll4kT1NRrLAZifQuqFkDQco9iigkOo5+6M56KyBS8=;
        b=VdabYNPvYS6Nk/3UMow52oqhA0sh8rvhFONFITsK5XO9HT31chu9DlVsKLqsnEcsh2
         v08zLSWFsQEzPXa+VE1NxBkSLNDRTlQsdpXOYqqKXy0i0fJzyE7El8a8LuWT++x73bKZ
         N/gscCGpd20kaSaGOu6QJyAbFA8reH90NG66Z1pfdy/liZziLa1yGvAFVJhTqfDgw0yV
         Jj0Xi5cu3OCwT4/B2nHbfooLsPJfgfXDJdV5/e5N0ZNPCAfym54HjD0zszomzMFjQNyP
         kA+92st4l0TAlroDE7TtGwuEUvlXqXMzJJB3SgSvVQDJ6zqOkGrEyUjpEtR73NZHd6Bh
         02Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797718476; x=1798323276;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gnll4kT1NRrLAZifQuqFkDQco9iigkOo5+6M56KyBS8=;
        b=M2KPVE5elxbqd+cerilDZ8e+t3lFW0ekwgveI4L1EMOn2TkLvtSUCwnFqcmnUBvbjZ
         XSX6bR0+/OS+ckQPUgq/Fg6IAM0WwMSet/HNVV0DDdPljrx0bKnA9l4xYl76KYt/Mehn
         gnGzJYzyiUP/NyGsUllX5Z1WYI7ja5tkUoFHMxQTjDqSWjv884UKUA3jbIKRvyud56bx
         qrz2hKLv2AsS1+CggWoiRdAYifIRkE9MQ9AjgcbF0Pw8rIsd1r5uiZse6gRXy5tBCCtc
         b1cuuoiy3r7lE6/M2gVqzacJtGBmgDvfWg6uh+f4kuN3KVJRl3u9k3KBlx2tzVwDnXu0
         Ao+Q==
X-Gm-Message-State: AB4q+uGjRc0omeq2SQswhAonsSayXj0xbr9SbKqGIsnoIGXijdbnTq4l
	1j1dcWD/uNPyGz5t5EjVzHuBj3fB60wsliFdSvjgB8Z/W5yubFXNvDOAMIjMMhYKf2Q0LVMAOlt
	kSykYbiZvfdmHk1Fr8kaV/cZRLNex6ZzxPwAzVQZsUHhgX+aLyoXj
X-Gm-Gg: AZFdTZcUiGNFTkYBvvXzaxrKRjLyiDqKmGAboEy0bPmbaRH95I33ui33dyMW8rnn84z
	2KLTSRZMMoWM4eru99/cBBcVM6ibUSQQ9OFlnZxNY3lvpooJvSojFkckXeFoc6QrnYYwe+d2V7P
	bskrR/NClR55pWINmMmB47kbZ1zslq4FMy1WWHApa5iXWxR3kf94hTcsQyjSfC6U2VWjeMI7+6I
	CeyQJKoRdO0S4AW/CFI3jLrkGr2gMqu07BkQqvriUlufH2nHzc9vDLPfrTuw4r4KTUDMKEtnGyl
	eUe1PobvwZmbUnW47wMrZwFkg0GyuXRPyj66kEkxv6f69tgGjBgguSLdpKJWbYvxfZHE/sYAVCv
	9CjiN2UZycpPW2bUcgYbH8fUjE7KiwKyzStR2S6ScLoFw43t1UqBp9/iX7ZSvZvwTQSP+Jy0RA1
	4iAKc7QtOLghg=
X-Received: by 2002:a05:690e:4888:10b0:67c:f8c:22ff with SMTP id
 956f58d0204a3-681d28dbd3bmr1043034d50.29.1797718476139; Sat, 19 Dec 2026
 14:14:36 -0800 (PST)
Received: from 611969743886 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 19 Dec 2026 14:14:35 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Katy Beth Dee <k_dee@selfexam.org>
Date: Sat, 19 Dec 2026 14:14:35 -0800
X-Gm-Features: Aa3M54ot_eZdo4FIirayz0A50rl-OWJOlRkxXJZHEvXQoXgRshzbCEIGsMJGxtY
Message-ID: <CAH_21Ph6sDx6wZwzkf7b8Vh9+mOqu+KxXCOdwcmcgWTfZdGzmA@mail.gmail.com>
Subject: Requesting your review of my article pitch
To: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Greetings!

As more individuals engage in home workouts and fitness activities, I
believe a practical guide on at-home workouts and self-care, including
safety tips for those exercising in gyms or wellness facilities, would
be beneficial.

Would your website audience be interested in such content? If so, I
would love to draft up the guest post and send it over to you at no
charge.

Looking forward to hearing what you think.

Thanks!
Katybeth Dee of SelfExam.org


P.S. Not interested in my emails? Please respond and let me know. If
you=E2=80=99re interested in a free article on a topic other than my initia=
l
offer, be sure to reach out so we can come up with an idea you love. I
write with both readers and today=E2=80=99s discovery tools in mind so cont=
ent
keeps working for you.
