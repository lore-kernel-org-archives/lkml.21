Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407217;
	b=xyDmwan0Jwuq8kYRYb2whYLF2YJvX3cDneFk7qdNMD6gTuWCXuV9eVBJvVcgXlcQAphh
	 guy+X1aIbjdRhaadmrn1b9AEDc94dBM8tvL7/t3CJv1exxZrIgGXPx25LGp8+fWcptSjx
	 i9gF+6H/+vuwyyHBqFM1nQSrNK2bIQM1pwYKeMy2eKjVcOXDhGEofVR40QHXOwxnFivFY
	 33dLJX3AO5+aXwVqOj1LGN7w8mc9HcaEUlukRlGJLuD1VZfyG4Rrsq6gItYdzLMpT3nAI
	 6AimThiBEcKzdNHnf7jhMnHkQBej7axwXyX3oxPNFrmpUfr8uUA30zSa24plmLKVYsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=BqffVaESBUXkru+WxnjTedX9Nn6lyA2gLSB4HqvBvYM=;
	b=laEWVOX1Ny136QYWfRNADux6E2VYLlK+Cn/W2BRhJKVRVDbFiavA0unARl/etS2tRC3g
	 7gZDN39o2VrR0TiBO4pS7SqaKXn8hykT6CS7hqCBjfYPxdXyh5nlqBFBnAeB9i4/D6uK4
	 AVNAPt6p1+yT9Uywy0lYuZeO05cgOW1mL4c9+iqdSY/Sx14cWTjcl72/jqE6NJSY+8JaM
	 IUocmoUe5CMYBnfIzBRldeEEHzbnX/tbCTmph2DVzL7KC8iiSR14ig5ZbGnJyihw+0xrj
	 wFEXihqausik76QCAsgpc/x3zJV14q9WUoKxqoO7nBup2mq4G0SIHgR3uDCrZRMNy0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3OIGgWv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF21606A69C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF21606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3OIGgWv
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92110499585so12081956d6.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:00:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796407216; cv=none;
        d=google.com; s=arc-20260327;
        b=AgAVopqRsVGHhDswfXTgxzUDW/yIWosgnjZ66bfsuAN8bLUj5TRc3KI/x5BSTdAiqK
         l5eZP1VPYlf7B92T8RpAaoXW0xeKYKL4FMKrvd4yjmQTNkHZ1fkgBjOP5O9PHzrIH2ic
         y9ESjgSMQktjAdJw0TCCFswJa1KSdgcijcpgr2h0oHqMV9zmxteZzmAdlkD7TBeunQ5n
         3EwtS5Tyt5GCKmjDl16sijP4eySONcofmjAOBl9jXyX6Y5XZ5cVaijmEZZeG/gnqFjGd
         FzPDf9PiTh8lVX1wPST8azuCub+o6JP15LBN/wZuUbEslamAb0NaXDpQ5hH1yiHoePgo
         cm3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BqffVaESBUXkru+WxnjTedX9Nn6lyA2gLSB4HqvBvYM=;
        fh=NY3NONB74Jkq7szKZBRsyhRXmBUsxZwO8sqtTHKUpsY=;
        b=FuWL7HndBuc3Sa8mtTuqmwu+q195ZsV5e7ov5ijvk1kNe8PCVPkGGKygyPytJ4a/il
         dqAt6WvlaENq0kOO6gNYGdyFGN/kvkycACI4lMUvASqherABmHi7QJoKdDsDJ1op9pm3
         uCOXq2OZQ08Tx8HBEA9kiFaXF0ai2QKBxrUPchUG/+CY05VlI3LlbJzEEW0F6IuIdNd6
         qp0MPD3zcpmboE9MVsG9hccbxlO9/5ZFClcBq1JXcGJofLUZ76lJzIroExNiczjdYqwA
         xv/+BFViVUaqC7dynpomsu2MWz7bdMU4tkrYuCXJOvCXqGVgyDZcUv9V+yDkzD4A3+u6
         b8Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407216; x=1797012016; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BqffVaESBUXkru+WxnjTedX9Nn6lyA2gLSB4HqvBvYM=;
        b=I3OIGgWvKgqxiQHn+OPBIjdkCPss7Nb3gTxd+y2dq2atAm0GR8R3Qi7twtzxkb4Ner
         7QOUk3z/xgFTU/F1ZLwto46iMdraxkpDuRjkJbHi8G9KMXNtpBt1zPzri/uvFLpF2NEw
         EfbJNfbzIlOuthM3Ahnr8H9HkHK+P+g0DMT1YGVZHHP53gBccjOpJKN780Z1xJyxxrP4
         Cplskn1TJ0KvaOB7EjKL/sFk+P6T6XtqID6H65IgW5qqf0bUtp8fGLJD2XmktteIeyIm
         bt2FCuiM/0u93Lb3k+iF/eAYyV12fTVYNhIcPMOYmmQSt4ByNZzAxf9jrLsvKjEvP0io
         TdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407216; x=1797012016;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BqffVaESBUXkru+WxnjTedX9Nn6lyA2gLSB4HqvBvYM=;
        b=AtBxgPcE/n66Vj62FpCE5W2vPu8/SmOr+dOOGa4YXaL3nbgFIkSR9TH/Vw5HOhM34c
         m4S1eGA0Id7FOYiGH4PToYKCXzcDYozeuDBJJ4VkwLaNd6SjYuIaJ3Unt5dA8ZIqozOH
         S9e4jCNt8t1Asj/v5lcjQOzD4DCrfAs5Vhh65SEgY7+vhq6ZygPCPA7MHatDF9J2XXVw
         3KlwuqAGD0adfyAOB4bBuqjEvWayxRt1wJw7hA32mRI9Bvsobp0khsvu1mFQboYFD/hb
         ADimzyOyS8NJPz34CU+d4AJ1bLwnLBkbTIpC10sXYJAK2cqWvzXmuRHDFWhaXXK8ElK8
         qRJA==
X-Forwarded-Encrypted: i=1; AL+hErHmoiH++haNPDvOzk5XEEum/VAu8HuiB58LG58rJDMkMEnA4RBcO1wpqtTLBMA3qSF4UKcgji1NtIYnrx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIpWla1vihekPdLlUxEGIkGYirs8J34qgm8qjDnz7eXNFLaLfZ
	3IyZdq4ZFVrFJ7sOJyflEu/odHaHZnrIwqktrVN+zr4b+sNYylQVvYJ4JK6liATFMlGet68Svnz
	eGXJpZQdFy4u+gyul8YZ1/Az+C/TGCrlT7331Fnk=
X-Gm-Gg: AZFdTZeEhMIozMDvDVO4OYIdJd6zBl8Z5AFDxCw//FxHq6A8kMpCZ8vG/WW0bmdrp2s
	zOP0WBcbQPzP4hFT5G0smKQajOhC484HXKaFywJCnkuQu8YYsvWKx0rkkvZMC+xrfYDnz4Zq+Rv
	HaeV1e4/8rSiIqWns/nkpyvvefDOoHlKtHnVGTAiSZXIkjYCuKEeXRgKsBshlFW0VIoMMVnJwhV
	EgsaBjxpOiVLROFdn3r1OyLY590m6RtjFdt47Jd1Wz6Z9abKrSnUFk0rjSlL6nyr2/xsaeaBVAo
	Ue2tDaso5OaT30vcF0qeQcT8XIPJ8oVbCTMEi/QebASrP8O2pe/amorE0Q6C0lcoK7BdGUNGawL
	mlkuyRNBfzoG//bW33VqgJkwv2q+84bzPfWcrYYjv/zac8gWfpOg57THhf6iFDxwzRG0hahdf1+
	mrE7Rl0MpKWHOht079aoxXm79LrRttFHXwVzuyskAr1mfRqgcxaUpyono+hUm4oI/qxk/A5Ow9r
	HKZjC7GiQzNitJMdRkBTggCGnMrtvZgN+ELbz3E
X-Received: by 2002:a05:6214:4011:b0:921:ddd8:ca47 with SMTP id
 6a1803df08f44-921e2472dbamr42815636d6.33.1796407215734; Fri, 04 Dec 2026
 10:00:15 -0800 (PST)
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
Date: Sat, 5 Dec 2026 01:00:02 +0700
X-Gm-Features: Aa3M54qsNGU0ZU4OOGBvLkpM00Qu1iGMohhOAQPud69kaywn2WcAZ6_6-CCViZ4
Message-ID: <CABTfK2pQ7UW8qB6Lhs9XuHkoiPwAPyH6bjkZrssHnkoWjsp_Pg@mail.gmail.com>
Subject: [PATCH 4/5] auxdisplay: line-display: do not print "(null)" as the
To: andy@kernel.org, geert@linux-m68k.org
Cc: robin@protonic.nl, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000f851740661d2a5b2"

--000000000000f851740661d2a5b2
Content-Type: text/plain; charset="UTF-8"



--000000000000f851740661d2a5b2
Content-Type: application/octet-stream; 
	name="0004-auxdisplay-line-display-do-not-print-null-as-the-mes.patch"
Content-Disposition: attachment; 
	filename="0004-auxdisplay-line-display-do-not-print-null-as-the-mes.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx9ag9n61>
X-Attachment-Id: f_mx9ag9n61

RGF0ZTogRnJpLCA0IERlYyAyMDI2IDE3OjEzOjQ1ICswMDAwClN1YmplY3Q6IFtQQVRDSCA0LzVd
IGF1eGRpc3BsYXk6IGxpbmUtZGlzcGxheTogZG8gbm90IHByaW50ICIobnVsbCkiIGFzIHRoZQog
bWVzc2FnZQpNSU1FLVZlcnNpb246IDEuMApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJz
ZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNvZGluZzogOGJpdApUbzogQW5keSBTaGV2Y2hl
bmtvIDxhbmR5QGtlcm5lbC5vcmc+LAogICAgR2VlcnQgVXl0dGVyaG9ldmVuIDxnZWVydEBsaW51
eC1tNjhrLm9yZz4KQ2M6IFJvYmluIHZhbiBkZXIgR3JhY2h0IDxyb2JpbkBwcm90b25pYy5ubD4s
CiAgICBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnCgptZXNzYWdlX3N0b3JlKCkgY2xlYXJz
IGxpbmVkaXNwLT5tZXNzYWdlIHdoZW4gdGhlIHdyaXR0ZW4gc3RyaW5nIGlzIGVtcHR5CmFmdGVy
IHRyaW1taW5nIGl0cyB0cmFpbGluZyBuZXdsaW5lLCBidXQgbWVzc2FnZV9zaG93KCkgdGhlbiBw
YXNzZXMgdGhlCk5VTEwgcG9pbnRlciB0byBzeXNmc19lbWl0KCksIHdoaWNoIHByaW50cyB0aGUg
bGl0ZXJhbCBzdHJpbmcgIihudWxsKSI6CgogIGVjaG8gPiAvc3lzL2RldmljZXMvLi4uL21lc3Nh
Z2UKICBjYXQgL3N5cy9kZXZpY2VzLy4uLi9tZXNzYWdlCiAgKG51bGwpCgpQcmludCBhbiBlbXB0
eSBzdHJpbmcgaW5zdGVhZC4KRml4ZXM6IDdlNzZhZWNlNmYwMyAoImF1eGRpc3BsYXk6IEV4dHJh
Y3QgY2hhcmFjdGVyIGxpbmUgZGlzcGxheSBjb3JlIHN1cHBvcnQiKQoKU2lnbmVkLW9mZi1ieTog
5q2m6Ziu5rOw57atIDxrYXJhb3ppeEBnbWFpbC5jb20+Ci0tLQogZHJpdmVycy9hdXhkaXNwbGF5
L2xpbmUtZGlzcGxheS5jIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9hdXhkaXNwbGF5L2xpbmUtZGlzcGxh
eS5jIGIvZHJpdmVycy9hdXhkaXNwbGF5L2xpbmUtZGlzcGxheS5jCmluZGV4IDAwYzRlOTQyYjY1
YS4uNGE4OGVhY2ZlMjdjIDEwMDY0NAotLS0gYS9kcml2ZXJzL2F1eGRpc3BsYXkvbGluZS1kaXNw
bGF5LmMKKysrIGIvZHJpdmVycy9hdXhkaXNwbGF5L2xpbmUtZGlzcGxheS5jCkBAIC0yMjYsNyAr
MjI2LDcgQEAgc3RhdGljIHNzaXplX3QgbWVzc2FnZV9zaG93KHN0cnVjdCBkZXZpY2UgKmRldiwg
c3RydWN0IGRldmljZV9hdHRyaWJ1dGUgKmF0dHIsCiB7CiAJc3RydWN0IGxpbmVkaXNwICpsaW5l
ZGlzcCA9IHRvX2xpbmVkaXNwKGRldik7CiAKLQlyZXR1cm4gc3lzZnNfZW1pdChidWYsICIlc1xu
IiwgbGluZWRpc3AtPm1lc3NhZ2UpOworCXJldHVybiBzeXNmc19lbWl0KGJ1ZiwgIiVzXG4iLCBs
aW5lZGlzcC0+bWVzc2FnZSA/IDogIiIpOwogfQogCiAvKioK
--000000000000f851740661d2a5b2--
