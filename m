Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796005559;
	b=0jLAKsvftWUHTwV632n2VhXHjeQc76iUB20alfnQMuqBSmUPu/hCMSg8TVrRJDmrN9l1
	 X/xkVnSYLvZLOWc6VlZ+9eD3Or/zhuBb/T48A2+BE3eZESSVPpj6/QZ9qWMnadz/Aq8sC
	 ivmm4mczctLxg/0h6L0TdN9h6LyGh9Rqbv7pT54SSpB7a+6FoB5QgHluQyLCZw0TsHO3Y
	 W8t6zlTJbSBugSo7tSJC05z62Lrug2UCoQlqx5MXTBugBVAZh/NK+lLm3V4r3E/nC+3In
	 1/QQsZ/cOBNurOuHbK0jN5JUbEYbkT24dH7AqbDyrwU7p490DXtgKAOv7F+iQ8J1IAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
	b=4L52JTY0VPa60BckxrAGmJ/nhpDHxGSulvuTlphc/aaoH5CH4pCp+ge+TKHCdR9Y77BE
	 98IyfcOhX0+gVyvB59Hi/ke6ZdCyhZ9BjT/mqQr4pSj3GZGDe5fqLx7yUP0TDlQMmFLOT
	 nZF9nGC/Kk/E00a053vWyCT4B1d1uuFjzWLJPma5lPS5NXGFtyWPNFOAADZWOOgtOuW3g
	 i3dzOngLrGhNMsl/dse0AqK8O/JZ8NtVAeOOl1lKfgWV+FCsmatEcLW/r4UnKhCVmQfC0
	 h+Jp2oY73YtXTs6NFQXlVoUFcpSLYWC/7mhDPnEZhNfGS3cq3A3SQmTPQP4YsSpDvbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mqahIGbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B574606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B574606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mqahIGbz
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a574bffso635475366b.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:25:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796005556; cv=none;
        d=google.com; s=arc-20260327;
        b=K9Dl5Eox78gFTGfU0yVCpjK920TnHR6RGIMj/t9PtGZakpPv+sqgjeljAAykf29YQK
         VRnYbr40uXz8J0TNsAsYBtIY76aVk54K90jIAWF5zZv/xZZbVNTPlHHB81KjY1QaMad0
         5ZAFhESaSZZ3zf6jQuURFxEWdaAzsXyx9xQ6z85p7TKoIYRfSIdoM9NsHhUuqEA57PAS
         uW68iRYBob/xieRNxz1QiHwBqtfW9uP8gqz6tTNtZ3Q66APfGSzdtiYBQf1rUi6cerit
         rtqyuFnhx9n+MeFy0PJZSRtXZf1OLDn53CiwAWgi6HbdK/YnIF6dA8vn5oEXH/gD0V7J
         bOXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        fh=QXH+tKmtSP+pRTqfAMBcWg00S4d0WCsTxuKwjuML6nw=;
        b=qpjQAtBS7LWNkElSWicxwNfrqJYNv+xSJxTZACEw0zrYhdcdFUvgrPAwyaqhjT/QOA
         9KBybG+qyAwKeT2yGMn3D9V5Gcuw3AVZcVV4lbJwz9IsKSjTJYRt6zrSO3jlZFhYd1zf
         AT4jmipJ5os8EZJI4m9iRMJHQ2XkpJzCQJSqIdn2UrFFfruIufzY4S2/flk7Ik6AVMpb
         BoYAwOhi3Ago77glRz2gLi9p7Q6zY0C0EufLJ05tVd4+Kd29OiF/g4lXX9kekeSLRJaE
         zBrSnN5tk7ZovW7DwqrZDNB2YRuUDOb5/rsXRMvOwjTT5ENaIApuhPobJv4L9EjEbS8q
         yDZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796005556; x=1796610356; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        b=mqahIGbzA/bSxoy1VCismpMHxELxWDsWcx4+LC4WBxXr+qAqq9iBgqYn53hUVxsV+E
         i0pJyqyBnfHcxYiMpzOtOIXC5oryLnPXzs5cl1xdmTdfFkRq4Q17vwB/0K5zitPAe1ij
         cksSZBoRmZ2ejs1FaCrhxj1/fXVPUF68ZZWVuV1dMv/kMf7WzdGYaxSjbrnUCa/+tDnC
         C26r6M/HL7xLzLngzfWfHZLh3tNX8ZEz/hWBMMOvwB4GwXVuSEjchBPqHGG46g+Kmnbi
         eWNZUrfkq3ulFsU3oiTC7DI1mdyT0pMeWnwuWzpp3XGrQr7S7N8FDn4wqAJ7RJhZWxeg
         gjXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005556; x=1796610356;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        b=LI4rHIFna2zlGB+KCGMZDVti6lpo/8HpjLgbhp1WxPfhP+EiSoMXS/JZJO2a0KaDL0
         6uUXGKMWOtxVtKOjwS6k/zJCd+012wFo+5FGssgzF6tsAz0zDY6uUNsYih8E6yS6mMik
         f2lTz/tMCKv2QRl3I/gKNSHUtcSxLSjAUNDvx4Gnghzfid0oIJtldCTd2IwBYjOmF5xl
         MtuhlnzBX+44DHK91KpPwzTzGlA3dFYMk6zVyveMR7AQ0PETxsT2vEYlAFKWlJJyzTRj
         KDRvLu+JXYhBmLHwNS6L5+uoduTariYL3E678kS6FHxuZ+kE6kNeeXos/QX/siRLov18
         JBvA==
X-Forwarded-Encrypted: i=1; AL+hErGgdazKDSwOMeDJ92G+hocN83CgA7Pka5OXIH8SCbHL6WMLZTkjNBzW2WMFiF1pAql2Uzs0UQtKzgmuzM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aWgKW64WO8rSguR0AE2IxrQre8zVdCB690eAChi4R9la4ZCar
	uBuaradd1OyMzrd6wvPVGOxYREtfjfT0VaDaA4VbNPHpvu1BD3rxOhOpmTBKBhmWUVpK5nuZnvc
	LFgTQ1Tw2aFICsgjOCkcTF8dtYSowTZAlYPMuiseeVg==
X-Gm-Gg: AZFdTZcxuyLIWLHCpy8ACZRtSoL+iQXa5SReKKwQCxlOgH1+EpKTTC+IJNNC99eFXr3
	ikxZ5fY4qOx6IYI6zH0um9BW3Uqzv5Dp4Z3dPfH9t7OCnrmn/T/0C8VyWMHIV8SArlhzvOM1HIK
	tXjOd9O2Lum7rTjOFxS1Ymiqa75QtRaEzsq5KnyW6oakM0YWywR+OERMETq9O4kxrwm752CA8s/
	3P9YRLUEqRr9jkgcXoGdUntc4ElZ7HKarZrD4Vgn9gSB3q5IoyugeoQnRm3ti0zOCaLWzLpPGf0
	EbAsni57SH2j2VQpEX8nLoRXr0e0FE1sp0vun1CtoBGnCrotI5fbsZ4r/YOnxAmVaoH0gR/PKmP
	g/o+w8pGEgnA3CUFfWNHlpwuPMzLhFjJjF8w90FqbqmtEymGV3C2vnB/C6FiwxMpPHMZ+a2omMS
	XwbvgTk9BWWlz2h+BQt3CNFQwWsXs=
X-Received: by 2002:a05:6402:42d6:b0:6bb:3e3f:2cc5 with SMTP id
 4fb4d7f45d1cf-6bb3e3f2f7dmr10946830a12.3.1796005556271; Sun, 29 Nov 2026
 18:25:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116103502.20414-1-hdthky0@gmail.com>
In-Reply-To: <20261116103502.20414-1-hdthky0@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 30 Nov 2026 04:25:44 +0200
X-Gm-Features: Aa3M54rNff4sG84v2XAhUZYf2J8_A_oIVcRcWwKYBiDfQltfXeLOdeXjPQlIk7g
Message-ID: <CAOJNxRLf0xqppMtGhmnzp+SdZSAV5w7fsTq8EURuuk_H19rjkA@mail.gmail.com>
Subject: Re: [PATCH] libceph: don't reuse a middle buffer that is too small
To: Xingyuan Mo <hdthky0@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, 
	"open list:CEPH COMMON CODE (LIBCEPH)" <ceph-devel@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> index cc7db8c61db37..754d051fe771b 100644
> --- a/net/ceph/messenger.c
> +++ b/net/ceph/messenger.c
> @@ -2098,7 +2098,11 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
>         }
>         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
>
> -       if (middle_len && !con->in_msg->middle) {
> +       if (middle_len &&
> +           (!con->in_msg->middle || middle_len > con->in_msg->middle->alloc_len)) {
> +               ceph_buffer_put(con->in_msg->middle);
> +               con->in_msg->middle = NULL;
> +

Hi Xingyuan,

Thanks for the report and the detailed analysis.

The same fix is already queued in the ceph-client testing branch:

  5d2e1e3b4ae8 ("libceph: refresh middle buffers for incoming messages")

It makes exactly the same change to ceph_con_in_msg_alloc() (the
condition is only written as "alloc_len < middle_len"), with the same
Fixes: tag and Cc: stable, so I think this one can be dropped.

For the record, I tested both versions against a fake monitor on a
KASAN kernel (7.4.0-rc2), with libceph built from testing with
5d2e1e3b4ae8 reverted ("base"), base + your patch, and testing as is:

 - msgr1 (ms_mode=legacy), two AUTH_REPLY messages with middle 64 then
   2048 and 8 then 256 bytes: base hits slab-out-of-bounds writes in
   _copy_to_iter() (Write of size 2048 / 256), same as your report;
   clean with either fix.
 - msgr2 (ms_mode=crc), MON_SUBSCRIBE_ACK messages (m_subscribe_ack
   singleton) with middle 64,2048 / 8,256 / 2048,64,4096 / 4096,0,8192:
   base triggers the WARN_ON() at messenger_v2.c:3089 in
   __handle_control() and then the same out-of-bounds write (sizes
   2048/256/4096/8192); with either fix there is no warning, no KASAN
   report and no crc error, including the shrink-then-grow sequences.

So your description of the v2 side is right too.

Thanks,
Xiubo
