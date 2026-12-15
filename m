Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797332721;
	b=HJGHqUCsJkcUa1Er1mWPSeNVrSzFtHm56GU+4CjU9RWbnvtbm8CBV+9dZph1NOrmFIZO
	 xe6vZR7yf0q04Y6vsiku7+WOGya5x2RexwzR8YxDMT+l4z1B+ajQut/5bSmVb7Uw8vCWO
	 8T2b9+SmQ68x+/O/sBrW8FBwUgw2TTgbjc+ptAvgloDvqU352HkY0iPJ5x7glOglNZ1rt
	 HTt67FlFXRh9xOSFdS/ZcIzFjTPykAnKcWEQ5i32LGWCFqyhi4agznOMjoHWlrW8KwQHX
	 S4I9FBBep6vE/330HmWDXeFGUTTkZFAP6t2xY3ZljvM3Oddf2p2IEi6hPfPxHR43nYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
	b=onzJY/afdBIchn0RgjsI5KF13AlmMxI9+0qTUJMG+jdx/vvol31Ht3AvYM2LVD/V6aD6
	 +f9FGbnGkYiKGIoFIWOi55cwPeVpv/o3oLLAMdgkWTsZpOIZ5CAG7ireI0u7L+NRWSxgQ
	 J8f1C+bOMzJH08Qj630DV+2XX5TGbBB/lZ33suO7WKGcN+ixPfO/595T5HhDX47oQDDCn
	 AxqYDywf4Le2qCfuqBLMjNSQoKJSkpcVyEKNmm6ISo2xzDzM9KnlopnemXOOlFYl6CSQk
	 NLssZDGuRRvseZgKVGO7rkg8rXxZfLfHgSSuNktZm2NW161QJDba28BxgAf7aMihvfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IgV7nCcs;
	arc=fail smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3104606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3104606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IgV7nCcs
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f052ae3c86so3368975ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332720; cv=none;
        d=google.com; s=arc-20260327;
        b=CYGgjv9ROrV99rNxw9XVCs0xF7dqC8AXP0pfkyl2HZQp2gv5bXEzOUP6ngOGAawx08
         grK2PbCvsOFVc0gYlkbtHe6OfGcCnXm5nlDtld638idUp//CHituMUEVhbp1MNgo6SU8
         gpc7ip5gW35wI931ebZWTMW3aSN53ppQPMbwgH56kZXgZvuzDTXCvroJguQTls48xeHK
         N2sYEuRmgsqz81vBLFtTNXiEgABofP54Pz6zoDDkWJVxNTejIxZrn97ksJXXvf5exahp
         r7KJ/yuPgBPQ7rITCXhXQtzlI9twstvhXn85Zr7PK/HEFvRbKdvanlFMbiEQ6Kiig0QS
         3uDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        fh=jV7yPjU3ZOBKuP68VpFbybeIT8bZ4o7SNj2MCjRaxpU=;
        b=ncbmagvfpc3J8HZ/qRUzP1HeDkpIpnJVdbWPJv2+xqut2J2kZquwrSsqOmzOvrE0Fi
         9RKlg9BtFDFUOOK6fwM8be2iQ+ZlZ6++LZyRMJYv7JQgplw5SBCnfLjJB60W7tfqnsOE
         LMtjE7IS4H/tQywfDrxQS5oiCwhnXMowu/Os0EPSIKNqahAvV2H+SQTD002jbY3BlDSn
         8s5mBzhAcwEvl/x+1cKoJzi+031/+6Ke5+Yu0EC6RYG8EU1sxAyPou4E/4e6sAARw277
         voJsPa33ZYFRKLyrtUhRCYH2ppfxeJV+5Q8aRliWPIlVHuvrASkDnTppikbV9NfvQYeD
         V0iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332720; x=1797937520; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=IgV7nCcsE3iSi8DxkQG5RSpS09jSy05xnJEZqcuTCTdK8Bf2T8G8UUs71xxw123aUz
         FxPIlWm+S2lq4dMidHanxiaW9wELuEjRVf3tKVj4QoA6QL0WI/q1w0w/3WgS2q9g8gj7
         kEeYF8EHMrLi3Sr4/qrk54N82litINjek3GUnC4hatOpkUZnjyXP4+pHN1q2fT9MT6wB
         k127Sh823nuvl0oIT4Od1nkECRK0ubxQYVnrlwmYf8ic8vE7rQaarVwYYMIwK7eKJPOt
         /csqp+QSsL/7lHmFV60RAEZXtSgsEjvYlZuWYStlX8Q7jIl/oxkQU+4TS6YlSegh2yXx
         Pp3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332720; x=1797937520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=as4+/qGA6UB35gDfV0UVnm6PD8/1ffj1yehET3BQHTNCduronM5hIWsaJ5MzgqHLx7
         bVY3YRj5wZ4HAnu8Duz7HUc0M7VZbmLWwZKy4h1MA+Dl4bpVCTFdCQwVSQtMIDN+hDCS
         lJscYHLvAzJ03HvmlwftcWZb9zjW2LMHoLsoUrG0wkH5QJH2VJqTSjAD6HA1RFhEbXyi
         pQ9CRuiu3acaYyHtl6L3Ud4+H5zYaNgQatIJd9s+NZnojlags2rMgkXzpjuLrNpzRVft
         XzIPUMkOHY/5qIXQGCfI5BbgJmLkbC8YbNmCY52HDzF99PgFypAYvoUx5wUKtyslWvq1
         +3oQ==
X-Forwarded-Encrypted: i=1; AL+hErGgQ1Fpj7k1+KyH+9nKQxvyhiaQzVpJ3AZQldYdQAf5nXW9dYa8b6dCWcWewY9eBr3Vn1xbxoX7wP5D9Tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfHTW31WgksPMQEv+cXolPrk7LDYBJnDqSIjYozdSANtrsRi3E
	xQp6vvVuZI6LuRN7xX/1ksqaUj/CMFdJCPTJkAjPszn/vxuU3xLICHqwZIr5zY+/H51bt2ulqZ8
	h/JrdVBX160e2xVgeQMpBfopTVR3xg51sXbZlFOit7Q==
X-Gm-Gg: AZFdTZeaefosMQAhp6oGlg6sacXEHKtHuQShqTC3awejqUTtjhl44mdP+ssKWWrxqgS
	xW7/TyPa8oVcTZbgAya+45yOYE64Jv06yHYcZKMYRWCv+kVwOQbEp/527F7ymu2fetSDi6BXYDz
	Xv6W+HuEuAgDn/V+BJb6qzskK9UssNIJS29OHh1UD7FUl6sTbcBB1CaDfyMEyPqQLk+bjO0dt3R
	lJPLIVJiIqvOPKTq68xlT5HqovbynDfRqLcz+R5HIksEkJkFAw4q0yv1gCsOkVg22lwx0qZKIvI
	zM8+WVjovE6WbsCTDU2IPJOIkZx7RLNT1+KPXA1pdUvH/WQlpa3Z3NMJdrtbMzSzDliRjnhpm25
	aDnv+pZNgACjM0M10wplUppiEWTQnXrtECq3Q0AG2uVvtZNTGuBsANQYa
X-Received: by 2002:a17:902:da86:b0:2e2:d09f:d770 with SMTP id
 d9443c01a7336-2f4a92cf467mr82361575ad.26.1797332720264; Tue, 15 Dec 2026
 03:05:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com> <87pkvlovl5.ffs@fw13>
In-Reply-To: <87pkvlovl5.ffs@fw13>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Tue, 15 Dec 2026 12:05:09 +0100
X-Gm-Features: Aa3M54qx6g0D-TiSEE50J3VGtW9JhUz_0kk3h1FVu5-svJNqwBhSUZhmILWrkvU
Message-ID: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Thomas,

On Tue, Dec 01 2026 at 16:43, Thomas Gleixner wrote:
> On Tue, Nov 17 2026 at 17:31, Alexandre Mergnat wrote:
>> +config MTK_SMMU_WP
[...]
> Please put this next to the existing MTK entry.

Done for v2.

>> +static const struct irq_chip mtk_smmu_wp_chip = {
>> +    .name           = "mtk-smmu-wp",
>> +    .irq_ack        = mtk_smmu_wp_irq_ack,
>> +};
>
> How are interrupts in this domain masked?

They are not. The wrapper has no known mask or enable register: the
interrupt handler of the MediaTek downstream driver only uses the
status, ack and ack counter registers.

The sources are latched edges, so the driver relies on handle_edge_irq():
a source firing while disabled is acked and marked pending, then resent
on enable. I do not see another way to handle it, but I am open to
any suggestion.

>> +    chained_irq_enter(chip, desc);
>
>       guard_chained_irq()

Done for v2.

Thanks,
Alexandre
