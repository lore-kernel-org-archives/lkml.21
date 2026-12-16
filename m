Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440355;
	b=rMixvMuaQv0AMCqAxlEROf8Mdqr2he++RD76/YJmvDI/+rEkF+fj8N6D0HRatMK0z3oA
	 Q4USgpaDgoLAsLZtP8tCqVm050dfrdJC/KAglt7S+bjp/0FbVWs17fu46ZINjTa+13o+d
	 edCN8Sx28eD5XiP9dTFn1S8uynZU2fD+ej3bV7g5lzikM+tO3IFLCXnzmBQPrZsI1pvt4
	 vBGA+tMa0EhZznh8n+P2LHqUhYbmAON/2lPwtVICmSNhB8C3wRMa22aWaGJakb0WO8xQt
	 Y7SznWbd90+gHT3STUdiK92n8HCWNS0+qopYdh/sBqPyfSu58rIqnVyGfmcKLGVR5xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6D7EYjbcJTkoR0DuUYL2aS8DjiLP+xds6/P69eyJCt8=;
	b=vorC8CZyeVZgCvzI1p88rCAdpRfcjo79+0ogqqZwqDegyqLLBf1Cf0KV27yWK9etOA8j
	 0qbnlSeVVywXFhVOH1jXTNhGwQjNg8ct9iSW5qpLEY5wtv85C0LiBoYaexSGzujgm50Tx
	 zYRXvuUKa/hwYeJUjNUB33mYo37ifYucYktvYTPAZEW6X1MUHIRYkfSGBUgiMDXKHhE9G
	 NVgB34B3NjekUVx3DSIqeGdm64MeN0v8Szk/Tm4Ly5AudRpTiOQ5Y4QPBUQyvjMMIawg5
	 +38Uh/jzCAWMxugXz83J0CxYysbQxX5iruJpz2uYK6VCqCdfD9yWI6ogiCgJ/K9EmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ftC+ecAz;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AE7606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55AE7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ftC+ecAz
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f046b0adc0so13751285ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797440355; x=1798045155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6D7EYjbcJTkoR0DuUYL2aS8DjiLP+xds6/P69eyJCt8=;
        b=ftC+ecAzgQLvVVaLigfr8SpVZnl1vMhjbd6mrMV8ZSYPKWNfMnornOKELyhVh/l0uB
         9qSuaFxQYcKqsqvtQt/hk3aR5pMlZ9rxv1P9qqrjtsfXph2yp0BNWY9chG+yRu1anbJ8
         H+C04WswZyPPoTK3+e9ev8/J2BoPZacwuI8bQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440355; x=1798045155;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6D7EYjbcJTkoR0DuUYL2aS8DjiLP+xds6/P69eyJCt8=;
        b=HrECX+x0X2WvwdwH7zUPd1luVGHiAlD2TLNpSqUEtyAIDJS93Dg4OzSDzlNqBWPexG
         57AFriOeRUQng4Sxnh6wyOJlg+KFeraYT7XaViqRe1Uqipa22pShRG9WcF8nVFZPE12J
         Eg1m2mIGpx9vTv3LDN6dMu44JwGsIaBuEdnT8o7tgH6HvmXQVeOZsmnrV+lVXIZwu3UW
         kk6GHBSD6/iKwoTDWG0ay9adXZgMMkq/PPYKlvH8GvTQZQDePaww2fp/ec0Lpfs2dqDD
         e+fS6aT5H6jJIQ4BN0k1tayt2LSql83qMRYy47aOdvdsQx6DY+JlUR6rAN9w916uTbtY
         SRmw==
X-Forwarded-Encrypted: i=1; AL+hErH8SYCUpU7vBfiYzW3MULQt7vULOZO28coXiIFXXuI94+4dkq8+i1eISH6BQ6xluq6NbwSXzf+6qi0ALHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxhxS5WH8EwtaGhqk1qLi6idIYbz4ZxG83o8ceRl9grbCDt+cb
	j4lje5d1kJk0Pj37bVsq70ECIWf1dsBkJqf+1FgyArWlcTqUPfnbqDTSbHDVlQ8P3tdh71QwHp0
	4qAE=
X-Gm-Gg: AZFdTZf5eMmuXXOJv9VcPiBGRGanIswyKjJegxI6kLbp7pfJEbzCxwpxBg4DY678v3i
	oST+Co7saXRb1gqsXwwuo1PDRjuaOm2Hx1QUCa4NOWyigz3y3BaiDQ38bpq5TNWVZKMHvcmcGqB
	p9H3s8HvfEf9niENz1SXXeRBBB4dbd066GCC3CR6mc7W02wi/kZtYF9qvSFpXwMZAogGBRfr+Di
	p0iQlqKWMkrjJV7lK12sG3LXn6BlBgACwUbPurboIhd8+KDHklx845PGPzuO4o2C8BPDNuZg1OX
	Hj5GHEKSZz/biKq6CI4OKsjarHoux1sFTuCNUd+V8RyI8cj48rCqEzmgn0xwQVQRyGtUZ5X768P
	Gs3LXrHdWnw4r3/LCWVlcreD255RFmVh8RCM9N7HkUwbu+YQonEQID6A5SSoibohs+h1VOD1U5y
	GzpI2jo7ZLXMEMyshMZsaug0wMDq3lnNY65joBzbl2LlKXGAeCemQpUeVJT2J327HS3YlmJEfJQ
	i3FVvLv+Zq6QWsDylQmU3xFr6vmnj+vKJFmqO3blcz7wi5lb+ie87V3Fn6k7CXbLyyWA1tvyLqd
	f5waYWndarlNAJV3AxhzZ0onFyigu8toCOXErm/O7Os9drOKfYb/Scr3CIevy099OhPcXahLDQh
	JsuRl7XOelAQFPauz
X-Received: by 2002:a17:902:ec8b:b0:2f5:3332:7bcb with SMTP id d9443c01a7336-2f533327e80mr17127975ad.25.1797440354655;
        Wed, 16 Dec 2026 08:59:14 -0800 (PST)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com. [74.125.82.172])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm51673645ad.54.2026.12.16.08.59.13
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:59:13 -0800 (PST)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so6048734eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:59:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGdMVGdJtb/G1xRvveLaM1WBVZZ3AX7kSnF5AmttseL6SkUIBUIXJDGDb3bfkitc6c6nAYayji6mJD/fbI=@vger.kernel.org
X-Received: by 2002:a05:7022:b162:20b0:1b7:721e:ebeb with SMTP id
 a92af1059eb24-1b85744e649mr3428142c88.10.1797440351982; Wed, 16 Dec 2026
 08:59:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261021214808.58609-1-rrangel@chromium.org> <f849dfc1-c7ab-4285-b668-b37eb15e37b4@linuxfoundation.org>
In-Reply-To: <f849dfc1-c7ab-4285-b668-b37eb15e37b4@linuxfoundation.org>
From: Raul Rangel <rrangel@chromium.org>
Date: Wed, 16 Dec 2026 09:59:00 -0700
X-Gmail-Original-Message-ID: <CAHQZ30CGhApCGEncSBwhCWWdzpPxpy8J+-RtK1-OKWHU2b=iYA@mail.gmail.com>
X-Gm-Features: Aa3M54o-ZiOMZmYVRRCU1duDwSO57bKLgBX14x47ppj-Z6PDyuJOjtkQAfG_5Yo
Message-ID: <CAHQZ30CGhApCGEncSBwhCWWdzpPxpy8J+-RtK1-OKWHU2b=iYA@mail.gmail.com>
Subject: Re: [PATCH] usbip: tools: add --sockfd option to usbip attach
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, Hongren Zheng <i@zenithal.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 12, 2026 at 3:45=E2=80=AFPM Shuah Khan <skhan@linuxfoundation.o=
rg> wrote:
>
> On 10/21/26 15:48, Raul E Rangel wrote:
> > 'usbip attach' always opens its own TCP connection to --remote. A clien=
t
> > that reaches the USB/IP server some other way, for example over a UNIX
> > domain socket or a channel forwarded by a multiplexed SSH connection,
> > therefore has to expose a listening TCP port on the local host just so
> > usbip can connect back to it. Any local user can connect to that port
> > while it is open.
> >
> > Add a '--sockfd <fd>' option (short option '-s') that attaches the
> > device over an inherited, already-connected stream socket instead.
> > '--sockfd' and '--remote' are mutually exclusive. Because sudo closes
> > file descriptors >=3D 3 by default but preserves stdin, the typical
> > invocation passes the socket as stdin:
> >
> >    sudo usbip attach --sockfd 0 --busid <busid>
> >
> > The descriptor must be a connected SOCK_STREAM socket: fstat() must
> > report S_ISSOCK, getsockopt(SO_TYPE) must return SOCK_STREAM and
> > getpeername() must succeed. Both AF_UNIX and AF_INET/AF_INET6 sockets
> > are accepted, since vhci_hcd only requires a SOCK_STREAM socket. For
> > AF_INET/AF_INET6 sockets, TCP_NODELAY and SO_KEEPALIVE are set as
> > usbip_net_tcp_connect() does.
> >
> > The connection recorded in /var/run/vhci_hcd/port<N> for 'usbip port'
> > uses the numeric peer address and port for AF_INET/AF_INET6 sockets.
> > UNIX sockets have no port, so 'unix' and '-' are recorded instead; this
> > keeps read_record() working and 'usbip port' shows
> > 'usbip://unix:-/<busid>'.
> >
> > Update doc/usbip.8 and the usage text accordingly.
>
> Does this patch fix a problem or does this add an enhancement?

It's a new feature.

> What doesn't work without this patch?

It makes working with ephemeral SSH ControlMaster tunnels more ergonomic.

>
> thanks,
> -- Shuah

Thanks,
Raul
