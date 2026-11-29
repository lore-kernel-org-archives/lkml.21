Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795934391;
	b=tD51tDtArA4TMhg8f165oBqzWOy0dOwT7jtR2FDMjLKvvofF6ghL3K1bRBwHsHByZY06
	 eSfQs/iR6CE2FRa4jvpHGEljUAc0f9B2WB3W1vUaGoTqydBdetCEICEr5udXK4XjPbROL
	 D6BpamsI4ZsV3w8Gg+Oe+lXuOeB6jp51naMb27xanR1U1ybZi9aLxPVHGTMEZI80TvgH1
	 iq4qiTnpsYeC70IJ9vYYsupaC34gb7IjvLbcpdDGJbnGKs0FBrklBqL9NA3Sv/nz7aTPx
	 Z6cXwjMVJV9XkAzo4T8dZDjrQ3PH/G03H2cNiTF0Mixx2YhKcLd8CE57lCRtnFEzGqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
	b=LqYV/8TOeLp4ha3MyvdpCaewshy49IsSspSISfD7qG2cnfZ64GtmiItCxCDc5jMMxIaO
	 5MMCrjNOwIdyRELsVAovSNUCFTrRKJnTZpZUcCthyMj/kiGcgHW3OOEtVW1fdmOOIN8i7
	 Kt7097p+PCX0xNZjDfFp1e+71oIh+fjHxP5YNIAoJbDzUyX4yH+P042qzhSoZ+j73EBuQ
	 KHmeWKrKg6zUu196rXLXKvq3b10d90kJwCurMICOrOVc0ROx4/u1XY1oqqK2H/PE1Zs5h
	 JsKyBMxla/MKEEAmckTy0NTMUEQuG2EEC0Z6+AR2An6qzuMwtxMIvfxP7zVqKRyArfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucCUgZHh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AC5606A324
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56AC5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucCUgZHh
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b45386310so4495716eaf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795934390; cv=none;
        d=google.com; s=arc-20260327;
        b=FJEdyW2wEVEoqfTRKreh+CMk7PvWaa5TbwRg4Er4OzxbhF60ewqfG4Bq+KtRpokSbx
         rGqQh2h49hn1LuVyuocxLLoJve6dM9lW++vvhU6U9LSPZANdZZmPStB877Wyg+uYTvjl
         w6IdONeA3g+2Nlm+3PRLq4QjVt4PpT9NLF/b9chvCldWuQvmPeYmXYhCFBqH27xopG4F
         iKUADOGiRK/JxIQaWvOiOSLqeZF7wtMc2yZwZRKrwMP16ixt4N92ue7kfBEHkLYYdy0/
         D+VdyLc4pprJWxFNr0R5bBTWzFEBwJhepRiQp3smRfZ59VBCwgOfhXZ4/wcsoENhsbkf
         tPRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        fh=jBhSu4J3fuqkLtwHAMuzH/d1iEGeouXl9U0OSiTPVe8=;
        b=m83cq0JTWSa+tg3pIpgfdbuWBl7u3/SoWoZRsFf2dRh+JQhV/nhKGboMzG9Uf4Irq6
         JVKFjS13O97UaGC7UzcwvQCjbbCsw3xcm4WAtY7aFaO529IxtEqupZHSfQyvvfeXhlc0
         sIiOItyyedYln2JJXVC1v5leZ1PE35q6iyW8qAVsS31phBTB+qfn4TseNGL0O+8phbpg
         k+A+PwClL3+Ru7djn+HftTGQPeQ1MMgM4fcGV9tVvznsg7WVc7MY+Xvn+DdyK025p82i
         bUyjgFcAvZKMHj4K7hif0PAdqo7k1Xwc3WCfG6r3wIJobSUPLyVg+15/S6SgLvlirEdB
         lArg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934390; x=1796539190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        b=ucCUgZHhVkDNgHDiBK4NF6pQ4QlHIS1FS02Z0cuhAMJ81TO+qzwb9Q8IAGFyoNudvs
         HgjUqgCXJycHqp6XXge3ohc3Pkg7YMyFjug0H/5odDgqw4SD/uOImq31Rll9+B8TltkB
         iAnAa5WFgC0oWDgBsoDd6kiCwRg7IDVMV2Zr0huCcuSuz3FK6nx6b3JVcZwkKJETi9JJ
         WDS6b4yI5gpej18KqPqncJman4Zt6D9OeYumeFDOf9pOE1TN4kEYJO6EJ0d3K3Cn9V6a
         5TLu8r8HctdJfodDeJUkL87+/TkvWI8H7BjeBUgLP9Yjbw8z8ge8meREE01BZUDqlVQ7
         wctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934390; x=1796539190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPPlATwLj9qFxxPTr2592Ij1tryUz3gNfSOejGTb1j0=;
        b=RTTtewFJP0UhrAf7fDqLk5/AMvC+qyfRAtu0MpxAKo2IO7rjuNTpLSBmipE992PS9t
         jhHeeyeWDqM0A9LjjPGJoRKvXuyjehndy4Onq9ySbnTuf02CUGKDR/BRIn5C+io2pN93
         EptLNcrsmO+YuBW+/jz8hQaiBbxqw3wUIA82ahL55hDF84k1pSH2EszdG8W6caIxX+7J
         PYRKq+AynPAvcyoJ6qtYw8QsKfRDnsc0JeUK3pGwNoIRT/E7tU6KZR7D8sWM3ITDRF5U
         B8lF0Mil9vmMG9vaf6Enyg1uzrBaXr7oHbeARyXO3G+MohEPNnkhuJ75b2W/NsjSOHPa
         tQvg==
X-Forwarded-Encrypted: i=1; AL+hErEs7xCp+XRd4kzqcFe3rOHpqwcpMiFe8m7yuCh/G0q1x/dBMKgx+pVOubE1L/t+syNyXHUsqc5JBlLMCNU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZlGzWaPKh2R9FjE90q221RZZYPkPglQPdpqChcIB1cS+6o8or
	Wgulgw0GTubWIyNiM16ViUEqETXUZJyUM95A0lpH1KalpWMNQaB0j3sZWjLaecwoPn5bTPN+7JM
	ed55Pj/7BRL+B8LtB6AUUtE8G+XH6Ozk=
X-Gm-Gg: AZFdTZdeJBrxlWdQQMhciU7TTNkw9ue4nQXSGw4Iygk1VWqTFOEsyYRqGvvUxB78fkB
	wJhldu54Y+HpvT+OeF9s/5iGiZOGMCfiSslx7mZZ7y5y5jBib7NUiTqzrc6Kwy6udGTFkGNNNDU
	15pFL6YWu6dkpk8/bgww+seQhWHY/slbnTvKFL3N4CFnxYksV6L7qTdD0Ul0TypJ/RL3hz4JQpO
	z5F2eOiWyKnQsfjmmFzqmUtumG+/d6YAvVGUk3LKjhWvz7xDB5KEl3dqsTcBy1YOrfnDloSJ5sG
	FMeAllMSo4rD8qYBnXLcT2waFABpwvzpYFllWxnHQRQtKhHS7n1MuIB2DZnPxMCoFaei5uMEl6V
	rMOxu62DE0kfpr26Mo8nbPAyyARfsW1dZ+6F8aQ==
X-Received: by 2002:a05:6820:4185:b0:71a:fb4b:a990 with SMTP id
 006d021491bc7-71b395919c2mr21462582eaf.79.1795934390314; Sat, 28 Nov 2026
 22:39:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
In-Reply-To: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 12:09:38 +0530
X-Gm-Features: Aa3M54o0rRDRrWx3AHDaizIOfyHKpiD1YFZ-gvG2siEhrcSibJ4QQj74iUNWGEo
Message-ID: <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: gregkh@linuxfoundation.org
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
	dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
<himanshu.bakshi478@gmail.com> wrote:
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Reviewed-by: Dan Carpenter <error27@gmail.com>
> Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Hi Andy and Greg,

Just a gentle ping on this patch, It received Reviewed-by tags from
Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
wanted to check if anything else is needed from my side before it can
applied.

Thanks and Regards,
Himanshu Bakshi
