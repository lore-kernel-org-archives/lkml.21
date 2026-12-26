Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301088;
	b=OBQFwfapKYyf0L6cczJQHpnTD39umiS7PuZ1g8FghaJtEBL0NCxn3kR72J+0Qo1TuZFq
	 r23K2BiudZ3maPBOZRz9CyCONTIpzJwkeQEcKHnyFxEk+Ki3fM6u3N75M/kd1u+fPzYmW
	 QDPOQfKXC07qanRIaFV7MAb72vKm0StbJ7ixaEho0NyeHYoLFyIDMonc7nx/CuqkY/EDR
	 eNj9ScWOEnjeOZhOjNMVBSBEolcUVoIHZ2dotdh80XljgaUT+c0S7ZrpCqvPhTCo8N6qa
	 zldQEC5u5LERhNV8bC14BRgjtDrcAwyAVgpMyJgTJ4+dc4QK+2YL/HS9guEIuZboULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
	b=E4ux7yXfKlGb6HZL1hvzNR0zsiOcaXndWO2q64ZiA1lFabEGzSdqsGJh5TNucJtqBvq2
	 dTyeOXquRwx+axLzaC4exGx5dG8w5Jaqul/9siL5/Ha3uDG1PF7QxoOp2Idkwjnpzfd0j
	 ZYa3aoDoHk4fy813dKxSTDDiOYl473Liy6cWQFXZFvrl86B7GPkBZW032iIqSqXaw21rg
	 KgpPSeOf/6tl9wIzKcvRnbRhT/WzM2RQEU7uIg2u+8BZAr2Kgia2D/rxSASbDN8BXHp1I
	 +hUsCZ2G7Ma6B004ZszMMZopyPe2j7DRzBj+x/STAHJUTfAHLLeEKosATxuoZUesxNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C12RJ8wu;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D74606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C12RJ8wu
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so5273358a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301086; x=1798905886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=C12RJ8wuN6B/9MOgB5gDt5WB+E5mnUK6CCY6+SPjBGqbSKDxK/HRPJ1JQr3btSAYiV
         1fxIwtUNf42DjbHREvPdfoywHMiJh5AZ0ywqIoRSfNHl16byecDNb+dnQ0hXs3+1Xo2U
         br4OkbU9mLqIvd7rhARbfLIfwLlzT82gPQ7IHczSNmycyq3zGUdgdzKVihHRpGy4pzUN
         a0S0733D5G+/EDIfF3c3gwkq5xZxdm2HvgMgatRflLFqmOtfOhQd2EQ5s1ZKPi62VtiI
         IPcGeiwQPhEGwndVy9/zCKr5Diy4J07x6zWaRwiab/3+5wtLEAgEUm28i3h+oORgQ3Aw
         KXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301086; x=1798905886;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JFqYPBb9AfE7LxovIbF89gEkFOO6XVe75PCilWdZ6/Q=;
        b=EOu/f5NvQAWLohIYpWR80T/T32Xewbz/NYUAYNM8FwYiwdLnkBlQko4BI78Yt9gypb
         12uazrbMj4NGg0tFFk5WYA/CMxfgmD1GoVJvuvm2F749m5unmtZ7W+UsH2JXxNbeVXtB
         9g1mOtU+jEmjEi8mlLcjbj/7gYpJjFakOuX1n1c71lEmVL6zgl0NgvfiARdQVGNfWWsb
         sEevXF6NJdi5mrU8sq8qfK/VQmaPYlYJUnN2Fj7oKLCBYCDKDvOJ9mM1JbjE3VGs+Hfd
         Ukm4GZ7o/XL0mIALJZ1OMLOlxQhkZvjh5X90bXSdAKVUKX6m0Q8Ez5UpNBgQ3E411aJH
         L6ww==
X-Forwarded-Encrypted: i=1; AL+hErHq7pheStjdEhZSoVxOojGSDTIMA1+c5C9X1y1EER54p+NuNTqGutNeYqPVV146ZLBpzevBWl4JPLquFhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNSGzQHjhjiD6sP/URF3dqu21HHDgYHhiXFYCd1r66TZ/D/m4r
	lbrYPMZh3JWWtu4sfxzh+cn3ATtZR1rPG3/VsA71fQRx5etnr2FtAZhS
X-Gm-Gg: AZFdTZeKdijrpzglIj+OZShazHO2dQWckWXyRLwF9F0wlxNsv0rS6EMMZ3eWjR1jTYg
	1oOA2MqSwpqxtI88MquDLoUQwE8ozU/j8ov6tp07srVWhEiDGNbqdInKu3wUABLIj7bAN4OFQtp
	oxTa9qPLdwgo/dZ8uXmKBcuGLxJEptnqGDK4waP0MWDL6UWb36Gbrk5zWHoLMDeDlb0q/HNrgVd
	GgX/DBAwioDbJn70fBwvYZ/zIrEDxP7Ghl7T63tLu4i6kF9rJPB+/CqE3PYhRVjSOywbPPRQeuO
	xl92iqdkPKaEA5PQ6z7kI6ba0MpkWcRIq3JB8cEIEZufi0u9C5lpv18CVsg0nQOu1rVFP3aIcxt
	XlFYCBRJ0ble5xu/i3TnU4GoZaFnsCtyixNCcfOXJsJkD5ZwbveoUrOd505kq4qTRLSo0Et0ufX
	IX8WiLPxBL+mSzgW6gc/ExAfOqNM8OR5Ej/1wsx6TI38K+5RMWxikFUz70BRQFScIkEXD0c91ZI
	djI8emGjWUP7pov8YH94+yNnR2xZBZyn3/ft01rsICHFGtJnmQcBr/R+lC3g83q6mG75mZZNFF5
	jWbXYmFhyexD1S4cblqXTllzKFD2SRpgQ5pbxE42uU4CpeC4/Uv6DuCZwu0pjrnM68VaS/srW2y
	JMqUQzYGxtzqEGZEA9LJlEkiGfrHVc7uV9gHxs1amv4Blge2X/Pv/lQ5geoIuSj9uQsSWa69ADH
	I0ox9BoX3aCWAko5uiy8uyuK3jJaSTjBFPubn2bK/xBq6s8ktH/g9mtaUKms415cKrLFvLFSD9t
	zw=
X-Received: by 2002:aa7:cd6f:0:b0:6cf:c421:42a with SMTP id 4fb4d7f45d1cf-6d26403f242mr6752224a12.5.1798301086265;
        Sat, 26 Dec 2026 08:04:46 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm5499008a12.5.2026.12.26.08.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:04:45 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev,
	syzbot@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Sat, 26 Dec 2026 17:04:41 +0100
Message-ID: <20261226160443.3376818-2-krystianmkaniewski@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
References: <20261223150726.2436905-2-krystianmkaniewski@gmail.com> <2cef82d3-5aa4-4d63-aa59-7ac668aa8537@rowland.harvard.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, do you know why the slow lookup path of filp_open() calls
> mnt_want_write()?  It can't be specifically because of the O_RDWR
> setting, since file_open_root() doesn't call mnt_want_write() even
> though it gets the same O_RDWR flag.
>
> And if you don't know the answer, can you suggest someone else to ask?

From what I understand, O_RDWR does trigger mnt_want_write(), but only
after the open path enters lookup_open().

filp_open() has to look up the last part of the path. If that lookup
uses the slow path, it enters lookup_open(), which calls
mnt_want_write() before checking whether the filesystem's
->atomic_open() will be used.

In this patch, kern_path() resolves the full path first.
file_open_root() is then called with that path and an empty name. There
is no last part left to look up, so lookup_open() and its
mnt_want_write() call are skipped.

It seems to me that the temporary writer is needed for creating or
truncating a file, or for ->atomic_open(). For a plain O_RDWR lookup on
a filesystem without ->atomic_open(), this may be more locking than
needed.

I am still quite new to contributing to the Linux kernel upstream, so I
am not sure who would be the best person to ask. Al Viro authored commit
64894cf84327 ("simplify lookup_open()/atomic_open() - do the temporary
mnt_want_write() early"), which moved this call earlier in the slow
lookup path. He may be the right person to ask.
