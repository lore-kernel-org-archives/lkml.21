Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325912;
	b=yY3PvPas3/zH6CdTX6jjBTmAeT+NRXHyCqdmv1dpaBmrtHNMlA4vXyQ3rFbKlz2pso2s
	 j+01GDYWIclGg9KFiRg+FczwF+HI5g2K7rGMnD2Dlm85Shc5jn5eqzWMfzz2o4ScT/Edo
	 Kp02DXLh3X62R9RvgEjYStxQTJFCyqGiKkPaGYv1tefdlJFrO0rOh8aNiYNQWyaMNfB+9
	 e5ulMGmvdLGHl5+MPEaPBl4nE7Iz014yZ5GYz2TNcpRIcOrrEcazHlc9u+JBPtqf2r7bh
	 ndLZaVdenJz6GFhJiXoNe+42NQkRO4Xn65dDaGwJAYgRBeIk6U3W5cP4vFRjjgZrx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325912;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=OhJkfQgr0z0EXpiubSX/SDcCf1wpLQEhYQertQoJiSQ=;
	b=JBYH7AEywf9gElyorhpO5BOLnqS21w58YzIdyiVt8V+k0Ey3DGuWI+7SiXI+2s39okmA
	 j72GCddJsrN8qknn3Q8l82eAoU/nadGFhJyL2IFkQtko04KpMTVASu6YME7Qzrr0BmYPc
	 pUyQMJMJlY7q/LJcd40vJeMY5gbDXdIPqRAR6IlMPMrQ5UjdE/fCkXRCRoNqbjn3KlqUu
	 PkophsrW8TxUFTqp84kBEdCViVaZQn4mUTKvDptvLjeLsjOE/lAKoWQaVcUoLUC7mkjwu
	 fPheIJZgszp99r+xXuUbu+E/zbYoWkm6n4NMsqtMth/pcQrRBo43tHRQX9PWKaHeL8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEfH2cDO;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IK1CILWO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A604606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A604606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JEfH2cDO;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IK1CILWO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=OhJkfQgr0z0EXpiubSX/SDcCf1wpLQEhYQertQoJiSQ=;
	b=JEfH2cDO4q09rN9DhXnjpA1Rgs/Xqw2GGHwsZf1COxkvUrCygTrC29kKMP2P5oQ0hVJHwR
	xOjB3fmwLfBRpQjALRLdIaXnB8XFTyRnp0YHXbCi5YXrL3yxLtwrGrCOZBNtEKvH8WJJEl
	arw0IYUiFc8mL5/jqRJuAYkAaE9knW8=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-fNh8hsYJOY6Hp1G3hzvb5w-1; Tue, 15 Dec 2026 09:11:48 +0000
X-MC-Unique: fNh8hsYJOY6Hp1G3hzvb5w-1
X-Mimecast-MFC-AGG-ID: fNh8hsYJOY6Hp1G3hzvb5w_1797325907
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so3643305e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797325907; x=1797930707; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhJkfQgr0z0EXpiubSX/SDcCf1wpLQEhYQertQoJiSQ=;
        b=IK1CILWO30HcJrUwZqqyQnC4EnBICutRbi/168ElxUol69gYyf843oD2Ws4JJptaok
         OwA3PL0pX+qhK3AH2poiT+wIZciZhBQP+kGYx6hzKHCdZqnmGZr/j6+2P3nCjCpXpWWv
         CZE2rAJI7Jp3zGXZ53BGb4oF78sUgDro3jwTgPosQ555gjiEVveSgWJZbDgYjTUpifvb
         Bla1KB0WyDfRxyCSSjmXdBfNDkpGRzbxZNivSYerXXc5NbHPh2H7XHnv4lXw+6mn7aUd
         iuNXQJUqQ47eEr4dckga+rAt0q42Rj0NOga1DPBrF3/bBpFK0cu3Ei2YgcTZM608OBUj
         HVdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325907; x=1797930707;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OhJkfQgr0z0EXpiubSX/SDcCf1wpLQEhYQertQoJiSQ=;
        b=GPWJK+MDcZRu21VtfIpTeUsSxmI16QWkQcJlkIypfH9k30/09HxAZRzm166jOb+dTO
         7mMOYaWb2kRhb3pe1o/ulxPfE60i7ochK0X6Vg42aymwpa4ohSMewHFFTYWOmujkrvVE
         jGO19Z3tO1ppss9gFQAFGTCXhV1n65VxSqgQ2CpU9ISaXXGznmzBtuoBdslZGm6hVXHG
         VEfX1zAPHRlNk1KCLKKGBe59j/fTxWA01UXbgc2Z/e2JAKnn1xBBMOpkNcEHm1GJSpP+
         W9Y4qFlOJlHLbsqdhur+jaRAP8JXn2101KKZ6TbVbnNMo92TvRU2ASUyzHKlOF1I9GmN
         QaKA==
X-Forwarded-Encrypted: i=1; AL+hErEcroY7pfvrlOROFHMQ/J2QGB0E20u099EqUirWpo4FbRSCMakXGnGcicFat5clFq+Fhir1AzBXgjPhlnk=@vger.kernel.org
X-Gm-Message-State: APuU4Z956hrqlxdG4hQ1xlOSnBATw8RMXhY8YUl14ZgYweRMp93kODn4
	hymP74ykin9nh8clzCaWvgghlxr2nIoQRdcDro90X/xFtpkWUAGeyxCZU9/7c9xYcX1AnI9bRbL
	j6eYhNsed8xztmHWoNhXo4kL0eQmzXRSnk1M75xIaCXOE6aoZ917Gci/U0zqYcSbR/Q==
X-Gm-Gg: AZFdTZc+rtBap6pG8m4rbEvJF1Y9sb+Hp04Lriu4XYthVJrl/x8yCNOob+FNzZZTDBH
	p+2jchhBSbhAmGA8QEfygAwgnMB85jTCJ5e4spqLgguNLsoXwRiP4y09UecLf8K2JYzi74gDo6Z
	WmlT/CAIeZbJF5gu61udgyq7C0w/J7aj1oyNCNpJ4Ie3/gpZ82c24yd8N0/992qtoj7fie2SAgK
	dTSlXIzDGnA6W58ofDMNLL+N2BGFaVwg5nJTp6zOhiebFzEY/X/LHbXmJ0o2z9+qPUTHkxeEHiC
	007humUYh0tdAbMCafp8uOoW2MQgZXnEqkIv8EJ/wIjwpzlfgiOVFkpprTDXROg3mHCTx2tlVmR
	8R+tKTYrp93KGhQLd+DguZkK3V3XB5LrlEqPLO+VjWVrh+jc6WtoHqLGslpnF3jLBft8PJuOdNU
	dN
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8b919cc2mr30976955e9.9.1797325906691;
        Tue, 15 Dec 2026 01:11:46 -0800 (PST)
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bd8b919cc2mr30976595e9.9.1797325906279;
        Tue, 15 Dec 2026 01:11:46 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm50033675e9.5.2026.12.15.01.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:11:45 -0800 (PST)
Message-ID: <a3f42828ddcedc53161ff1bd62b0ffdd83f6bd58.camel@redhat.com>
Subject: Re: [GIT PULL] RTLA changes for 7.5
From: Gabriele Monaco <gmonaco@redhat.com>
To: Tomas Glozar <tglozar@redhat.com>, Steven Rostedt <rostedt@goodmis.org>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Daniel Wagner
 <wagi@monom.org>, 	linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 10:11:44 +0100
In-Reply-To: <CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
References: <20261211125813.1140637-1-tglozar@redhat.com>
	 <20261211102346.6101d5ae@gandalf.local.home>
	 <CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Steve and Tomas,

On Mon, 2026-12-14 at 15:36 +0100, Tomas Glozar wrote:
> The feature test [2] needs "check.h" in the include path and to link
> correctly against libcheck.so. You can check where it fails like this:
>=20
> root@417a4004a6ce:/linux-7.4-rc6/tools/tracing/rtla# cat
> feature/test-libcheck.make.output
>=20
> In a Ubuntu 26.04 container, I get the following:
>=20
> /usr/bin/x86_64-linux-gnu-ld.bfd:
> /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-
> gnu/libcheck.a(check.o):
> in function `tcase_create':
> (.text+0x1c6): undefined reference to `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x1d9): undefined reference to
> `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd:
> /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-
> gnu/libcheck.a(check.o):
> in function `tcase_set_timeout':
> (.text+0x6ba): undefined reference to `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x6cd): undefined reference to
> `floor'
> collect2: error: ld returned 1 exit status
>=20
> libm seems to be missing during linking, somehow, on Ubuntu only; on
> Fedora, this is not an issue for some reason, for example, the rtla-ci
> script builds unit tests without issue on both Fedora and CentOS
> Stream containers [3].

That's because libcheck isn't using pkg-config and assumes -lcheck, which i=
s the
case for fedora but not for ubuntu:

[fedora] # pkg-config --libs --cflags check
-lcheck

[ubuntu] # pkg-config --libs --cflags check
-pthread -lcheck_pic -lrt -lm -lsubunit

The following should fix:

diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
index c010049d9720..0aa394f8683d 100644
--- a/tools/build/Makefile.feature
+++ b/tools/build/Makefile.feature
@@ -182,8 +182,6 @@ ifneq ($(PKG_CONFIG),)
   $(foreach package,$(FEATURE_PKG_CONFIG),$(call
feature_pkg_config,$(package)))
 endif
=20
-FEATURE_CHECK_LDFLAGS-libcheck =3D -lcheck
-
 # Set FEATURE_CHECK_(C|LD)FLAGS-all for all FEATURE_TESTS features.
 # If in the future we need per-feature checks/flags for features not
 # mentioned in this list we need to refactor this ;-).
diff --git a/tools/build/feature/Makefile b/tools/build/feature/Makefile
index 359da8b98bc5..83b704a9fb5c 100644
--- a/tools/build/feature/Makefile
+++ b/tools/build/feature/Makefile
@@ -297,7 +297,7 @@ $(OUTPUT)test-libcapstone.bin:
        $(BUILD) # -lcapstone provided by $(FEATURE_CHECK_LDFLAGS-libcapsto=
ne)
=20
 $(OUTPUT)test-libcheck.bin:
-       $(BUILD) # -lcheck is provided by $(FEATURE_CHECK_LDFLAGS-libcheck)
+       $(BUILD) $(shell $(PKG_CONFIG) --libs --cflags check 2>/dev/null)
=20
 $(OUTPUT)test-compile-32.bin:
        $(CC) -m32 -Wall -Werror -o $@ test-compile.c
