Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796467901;
	b=oQEekS3Wn3nKZiLaJNCH3m+vZXH9Fwv5tUh8U5lpG23tJtrKD+sGarHYaHDmwW3MYTL8
	 A1iTbMdWpTPCZkfcfwjoZe2aci9avdeN5YX6erE4rJfcPnN3xb16YDvFH1v5YpyUPsfb2
	 cUReiOA/uFZNYGegLw9Q/gt7hucvUB1gEMdW71hNuf7fcygdM9UT6PZaonsDJn6k4TC1A
	 wc+JJ8CZoHUELLmu6SUtqYQF3EnpINOXU1Upn3Vj4Hxy+sz7gDpVAc+plCQwr+0s0YtN2
	 tCNbvribjF+gZzmAxEwtZZUIxePhB20ZjHEeqsuSG5Tcbnq+70GnMsglUWor21H4epQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
	b=dUAjyU7U5nFhVN1BTqMQbX5TwsnJsTKIVcpJIbzOLUmS4VSBDWuxOP4EQSbbzdji5ynU
	 spYRCC7Ivo+rE+0ZaLcFMP0jK4HV6s2eS0XpHl3KTcrW5F7sB/4LD+axG2E5Q4r/9MceB
	 1cJ1qXisPeK7YUM1G+pusmdCppkib5X1UH+S65cofvrllRpR+3rmNQh4RHOxGX/6nKhLL
	 CYM08783hl4HUgWLhN5qYMXAqcyW7Ml8HwbvOvyZZSBeqA8RDIDkluuLZd42Khs5nUOEh
	 i+6TVWUgRoOwxi461NYShXLG3oHFVYSNwVBSwUGxBCl4cNWWd1u2+gNQh9MDIOVt/Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bDaeT/NP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27AB606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 10:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27AB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDaeT/NP
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso1967345d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 02:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796467900; cv=none;
        d=google.com; s=arc-20260327;
        b=RdTiwZjaLYAPGRSF9EbXYSw00weAcA9GjYfAvn9N7hw8ubBfQey4EUoVF3zdh96gey
         qUqDSw9kTBXv7fzWYvarprrOZ4DX+ZtSlLF3McheW3wl2xMkRqjAYTSS6yB3WBj8ErXN
         jxCzJrXR9jZwKuiCemnKJJIIfezj5Oe2vM3X7QoAlX9rYcWJj3ZrQWghWAntL3bRIddY
         VWGfmnf+u4ae9xvxj/E5f5OrRn6csEc5VkssQ55ojZBXovctZetCiT2a9M1QWF6YMGmr
         1W+7UhB7HZaeRsIu9CAbdsYYBNUjh+HC3JJJGqoCQ7/GjyOL+VrzpvgC+VVpkckDkqKR
         PSVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        fh=ll5I5FIXn/ghBeHWiZHXSTNR1+YVPP+vgAzmfnns0Rs=;
        b=U+soW2wsUShfxsAeouo4Uxy+mbFRIMqilexo2i5U/nzL5iY183/6ViBEQU9AwL2lOH
         0NYjOMeeOJFX+hOcW+JQle2297sO++/Bymt27QHAXno5fZj5PKrpR5IHxUe4w29pxJGk
         HuPFy1j3LF6wyGH1CrxMoBr7+6nF2FIPZIiI4uu0pQfwiG7hrafCAQseRaPsP7afYwhJ
         MKU7NDNnTr/WHo3Qbyiv2GM7TOywds46sbeadqPwDaDPgW8w3PecUq/iqMODGFlG0y6+
         QZSNOa84ZeTTR0AYVEeLEE8jiH5TpHREEFHtdMThfe1Gs/GxeBshAB/LQ0TZhqrvb6tx
         jaoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467900; x=1797072700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        b=bDaeT/NP8hFf8CIZx5I5uB+RzXdtQDgPLOWS0kCtfaBLo5LKWmwT7y8H7GiegRiP/5
         Utc2vZ0wkkLH5MM0P9teXfQ7FrYOLHzhiuvSEiFE0C7pBGEz7IJ4mSz9rMCRMF3TZj7+
         Ot7+xq5WiKbencqkrQomNnKeavBYjT277k/kVFrTSnJNHG3I5uLwgApvjcRjmGpom5O9
         DJhxu3DnglWBOkPy7FwodmVPs2w5qtnFPxvJ+bhGs4yczb1cXCyNZM52kY3ZkM3mytJr
         b/LgEt3TacmAE8uLMnlfJ92zp97ZrCEz8nE80zEJr2eMNQYqIeKD8GPCqYjOE8DRCG79
         sYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467900; x=1797072700;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        b=ISQg0sIkjcGreV6poaZadYdxqxJC6bxxPZkZKrwgOYgghTbChkN8J1ADwdCjEwSTtc
         JzvVZVIZM6aWrFAxy/fGpX6nHWQH9S0DQ2diuPFckhgDThxfIHWHMRrXYspBxYkQP18K
         x2+0fpGErs2Ud2KPf2UbAGclflEmiyb/MjPZuVP5ghlZcpOtbSs/UOzz06QDe/GE6i9f
         y3rSBFwbNVB/SFZWUYpBN/McZq8Tb89oodpOlGMdcu2GTTQjFWsBFJ8A5W957Y7FdVou
         aAu8EJPCYfBC+iq8D2FfvzovBnkT1T5piOLe4x+BYij81IpAM5cCFuZWVkXWOGLl1Z6l
         XjrQ==
X-Forwarded-Encrypted: i=1; AL+hErEU1lnvGELI9h2XQ8xyb/BteDm8XV6MuCA+HIlzJMt2CvpIEDeSvUZCeO+q6Hlc3BB0AQc9wPszXXmWIoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8nhrDolYfSgDbgivx88ktqiL0O+hdB5kH/YoeFWBD7sxhTlmN
	KM2J8SjS5dNGa6V1qOkQ8YFfVAX9sRLG36qom9eVxIGFsFakDBt6JCgncNmIbE5EzVGXAkL475i
	xAaQLgc7lkSG11tgErlMRXIGw2IBXid0=
X-Gm-Gg: AZFdTZdjJjKl+82QY8IosJtGh/yYEoZFYTiKkEVL82vsuVbgCL5D2PN7n5Mb7p5ZNOe
	BUPeN01Pe4IRZqt98QxTBmco5h86HYqrA1YvNMS6ae4FucaJI6Vv8n2Sh3NtUuIN8EnsjPGmRtD
	BnDjZf50kN0WK7WyXdoHB/g0K019s3Hxh4sLTbQN4u6lkzzeWLYYmuPksSpaaKdBZoAYsAPcAWM
	LSZedvCzWRxKh7KfGEk0dgSaUr5ZUs83wwgdMyNNKn9MOC5/AOX7FXz3JZr6cPX/kMfRFh7Ebus
	kkjsv697VwFDpuSWQOyu38VlT2CTuYLAXA7iAmN3VcrBxSBa7rF+OH6H3JsHePdrq0Vv5oHrQvJ
	hJco/CjdqYY4GwbX9BQQK152ilIyl65xjz32fbAClTpPawHQAH0Hktts/pMViO2SKTPX7ZkJ0sR
	dQaQwMf+oa53Xq7zSucN418+4ZQ6wW3C2KAF7UdIO8h5mv0S+twtb+/7geMpefYOcvcLSYkDrCL
	lOwTRrjdwrU4krybSfdsiJ4Z05cPsbadEHbo93utyTepzTP4hOcqyyISF6l8Q==
X-Received: by 2002:a05:690e:1248:b0:67e:9d74:7fdd with SMTP id
 956f58d0204a3-67f6a3b8b0amr2393881d50.1.1796467899910; Sat, 05 Dec 2026
 02:51:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205065735.382138-1-shaunakkdatar@gmail.com>
In-Reply-To: <20261205065735.382138-1-shaunakkdatar@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sat, 5 Dec 2026 12:51:03 +0200
X-Gm-Features: Aa3M54o9ue1MegFU1C0qhJvhhtRbvOSf81No_bjIbMmFG79ntpuBnDUbL6vVmF8
Message-ID: <CAHp75Vd1=vMJYyatavye4WMVO03e+g=nd4iHpWE5qh1Q=6BYJA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: use kvcalloc() in ia_css_refcount_init()
To: Shaunak Datar <shaunakkdatar@gmail.com>, Kees Cook <kees@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:58=E2=80=AFAM Shaunak Datar <shaunakkdatar@gmail.c=
om> wrote:
>
> ia_css_refcount_init() was using kvmalloc() and memset(), update that to
> use kvcalloc() which returns zeroed memory.

Hmm... So far we don't have kvcalloc_objs() or alike.
Hence this patch is good as it is for now.
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
