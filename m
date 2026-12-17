Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506029;
	b=t6YmeZldss83GrBU42/8kx9756zAkln+34dmvhTbWioyBvQX8dQSgnpR7NioES+JMQwn
	 fIFKmUjkgFk2dLZYlMVSl+wAaeTw8QeLQdW+du7ipEX2BrXXXVSfxt2LYsqxeZn13Xn85
	 kQe33RyDMrzcQOkfEEGVd0j2zT77+9kTc0oy17ML4sJYlq0HDiN62O9ChEeLN5VZXpcDW
	 F/zN9p8HoSik98ab/beYZbRAiI9CSevtgfVxFR/lVal7G6LRCWDGDVWEBLmZjroXD14fw
	 Eqq8vu2OOTtKO7l4rDUFrvHFO6Ijgcymz62pW5Wty800juq7p9m76Ue2zyvYT94sTPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
	b=vHmb0LMmJInWLe5sNQpXMoJVKkuyQPPpIOFWmxGxLH2s1YMxVGNDQyciII2JnOyj6an6
	 0IWcnbodml8W4Q6jSPLC8G2Xe3z4nphNsihWR+Yr6mWXYWBkwgP/4UVBBn8I/skbohRwB
	 OrOlafWcoQv6z/2sjtfqvd0TWZ8+oqk2jIC4lvJ5U/G/Tk3xTtSQew4OTapE3ho2kJgS/
	 IR/LNGCXaHqt9mKq7m1hSPWJmXIJSfvSw7XiXmLJF2L7MFCfkSmxmCoeiVwEQEckCizVB
	 xkw5gW2I1JPV0dTZSo00yiwKET2bGCWRLEXpqfdVdlMUwzyFnCrGQjOH9NxpNkz8wLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZqhzA4k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7788B606A692
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7788B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZqhzA4k
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b0803169eso73131285a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:13:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797506028; cv=none;
        d=google.com; s=arc-20260327;
        b=pkiQEALpNnvbUrrzkcjBwnGb0VS5Wrln31ufC5/lWqGNgiijtDcT1y97dMtaZFjn08
         eU+vMwGDL21lJceut3tj8l4z0gTVuzxtN0H1ZZZFKNu3x5nf3vT/9Xk8c7Hk9TpoyNkk
         zUGsMmoOu+Gfmx2canffYUOGxytRnzbR39CyGRuDK8pYQjJdy5eTrZ4PAZcy8tRtdeH6
         D47IZ30rFer0P2K+9gon5Ea63oF27mX25Frm8Nrrnnp2C8pL02zFXtVMnfq0OALJZGbY
         yo3jRwFkYaCHKJUOV/judPznNacHhNoTllQxDh/HdZAyso5laHyK1hS7kXNg2j41Ukw4
         P8wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
        fh=/R+OvPzGJy9Oi85gpC9U7Fq6aWrrIJqM8iVYQqGPHvA=;
        b=rhuKSeZaacUcN1O62QcGWlboeUTSeNu/6Du/S3p7i5i1sNm+rZyRIG/ASNgdOaJY/b
         cz2q6YOupaHHe37Zj5gdgrY2DyAq7TVZHX4a46zn/6IWyyEvJegY10sRQoVbs8FMHFRH
         S6bSVY+HDllnhOOgEPEvD82m8CWyW1zPS5WIoBiwvvQ/iHLTjLRp0GzhjPsBr6HrKSxt
         qKMrrkVi05WEc+jf2Ow3X4zDa2yCpfAj+rm6BhRHsFQiNWUZT/QvI55vbPJOP5KbsEJL
         d2MdBC88F/XxgGCaw9P5zXoMWWpM2iho/en/rC1/J4gG9AP3K2U/NAlWaIBvxIVr+es7
         UPhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506028; x=1798110828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
        b=eZqhzA4k6F8I0LMMaII2OikHlXo7G2UmX6m1bmJdiegIA1G0HKfiSrey/7AHycwcdh
         viCLUP998AJtbPz+9/IBbQZJ8hK9SH/uD6xVNrldOM8RsZ+APaW7dka+0KI0oDt97x8o
         Jd2av5QGKpkgs85DeeaPc4VAXttNlkUnkgwKJvtlL2wBqDxMURm+OuFcSVVOTteAwVYI
         r8fJwrPSagpcpbJK74z+bX5RWAkUYQhJxiz6YFDS07hNTMsCOMZjc5u3XXgLb/rZykZH
         IDnlfEh9qpslwn/dmdS+WwbdyxJGpiYRCQtakFXXDvOUqPh9I/KMCddUEU4NKYZOLCMf
         J+1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506028; x=1798110828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8dZizjMB1IavTck2Eur2uJvTAKkXygDxbInR1/QwQg=;
        b=BidK2cg3iBRk+0B2xEXwfc5Xpa5R4Rsh2iKU53ezrXKoqFZsj1atilGZ8oUy1av8kt
         AU/Mz+b5JeO4uD6adC3K09bTvI76c6dM+gvNrJCyWKS1pdpuJBCRMXADZ7Dx6sleDs1Z
         dKBqWFOxKA7zeECSoldTTQ6WdaUDQqYytOSzKlbWpAu6WMnhGBUTdMfxDxNCEkM28YAn
         WsckHl33o+pydkn8KMYlGJdhEFOZa1nCJUEKnL91lQfMqHXvZcT3Al3V+sQBi4kUkhmv
         4CWw+n0fFsJ9qIKohKgEHmVZvLGuMBExsm35iRA3cKgEIN78Gg+pupBHXKawfvP2ztKM
         n+0Q==
X-Forwarded-Encrypted: i=1; AL+hErE0fqvh9T6nIukgKLOwF9FlVNprY9s+YpDqO18ExBVEisYAzAQDOxYys4TOlQSt+bSrVQPwv8gJN3II2I4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkepF+7cTt4MJ6/UtcfVQMrcFcAd/u5hw9NSnSvimeKJn4CS/S
	AGnetkk//toxTaGM+ui2MHNgB3dWiNjmPbV9B+nez+X1pBYa6Iq6SHLTOk5OAZQPY95Z49DlyHH
	ZOB7z8B3tccmDnjZgs2WUacfxZU02MYA=
X-Gm-Gg: AZFdTZdAHpYTvBWmdUCP5Jlx74mnSX3tSp49ofqfZ1NcPkkSt/cB2Eg7TnzchuCMGKJ
	RDcbYsm/87XYww8d1x8EdZphVQqBkD7sylOUc1gd3aJ8ajb5/ahtr5alxz+x84W2fHvszNlU7Q1
	9M69w6dI61ta49lNUEYOWwq81qWfsk8Lvd4FGdkZV5j8974Tq1HKnN9e5W65tcwgdNUI2zDMGdZ
	Ik0AQCMrd0VDo7Tb55xgogWajpEKmb+rz6j5k51j5xBAB/RsnjiEWpY33tbkkqd0c2jBZep0im5
	o/U94zDUkWAsNJZqsX8U6F02tDnGtdll6+Oh5Ylpne31qrNyHHUMbSau3QldblI2UWrh8b02Uuj
	QDdQ+MlPOkirkcI3Vu7WsW9vwKqBz1EukO1M3f80kTeND+QB69wMVQNRxZQ==
X-Received: by 2002:a05:620a:7083:b0:94c:6de2:7827 with SMTP id
 af79cd13be357-94f12c9f3c3mr224699985a.81.1797506028210; Thu, 17 Dec 2026
 03:13:48 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 06:13:46 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CA+ycdsQXYY-2C21e_V0hXZJ=xZ76eWx-mtsgHcu6xZXwrKBFEw@mail.gmail.com>
References: <CA+ycdsQXYY-2C21e_V0hXZJ=xZ76eWx-mtsgHcu6xZXwrKBFEw@mail.gmail.com>
From: Tasos Kozis <tasoskozis@gmail.com>
Date: Thu, 17 Dec 2026 06:13:46 -0500
X-Gm-Features: Aa3M54o8AvLAXOxtR21XZ3A0OxK2JVC-67K3FWT6PcaIKIptCmynztS_jepO3tc
Message-ID: <CA+ycdsTxa_PunWpL+QuqSJ_20j8K9wOUtohjj1SwWsg1cS9m7Q@mail.gmail.com>
Subject: Re: [BUG follow-up] CH340G bulk-IN -EPIPE: successful local RX
 recovery on Raspberry Pi 4
To: johan@kernel.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Johan,

A friendly follow-up on my December 5 and 7 reports. The CH340G
bulk-IN STALL (-EPIPE) is still occurring on my Raspberry Pi 4
(6.18.65+rpt-rpi-v8, 115200 baud).

After approximately 12 days of running the experimental rxfix-0.1
module, the counters on December 17 are:

    stalls=3D14
    clear_attempts=3D9
    clear_failures=3D0
    restart_submissions=3D9
    submit_failures=3D0
    data_recoveries=3D7
    pending=3D0 awaiting_data=3D0 exhausted=3D0

Seven recovery episodes recorded new RX data. In the latest incident,
the userspace watchdog restarted the bridge after waiting 20 seconds,
six seconds before the next expected 30-second ESP32 heartbeat. The
next heartbeat had a consecutive sequence number and the ESP32 did not
reset. I have increased the watchdog's grace period to 35 seconds to
avoid prematurely interrupting recovery; this change has not yet been
validated against a new incident.

The initial STALL cause remains unknown, and these results are from
one physical setup with an experimental local module.

Could you please advise whether upstream generic bulk-IN STALL
recovery work is progressing, and whether a supported fix and stable
backport may be considered? I can provide the local source diff and
diagnostic traces if useful.

Thank you for your time.

Best regards,
Tasos Kozis

On Sun, 06 Dec 2026 23:55:22 -0800, Tasos Kozis <tasoskozis@gmail.com> wrot=
e:
> Hello,
>
> Following up on my December 5 report about recurring CH340G bulk-IN STALL=
s on Raspberry Pi 4 (Linux 6.18.65+rpt-rpi-v8, 1a86:7523, endpoint 0x82), I=
 now have hardware test results from a locally built, AI-assisted experimen=
tal ch341 module (rxfix-0.1).
>
> The local approach is scoped to the selected CH340G and uses a delayed wo=
rker, RX URB poisoning, usb_clear_halt(), unpoisoning and RX resubmission, =
with bounded retries and lifecycle synchronization. The original error logg=
ing is retained.
>
> As of December 7 at 09:52 EET:
>
> stalls=3D5
> clear_attempts=3D3
> clear_failures=3D0
> restart_submissions=3D3
> submit_failures=3D0
> data_recoveries=3D3
> pending=3D0 awaiting_data=3D0 exhausted=3D0
>
> The data_recoveries counter requires receipt of new non-empty RX data. At=
 the first observed recovery, the userspace bridge remained active with its=
 original December 5 08:30:03 start timestamp; no service restart occurred =
during that incident. The bridge currently reports receiving data.
>
> These are preliminary results from one physical setup, not proof of the c=
ause of the initial STALL, comprehensive safety validation, or a proposed u=
pstream-ready patch. The STALLs still occur.
>
> Would this evidence be useful for the upstream bulk-IN recovery work disc=
ussed in September 2026? I would be happy to provide the local source diff =
and test material for review if useful. I would appreciate guidance on a su=
pported upstream solution and possible stable backport.
>
> Thank you.
