Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773593;
	b=bL9n2iVeJBMkA2edkO38gJa/CEOUHNmM8ASWHmpnsqBWVQqxRIz8eBBUfGHKFbYhk5u4
	 CXvfwoLLibaqVIVD+zZJtt8l76qNfTnALyvHzCzwpB382x72coeG49mXq4uN8X/9Zf5G1
	 lbT5BL7vZun21aXIk7dijsMyh+jyd808Y/QszKquLE97NXQJXy8AZmQZNKJmJgxxYIvxN
	 1yeCIY7yfYD/KbnHEm6dgrwXrhPKX5mvo5pLMd+Yz3XIHrQNDqK8Mmpfs30G2Lo8pvxza
	 Ghik+lcfYjSy/VCZdlZwBopqq1Yaoe3B0qba9YP6xuBZUp1elzOH9J9Je+QwGfN0KxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
	b=d3B6RWWmlrZXfpzw3eqSEJ1VY4gvS4MbT2AsKy6HzjMSduPawRS8ykOYegzOTnHB5PiW
	 +oo4RAJAOP6AxYp085T409zvkSJnovwgJ/Oxu3+b+6gE47qxXomzuFghUzxy+hwR1NvGV
	 xgmluCSqhwNtlPqdHmBM9qQjKItMqf75bWswU60LQjTt9mmp29obTiDMAuZFjIwkoKujK
	 APo5+u8VNRiSJYnq6PHiZsro1z/L87gzNlHS5IG36n2qsNZeMoQ0AHdEV512G1++PQu1U
	 mu+yOuKL5ELslapCDH7JRPUqNLJQkZrz1MZzP4gY/8DH41YS9jTbEh5hyTMR+BY/86g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=hifiphile.com;
	spf=pass smtp.mailfrom=hifiphile.com;
	dkim=pass header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430B2606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hifiphile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hifiphile.com header.i=@hifiphile.com header.a=rsa-sha256 header.s=google header.b=E6EtSe9f
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so36065841fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:33:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797773590; cv=none;
        d=google.com; s=arc-20260327;
        b=PTuOJ7Xc6zlnzE1ePvrESykGJRzSh+2bYAzzmFanoLenDvqgYbbveyKGElc0V9xBKW
         AKllxod6LPfKwH2XxoMLimaorWevQTIHWXlArpGNBdCsi7YvDsq4O7pq18vw6HJ/9cvH
         1DqRFJ1Uv/Z/GMNtmMLWGOkc1h1a/iBewgnvr/HUZGMM7NJ7LAzPrBz+YrZpEYSoXQhj
         01myZK955EvQhbC7GkishyszDyM+H7vajlJclTwxUd6EEKtbLl9lbtZtfaTFA5hQOdvZ
         f5gVef/rVh8WtCm11PJWILs2la1U2EmEh7YaqjE/D4qucVrW/mRcbsDr0IZQJ7NCyJBL
         cCMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        fh=1fcbMFD1Dy8QmTF+ZyeT/2xX/wi1Qwiqt7rf2GRL50A=;
        b=YTuKa/vAuJ5SWg5hq8XO6P3imz2Ow5/dSJE3voq8PTkkd7/QemSirhECf+luyLzMt+
         fKjhSukqESfaueUThw1N0fDh38RG9ks2Pt805KEE3Rj9sYu7AjQ1VZZcWncWG+lkEkiz
         5a1qUuJXD4A83uYTboLn5qfYb+p2WKf+2yZtt5b2ID1VzBH/LgV7gWOAk+NwbxUPTMNC
         vp342RnpksYGCcj+Z/7pqRfKmXccXu8NJYeFar8gMW5g5bsiNgPIboPoYYxCABUWfhVQ
         Z3PvmxFT4L+kOYH5oB/Zzl+xh8EGVUS/qDA43ocgLL5i/fyveLWA9qXXGFkzKtkAhvDD
         eFrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hifiphile.com; s=google; t=1797773590; x=1798378390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=E6EtSe9f110pxl9B2uuOcaPrS9HWtgetBQm8KQuMZimDPY+RcAaSyBVBPVF9919qx/
         W3gI+L3dUpWhPbwo9dqeu+wX9Q4MKK03bAw/t6ZPCQ3vcfKoWKejtNFESbp/GEnOABdD
         1pIUA3OEiWwOYJO5D/DPnxaXwZtVvarfdJcTmTrAxxnO3gZwWrQPbJ4NP8O4Nrz36BKI
         QAOT35vbuQ6RACSdNi81F7Uv+XmtUrYaFNXKLqypCLOX33l+qAaC4H968D4uG3wP3R0Q
         aWr7+XEO5FfZZrvJ2qD5cfVah7gnBAkHtPbUl4aY86b2/huoXtXhcTWlirLF/1IthVVB
         urrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773590; x=1798378390;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGUmRFUbuEYfqmXsyxHSjPWK6o5iS6UQCL2ItkYKrss=;
        b=J4aH7gmJYH6R+8mg220o5I4P+jTjGlezWHMJk+axOE7+WuSXEZ7XhKVnFVxkA+PKkw
         mdk2pDTCGboSB4jfvQoHUaSn5VM+Sv4wmlpGEo2jwiB2Pl68aijMbh9gKldqchFb0skJ
         H1Nzvj/uq2BMAbcimognUDtp+OCB93SaS6MgL3nrJsUl2+/puRg8iBXMZz3i7peZWzLa
         LvJAfOIzmgOeS5Btmbo3ZNm/OEsX73bWUtY2kPmcE344p7UCq+5LDgVVS65943V8VCJS
         Z0HMWu0UdXEAKyGyJgbRChe+RKdpvSHvuWc51YFsaFaDIA7WuucRFQMlASaH9rfHLT1B
         9zYQ==
X-Forwarded-Encrypted: i=1; AL+hErGWVANFU7c4fooi3OBeCJggCOJl/fKl7atYy51QUVf9wu2vyvZQBGKe04Rlbfo3nOpaDsoq7hKsVWK1C7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAcOVMlENa5rcDwIhl9J9p7orD1ANVG85jgy+sW9aw+1UjTKl8
	Ucub5MV2wYAfg0JO38O81/rif9i68FQ8AmZEfvblYj67C+4OIF+AlYJ9fZhjn/z5/Y5YORZt9Ne
	YPq/yEyt5RLPFFp2Xu4oEpHS9N0w9hQF/73fOqCT9hw==
X-Gm-Gg: AZFdTZcDOuoiIGdd/PYxZgvDu4e4sxt+obo8d78HHRtrpVX6aBz1eJ8rYqP6b4/Qm9R
	KHTka7EUgSNQMYE6AlF/vrmfQ2c5dGdXrASwMKG6MY/DEty+M65krOGOOq0eQG6R2AYfZ5pSU3V
	BddkF1p3sf01PFwXc0g4bcBVzsYlbtW3HiYgpbTZt9RT5ztIW9xZgaYGPmP+PBCLOGt0fSQXc++
	7Oscc/Y2BHFp85NJGysDb2pRFuXwLiKzoN1V/4pekO5RLC2en0OK0Gn0iQ++RC/kr0TWwYhhGYN
	VSVp0nODII/JM/iqUVz8Ex5qz+wgI2XC5yHE6XhpLafIAktQY8C+ruDyv0+yhT92EEF/XxkiARM
	NLf8UQ9yjq8oOiqrsQ3Cckm9BXZTRvQy4rKqVsieLh4elglijcAbNx7fpruW1J9T8UpDtWNrKX/
	1dCI0lLPba5mTihw==
X-Received: by 2002:a05:6512:3d87:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c580a43394mr1163515e87.42.1797773589814; Sun, 20 Dec 2026
 05:33:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121639-surrender-nimbly-dc51@gregkh> <20261216161551.1120431-1-admin@hifiphile.com>
 <ayK-cabdeW4cXc6n@google.com> <ayLBOfO01IvIcyfv@google.com>
 <2af4ce31dc8fabe50d7ce1c6c363a14a@gmail.com> <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
In-Reply-To: <CA+GyqeY7GaS-teamGNV=9BGW3OSfKN3atMgrNQ47-6F994yGCQ@mail.gmail.com>
From: Zixun LI <admin@hifiphile.com>
Date: Sun, 20 Dec 2026 14:32:53 +0100
X-Gm-Features: Aa3M54qKoklTATLbWc3aekh-aHm_Y6D2kYnYShJd9yrk3yCgf_QbJPP9jV24u7w
Message-ID: <CA+GyqebcOGmLEkTVFRBD1wJqu3AvJjmhLC3pwDeHNEoEV+T1hQ@mail.gmail.com>
Subject: Re: [BUG] vt: keyboard: kbd_start() resets the LEDs of every keyboard
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Samuel Thibault <samuel.thibault@ens-lyon.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-serial@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> On Thu, Dec 17, 2026 at 7:05=E2=80=AFAM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> >
> > I put together a patch below following this approach instead of scoping
> > kbd_start() to a single device.
> >

I've tested your patch and it works well on both Wayland and Xorg.

Tested-by: Zixun LI <admin@hifiphile.com>

My LLM checked your patch and raised a concern about programs who set the
LEDs with KDSETLED such as SDL, a keyboard that is connected or released
afterwards keeps its own LEDs instead of showing the ones set with KDSETLED=
.

Thanks,
Zixun
