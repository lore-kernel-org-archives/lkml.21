Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407255;
	b=dTNfGCwCKUuBKUvKfI21TXbRmad3FOYHFMK7I8UD09EBC4UCRHzzQdg4J5ZPhdvn6CqQ
	 8ZhFBCKB9467jzb4SDG4BffG8LBRmD8zW5YbVibP44rMqGzbqhUjbQQAnCumjPGhEm7/p
	 m2r/QI39zDIa0nad/9TrQRA/zatLWDTEqIBZ1LvbFr0B1ckz92HLX6EmiE+H9OhpTNGnK
	 LhnOzvPcbax9PMANM1V9QxNzwMVlIKxuWG/Tfaon/8bTz7u/BMq/+VBnSu7WJ5RwZizH8
	 zHETc0+u8JjUPaC5NiwZp17GbpQ1Dm8h71OR+hDhicF34CTrwJtXVQIr74jWHhCw0Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=MJGastYv79UXCfMLobIAbpHh3xNvnU5HLuA/R0O4YZI=;
	b=kAad02PvUtAfgVpdE+XQkmfERi5VjjvJm3Wm4gLdJA0mWgnG8Nau3Fnjb4HEO+M7qpXo
	 S0A/P86qBftHECMlLsNQXEHcbmIIjWcBnUqSbfvCbOv4agLMbTYpRe/J+da17TgcNYrh8
	 //WKCR6LdfVONLv6Vy8UXX2xltgqs2f8xNC0WU1I4uK2XEUQOBFI1pyXtP3+MWgqWyF0z
	 iUoLxvZOca9uRVqSerS7oMezZt9RrUzBTknbm17/cDnWhXW7RkuIAeFUITPh+8ObsF7jb
	 +Pnp9B5BzFyAIyKk9zNqC9D/Ps/zsJePKkKxJJwuDmhlKHR2drnm1jGzqmNlwrpPlZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOr6bqlp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6EF606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED6EF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mOr6bqlp
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a7c04671bso125716585a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:00:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796407254; cv=none;
        d=google.com; s=arc-20260327;
        b=pF2XW0d5zd7PEAti71eBrumAuxD4vjH6DLubyaROVySroB9I2aj/TKoY9PTaei4q+g
         pJ2Z7K84PGUPvDsobfi8ZAgP121Gm4tF5LXuHhAbbQL2h+lymAbPC89WYp2fUhSu90Rg
         dw8WPKXg+8Eju0Hcq8PF4mVunRc+ZoLvI5B/0pqJVizUYB5xHhGlgTxL290BdJ0j+KkA
         LCf1Sn1KpXHxx1BrFbRzQG4p92yHl9V1hGN80EodLd8uRnkda9OnfkQir6G8DJCqdBaV
         4+IdNMtwPGOIeoyOPlSSot/+W6aZYZ7MOJh+v6fitwjEtfXXayk3I/SQsf+EhCoqonWw
         Nh3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=MJGastYv79UXCfMLobIAbpHh3xNvnU5HLuA/R0O4YZI=;
        fh=iVpLCC4Xe7ixtnaoGY1CthWiqGslOmSQ1yWqpKT4zh4=;
        b=WegTm+RVqT+cJxVj5AdDwU6jtUGNCWEqu7tbu/Vql3e3fdCbCp/tFnRxVEfxvniY61
         fBZKIDBP6nFiFgPW8bnXOVhLXTaX7i0F/NNevvhMbeJNiIxReRo2ezavhORY0/aUs3Pp
         3JZBYmPWR/w45FYGx07lCwaEnBDrYRneKZjoUKtmN3mEGX3brdf3QUjRqWfCjO4ProQv
         mriHmD2Lw0rg1/etkWKtI7XvQQcIgrwzX226M8cBeOfGAOEl3W3tox8rYuH19s7gBGla
         bDN+Tzj9Q+EWacHTkbxGOSfEm4NGi42nbsV4J+ZLfaTn2C/g6j6AlcuHzfTkfPAvhl5n
         Hbfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407254; x=1797012054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MJGastYv79UXCfMLobIAbpHh3xNvnU5HLuA/R0O4YZI=;
        b=mOr6bqlpPor2Gj4NsBg32SyKC7MSroELtdFCxm7t4hM+FMQmYLbxwUY+n41kp35OCS
         kC4yUdcHlQC+9rorEYdz83ls2k2MPJjPTASXTDHxNCW6ZAesmJgaKqQtNFSbAYIbjKDg
         qZvqKlBiv1DR6NwPhyAuQPj60i/yayCZsi89hzQjPyQcX+AMelNPbyjSJJnzsngqngfn
         JIRXjYIJqy5azvpYzp1dyOGiz/Rc76Jr0SV01cxwKbsfbsgvB1tr/tjqyeCba0fXoMBx
         gm/gUne0cHUPmjRJpkUAej10V/rkU2l4NIlkafVx9oAdHwC0VEmyVOFVpo8CJVlTAYhQ
         bD3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407254; x=1797012054;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MJGastYv79UXCfMLobIAbpHh3xNvnU5HLuA/R0O4YZI=;
        b=ONx0NkcscWBhfx6hjy5fEPPmLHcbZjqPGjXuHh1AjIxQM5Yprvt0HtcjjFf/4WA1b3
         C8QFVwyUe6UYY/X5uLjn4NmfP+n7Sz9aCq1FPMAQ4siNZxNUfAwlTiRNUsOMp26zki/M
         PYVWvgXVVEvBgO9O3VeuZie4aOCuPT+BS+IGDkwlUh/uD8VxIa6An2Ht7AU36zBcYqd6
         w99nwFIVH3ejpx4B8VjnrIfhBs4Bv6NFsk+G20+cKe6t5dF8qGcM/t5JsdX8hYOEvoE/
         AYMSSguUV9sRHYb8eyAaKwgkDA854yGef6eo4oygH7W6KRCIaFv6/UaBVWmZ3AVmcCph
         aNOQ==
X-Forwarded-Encrypted: i=1; AL+hErGD87G5tkLAoqvHSGuhfNTfbmpgvaZmHbgguopoe/miNgUquGWC++qIlEIvu5k616U1F0ZBHUF0hwAwTdI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CBSTJW+5B4tTRKRNGgIXsdvg0DlH/xhN3uJREw/2qDfKOfcqi
	lX+UtuqwBtm5hTvtQHlzDf8XRrarOpWD8GjJ0IgSXCkA/WsWgDIHvGkrl/ckcpuTUa20xa8XO4R
	0d0dkmEjcYPtquyYemXjkbaXdjLn5PiY=
X-Gm-Gg: AZFdTZdmEGFVp676BdH2kS+CX1fLroC2EEsC2muPYosuPcoq+xb88MGa6mdMfewlW7B
	+zx2SJV3l8vOE+89cJFtLtH6HIOjaKg/f6Vg7cttAgF3YyIojc9C4h4TK3grOeJWMnqvW6n1VNO
	NVj7/rw3G7mSF1AYx3ClhAc7r5Q5NmWGZDZZDPwxkxcw9q1fdKA7/hXo+uJxbMmmtWJ1VY9ge6W
	WWDMPnu/Dd0Rju7Y1EZGhAfBJ3XPfrTjcpn3kPZNkr9Eih33z1/U/qmiVtAuOF/JGa/FYI/4OE2
	MNVn+DV/eUSX6hYD7ZtRnCm0O15LzLrf1O6kwC1CK57tXwYCPCfkN2s5FomGi02E/9Kv9o+dThR
	xMLVrsGQPSvgXCIg2DOuy6/Hrdtn0JR3er/QLxvEuaDbO3GtYilHFr2TgMm9ktvJP7NpbOP2xuh
	MXI/A5013paa0/zA7ZnHdq5OEfb06MUSOw6a0TdMoipcQR9EyA6BYXQW0QDCVnSwEmKM9OMLQkh
	GDfNSvG/tGoHbp2UVaUlPLTqC5cHHmtAwvw54LqOfvvqptRV7kAZErDHFEY
X-Received: by 2002:a05:620a:4515:b0:93c:290e:9e9c with SMTP id
 af79cd13be357-94a722b43cbmr980918085a.16.1796407253766; Fri, 04 Dec 2026
 10:00:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5q2m6Ziu5rOw57at?= <karaoxiz@gmail.com>
Date: Sat, 5 Dec 2026 01:00:40 +0700
X-Gm-Features: Aa3M54qxipTE51PGzg-2E7atfby7KTb_YCieOcaNJX0g09q1aGIi8_Y54dMLLcY
Message-ID: <CABTfK2pM+xr7Yk=r_JtE4Qti45reQ=aq+KXjRT4uWC7wJfXNag@mail.gmail.com>
Subject: [PATCH 5/5] auxdisplay: line-display: re-render the display when
To: andy@kernel.org, geert@linux-m68k.org
Cc: robin@protonic.nl, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000003c1be10661d2a8d5"

--0000000000003c1be10661d2a8d5
Content-Type: text/plain; charset="UTF-8"



--0000000000003c1be10661d2a8d5
Content-Type: application/octet-stream; 
	name="0005-auxdisplay-line-display-re-render-the-display-when-s.patch"
Content-Disposition: attachment; 
	filename="0005-auxdisplay-line-display-re-render-the-display-when-s.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9ahjoi0>
X-Attachment-Id: f_mx9ahjoi0

RGF0ZTogRnJpLCA0IERlYyAyMDI2IDE3OjEzOjQ2ICswMDAwClN1YmplY3Q6IFtQQVRDSCA1LzVd
IGF1eGRpc3BsYXk6IGxpbmUtZGlzcGxheTogcmUtcmVuZGVyIHRoZSBkaXNwbGF5IHdoZW4KIHNj
cm9sbGluZyBpcyBkaXNhYmxlZApNSU1FLVZlcnNpb246IDEuMApDb250ZW50LVR5cGU6IHRleHQv
cGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdApUbzog
QW5keSBTaGV2Y2hlbmtvIDxhbmR5QGtlcm5lbC5vcmc+LAogICAgR2VlcnQgVXl0dGVyaG9ldmVu
IDxnZWVydEBsaW51eC1tNjhrLm9yZz4KQ2M6IFJvYmluIHZhbiBkZXIgR3JhY2h0IDxyb2JpbkBw
cm90b25pYy5ubD4sCiAgICBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnCgpzY3JvbGxfc3Rl
cF9tc19zdG9yZSgpIHN0b3BzIHRoZSBzY3JvbGwgdGltZXIgYW5kIHVwZGF0ZXMgc2Nyb2xsX3Jh
dGUsIGJ1dAppdCBvbmx5IHJlZHJhd3Mgd2hlbiBzY3JvbGxpbmcgc3RheXMgZW5hYmxlZC4gU2V0
dGluZyB0aGUgc3RlcCB0byAwIHdoaWxlIGEKbG9uZyBtZXNzYWdlIGlzIHNjcm9sbGluZyB0aGVy
ZWZvcmUgbGVhdmVzIHRoZSBsYXN0IHNjcm9sbGVkIHdpbmRvdyBvbiB0aGUKZGlzcGxheSwgYW5k
IHNjcm9sbF9wb3Mga2VlcHMgcG9pbnRpbmcgaW50byB0aGUgbWlkZGxlIG9mIHRoZSBtZXNzYWdl
LCBzbwplbmFibGluZyBzY3JvbGxpbmcgYWdhaW4gcmVzdW1lcyBmcm9tIHRoZXJlIGluc3RlYWQg
b2YgZnJvbSB0aGUgc3RhcnQuCgpXaGVuIHNjcm9sbGluZyBpcyBzd2l0Y2hlZCBvZmYsIHJlc2V0
IHNjcm9sbF9wb3MgYW5kIHNob3cgdGhlIGJlZ2lubmluZyBvZgp0aGUgbWVzc2FnZTsgY2hhbmdp
bmcgdGhlIHJhdGUgb2YgYSBtZXNzYWdlIHdoaWNoIGlzIGFscmVhZHkgc2Nyb2xsaW5nCmtlZXBz
IHNjcm9sbGluZyBmcm9tIHRoZSBjdXJyZW50IHBvc2l0aW9uLiBUaGUgc3RhdGljIHJlbmRlcmlu
ZyBpcwpmYWN0b3JlZCBvdXQgb2YgbGluZWRpc3BfZGlzcGxheSgpIGludG8gbGluZWRpc3BfcmVu
ZGVyX21lc3NhZ2UoKS4KRml4ZXM6IGQ3OTE0MWMzOWZlMSAoImF1eGRpc3BsYXk6IGxpbmVkaXNw
OiBBZGQgc3VwcG9ydCBmb3IgY2hhbmdpbmcgc2Nyb2xsIHJhdGUiKQoKU2lnbmVkLW9mZi1ieTog
5q2m6Ziu5rOw57atIDxrYXJhb3ppeEBnbWFpbC5jb20+Ci0tLQogZHJpdmVycy9hdXhkaXNwbGF5
L2xpbmUtZGlzcGxheS5jIHwgMjUgKysrKysrKysrKysrKysrKysrKystLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJp
dmVycy9hdXhkaXNwbGF5L2xpbmUtZGlzcGxheS5jIGIvZHJpdmVycy9hdXhkaXNwbGF5L2xpbmUt
ZGlzcGxheS5jCmluZGV4IDRhODhlYWNmZTI3Yy4uYzIwYWJhZTQ0OGJlIDEwMDY0NAotLS0gYS9k
cml2ZXJzL2F1eGRpc3BsYXkvbGluZS1kaXNwbGF5LmMKKysrIGIvZHJpdmVycy9hdXhkaXNwbGF5
L2xpbmUtZGlzcGxheS5jCkBAIC0xMTUsNiArMTE1LDE1IEBAIHN0YXRpYyBpbmxpbmUgYm9vbCBz
aG91bGRfc2Nyb2xsKHN0cnVjdCBsaW5lZGlzcCAqbGluZWRpc3ApCiAJcmV0dXJuIGxpbmVkaXNw
LT5tZXNzYWdlX2xlbiA+IGxpbmVkaXNwLT5udW1fY2hhcnMgJiYgbGluZWRpc3AtPnNjcm9sbF9y
YXRlOwogfQogCisvKiBzaG93IHRoZSBiZWdpbm5pbmcgb2YgdGhlIG1lc3NhZ2UsIHdpdGhvdXQg
c2Nyb2xsaW5nICovCitzdGF0aWMgdm9pZCBsaW5lZGlzcF9yZW5kZXJfbWVzc2FnZShzdHJ1Y3Qg
bGluZWRpc3AgKmxpbmVkaXNwKQoreworCW1lbXNldChsaW5lZGlzcC0+YnVmLCAnICcsIGxpbmVk
aXNwLT5udW1fY2hhcnMpOworCW1lbWNweShsaW5lZGlzcC0+YnVmLCBsaW5lZGlzcC0+bWVzc2Fn
ZSwKKwkgICAgICAgdW1pbihsaW5lZGlzcC0+bnVtX2NoYXJzLCBsaW5lZGlzcC0+bWVzc2FnZV9s
ZW4pKTsKKwlsaW5lZGlzcC0+b3BzLT51cGRhdGUobGluZWRpc3ApOworfQorCiAvKioKICAqIGxp
bmVkaXNwX3Njcm9sbCgpIC0gc2Nyb2xsIHRoZSBkaXNwbGF5IGJ5IGEgY2hhcmFjdGVyCiAgKiBA
dDogcmVhbGx5IGEgcG9pbnRlciB0byB0aGUgcHJpdmF0ZSBkYXRhIHN0cnVjdHVyZQpAQCAtMjAx
LDEwICsyMTAsNyBAQCBzdGF0aWMgaW50IGxpbmVkaXNwX2Rpc3BsYXkoc3RydWN0IGxpbmVkaXNw
ICpsaW5lZGlzcCwgY29uc3QgY2hhciAqbXNnLAogCQlsaW5lZGlzcF9zY3JvbGwoJmxpbmVkaXNw
LT50aW1lcik7CiAJfSBlbHNlIHsKIAkJLyogZGlzcGxheSBzdGF0aWMgbWVzc2FnZSAqLwotCQlt
ZW1zZXQobGluZWRpc3AtPmJ1ZiwgJyAnLCBsaW5lZGlzcC0+bnVtX2NoYXJzKTsKLQkJbWVtY3B5
KGxpbmVkaXNwLT5idWYsIGxpbmVkaXNwLT5tZXNzYWdlLAotCQkgICAgICAgdW1pbihsaW5lZGlz
cC0+bnVtX2NoYXJzLCBsaW5lZGlzcC0+bWVzc2FnZV9sZW4pKTsKLQkJbGluZWRpc3AtPm9wcy0+
dXBkYXRlKGxpbmVkaXNwKTsKKwkJbGluZWRpc3BfcmVuZGVyX21lc3NhZ2UobGluZWRpc3ApOwog
CX0KIAogCXJldHVybiAwOwpAQCAtMjg2LDggKzI5MiwxNyBAQCBzdGF0aWMgc3NpemVfdCBzY3Jv
bGxfc3RlcF9tc19zdG9yZShzdHJ1Y3QgZGV2aWNlICpkZXYsCiAKIAlsaW5lZGlzcC0+c2Nyb2xs
X3JhdGUgPSBtc2Vjc190b19qaWZmaWVzKG1zKTsKIAotCWlmIChzaG91bGRfc2Nyb2xsKGxpbmVk
aXNwKSkKKwlpZiAoc2hvdWxkX3Njcm9sbChsaW5lZGlzcCkpIHsKIAkJbGluZWRpc3Bfc2Nyb2xs
KCZsaW5lZGlzcC0+dGltZXIpOworCX0gZWxzZSBpZiAobGluZWRpc3AtPm1lc3NhZ2VfbGVuKSB7
CisJCS8qCisJCSAqIFNjcm9sbGluZyBpcyBvZmY6IHN0YXJ0IG92ZXIgZnJvbSB0aGUgYmVnaW5u
aW5nIG9mIHRoZQorCQkgKiBtZXNzYWdlIGluc3RlYWQgb2YgbGVhdmluZyB0aGUgbGFzdCBzY3Jv
bGxlZCB3aW5kb3cgb24gdGhlCisJCSAqIGRpc3BsYXkuCisJCSAqLworCQlsaW5lZGlzcC0+c2Ny
b2xsX3BvcyA9IDA7CisJCWxpbmVkaXNwX3JlbmRlcl9tZXNzYWdlKGxpbmVkaXNwKTsKKwl9CiAK
IAlyZXR1cm4gY291bnQ7CiB9Cg==
--0000000000003c1be10661d2a8d5--
