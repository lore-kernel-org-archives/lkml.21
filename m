Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247515;
	b=RpRA9u7EQU5PilztZRXTqGaEY2T3cX+hAki/UEgHQbnkhONSRHA98pJ7dz42ZZDlm5HG
	 B9JWVxwPrho8oibrQGwoVLX3YP+GqDhW1nRujVXiP3q/Vamh4Z8szMSiO5thS6veIf9ID
	 JH3lAvbABOdSb9l5uuzQt0qii6jvvbnLt3bIi986ii7l9GzFpeke7yFnap66YyXn67JRu
	 nAYrwhTnRj7R1wrxuP+ELjxO1GjsWHhLVLbyt5vz+ntvT25qEp5hoivFyWPsA1RqOhhp/
	 oBOS30QS1e2tDIGzZYsj4kYdDI8cc5qpsLh/VjrYm2vEB3GVBnwoPw08e8kzR6UvsNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
	b=y7K1Ogx47XW3Y9Ju2U0U+Z4znAkhEZDogqRZjDY7feUgOJDDMUqG1HA1Lg4vnEp9bKPI
	 8SLn7aI7jUkSDYulh8B5GbaXbM/cnAB4ChV30vLX4G3PtLcbwb3JjyDuXCDwQVNNOIOx4
	 yW2MXorO/xL+VqUcI7iGQHjZcTqi3zdcSL6pWkM0KQJOOijvlNeI+CABpgEnrmteR3vKg
	 kdMWCMdjS/7DxZCypWU9mQQGaXxrA9ld3s6jmFgI822TidaQUfmNaRn7jwcUfzmRZD4Iu
	 8E/4XxaPB03Y8FZM4RURxib+rZRScb556rAmzxFdQRKh2CTfvAORuP8DoFqC+meMLLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPv3ZJCQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF92606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF92606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPv3ZJCQ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f06ff94acfso15778125ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:25:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247514; cv=none;
        d=google.com; s=arc-20260327;
        b=e8y0LB29WqiOy33IH7l0GZamPCdxz5anXm8N7o7nK6vidD6kSqO4BkpMv8vV1A1TYz
         FdODJ/9pUbb+e7wOTnt9C9JEvSH49UAsCx9NFfdpt3Jp+UB/EjCrKnb285lrUr03/ERF
         Apgo9Md4IOMBpWZA0CV8oNCiRfLqhNCOqL0pOaTbp5SuLcHu2z7ZFA15e/IQDkC20nHd
         4aYb1/38L88zIbyc2tfuOM02jxSxdIGNZn5h23BD5eASZSwzsC+Zm1NnTKNpCkA5GPwj
         mnNAsVfF1awQwOuiQV75sq7DIr43PDlzZY1T+pUjChCY6wKn8IfjjIgLAB0wcsIg++rR
         tADQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        fh=8TdbeloNippSQMmVg9/jyyiiC4nC2ut66IWN/QfmM7Y=;
        b=OgRhirhF9Dd0OxGPglXKJRRl5bXZY2IFY4mBzZw0haGGDoWSr8/bWrwpIYjpnoJuE2
         GLb2Hr2gH4Pi9y5HHqu3XY5o8zJpuVomHTh08GIw4E5ip+PifX8XkuudDZLzS9XDPdYo
         p0S+U8+2p4hr3DkCx2X725RO+3IYN6i14/UxqRShEblLeegvz+k+i6Q81v1TkLT1tY+S
         7pPXlc3P2aUngdUc7CHdRaki0yIpbrlJY/uHOtM6P6z2G0dHAo4MrSF2gPQkaDwmfGKt
         dekBiZg7xp7CI90asGMTkObqtSGwqM9KbmAXVTZGFGjsvy3SeKgqKf6zVBUZ6fwrL98W
         Gv5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247514; x=1797852314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=QPv3ZJCQiBRflBvqGpgj5GqWC8LF7nnJ8EPJ0g3ubkQM8ePh0hOc9WoRObYR5x6zIh
         2dVqTgvfgVgSMDDL1aFXnkAzM7mO6A5G1QZNSiwRUfqqgIvnGEQjwseSaqK4H5PT2nNY
         3UBR3Wa6rK5/sLaLpn0+5IIENqnLCb34GRpEbeQsVOLjOLqdQKEOB/5rRxQ3ReoSnvAL
         UeZ2F1IDn63daerTomD8ajCvLfQrQCNVVY6sx7hN8B4viO+mZKIRm8GdVjRijnlokKF8
         /XCllb3EmhzL2Ftaov9IyYIM4qSlR8juIbBKfLrPjcblodF1Vmuy83C7XdMkpjAQXqR3
         vr+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247514; x=1797852314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=EGCJ3AFOjPsZT34FnjbTJBzfiUDiTCWz2+XT+4M5Elu+k7ytmM8JTG/qaUl44/cspk
         gUyp/MygwqupE7Kc1eCqEh7Dn1OJNKEG/UaeiJGI9Iq0yAssb85qjGNoGbqUruJ82pg7
         0IceNsO1ha9WMcOO6yALb8syl8NW9BUqDaIXap/6pJLS9/hT8sNBm37MiTagMfjSQw+n
         hvETNJ2ci0Cx21by0fhli0CLkKm9oWdh6iNyjBoJpB1toLnnmhKV53OQeGI7+LNV6ykn
         twvGrJma1ZOyLA1xyQ9jiNMzzq80hEbTBhedxT10NUciAXGtA8aehgt7sQapQfj672Ex
         ivHA==
X-Forwarded-Encrypted: i=1; AL+hErFAcDb4wXVJ+FiVz4N81TyjjG1WPg5V/C9RFlODTbwWjKGoaezE9kb5MC/DewFkkcxRC3nCr+QX3h0lijY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLspFaGL/1XyV6QDTj0kMsM4PhPfgSlZoZrgMhG03S+hlX0EFN
	o5ClShbcLTO7HveqYSp9dE2p4L5UPly54AIubjjWPw18VMm0ZKOnLH9j9aXE21oETM+hMLrb+Nh
	aIWTVrI4ev4g1y0G5BrANdC6xzpA9sMg=
X-Gm-Gg: AZFdTZdkWDgKQyb5yS+1cEWjGZpNFhTHGKHzoTZpdr3yh54OfY7rHFqIrd6UgsFBoBa
	dB/r2NIpoet4IUDpQ++SAz78GT0sKC5yHgwM3Mkq4a8UNF1ZjotqdthdpWHawd7Vj9SJokIz7kb
	c0lsNlFNgSNTVNWKkf2EagXJnIXxoMIiajo6EfpEJtwHM4wqu6xgPW2K1lySedwtO9Ra7L7a04U
	0EYCKpLpAQ4+/1ra3uFrchNpFMpNTlBC9r4b6grsEpJKj944LtvBjl2OyDc6svibNMYwCydzetE
	SkE0dfPFg21R2ZirFDwGEc2P/Gtru/ZcXQ798PYLjJH5mr1L4r0iTKxZ/3LCgKM54HP/x7KC3gW
	9bfyqvWuTD4E6aTcXKPUsVhqx25gJv3bkNv4J5XJtly6aaHA5s212mt7xpq+Fn4TGaGok+L6rMB
	QN7K0MPLZ7X108
X-Received: by 2002:a17:902:ce8c:b0:2f1:950d:f7ef with SMTP id
 d9443c01a7336-2f49f53cb42mr49620815ad.34.1797247514395; Mon, 14 Dec 2026
 03:25:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <20261210182619.377618-3-pmazzini@gmail.com>
 <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
In-Reply-To: <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 14 Dec 2026 11:25:07 +0000
X-Gm-Features: Aa3M54rqMHittXI4yqsGSM592jWvU50Unfhd5UfQFjJz1HnJEj1R-UI9LkKsGII
Message-ID: <CAAxh=jtci-wmVAiQy7dLV_FHGYvwvOW2hfgQU4nxW0c5ngV9Fg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Andre Przywara <andre.przywara@arm.com>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On 14/12/2026 09:41, Krzysztof Kozlowski wrote:
> And how does driver going to behave with older DTB?

DTBs from v6.16 to v7.1 have 10 interrupts (PB to PK) and work again.
DTBs from v7.2 and v7.3 have 11 (PA to PK) and break.
Their PA interrupt was added to work around the off-by-one numbering
this series fixes.

> I see no driver patch (#1) so impossible to say.

Sorry, you were not on Cc for it: "pinctrl: sunxi: dt: number the IRQ
banks from the first one that has IRQs",
<20261210182619.377618-2-pmazzini@gmail.com>.

> Please start using b4 to send patches correctly

Will do.
