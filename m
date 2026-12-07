Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796649485;
	b=dOCjb3mDvP+iO88z+LkDuaBOErHQttfbp8kr4bwHTlKVPX6OwAk/KVBv7Qih5dICwBhX
	 IKjG+UdqXfqGA6zFYhOH7agh05qR37fu23/hxgkC8wGfTVFc1oinAIN5PEkQgk1Xzyc/6
	 VrZ9/WvG7GIGCp4xpWR7Ma3KzwzMX7ox0v7oUWP5gOkPnYbEM35S3wp+Xn7hNsYj7VoYX
	 8PYNQ76JBVKvrKSnEzZ+jLnQpK9abIFL8CkHQiKPPkfLoIPZhaUhxhBsp0Pd5hariop26
	 0e2jzogBgyhrVcOPF1l17oiZAXjcbelnoruiAE5IR4XGtdoaLaUNwsRA2V9dkdwmypg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
	b=NEn49QAkgBROVkUQgIHfnovGVOb9ziv2srkjbjDBXAECtvX+aixifzoVMwDI6ThXtsTE
	 i1UcDNVe2kp179eRiL8YqGFXiMbTryVcC8BHQqgs9KUrUCFFPy9XQzJf/YTIr/NxMsrHc
	 WKWd/fHBTw6hQk88GiFBKuecG2X9z0evqc51bPqnkt0L/TeZ5+ijOt6HVlXJIT3jtp/NH
	 sNJsvjhlAK5pO6RV+5ZGj9Kz4Fq4mNud7kcpBGC7epdvlSwwU70FcPWkKHzWeO5/rs1VY
	 nN3kS0qm8LGV0I2d2cEipJ2ZdElCfLqgdRZGJ2vBRAKDjU140ka6kRKEVZcQd+FeoSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcLf6hrH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A674C606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A674C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcLf6hrH
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so12171111fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796649483; cv=none;
        d=google.com; s=arc-20260327;
        b=qRPhis3OM+eAY2jbF/A1Cpw5FtBqS86IKELQ7M2KbKrmn/RRIjQioYvwu3k9QWMnVH
         ZWEFs8modaybKJ+PQpAqyGoOZ82fcoI+EDO50OIQiI5kh0ZkwZfXyAYE7UW03DIF86Zv
         EkfQW4+qf/7JQumeSHVT7+SZncmk4dtGWJomFStJLJ18TOLBtPH0pursAKNPnttEmaWS
         +53SYpTiKRQ0pcE5qeY4L2yJ3s8lAr3zd86bFkF5D/K4gdrQPmW68w8I1XJ/BiybzroD
         ciWAnMaPfPkKYJDlElnIwpqeDrEwofG2JpJN0X18dODOjQje6jesKiQ3YvPAwmeXc3FB
         baHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        fh=F46dvprn9ITHHMG6I1J3bBTCdTsEA01AjXeSE/rgmlY=;
        b=GU+57k4hfNot8I19ZEmQdPVMwH1bzAqMPFnVtJkhlvwINtR71c9r4NNgEtXGzLXOcT
         wdIOE3ExQFVdnhHg82WmnwHxLiz3BA5vlghl8W8UJ7Ph0dPBjNDQl1jW4S57tBSgQuqY
         4gq9enU9BUmv8KMI6Q5sY0rDVfB4qaemcw8AAfg5KJwzWH5A9/dn+vrOWli3dRGIndrE
         DPWniRyxtubfHsO2rq3n5gCRZ6TNy+M1mlxJBV2bRgkPuzSHs0v210w2eFoXHOakRpPm
         ZK5TLrWEbds+4b/AG4c2AeYkYGeAE4t16BqCSdMQHMXC7axBZY+HitEA0n1SIzp+D+Lj
         frgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649483; x=1797254283; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        b=qcLf6hrHCUpRSCIcU0Z+7umlJlj4nQCaANbVcrisAEdy4cPHTo0XIoBd7agCSdUbQ5
         YyAKt0MvoFeAhaw7uo6yu5c1UT/qmR/yHi7F7rrZb1lESAmLGO/BXuDuUHvYtn5dlWrI
         YXnFp60IS6N0NiaCFNh3C1NDpysHvYUODq8lCeZe8T9quoXW3G1aqKQ9WtBxvQIWfKxe
         PqgFsa2qAGS3y2iOT2cFnRT5TP5sRwMVj0QDhb9vuXueRsNcZt9tv6zn4NoWPlZo6rK4
         ucGvH9qLgbs6Gs+AgXp5rdcuzt6pa/S4D/kZzDvOvVYx+jffU/v/nqKaoD5d4jCAq/Zf
         vNqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649483; x=1797254283;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=577m6ceOUGhW8KoDEDK9TULlRXPoqrLA8z+NqxRfrb4=;
        b=A9xCqlyYqzOhfv9B3+oj7fR9FMYXn8lHV/4VMuKOBIq89w7m1pupsxAIyV+3UoJpmg
         fVhEUXRpAcwpa1Y82v80fEw34ezMD6ontHwRJKOC73DaT3sNOCNb2fGYMgcgfsIBdImp
         OJUy5QLoz0Nlw7O++9GZeifdd2moYP9hWaB6rDA8bhkeeWFBGAahwjidhl/zuJ+tLdPm
         CB2kCYTwEFUKpPFaFfkFVj1QTdVcdjYvp01K/IAdL7RgzjgN+NjLDS1Ncwwq1PhKA/3X
         nsE043kXzE6XS4BRJIlH8Up0XNeUOcaT0km4R/uvrZbp68bsRg7EyHKGDEl/KO5HOIsA
         ESvw==
X-Forwarded-Encrypted: i=1; AL+hErEnetKtkfyNdBNwdN3UCyxOFUJWaCEcuIALio5SdbLyNIMdAAwnG17QnDLK9kmDsm9+PELix/5M1XdmMAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ08/6m9uTACM49Imu9TuHjrKq6hiRJ2IlsAGzISLGgobOtyJM
	+tSVvuCUJSCXnDKU9jQ643V8B8bW58eU0D5uHI5onX6U8z/cKrVKB7ejSd06z0qoNGjIjo0txqF
	/XWZOq2oNMm5xgAL8/ralMqV6PYaG3kk=
X-Gm-Gg: AZFdTZfr18fOHTPCVENuoFoMNiyysTIi7DbU4fP1hI2bg6GjWR6OIUrZoH0+shvAff7
	s+0I++NnxNkt2GjOEBLBkaajRMACqOAfPXRYDB0WJLVaB0ZaLlO12DHLh8yKzxkytNMBjEBbSyN
	n9ffoIjU+WTjEoo2m/iXRQhIQwIh/aFs0m+xBbtcmPKnD5G1EFEsQQnBH1KPtmr1vDe9uk062SL
	vGQeZdn9uPJjtuz89ykslSrsrGbrUsmuBuKCbhNebtZ1nZs7InG5BUUGzhDQjtd5xIGgufaM/ZX
	FD5NEpHLSPCLdNjWNV5Gv6o15SCLr2t0iBEzvFsWJiPjjXwotsxlz1ixsTKsW4gTMQNI+W0P5t1
	ub2BoMpKz2GgmkSOdHk2ishAFORwwAwNSs3alYEubKosta+xEDGP/cjpWkV2pIlgglV8puV0ng/
	6VPM9xGsJNzjps0CN1
X-Received: by 2002:a2e:8a9c:0:b0:3a6:7094:b41d with SMTP id
 38308e7fff4ca-3b0043faae2mr20834451fa.10.1796649482830; Mon, 07 Dec 2026
 05:18:02 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 7 Dec 2026 05:18:02 -0800
In-Reply-To: <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
References: <20261206-sc8180x-dts-ipa-v4-0-ec706490b5bc@gmail.com>
 <20261206-sc8180x-dts-ipa-v4-3-ec706490b5bc@gmail.com> <e3d4b816-dfea-454e-bcc5-171b63ddd216@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 7 Dec 2026 05:18:02 -0800
X-Gm-Features: Aa3M54qp2X4EfqURZKsflYk2Cev0-H-CMdCSx_7uzzTJYO1yeOh2tg8BYSTeN9A
Message-ID: <CAPcTEm_V2yxfi=0wtzpa2M8KkiAGxEJpC57rSvf1LrfKsmH7iw@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robertijtsma@gmail.com, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alex Elder <elder@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 01:26:53PM +0100, Konrad Dybcio wrote:
> > Delete ipa_fw_mem and the IPA memory-region property on sc8180x-primus,
> > which does not enable IPA and maps adsp_mem across 0x96e00000..0x98a00000
> > (matching the existing gpu_mem deletion).
>
> Why though?
>
> In parallel, I found that the GPU mem region should be the same too
> (i.e. undeleted)

Only because sc8180x-primus.dts currently defines adsp_mem as
<0x0 0x96e00000 0x0 0x1c00000> (0x96e00000..0x98a00000), which overlaps
0x98700000 (ipa_fw_mem) as well as 0x98715000 (gpu_mem).

Would you prefer that I mark ipa_fw_mem status = "disabled" by default in
sc8180x.dtsi (so boards enabling &ipa also enable &ipa_fw_mem, leaving
sc8180x-primus.dts untouched), or simply drop the sc8180x-primus.dts hunk
in v5 if primus's adsp_mem size is being fixed alongside gpu_mem?

Best regards,
Robert
