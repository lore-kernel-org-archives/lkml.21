Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796917374;
	b=3rz3OGf8Vq9GEtmLrVFTuV8VnfwwtIj0srOEB3sohlxOq4T3oZbOrDTMDiw9vOa3eYXK
	 sAOtm02S63BQluEzOenCqQfHY2dP5Iml3Qg3Ebhqd2YIinQGXQflUjq6UlHi8MIqGY9AX
	 6/oJWtWpU7q0HpiWh3XFgqLOrh2BKqLP3JZvzuRYLOQ4ZkZn/vzLEI5xR17Xv4CYiRwn+
	 XP07QGBJnMTAgjm6rKRcearzumlYzUCmqiQgYPDh+tutoV8Gw+9TaWePnkQyA6X3ZkCFe
	 3V8ZrvKq3T7dpBW7e6eOUYslxNdiiSZPUsxC9g46lXPZ4gxM9mDPhdO3qItqpDIGU5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
	b=JjtSMw2ujyETfQq6NemJ0/Kx5Zshb4NLkYyZYPJwtq/IHWHflFzRJMQ0qFenlFyGX3ev
	 bjE4Lh1o0vyFotBLIxOXdy2kP7eGch1/+Owp7nLFtZbcdLacOH8jI2FDtZiPrE37paq3Q
	 5Stpv7dgvqgbn+CI9q7p64+nvHtPQsubsKNV3kgUFg2pyfgXh/zitWZdr2YY2uhbm770u
	 5kknLXybFsnDvjGOHBhvnqfN4t0X8Fx0/qfhTCWV4nUrBxaaHCA7ThzYlYZD2XgUub1cx
	 vbAK9fpYRxh+9eGRGhRVEti5Q6ZWnO4V+xctC/xYCCJZDVCmIYmN6/k6dOTh9jTCsVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEDzm6hX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19605606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19605606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEDzm6hX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so649183f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796917372; cv=none;
        d=google.com; s=arc-20260327;
        b=pIV+NZ4d2ejX+a8tPvIiDDbMyz0pwhs8pMFDaTzJ02btRau8cQi0WZMsnij60SiMOL
         qq4t8M8ngWNGh/2Uyr50c3HDNDHfAiscWl7OQmKRAE/10SEWO1toiMiTKy6T1g0rZ/Et
         jijLrlgDF5RrLlg+gP9JWE2i4slZWHKR7SYNFePS3sbFyglJi7hTCy4mWWfYznpybAYW
         SwOSbPqmgXGXEHI6eiCqsJMIuEVbxDS8zbM7g4OOB7TGhOrOH3B2Wrv8xf1aq1oWM0h+
         fmjq0vsazXP7uBUrfB2z7iQrt9GwfRzQDcaeE2JFienFN7OU45pAQR5otSD7NINQrPlz
         rz1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
        fh=jYbGfGbUImid9XSNbjCnx5tr9jnkna3Z6bH3hvTdwaI=;
        b=KYavdx8Ygp7sDocG2eonQ9dSwRW2LCeL+yuy1MtYBqKoSO95l0kROh+uUlffBEhdIg
         EtuL7UbTxiz/fCdlmaeX69HozvMPHtS7mArVZO7fgYFjh+SBH2iv/2SjwjM7ep7CjgFU
         M7zYkji9xKicgxMkU8WByT0tju1DwEIfKdDJpw/paE+MBY9zj3yxiKlkVTSELSHcljqF
         1KEQohcrMRoKVzZ9XeqGAOb7UM2sbvEJYX4dyofSJX/zQOnzx85v7FwMQnXs5+tuJSro
         9akbjxuTF7uYAQC+o5yblSIswEA5Sal3uwcR0LdBzq0OUlMmdffJhFbrHSTepIDOjZ9y
         x3fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917372; x=1797522172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
        b=cEDzm6hXEZruVy303Lm3i/wVz03L/w9at2BgNrXtiCCLktjJ6LXRAcL15DLgeqCLjm
         sQpKw18XL+x/zpHQidtkVdOkEPJB3C2q3cfC9yn4tgbf9Ele4Unqo03pv8JfwrbUAa2g
         xuXRNsfnC6g2Gn8XFfXpmy0XKUjjTX9ronvqGkyde1mgJXIAaAmA6/odjSe7MkmdMZtI
         zgCWdBDkEBDzoNxphrEcsuHp2RaiqY5mx2MzBPTMX88oqaXW2Yry8XJVBzVyCcuxQpIt
         O8CQCw7o8o1EZbbVzPqyFexLFAeT04dkGOgh9goKl1cqmnZEYmQT+8U1M+yU0yv11pJz
         ApWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917372; x=1797522172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/xMChtiRbv+j5wkXfvxDOksWjcOKmIqy+eH9rnxm6sc=;
        b=QNMEFr02CA4x+E1eiQ1zU+HiN3YFBO4wthb5HTKBATuX/RDH/FAO/MbB/ZH9F/7csG
         ax0xTATX3uWfHDlwSN/hWhxs8SXWmXd2FjHnVMmrl8SOWldJEokK47eKpgHcxV18n+Lh
         A1mAK5tyAfsSZFe5SPbvyoljxDWbycwgu29jK9t9crbobaKPz5S9tkZi61qhx1loSuB8
         XcCVVVofprXfo3G8sJjl7Y6aUvKHhOFUA3LxEjOjiEto/3hCxLXvoii77DsaPytV0aAv
         LBVK8jb9vqU9sIdrUt/tiDCzXP3JUe3HGLXQij7ctnxO/XhxkK31aNLyRPUArxnuB4cM
         I7yw==
X-Forwarded-Encrypted: i=1; AL+hErGdb/L0+K+YeYjEMkVV+XLB9UjTjRzQ1jgeHwY5LNLPwOEABqj6dIJCHsigMVHKo6iG48boZKYiXi05Fus=@vger.kernel.org
X-Gm-Message-State: AB4q+uHutMCZHEWbDQxStede4afrdv4Jjxm8WADxySCUgRIf106JXO5Z
	ejozIrlM7zFXfCBtQMBYy0hoe+h1xxtwYociXWGJ2L5RLOjhYRrMxpH2FRRBZGfZDDWmu7XU6W7
	GJKbC3XvZpeoKIbkZX7+lhhkBP5T/Ebo=
X-Gm-Gg: AZFdTZe+m/yxOj+uk9ymUXGnWIJcxSXu4XtwTfFuB65nhLQHHe6zFGTqYP7c8bVJgCA
	dxDQ4p8DB/cx4Wz9wL0saV6eRkB3DLOMaeLv/hHPrN0HjuTqzyWe9BjVu4TrrbIEiY8An3Vj376
	AmSTM8vRDUXCrHrgJbAOHKUXaQOj2dNno3G2xOw0WxaWaQGOPrax9NGOLONO1GMLMtcrveBvNSf
	71NOuuvhklboaJJ/jRgn4H94cxnZ3HAC4lkbkBCXFhFSOiIyzxMdrgVZC7hdwTh+eyXstc8yH3h
	zk7Jn4ax0BVDKwsxPJsLftVg5eyQtprCFEbf6/NxZ5IIPADQskcadAcJwWWyQ1vMWoIGIrTMcNw
	QA3pomiWA+PoxyAgt77k9kRSSmKp30nngQCUg3gU=
X-Received: by 2002:a05:6000:4513:b0:48d:facb:5937 with SMTP id
 ffacd0b85a97d-4e03fc97b8amr8464917f8f.7.1796917372313; Thu, 10 Dec 2026
 07:42:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
 <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
 <CAHp75VdRjBwW69nQToTXA-8BKGFnqNN5nTYKMisRO44AbCQA1g@mail.gmail.com>
 <CAD++jLmdqDyXgVRHNRrdLdJ8jSeUiif=6R=AcV0caUL6DpyGmw@mail.gmail.com> <axq36MSgIlkTG1En@ashevche-desk.local>
In-Reply-To: <axq36MSgIlkTG1En@ashevche-desk.local>
From: GaryWang <is0124@gmail.com>
Date: Thu, 10 Dec 2026 23:42:40 +0800
X-Gm-Features: Aa3M54pdiXdUWLTcZCDTZveFaTZ0CqAZmRpj2DVaPBy_CclmNJRdcFcqMD-fMoY
Message-ID: <CANYHO6o2A_pRDFJref3fdnDH8=4J5fi6dzwG5g17GGs7T_xoCw@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Andy Shevchenko <andy@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Daniele Cleri <danielecleri@aaeon.eu>, JunYingLai <junyinglai@aaeon.com.tw>, 
	Louis Chen <louischen@aaeon.com.tw>, BillyChou <BillyChou@aaeon.com.tw>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:32=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Thu, Dec 10, 2026 at 03:29:01PM +0100, Linus Walleij wrote:
> > On Sun, Dec 6, 2026 at 12:25=E2=80=AFPM Andy Shevchenko
> > <andy.shevchenko@gmail.com> wrote:
> > > On Sun, Dec 6, 2026 at 12:12=E2=80=AFAM Linus Walleij <linusw@kernel.=
org> wrote:
> > > > On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com=
> wrote:
> > > >
> > > > > Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000"=
,
> > > > > "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data=
.
> > > > >
> > > > > Signed-off-by: Gary Wang <is0124@gmail.com>
> > > >
> > > > This is in series with Intel patches so I hope Andy can pick this o=
ne
> > > > too.
> > >
> > > I can do it, but they are not under Intel realm, it's related to
> > > specific CPLD on the UP boards which are not made by Intel. TBH, I
> > > prefer not to mix it, I picked up Intel stuff already, though.
>
> > OK I applied this patch 5/5 separately.
>
> But there were two patches and I asked for a split, so we are waiting for=
 v4
> with three patches against pinctrl-upboard as far as I understand.
>
Yeah, I'll do it to send a pinctrl upboard patch to match each logical chan=
ge
into a separate patch.
1. the I2C pinmux-select fix
2. the struct renaming
3. add boards suppport for INTC1055 & INTC1057 & INTC105E

> --
> With Best Regards,
> Andy Shevchenko
>
>
