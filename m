Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871975;
	b=gRf2I1OWNaTC5xVcepJk6YwcZTtp0pw1XUDEcepUzfb8m/h/V6ZOPI8iA5WfeSZdt+tv
	 yJMlX0c3nMNljKHOVmutLudE5X5se/DZ+yiUR9BxMBNjRk66/jtOtsRSZjUyN8HDqt7aX
	 Yz6tY4NR6cqP50iZvqjhlHtKUb6ey4iO8tvZ1rvhZyDioxh55z0hWesUOR+EI6w75iQbG
	 qAPWS9lY0qKtFsx7lvjASlTZgvx/wI03Zj9+SXZEXj+MQkTOO+cmZE6AbafRrHxMRhWvi
	 lzqA/mXXhae6N+SSFpxMwWftDoRgfv+cRaFZKPmw9bl8exc5GtiwaUwGAy1Ax3ej5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
	b=iNu+/HIELJK8VNukP6JTVHYUtlTfoRZSLobIGVo7v6wlUoQS3jwNzXjyGQA98MnvEmQm
	 hZAv6tyx0t/t6UoxjD8uVmXz+OwNjSnekVeDoRlTann0j4smE6wBtVrIjf++s3+/f76eM
	 NY9HjpoNIED19Gcgnmn3nfZ+8/60yVUMqHIApDKkE3wmT9oRw9Y6DGMkI24jadYJTL/xJ
	 1ZHJmX5DvNmDEPA41G753czEP83JttXNVB6UVPgdCUqrNsZv+0mF4+0nc3Mi+bZKcF9/L
	 R/urI4QdBgJI3hwnzesKSivUYzSyC62FUUHMSgVbSPm79oyrrfzMLLdvvorcV8CSw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I21Kd51s;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682A5606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 682A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I21Kd51s
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so33262775e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871974; x=1798476774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
        b=I21Kd51saEHJyac1AXKc9YG9EWtM6vpSLTIRSpn7Yyk9MLHu/vRmywGYN/SHBno7Ll
         wS5bnN2zUGw+JzvtJAl858SrnZYpxunEntmmn5bm4P12VJPgfQBsogOhOLFixApagMl+
         5FtFnInsIQ+Zd0AgDWuRbbFqGk9Hl29Lwnv7DgkBzpg4w2dPNHdvimpVp87aHCTCIDrs
         ofuFFLVNsuGUCLM0geBtb3P5EXSlLlbQpFeviJ8PPvS2EGngppOzBN7ayV6u+d4oZ+7A
         cZJ9KT2ouUQru/pi/gzPob9gWxPybdv1FYCn+49JY4VszIjE6ZB3WXfvsPPP4yWKtYVw
         FcsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871974; x=1798476774;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
        b=FwPEFPoAqaxOoEF3l6+FUyZ1gPs7qEh96OQa0WA5QFImsHlJcjDhzRI0FnMg3rkQW3
         EIiXNJ/UnkeKNfgUO61l4xbOxOHGT0oP1gGRe8u21j4mkJ3Lpi75D/1xskCXQ/BgDdoL
         R9nGfHos4y9QkfYFtsBeaT/xPHowYbXQ3AU5oQjcm9jTg1bQ2Fm3F6UJFHl20bwlU5C8
         ubfjD1wWHOq90Eb8l4Q0NWWqAjCSf70/9HfkcHdXNxyBm1zW+mo35QY3hf3zC5Kjkvem
         Gbo0/nW8Ujtp0JhbXh4L0njNh+9pApbk1sNGGgPMSAXIz5+ZMTeMVjgmldFpWn1fUPuK
         NEog==
X-Forwarded-Encrypted: i=1; AL+hErFBBZAQQ0oBEZh8OzdIWvGJnQXW32s3rZI5u8pEFMJo2Wy+GV9TPbDGdR/TPyTOqc2Btzg3UpYm0E4U14Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaOEqNBw1zPTjS+9agzVGV2StJh9ryU2MyobobsviU3zWTFrvq
	BogGCxKi/NYdSFrJlyw4DlHbEEgGjMwT+ON6HQaxwOcHhxh1ZhwN08eM
X-Gm-Gg: AZFdTZc+oU5g7XhosU2XhEOFfrx1aa7cr9MpkQjRNGcPMHxWbKAXROQjXgiW20CT1ol
	MswFZ2sVu5oXYSFT3xOrCJ1pl2iXkdjnO8iMG531TtvTo1koEF2AYjpJWhc3i9LeAZH97nkAFQj
	Pz8WCGE0itYK1SrNvM/jUIcOSF5698EbkMLGA9PK+x/rXI9xIF4SCbOP9MN8qhIBwcE+V5wheZz
	d8tqGjLEPKVY4NF92nZPbmnkNrqnydNXVB5oDPiaYe54z9Pcbsbwvp5kvcl0B4YDIbf1a0gcbHS
	zyP6KKt8AYT45H4GRu5HQ7hppUKORjOVCjaapDDVEHDiKCPL4NRv4Jrjlyk4JEToL7lqZUbpHib
	wpYPNoTK/n3cXj981WDCLXyY65V7pCZGgOB2lXnSmEy7CUFgLCF7bCPOLwAamiq0umz3eG3NMFO
	cdzXmwWM7HL7dK0J9GV0g3iMz9gJU09mYMKr3eMnYsNg6Qklu9q48hqjKW37CBCp/GllYLXNK7X
	aWIFoeKhFlXu46ah68hI97fVLgjZpB5tXV8XnBz+BNpTVIPkiVoZW9DlfSHH26PN9wiyaGhriln
	/G9j5vsD4e6ZsKLRm58m744Mem5WPnI3UlDgZlPYUkdY6FfYL2Okmy+l3A==
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr88504905e9.20.1797871973496;
        Mon, 21 Dec 2026 08:52:53 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:cdc2:dbc6:14fd:11e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcd7c8fabsm4984495e9.2.2026.12.21.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:52:53 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Andrew Stellman <astellman@stellman-greene.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost: limit indirect descriptors walked per chain
Date: Mon, 21 Dec 2026 17:52:45 +0100
Message-ID: <20261221165247.429163-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211142516.94046-1-bugs@stellman-greene.com>
References: <20261211142516.94046-1-bugs@stellman-greene.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Andrew,=0D
=0D
On Fri, Dec 11, 2026 at 09:25:16AM -0500, Andrew Stellman wrote:=0D
> vhost_get_vq_desc_n() follows NEXT on a descriptor that also has=0D
> VRING_DESC_F_INDIRECT set, and get_indirect() applies its 65536-entry=0D
> limit to each table separately.=0D
=0D
I traced through this and can confirm the bypass Sashiko identified.=0D
Basically, the fix was in the right direction, but it's not sufficient.=0D
The problem is not in the sheer amount of indirect descriptors but in=0D
the fact that main descriptor table can lie about the size of the=0D
indirect descriptor table.=0D
=0D
So for example, we can agree that 32768 INDIRECT|NEXT descriptors in the=0D
main descriptor table with a single entry in the indirect descriptor=0D
table would pass your check. But the DoS problem is still hiding as=0D
each of these can say that the len of the indirect descriptor table is=0D
1MiB... So you can have:=0D
=0D
   main desc table                        indirect desc table=0D
------------------------------------------------------------=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
...=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
=0D
The translation overhead in translate_desc is what counts here: the=0D
guest can allocate all of this, but the translation of 32768 * 1024^2=0D
bytes (32 GiB total, ~33.5M interval-tree lookups at 1024 per table)=0D
is what takes time.=0D
=0D
> VIRTIO 1.3 2.7.5.3.1 forbids setting INDIRECT and NEXT together,=0D
> so a conforming chain has one table.=0D
=0D
If you follow the virtio spec, as Linux virtio drivers do, you cannot=0D
have this kind of table at all, you cannot have INDIRECT|NEXT chained.=0D
In other words, you can have something like:=0D
=0D
   main desc table                        indirect desc table=0D
------------------------------------------------------------=0D
len =3D 1024 * 1024 NEXT=0D
len =3D 1024 * 1024 NEXT=0D
...=0D
len =3D 1024 * 1024 INDIRECT ->        one entry (16 bytes, all zeros)=0D
=0D
However, the entries with NEXT flag have one common budget for len=0D
(you can see this in vhost_get_vq_desc_n() in drivers/vhost/vhost.c),=0D
but the indirect one has a separate budget. In this case it would be=0D
short-circuited and one indirect table even with false len doesn't add=0D
much overhead.=0D
=0D
So, in my opinion, forbidding NEXT|INDIRECT should solve your problem.=0D
=0D
Another approach would be to do a similar thing as with len in main=0D
descriptor table, have a common budget (not count individual entries,=0D
but their cumulative len), but I think it's really not necessary if we=0D
follow virtio spec.=0D
=0D
Regards,=0D
Stjepan=0D
