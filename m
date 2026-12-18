Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632465;
	b=chYv2d66RA136FFVT/sqctKMWV5RLqPuvylU3FEhsRADrN0xKfflLssTeqERzYVNlxBq
	 nnfVxW+TtkvRLrSj85jpcg8S+/TXvsIqBh7p39I59JZIa32HRieAAxzG56RP4ajY+tTc8
	 ZV5lbiwokPQXoRsLFm1q5T8O3m1mojwA1cs0jK+2wQNJAkmzioJfjdmCW8Cj/26THfYwL
	 2FLPTfImHpj08Sx6B7z7DUxvenfLbyJHJgQK3EeNUjtzeeQ7quSjPpNn46+oha5yo9WrY
	 vKs7aiO0+JdC1P2ZN+JUZSeCcFk3xSBcBam4NEc187yGkAy0A3n9QRtxrYHFatKahpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
	b=DByOd2NaqAVL/j88H7JE+buEMnRynHkQjxSmna6uebrkz/uH9F334wq/Utdl4NrqDnyJ
	 MUimEYPHd7/8nqd/ntUOotT/uXm1osd9vJ2k1JrOmocc3tmvJoVGKTv6JSHVCNDdsBdjH
	 XYAf3RgoSyKt9PEJW1npdiy4P15IH5L31A0yYLVKhfmHFanYTtr16r6HLXQZd8+E6WYkm
	 X6+eg201L3R7X1/9SOsHYoACFRTMvIgXEqUQK7jlkumEMkbnpvjNUgjIg68VaNRWrnKdP
	 eU8xpyJEBkY2SGNS5AtwPKoEfHimUnO+J3UBunpVGLyg4L6IjJxLDTqyDUFLAh5livA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w/4XjuTi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C3E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C3E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/4XjuTi
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56b64846dbso269305266b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632464; cv=none;
        d=google.com; s=arc-20260327;
        b=bf1FGEGDChJ7OyH5GwLviY/g1JaZlYXNuO05olvxFMndQRlZKMbga1vn1bRm9Qg6uJ
         0ILqMwIwD3nwScLPtJ7WiQ/Qtltn/kn9OXTAj/N+483orbP37xFo8YHZL8xGmvKQh+Jp
         gUpnhm87L0NIWNeLw5xPQAHPwSZEz9j1LwoEED5sK/accU6dSjOWkWrWqYd9tUxE/rc/
         AsqR1cc73Ekb+WbFmEdsTXykibri5iVMp6kbjiC8cKDjkaovGJ7aQXIvtXDgnKKJ2+Nn
         vL/2VWZ8UQsT7rAQBgDCz3N43FADfHU+W1yPbdlLjIORj1aOqzd38BWzBltaH79hf0IB
         45sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
        fh=3sdU2E/PVZVFGOKVnn0nFvPGxYUGoDA4dhoceEN1xQ8=;
        b=XdXy2mbPtgrKuU4/rA6T/ob64LfUIdGyBpNsPgpGZgaZqLkEhJEI8xoiR+3jTaaRB0
         4VW2m1jKxUTqC2vnuxOiNLeiiN62zvHQeEXJdfdeAByAFYJy3CxomtcHXVQqPiDBAPg/
         j5xMbo8mPbtbaSNzVfTX2//aDqqCTAKbsQegABd4IHhzf514pwH+UVuS1hCiu5X1vflC
         OFUADCkql6lSkbwvFADm+RfEcRxFIf//p1EHKsalkLXXS/edq3aMx0dE1TDVpbwdtSRk
         jsjq13glcVdqC6rof5T/q9HjYRqsl4r2yb9rjW7cRCK2T9xO7Q6OpeXK+ULJKzDHuS65
         vUpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632464; x=1798237264; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
        b=w/4XjuTikWz+SdjTG7gOu3ko7JcXWmKr+qdXwO2m1WzPCeIOiGZCCGLgU+VyIMNJsd
         uP02O16zshAPHwL4uGL8XF8lR9BRMl+hHNeyMON9ZKakQzuDse9QlDkfKVtOc3zaRvU6
         34Ma24WSjCVXs4A2aNTvEvrqZgXeQv07r7lTlRRohNvdUKPvDZ933CIz1z2vy5X2Vic7
         /WrNONnxQYYI7N7UqXRcW2zE50qhV74pmDjcFBp3+PC2pNoH61XX+/fc5X4yapr94U1G
         t0vA7cW0sA5RMffgwurmnVkE66p/lwym2okyZwJtmfnYWQC5bfN6bMnKcOe+uiaqX1pz
         SLnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632464; x=1798237264;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
        b=sQ4uE+PyweyXOtLJVWx61XSCXGnrnNVc6hOAMFc6OzdTF1lOesQeO8D6cSAI6Ala8v
         YOkClIoGxN5h7FhvzROalvapGE4CmD8aCNqmQ6RFVKhjsIE8x26p6wHKAWRVA6k86nLY
         tTFGXI75doXOCJRt+zeNeEAtNg/R2E5PuGYD/1YgDq1ji/haPOKX1GPgovdsIE4HXUQC
         i1PHBSJRVIKQjjQ7f/0mb5MtdR5i1RfzkW5pQPEoZJZhNtWAwTttbr1mm7ZKg41b+QrH
         FbbJI1+GXFneQ9mOl00hMDfUP+Fp8s5i/FcqsfawgA0gRve8asEnuxg6ulRfpqgqLk37
         iAkg==
X-Forwarded-Encrypted: i=1; AL+hErHbOiWNe2M23qUG+9K6gWVdBOV9kvajGww01K8jUEnDPjO6EL3ZPo09UKOyenOQIFIEpJacjSgl2Bw4HrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDsgtBjfX5joaZ6raRXu1Tj02PUZh/tRyCBqjnvG9/DIh9Fk6o
	sf4ofHAeKNnIJt+OTHAU1ARsHUF8VjoYu0PanKXSlDThcCVJTVtVkfr5+uADOavdSmcylKA4Hcn
	x93ohnn7WunCSrv+qwBn4JrctawxHv1I=
X-Gm-Gg: AZFdTZe6E7I1aSvY3+4dxdg/YWYXfZ2PkSOtjglzq2YwRDIT9JTATpFo7viRzOVmmHn
	ygvN3gzII0lRHzvbYBTGtIuS3b21VdvjmMMYRlcAVgnuC8osvcWSKKinbi2Q0OLdYIaL9+kt4rz
	G72CC5IjHC2Za9lSDDM+cUEDdJqQgx+4/dtXXnYBpquuruwaoYUAEopL46TDR84ytbv7fZbKGXU
	lpweWOttT03TF8zPTCj+FxNTZfNVFrgdIz+QTAlR6fA+YkX37w1DLsJGurDrQu+mRALS2+UyEsc
	5zpXovCqlODZlfaoYn/jXfsf1bsCvX2aIq1qW+cTWkvWsfniOhfLPzIfIb96fmvBAR+UiCFdY9B
	H/6+DmXO2pW3a8ZiBJCcpsV89LKhiiwDFY85ZV+BvjGSRm/t/536wcxIvb3tQUcC48D4s7Z9v9J
	I4i3jSurjJZBAIZllHYVM/qiQCqSvkAkg7ouOS4pfHibMTijszW6/81K18FDCgboZIEz3Y
X-Received: by 2002:a17:907:3d4d:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c5991458a4emr91744166b.16.1797632463712; Fri, 18 Dec 2026
 14:21:03 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:21:02 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tokenjunkielabs@gmail.com
In-Reply-To: <CAJdSjCyWiuMGQpHJmzyg3A6g=LxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com>
References: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
 <CAJdSjCyWiuMGQpHJmzyg3A6g=LxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com>
Date: Fri, 18 Dec 2026 14:21:02 -0800
X-Gm-Features: Aa3M54q8VvoXQ-aPxfBVIgXrRkMoBW1nVZ8UZY6bc-6KbRrZfcLbMkr2v1cdmF0
Message-ID: <CAJdSjCyhKPp8MgHGdScQhqdyAE-HP6veEQ8OD1PqHbtXLxd6Ww@mail.gmail.com>
Subject: [PATCH] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000006ff1170662efeca3"

--0000000000006ff1170662efeca3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The git-format patch is attached.

On Fri, 18 Dec 2026 14:17:19 -0800, tokenjunkielabs@gmail.com wrote:
> For credit, my GitHub account is https://github.com/woahwhattheheck.
>
> On Fri, 18 Dec 2026 14:14:06 -0800, tokenjunkielabs@gmail.com wrote:
> > The extractor removes hidden directories from the os.walk() directory l=
ist while iterating over it. When two hidden directories are adjacent, remo=
ving the first skips the second. The extractor can then report stale compat=
ible strings from the skipped directory.
> >
> > Filter the list in place so os.walk() prunes all hidden directories. Ex=
plicit file arguments and the existing symlink behavior are unchanged.
> >
> > Tested with CPython 3.12.16 and the in-tree leds-gpio.c from f9a8dc781b=
30. Two recursive CLI cases failed on stock; all five checks passed with th=
e patch. The controls cover visible recursion, explicit file input, and dir=
ectory symlinks. Python compilation and git apply --check also passed.
> >
> > Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow symlinks=
 when walking tree")
> >
> > diff --git a/scripts/dtc/dt-extract-compatibles b/scripts/dtc/dt-extrac=
t-compatibles
> > --- a/scripts/dtc/dt-extract-compatibles
> > +++ b/scripts/dtc/dt-extract-compatibles
> > @@ -98,9 +98,7 @@
> >  def glob_without_symlinks(root, glob):
> >  	for path, dirs, files in os.walk(root):
> >  		# Ignore hidden directories
> > -		for d in dirs:
> > -			if fnmatch.fnmatch(d, ".*"):
> > -				dirs.remove(d)
> > +		dirs[:] =3D [d for d in dirs if not d.startswith(".")]
> >  		for f in files:
> >  			if fnmatch.fnmatch(f, glob):
> >  				yield os.path.join(path, f)

--0000000000006ff1170662efeca3
Content-Type: application/octet-stream; 
	name="linux-dtc-prune-hidden-directories-tokenjunkielabs.patch"
Content-Disposition: attachment; 
	filename="linux-dtc-prune-hidden-directories-tokenjunkielabs.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 2cdb95642196c0d1_0.1

RnJvbSA1Y2ZlYjVjNzc0MTJjZTZiMGFlNzQwMjhkNmNiY2ZhZDQ3YWViM2EzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBCcnljZSBNdWhsbmlja2VsIDx0b2tlbmp1bmtpZWxhYnNAZ21h
aWwuY29tPgpEYXRlOiBGcmksIDE4IERlYyAyMDI2IDE3OjE2OjQ2IC0wNTAwClN1YmplY3Q6IFtQ
QVRDSF0gZHQ6IGR0LWV4dHJhY3QtY29tcGF0aWJsZXM6IHBydW5lIGFsbCBoaWRkZW4gZGlyZWN0
b3JpZXMKClRoZSBleHRyYWN0b3IgcmVtb3ZlcyBlbnRyaWVzIGZyb20gdGhlIG9zLndhbGsoKSBk
aXJlY3RvcnkgbGlzdCB3aGlsZQppdGVyYXRpbmcgb3ZlciBpdC4gV2l0aCBhZGphY2VudCBoaWRk
ZW4gZGlyZWN0b3JpZXMsIHJlbW92aW5nIHRoZSBmaXJzdApza2lwcyB0aGUgc2Vjb25kIGFuZCBj
YW4gcmVwb3J0IHN0YWxlIGNvbXBhdGlibGUgc3RyaW5ncy4KCkZpbHRlciB0aGUgbGlzdCBpbiBw
bGFjZSBzbyBvcy53YWxrKCkgcHJ1bmVzIGV2ZXJ5IGhpZGRlbiBkaXJlY3RvcnkuCkV4cGxpY2l0
IGZpbGUgYXJndW1lbnRzIGFuZCBzeW1saW5rIGJlaGF2aW9yIGFyZSB1bmNoYW5nZWQuCgpGaXhl
czogOGY1MTU5M2NkY2FiICgiZHQ6IGR0LWV4dHJhY3QtY29tcGF0aWJsZXM6IERvbid0IGZvbGxv
dyBzeW1saW5rcyB3aGVuIHdhbGtpbmcgdHJlZSIpCi0tLQogc2NyaXB0cy9kdGMvZHQtZXh0cmFj
dC1jb21wYXRpYmxlcyB8IDQgKy0tLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAz
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3NjcmlwdHMvZHRjL2R0LWV4dHJhY3QtY29tcGF0
aWJsZXMgYi9zY3JpcHRzL2R0Yy9kdC1leHRyYWN0LWNvbXBhdGlibGVzCmluZGV4IDg3OTk5ZDcu
LmFiYzNmYjQgMTAwNzU1Ci0tLSBhL3NjcmlwdHMvZHRjL2R0LWV4dHJhY3QtY29tcGF0aWJsZXMK
KysrIGIvc2NyaXB0cy9kdGMvZHQtZXh0cmFjdC1jb21wYXRpYmxlcwpAQCAtOTgsOSArOTgsNyBA
QCBkZWYgcHJpbnRfY29tcGF0KGZpbGVuYW1lLCBjb21wYXRpYmxlcyk6CiBkZWYgZ2xvYl93aXRo
b3V0X3N5bWxpbmtzKHJvb3QsIGdsb2IpOgogCWZvciBwYXRoLCBkaXJzLCBmaWxlcyBpbiBvcy53
YWxrKHJvb3QpOgogCQkjIElnbm9yZSBoaWRkZW4gZGlyZWN0b3JpZXMKLQkJZm9yIGQgaW4gZGly
czoKLQkJCWlmIGZubWF0Y2guZm5tYXRjaChkLCAiLioiKToKLQkJCQlkaXJzLnJlbW92ZShkKQor
CQlkaXJzWzpdID0gW2QgZm9yIGQgaW4gZGlycyBpZiBub3QgZC5zdGFydHN3aXRoKCIuIildCiAJ
CWZvciBmIGluIGZpbGVzOgogCQkJaWYgZm5tYXRjaC5mbm1hdGNoKGYsIGdsb2IpOgogCQkJCXlp
ZWxkIG9zLnBhdGguam9pbihwYXRoLCBmKQo=
--0000000000006ff1170662efeca3--
