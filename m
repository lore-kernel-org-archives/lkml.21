Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908528;
	b=qNucJp1NyoQHJmYdBT0FSbNdj+B09yKTrDD0wsckMK3hNQqzEQk14/If1hPPJ0PU24lb
	 djWIyWhrg+6OsNfR/nezBbQLWJrdfZvX2QJr5WcwpUSrJ2fByZq/BvMRksJwWgrlGd/1r
	 O6prSJjw9JJG47k9KJpOnjHWz0AN0JskDfMA0HkDRaBhC2uQnWPFzGm8boKnD8RrroJjF
	 HLN377DLiP+RgK17DNNWNcfVc5/pC+mDkhdyrGAyQyIm5OaPL35w7PL3xUaQCHqfG+RRc
	 rZX2K3Y7YFzUv+slW0+eLFtOEeR5e8RLeHRD947PgtwJwp5jyLvVxUIrGqPun4gqzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
	b=pcJbUz3D/3R+K/7Bwh+3F9+IIoRXAuJzEjlEsI/UdncCZ6tEnGXY60ftNOtfsePVDurX
	 us/745pbznr2eAadj1ukdZlkT2w77kOTIzd7aR14tKyxsBEziEQaWiHmcz6NH6SvzX5qv
	 fyqHT8XUDAzcdPh0RJjx+msQhMyysyMhe9oXLuhWpliCHG1evOgDvnshrRoX0tV/8cR1u
	 57x7lQ8dgkTDkyhS/dDar+m2cXMhn3EGgO9cqEPoUb96oznbCHXUyk2gCrzjO/1srUHxE
	 skrDbL+oA2jpVUjLv9tNivNMKGWuN5ew1XI99acUPPaw1h6YnJVQA6c7+SKCRvbBqPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVyJhImy;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9082606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9082606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVyJhImy
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95270c9b52eso28086285a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797908527; x=1798513327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
        b=fVyJhImy8boMIQLkP3Leq/UiChmq25zdB+sC9y//lYMKA6uGdIWtR7AdmVprqQgyJP
         WiOk+sJOBbgeKkM8gsS+ei1rXTZDRRLDnOl/+LrSLHbwDdTuNa0GxdaF3Bzfwczt99vi
         aVbD2ACo9JwYHhR9OX2FSS5HU3XnigvZKjucHAI+SXSS3YffKfJmK9hpjG/GWMdhwAK7
         5JgGobOFUCL6ilwpYUMN+oXdL1A6D98CvMUPPhB/jxoLodCP+gmSc3/0CAA9Qqaew025
         S27RJOOzG4kjRI5cxDFDEDWIrsHjiWJWiWrXQJtqlCCMFU+OCoXjD9g6SwTzc8oY81uL
         qHBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908527; x=1798513327;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7+Tdj4yzaTtQhQyjYzgRIWTusiyuZmAGkPm+2xbalc=;
        b=HP6OicMnlubM+KzjGT5JohrhgOcCRd/fUFCmGVDZTElB0Hd9RUEVokY9P/4um43Pd+
         H02mG440OwctChniG1HLUStBctu80SHyBmlnmXfbYt7TeWrXQMFHhcs546SCgvD3+s8s
         76t0vceaEITwXikRsby8F5j+xbQuiVm009tpXrf86u0wrv8BU6jg9/Q/my+UWIyfqkKD
         iV1prTuL8bPi03iMtnnlwZnobRC0env20F8ErWIQOwge1/5QPc7797LYIvcsSzQC7j3c
         bCc7TWsRjwKC9G4XClvC5tI1VxZaYf1yWDyIbDb5kbKH++jOvkyeZZl3CxkhoG6XvnaK
         lE7A==
X-Forwarded-Encrypted: i=1; AL+hErH2oqlIk5J0DQpnn9okuQbV764iZ1lbdEXQTPc99PN0C216SZzFkEUn2wmnqGiRt6oFABjh3ry+bLddTlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXgbdUhL13kRTgK8PFS0sKOGkqJbwUXOj4tlOTkDIf+p30GwHx
	5j0ZHLUSdOlySBZ7cr7SN9kS8U6tN3OZdOROPui+q+5ZJMkfW4qhNC0w
X-Gm-Gg: AZFdTZcQN9Zyw1RGwk3JrlnI8LqZkBpGRrNnUBI9JbkVgPCDlzPKPl6zakwbJxRNeVq
	xoOKThdvewZBGTLryVjBucu1W83WS6rsi+Z6QIMnuYg9gON13JhF7F+VVJsdf8n2eA7q4ITRi2r
	7mjll+v+mVmL8KTrDMG5w5yfbi5joMEmVbAcKTnEznSbkZdf1/35RUh+rbe8sPdoXbZs7CnqnSU
	8AXNHf7P1QVxLkd9WvpRvSRrXkzki0IlZLrjbaKjb5sjS8GtKrZ86tzpzBNvpzvgm6jBa9dGptp
	HGSPTujcoBKDxNLjg6gQ97iqZuqW3PNOyNgrGa7dIZr2n93c2zbrNAmZ4DNwO3twZvxNgPkBZkV
	QMXuAIraBBiebMO9ScjyJkM+030JiCaGMvO5My5KxXod9DFjvOzNb1I5R8aAdpITlB51i8CdFfp
	8yX0mg2PGQfzr+SVHhw5cGx9ffhP7V9Kn11cucjwq35i3gT+JpXFSyKntFe1viTdrnByIGJfC9z
	nzGJYOO+jtEilmTXuKp2rYDAjEl6EwhUogzFmsXjAGSbgSyujC9U6qK1Qx0ggT6gQxOOzUya209
	N53NFvx1UYlOm/u4zvuZl+DgclyQ57mNwHfFRyx+xG8jrUcynPwlwYDyoDEBEWUc2F+JHUYpGY+
	avIHiYRsCBSdeOXD18Nv+cv20MD7+Q3Qoq6v1+Gi6KNH3+22C8kiVEc3AEPzxzM7xpqt6bb7Evw
	==
X-Received: by 2002:a05:620a:7301:20b0:94a:10ce:64b4 with SMTP id af79cd13be357-95627c1ed59mr77162885a.7.1797908526599;
        Mon, 21 Dec 2026 19:02:06 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92493a954bdsm29502016d6.23.2026.12.21.19.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 19:02:06 -0800 (PST)
Message-ID: <c76f866e-aae3-4e17-900b-528ae0cccf19@gmail.com>
Date: Mon, 21 Dec 2026 22:02:05 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and
 OLED)
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Dale Whinham <daleyo@gmail.com>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
 <20261207-sp11-5g-dt-v1-2-d42a76be08b5@gmail.com>
 <20261221-petite-icy-ibis-dd0e9e@quoll>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261221-petite-icy-ibis-dd0e9e@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 5:23 AM, Krzysztof Kozlowski wrote:
> On Mon, Dec 07, 2026 at 08:33:01PM -0500, Haipeng Lin wrote:
>> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
>> new file mode 100644
>> index 000000000000..dd34e7abf320
>> --- /dev/null
>> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
>> @@ -0,0 +1,13 @@
>> +// SPDX-License-Identifier: BSD-3-Clause
>> +/*
>> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
>> + */
>> +
>> +#include "x1e80100-microsoft-denali-oled.dts"
>> +#include "x1-microsoft-denali-5g.dtsi"
> 
> I don't think this is manageable - final DTS is consisting of completely
> three independent paths: SoC DTSI, Denali DTSI and now this Denali 5G
> DTSI. This should be still maximum two, especially that "Denali 5G" is
> not a separate component, which would justify mapping hardware to DTSI.
> 
> Best regards,
> Krzysztof

Thank you for your feedback. v2 drops the x1-microsoft-denali-5g.dtsi
and instead the modem regulator, pcie5 supplies, and pins are now
described in x1-microsoft-denali.dtsi with status = "disabled";
(for vreg_wwan explicitly in the denali dtsi, others inherited from SoC)
and only enable in the 5G board files.

Link to v2: 
https://lore.kernel.org/lkml/20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com

Best,
Haipeng
