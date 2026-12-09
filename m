Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802309;
	b=gC3AQpX75rXECTa+s6yYqwZg5Qy8ucPOlJyZzViGMlm6vjGKYcxnWBislSpwW7xHEHPi
	 3e6ksGRkB4HJscnd6PkFgij1IQFEVramEWmZEkadfh+MN69asmm9HwC2ZkMFYqOVHsbCp
	 GFygTI7dfKTvn6ycExZxL9O6uAUC75Cx8l7gV1Tv22300wQaKioTCAlZcK7GhaSrKzjWw
	 1Ohsdq8TlMXmnWRDl1aNtYskNIu00v6bCw/Mu7sJcCx8qu9ApGm8zw55m2KgA9yJsDjew
	 QpTS8OcGaHrYjrLmOhMLmhbhFv4ziKhZ33mqGTnjJvpLXQ53XUcmfLYZ3gp4ZJBZKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
	b=gBcjGZxw6xjaX/w4ydD9Xg2b8Q1Aebesy+bGPUUcM4efLLmacL1n7rFcX7thht4rRJ72
	 DmfEYiZMtDFd58AWzLIE8ZppZW0o2GOCqEiGRpKRtEOCLi0BsqnPkKxOmDFiifAaWzsSS
	 GJu2iabAr7EovVAMrHcAWR69G901Sr1CRbNDDXdEuHbcgNlX2UaJeBbbitsEYxVYIakC6
	 9GcoA4OPuzwNUi2HtBcFUV9CXNd21j0c2fS3C9I8uzjsdtIK+vd5zbmS4zToFVyUEc3vY
	 8hE87C1MGLo6/Nl96hguwgt6DmicpVcnWI3BnGhNhm0l15ew5O1rHULdbNReYFug/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B400606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B400606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhcLBjGQ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c526cd606f0so74962066b.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802308; x=1797407108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=uhcLBjGQOQOhECJ70LQnNA7FDX99X/Edqxvo7f0h2j9UuSfpWMqTgtuN+jvN8Z4kT6
         xLkocl17l7tp2ft5s44+NyF6mcAl2SDwWO/Xl6EnQRo2g5daIbOF//dE3Zo/S95JOlsR
         EyQMWfCSViS8aP6coSWLNSFDhOm3UdKu9eI08untRvyXt693SOj8G+KDfixeu2P2CthQ
         x1s4BqVFRSeeEg+kXZLyKJi3IioBgVe8ygkWBlaSiPptJdQvn1gPTRdoVFV0k0ZHtVYk
         afwV4+y8swiO41fBL7408b4IKlBYSdINwSh1AsEwncQgxY2Rq7nDXiQCcp+GZXTk8vy/
         KqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802308; x=1797407108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCZDTHdmppDuCEtNgvJlZA9fkt9TSvu4ZNJZZgmMUdc=;
        b=ZrMWs+zBrMV3oVhmGrpOzsANqZnx9r+AmW1bCjgPLZ5LEBvlcI5OwfrMTLuLZRKCmk
         abrmcScqIePmZ86DH/tvW9T7kFXiUzJ5qju1IRKIi9EUjyTQe67UWTSX8qnJK1KhuaAH
         /c6t00Q6IjWnDbdvlEpiqFoSRuIbJoJC8KLn3gCsaJyARWdCNkrhLPg5PxYQzAP2w3mD
         cWrvi2KmVP4phBhRyDo5kvB+whQUhbFHo5F75NS4EwFmakFSlay3iQpLy9T+ZnJWQ8Ay
         uXzIUEPyOCRn1btE5lcS7pk54tjFB2tas2QC+NNe4iZjPOVZsp051IkiY3O0QlaGnQTu
         TCkw==
X-Forwarded-Encrypted: i=1; AL+hErH7oBKQ5c3SJVFqu345mJa3Bfo+sMQ2RbJdSRS3CEh49E2BO9EnyE4icCIw7jO3i4jyfL2RIo7A9p/R6wI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wXoFRzlHHlnMkLN3yvyJQZzj9Ui2o8zDqC3ggfdnBgQCmi8NN
	SVrg3ZcdL9S+A3IgF0FCZYZXNxKnnWYRWPRfGphVeMcXO05u1tpDr0CF
X-Gm-Gg: AZFdTZcSjAH/dHVnzKow98AoyZ7k+mDk80nnVRLw2jZfSBLKuGR7uDFogc8TQZXlar+
	iy763Zwc8OA2BgFxLB0bBrrTLaScMbJhpeIoUX4BXGywoWDxtSDv7vHpEU2zL/HvQKb20nnq3vx
	69fMWXCXcrfl1bw53BaeSnBJ80CtL2/l7vdY47+nik0rpAInm+F7NYOfkNdzMZTfvgL1OxU5psX
	4dxkAORnVwL+bEu1QF3d2wfIllDThiGTHk0pM5QFTRtA3kO8mEoyuNq8surSkoXuyrb6K+KTB5r
	gyH8PgrHz9dSqF1VNJ+HKYgRQEafJdQNE+042KfFP0OqcZjqkWLnVHJCmuUo8KY555pM/hRu87/
	Ot9kmzumuBHORf16naXmCXJxglipDMKDZ3OvkLgoI2ZsHe1Vri//aK0Pv9WzPfreKZJPFXPg9J+
	Dw9pVbOAl/qBSnCsWuJXDSOcFGhGfyDpwtx2s5ljZOcHDE8VKmxiJc+Ibsh8gPhfLpWtITBQ51Y
	PQCvsig2+CsaIbgIUukQFTvotNWVrLE6GL4Asp9i3NrBVbPgKtAvCeTghi1jciKu/ijzkMz+s66
	QYLa0b9U3loAFKrEjscTXj6jNC75sby9BnZJkV2PDuoraIXJOpdFrUoavyqVzjd2plI2wIXF
X-Received: by 2002:a17:907:3118:b0:c34:1ed:54d9 with SMTP id a640c23a62f3a-c55960f5070mr103425166b.4.1796802307614;
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Received: from [192.168.1.152] ([95.27.158.110])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7bfcsm56517866b.14.2026.12.08.23.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:45:07 -0800 (PST)
Message-ID: <9450dd2a-f4ac-40fe-a0f4-87d4da19cc36@gmail.com>
Date: Wed, 9 Dec 2026 10:44:58 +0300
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
To: devnull+fabricioakio.gmail.com@kernel.org
Cc: abelvesa@kernel.org, alexeymin@minlexx.ru, andersson@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org, fabricioakio@gmail.com,
 konradybcio@kernel.org, krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
 lumag@kernel.org, martin.botka1@gmail.com, mathieu.poirier@linaro.org,
 robh@kernel.org
References: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
Content-Language: ru-RU, en-US
From: Nickolay Goppen <goppennick2004@gmail.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

I've already added this in my series

https://lore.kernel.org/linux-arm-msm/20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org/T/#m854e5af51a0bfede1a27aae53b9fcdbd1d982682

