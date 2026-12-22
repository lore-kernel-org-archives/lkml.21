Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932322;
	b=umyR+Fn/18FZJYu/xh90UoNnEJ6cftMKqOQaqAfEoyXcAEiU/RathrMPeyxItSWUyMEe
	 T+SUo71AyiJ5gSRNQY4XBUb0M715/JJnOl42bxQqz+yApbgt2lSagVgWYE89cu3ChJfOU
	 eptxSZcJfPbN2cRNQwkhKc7vssDxE0zS43IqloiurFUS8csu1Mpa0NUeaEuk7briFR1aa
	 Tnx9CTnW0Yylqk/PnHEhSHU6e+1ziYwJi2EpKpQfInrgkJUMJjVAL+SykHztD47XS0zEJ
	 KV4UDkUzJ7LPCBOa5KC9xeIUPKo+WWgK4h4iaSDCrk89SyACfnA7rQOxkOPoGY+HuNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932322;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=mYT+h+MsSnshLdEmQs1RiF0XrStYzUfB7RxBg5vrXg0=;
	b=NdrmSSQKEYKE6RQDiQmyCn73b5U/QJwh8ZoNEt/kWi5wocm9yBFFlQRncM319hfswFBj
	 iBhuFZ40V7IgUlDKaHfUwNvGT2jhpFM+Lb4+AYMULN5LRv7+FyhRFKvjqvo4SVfISjrtu
	 Nwl8Qhf9u+x6im2iB4oc4ZwiLN2oHzkQHjydOyxjmxV5iPhUmv62Y9tIkG5SgkCSxo03u
	 oY9AK/lEPO+wByTJeIPqrFYPv8PEXrKrUgGSeMZ8OvsRL+baG7KN9uq4Y3B8m4AEt05Ah
	 UXKYUU2aF6mmnfx/lrTzXly+0F7DhV/C4vpyVdAmsZrnoAzluPE4Lq9EmK7Oz83H4Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F704606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F704606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7dd7535c137so153589137.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:38:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932320; x=1798537120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mYT+h+MsSnshLdEmQs1RiF0XrStYzUfB7RxBg5vrXg0=;
        b=oiwlYQdPh/B0AMnjhq5MB2LNXBxHjLMmjMlrNWbhDcE7Fr8KMSpUYf6mKZ05VxtsHk
         oYAFCDYVB3QpdMlutU+8y7XOsF0FsaGeV8FHKYkhO82rZ+i0+BtTgRkB+CcDEic7X8WY
         e+K53AkW3oheAMWbOqm6tlsgpd0TfIWUwOdn/Hz99F4Ib4rlM3lc/J829Ny3kMjHm4QY
         bpo5OkgF4/IT0nVu5A10oR99KK/Ol93pDHKBkUN2ARj6WthdXijyxYU/TnFoB+pQ+VWU
         Kh2xhpPmG7CsbolCZqAF9ku9JhK4jk04TWFp5DEnKyd98TiPGBvPpICiuxcoFIBI3Ltj
         6oZQ==
X-Forwarded-Encrypted: i=1; AL+hErGwMicqJjSX8zdgaT4Tiqa/kGwk61UMGw2JiYbMlC+M6XbcpbwePUe5XI72SksTAr+m3y7mq7qoOPhU8Q0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnrPBttpBVqcQ47xR0+HgHsuxNm0xM1Z7SwXmCvG2KDKhN+aEL
	dVeaZETKvFpKTgVi0wkK0utBeybpRiVSm4iqINuSBLlPOXcaoQj4xL0AQuiDOqkd
X-Gm-Gg: AZFdTZdk2GjnadH0wUgedFFUQ/PKqgF4EYSZqWH5Ifcp85eEFDTKQzEBc61feafE2xm
	eA0JmNN5e/s7w9lC6Z6Pn5uMyZQl9lW8oQjg+gH84p824TgJPp0JDHFEc89HDBGfKhM25a3m4Af
	+4wx2WkrwOrRhim/j5E71rvQCQYOo7taOLkrSST0lhJcOtgvKAazrY0P0hL1Gh8fSRMcuJgmrHd
	mm5foNWX+3fFYDRvYndrSF9G/d9nVAmCs1aSfuUxyf2/MgWI6Au3WGxEGe/xGeuSygOwfccfOn5
	Ip3IgvezjyzffptpmRttrs5fMRZ+3r0GshQ+R4CuLwbtgSSULPEuNJHHSQyUUsApzAfWSNVrxaA
	57ixG9gjIw1jJ0JMZzkDbn8OWxhv6Qu/lK40PGELepDS4qre+MXgsR1GoET5YlgyS9+7WWc4HOd
	/iMhkFcGzHF33MG1LXYhP7zDZmld4QFYhNdECMNUulG4C0E6ZH6y7lSbi05cJs+y4cJhI3lwikI
	rUmDueSf8i/zUO+avrDFgCuY+H6tYXzhk2ipY5TvJhBdtmsbP8KrRHPYBmjhh/EjkeHV2TqPiNV
	keMLCpKYL4kq5+vqDdNN/ISlg843Wx5UGmmtBwhIQyzeQ9+7zFeEP2QjRHZovIsUV/E4x84pqcD
	vWyANfg71RcT8nuMU/gmSk+d3GqgAyrt19Q==
X-Received: by 2002:a05:6102:6444:b0:7dd:bf1b:c970 with SMTP id ada2fe7eead31-7ddc006ed7fmr329795137.35.1797932320438;
        Tue, 22 Dec 2026 01:38:40 -0800 (PST)
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com. [209.85.217.50])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm2266832241.6.2026.12.22.01.38.38
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:38:38 -0800 (PST)
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-77bf892b496so144792137.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:38:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF5Drqdq0bS2ly8Y1HpNcvq9QLGfRlv311RSo+wn7nBqfcdlztU/kBlcsPWrQHrNUp3+fzCMiOgb/lYjLk=@vger.kernel.org
X-Received: by 2002:a05:6102:3f0c:b0:7cc:a3a4:2a04 with SMTP id
 ada2fe7eead31-7ddbfe5c9f8mr355529137.3.1797932318230; Tue, 22 Dec 2026
 01:38:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <axbi8Z2liwL0t9Y9@sirena.org.uk>
In-Reply-To: <axbi8Z2liwL0t9Y9@sirena.org.uk>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 10:38:26 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW=PdC1MvoOLUFueMqYg8Ut23ksaLwO79b7P8C0YhfYRw@mail.gmail.com>
X-Gm-Features: Aa3M54qMMmS8kLuF-ukBXQROSjAtq2Zd3-p0Mq4kEHJTtiVyl_Arzd1S-mQrIW4
Message-ID: <CAMuHMdW=PdC1MvoOLUFueMqYg8Ut23ksaLwO79b7P8C0YhfYRw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the usb tree with the qcom tree
To: Mark Brown <broonie@kernel.org>, arm-soc <soc@kernel.org>
Cc: Greg KH <greg@kroah.com>, Andy Gross <agross@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Elson Serrao <elson.serrao@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Mark, soc,

Thanks for your resolution!

On Mon, 7 Dec 2026 at 17:48, Mark Brown <broonie@kernel.org> wrote:
> Today's linux-next merge of the usb tree got a conflict in:
>
>   Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
>
> between commits:
>
>   931e632655ccd ("dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing")
>   b990e0cc9a29d ("dt-bindings: soc: qcom: eud: add the QCM2290 EUD")

Actually the above two commits conflicted semantically, too, as both
commits added an "allOf:"-section.

> from the qcom tree and commit:
>
>   7db55c8bd5424 ("dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing")
>
> from the usb tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> @@@ -145,19 -133,6 +145,18 @@@ allOf
>         properties:
>           ports: false
>
> - allOf:
    ^^^^^^
This indeed has to be removed.
The duplicate is still present in the qcom tree and in soc/for-next.

>  +  - if:
>  +      properties:
>  +        compatible:
>  +          contains:
>  +            const: qcom,qcm2290-eud
>  +    then:
>  +      required:
>  +        - qcom,tcsr-reg
>  +    else:
>  +      properties:
>  +        qcom,tcsr-reg: false
>  +
>   additionalProperties: false
>
>   examples:

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
