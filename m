Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796558813;
	b=NqfMEt8KDgv/Jh5S+o9elyNUxo2N16cV3I8qBOjgr013aDv3fm8RyccqhURpyl1yFs1h
	 EqnV5zdQKgMJhI+zSScWK6s0DzKfljlL2bN/SOo+Pmc1DyG6WmSgiT1Gs61WZ0vAxYxmo
	 5tlMx9ckxvqnhtNTcGVVrNWizyGapauXO+uQsb/pp3ecyMlCs1Z81prbdvjjp5NMhzioR
	 SRrxO3xeyu52lA42wWL9kQTmlgoD0IjjARIhQ19Wv/Jcc5HcskBDQum4DJbeqatEPPK7k
	 920RxYKrfikgT3nJi8sD1y0dFNQAetcXwyp1q9rRWW1SaMr116VfWI+NoIpfoDAh3Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
	b=cEsKQxZmJmDkvCsCO02cTXnC6EDEuVldZlKBN+jGTHsPv20hlyX9W4vwRgPCOrlrOOWS
	 pXu4xw/q51pCVw4HiyQSzXpAQpEc71yFp5I3pbw96F9LRcGLiNVVYV5ePFVrPrm2xyF7y
	 qKGpxrvpV26yz0nQsrvWVNNPuQKfnSHPolwCJFcjGEMS1eNnYK05Hq9yldbnIkqOh+Y4x
	 d7O719/NgrJMq6DCb5l9Z5aZfJjSOMoJuFPeVcoFwlwz7JqpJqnax/PaKBDCiMuK/vMsk
	 oiI9DQ3xNNYATLqpudZZ0kXvO/PyHwyeLIBAhLjT/YDKWmcAFXCIzvLX+hpN5+Rvgrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6He+SWL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F222606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F222606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6He+SWL
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db6d4054eso2234067d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796558812; cv=none;
        d=google.com; s=arc-20260327;
        b=lTuLpgMHF1kvk7NYp4xeSY83N1oQtotgwG9jSqSs5ZDTlW+oTEGnsQdyXIXBDEjNKn
         t8gprp0CQpNIqCni9EykjGscMs8YyoEy8QsQiyDiP9jBdszzJwOptKDG0UzNUC2ju8p7
         +76J/jIA5NEK7euKALrfqPgVnxv8vVr6IqeXRsbJvXkrvwLJjpzk+6i68TdJqbuM9VN0
         UnAO9wSu4ycppmIVQieQQnEDGbCHP++p6xDYD2PBZvYrwdHAAerlvKP8M8zrotTBi1sH
         HGYseUAysufxdRUYjax8F8CjbDqntr9ZzFA5iKbaFZOpzq0NuHq2DbVoAEkFwrzN7Ci8
         mJFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
        fh=QHl/G6yr0cibpYg2wErnn8L0h2nHCrNlbjVolh6tVb4=;
        b=iq8wsgoj7zVZulNp95Av6l6wEdgt028mJAdRG6RwucFIkEhTMd3OxAYlEj8UGRZfvg
         ess8lqd5gggzx25XV7bOKHvm4sNo8wXpJOA94ec6VmxuVa74etFIkAIJwliJXxwcZxr/
         LewiRRXFY+swWVQ6m46pQhiFGrd7dZCCGIUMoWheQQ68E0ZobtBnAryXAH3vMbclrjgN
         5wRzs1zZypW5GewAu9Rbej2BQBgOA5243MhjG0wKLzB8emk/0Mb9XRXbVJqlK7VQ8kgM
         TFEPCxlBGMxk0PBh3UtBVykexGelXqTfPqwE0ORl1Xx5UrvsphqzfUDrKC6aSSXdJvMA
         Ud1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558812; x=1797163612; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
        b=E6He+SWLEK4oz21GdUbnuhQr6/SseU9tvI1SLEWl3447OYgYJpq+4WaUqIzKYyRm4N
         42oFE7er0O7medIY4rhcxGPJ43mqePRay1sd8mkPxgvkhIr9U0G+tIl3ZEPYFnEtbXp7
         todk/M9R6A+R2zUp+EuNMuEmyjxUBdqhxEiU3Zs9uI4Onzt7SAJr/B9Z/v2GXrtgSq3z
         fepE/hz5KPSj070KWuBWHbF6rmbBc1nKRsJN+YdaWEuxzORBvtzhxl4muJfcE1lKsA9Z
         gSXQrysgJ6V50WFDn7HjvgA+VUA4iVNRe8E6FCjRyoMnnVTONqR/cTzX23dwSdUtP3/3
         7BBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558812; x=1797163612;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
        b=Jd7X0xKuXllDxwU3ACaL0eojTrFrdo88WEtbC95TwlGGeUxw3l5egE+61IkjhSSZx7
         xne3sepyUQOOFS5KQli0t/1lLNOs0QvK74Inlb+QEsYZoFSlE5Wnkav6eQvZbvTVHQYh
         alRztf78R+w+K/LuY+rczeOlsfyTST/9GQE2rURbYiHegBydWYareno516SsI/a8Dqzw
         n5SC+zwOpw0lZvDQt3pKJIUYpYEPWNZX+otR5SEbjmRwpyjnE3iJC2qYcv0cRdhtol2v
         6HryJ+ln0gt3KOYVhce95dnVnzVqOWvBHi0VAnfEcKRY0qiOXTxGaCwXGqL8sOcnuVwY
         lCbw==
X-Forwarded-Encrypted: i=1; AL+hErEcu8cJJbZhqs8fwBNa6n6TJxXZGHIJLzFG/w9IZWeN7HLTHpS7xULUT38PDhUBAyK2ViwtCDkjkDbEeKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdbR3PKwrLSKxskOxgUGzwJCFdJoWGcbwX+AJSWOGWZs634EYT
	MQGD5fMro6eHRoAmrD7VZ0CiWnVSk74SbyL2cbVOYev4ucve147gig9Yy3h2hyWCRPSowEgSs0Z
	glTVQkxf3eePNh63Phro7LpTglFLXvwM=
X-Gm-Gg: AZFdTZeZt1bbfWCmkTaFfwR95R7n7bNC+tOLlKSLz4YIjw9sP35MXLjLa6+iRRU5bn/
	/HV+gVTfe4XqimpCs+NFs1HUQ91JdWiW+lr23oQwDervTsqJierxcnE9t6GCgmQhMnxWQDnxIxI
	ki96/SCRjvbY+xhZUzjeZ/Z0SKWHZngwNTAIaj6AZaiKb2c+SrThDOX/hxG12uHCnJSnzMn2M9u
	JZ9m+TmEX26mmNhgLvHJpHaYWvJgHBtKFVj3SCrpkrRk5ydkSl0kVVquaUXzUZQSyJtcua3IfmM
	NwNG59YWBPTysdyc58mayWWp2RA/GYupsAxqNIC80QEqb/jJXcOTZLT01P5H0eiNG2MoEhXEkyZ
	6uzjmL2tY5kKHDyWJakSVtoEhMI166raX1kHF
X-Received: by 2002:a05:690e:128e:b0:677:d419:3a54 with SMTP id
 956f58d0204a3-67f6ec4c6f1mr3843517d50.28.1796558812486; Sun, 06 Dec 2026
 04:06:52 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 04:06:52 -0800
From: Steve Meek <stevemeek82@gmail.com>
In-Reply-To: <20261205232510.MxJpT%mhudan21@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com> <20261205232510.MxJpT%mhudan21@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 04:06:52 -0800
X-Gm-Features: Aa3M54qjirUvF0ykJPfUlXy9dHr3bEoeby3e1VqxGAmJhgeiU5GOtQYYstr9jjs
Message-ID: <CAPzME4Zj56cuGER2qzN=qaP7x1swVX9NaCBVLUD=YVBUZj3ExA@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, manivannan.sadhasivam@oss.qualcomm.com, 
	jeff.hugo@oss.qualcomm.com, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

Thanks for the data, that's really useful. Mani applied this one on
2 Dec.

The combination you didn't try is actually what I've been running: the
RM500Q-AE keeps the 128-entry ring and only has burst mode off. That ran
about 200 seconds of multi-stream downloads at up to 135 Mbps with no
stall, where it stalled in the first 25 seconds with burst on. So on
this modem burst off alone was enough, at a rate well above what your
cell gives you. It's a different modem and a different channel table
though, so I wouldn't read too much into it for modem_qcom_v1.

I didn't try the 512 ring on the RM500Q-AE, so I can't say if that would
have fixed it on its own as well.

Thanks,
Steve
