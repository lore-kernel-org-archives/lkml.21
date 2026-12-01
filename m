Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796158494;
	b=i+P4ScfVl2zFQpmkxchr4Z0aLgUPKh9ZFezPh8RpKsmZRuuu23BJiKGmPUr7Tns0flXn
	 +/aIJhFP+thS9jpl+V/0sMI71FFf2R+in/NtYZK+ucxtOKpwY6KZ1K1yIDRAF9HCbrETz
	 mp31UDkzQ8ovpbzWp473QORDr4/uvwTxVeAbS2ZUXR63Y1F37FnoBGRnQ3aDF2njseVFg
	 lMpiqzS8+yXsf4sNSNqKubOJtdHrwmlwMizZ3Usg4TC89cMho/VKFiCFm2b6QRKxwS1+R
	 RF6sbTHsp9XX9rwaNWYB0dgqslakg4LE7U/Go7w7T5Km0Di80vS+K3LzVT/0e1H6GWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
	b=xWw8prwx4H/zLFyPeMCutnN/cdodGnl9wCocUCqiGWOLZ0cPpJICQ8i+ajs5DX/5SKKP
	 f4oZqGrlEk9JYI8BoVzS6wYd5HVPkXvwXJzyRA3UhmU2GRw2lWqshylr7LX0tZ8CpGK0j
	 T2+bnGE4lnUzZNpm2qFS2mKBMY6QSqlOiYsEIzNpbHeBMQVTnrw8X6sQemPwJ/FqGtndS
	 dPwsdxwJRPgIN40OYYjoRt+3Sn9XhxTxd9qMnty5kkXGIWcEkqPQMW5onmksV24/INaod
	 aqOOK4O8ln5XKS3Y+qBgAjh/tp4tHzVKtOgxHnXTfMIqJdTwQoqbdrbbPtUbBgKGPDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=GpckA+wS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E9F606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3E9F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=GpckA+wS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so95420595e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:54:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796158492; cv=none;
        d=google.com; s=arc-20260327;
        b=XyQ2U4liT7cwD2TxqSalJApotz50E1qtRMBkWzrKRPa49SYbPYvPq+Phr7ty5s7wiM
         JsqwkjkwIPANLac/pv9egG6bl8QgjzkDobb0JnVLmqbzmOBUiqxTRpU4qzB3tYKDTjDw
         JoXUJ/E39iDov9M7bR1jFI/dzIbFgZ2DYDEHBi0+Q4wOoP9ziDL6AbgPPrpAtVHjzPOe
         eTobFZxp20Zp1wNn2nIaQDFAw50FjzrrDYXrDxlCbfbHoU4ZUcWEhLXLvNZ/p9nbNr22
         gL/8HO8nEI93i0LRgHqgnJk/lTf8zEWFAxrzWWzjIzQ35I3noKzEw0+KOR9QZ5jmDmlB
         fcKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
        fh=KBMRqy+gzU7HEv6N/jzgyFUIwvzCEBgu/LrUOQpsLIw=;
        b=ZexOzngD5WbtOiWaqHq6xmim9rQZH4VL0fHl4ik9UMEwAouAE7fLMuwbiogdfUf1k7
         KkBuRXUaiCj4dbExPZA2bwq39Ap0Abx2CigRVCPNdj/NLihIMN36194ewVQf6Ve4/IIj
         yaWmCDEhkHuo+abfd4naW2fYTRyiefkRLyt9pWQsuSNA2UxUN2T9fJh202nwmqwRYvLw
         ceyhb96VkZ4tng2+iEC8LYIAGt4xnGxI3iV4m2tTd3JFDQzyr2xpBwvkzqaOuyyhgs1M
         wVM1lY40XbiaplM7i4tmL/9lJn+kul0JwlI+85s+rl+kurqEIf6AWnvG0yqKLrdr4kc9
         copw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796158492; x=1796763292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
        b=GpckA+wSNhGpBwLqhN/fVFVZzwRxY1YLT+GzG8S8MqK/lWJoImWFKpttfdAISh57g9
         BAA06yqEMvq5H8PjhUw8DbIbyNVbgmrbsGgUV+Ja+vd89BiTGYFnv2Qd4Lelz6H+wjYl
         Qxc6l9FDmVQTUDqmTTNKhQCP7uCtoUh00n6EIpJEtilYs26nKsx25iHacrzaGT1OSG4z
         NLlJw2pJ2zaVOcx+3QuLZago1/Oy0XWnlaLbh78UstQoW+0MqkAmqqL3Gbe6lAvKjKNM
         ozGYk/xJogB+nYSsy24aT3DLA5t/4GXl0sUhNeEKx9I7DnX8S5vACmHpkwHbFEjwoYnE
         6Mcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158492; x=1796763292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xvTFzykb0w9oS0ccQVzhkGXYFDQVKfqlDpDAqiTweLo=;
        b=XYZF1AoL2qgwAqbDRdPudJxJPAkNs0oj+d8LelE3Wl3fAhz8Sqt/VJ2rSHwEv0zCXz
         ZTUXTU0Z1MMH5mAXyJi9RGcTNM07h9i9YSqGtCf9yOKMf+Z6VedObm4p4Kqy+SVREb8p
         tx4wMrNc4/s5HcTJ9CKY8byjj5l8Je2kpt8dKUj7j95a6q2//W+lzinR2mg73v7egWkp
         YxH+5e2BPRuFpIdqAlZOWBR2E7NBfweYDYHd+jiL64M2/+Ttj/Kb+eV3cl+mOhpSnwcF
         eCjXMmSWkoX848YkaTn0SIfs15SNxNXkqppGUsiXDmBCfbOA6FUJ8WNufzaLpsM7wcHX
         yr5A==
X-Forwarded-Encrypted: i=1; AL+hErH08pP3gOPk/NITFqt/tb6ZbBRUlZE7a8RBTg2RC1fTKrsoJX6BZ6o9ARX1ZC1Q4J1pPuudD5cs9OG7Fuw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+140dNp6CK1ueR+w13DjNbJpvbblHsNwnDJ+7rLYAu2LgwkQBk
	fl2HYOT7epv0WAowQSAh0bRruBypJTBguADGHVua7MLjloHm2ZDXpBxzkuQ93XB/smvc4V0eQsN
	pQdygbvpxgvSOJKmpw1MP1wY/wmnL7RBlO48b4AoHtg==
X-Gm-Gg: AZFdTZeTSHTEEKMJEsHidrNvvOO2SxV0VTW+GNHstlXAW6b50B+WyInegmNEL8f2t61
	sY0n2RhqBoWcOdi3amlvsrgCUlK88+ltnsSU5lPpiEXNdOZan9Y8034EQQxpv3XrEw82ucL6GHv
	u2llPQChu1KlrNYFn4lbsBV12O7IlfXEi/z+iCIPQUDW5ZdG5iuRuVyxYUtbpI9uB3QllJ7J923
	ckQ6zf3PKGAKlp1AtRpgPQlGEipDMtWkXLDu25XMddJADIyfWMztPUQxtzb8+6E8+0TXAYRPl1G
	lnRgJlWS3IS/aHxmDsz7vN9CZ5O8otlkNoN3JFZlBERT7CMbR4lhwGLch+RqlweuqiwXSOPCn/L
	cNqoIbLXGXTboPR4rVwDn7DD4bvCGt+4d93135C+QB+62qOtYxI1VRkKGMnTyRXesgfYuaoOEER
	6rwNME4Mw3vAQWpNoqvLlM9ea6vg==
X-Received: by 2002:a05:600c:37c6:b0:4bb:7033:c938 with SMTP id
 5b1f17b1804b1-4bb888147b7mr768643495e9.14.1796158492190; Tue, 01 Dec 2026
 12:54:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
 <c6093548-fa5e-4869-8847-68f00eae4607@rowland.harvard.edu>
In-Reply-To: <c6093548-fa5e-4869-8847-68f00eae4607@rowland.harvard.edu>
From: Artem Dinaburg <artem@trailofbits.com>
Date: Tue, 1 Dec 2026 15:54:14 -0500
X-Gm-Features: Aa3M54pU8ho0n1JcJyxwpTVnPb0pZxK1hB36zhlO2SPp_S1bSlAyvcKCDHg9mYo
Message-ID: <CAP3zxaBwizYujUrijKYc4juwrFQ4aYkjLDsq5JxVk2Z+85qA8A@mail.gmail.com>
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped scatterlists
To: Alan Stern <stern@rowland.harvard.edu>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alan,

Thanks for the quick review!

You're right, usb_submit_urb() is a better place for this check, and
it covers every HCD instead of just xHCI. I'll prepare and test a v2
patch that moves the check there.

Thanks,
Artem Dinaburg

On Tue, Dec 1, 2026 at 3:43=E2=80=AFPM Alan Stern <stern@rowland.harvard.ed=
u> wrote:
>
> On Tue, Dec 01, 2026 at 03:24:40PM -0500, Artem Dinaburg wrote:
> > A bulk or interrupt URB can request more bytes than its mapped
> > scatterlist covers. count_sg_trbs_needed() counts only the mapped
> > entries, but xhci_queue_bulk_tx() queues TRBs until the requested lengt=
h
> > is reached. After the final entry it continues from the last DMA addres=
s
> > and length, so the controller transfers data outside the mapping.
> >
> > A USB device can cause this mismatch.
> >
> > Reject the mismatch in the existing counting pass, before
> > prepare_transfer() changes the ring. This also rejects an SG URB with n=
o
> > mapped entries.
>
> Why are you trying to fix this by modifying the xhci-hcd driver?  In
> theory the same thing could happen to any HCD.
>
> This possible error should be handled in the USB core, in
> usb_submit_urb().  That routine already has a section specifically for
> checking transfers that use scatter-gather; it's the perfect place to
> add your check.
>
> Alan Stern
