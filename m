Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607711;
	b=4/Tvby6pmXLTlElOAHsTV5dfvBIgdzS/ieEZZKgrf1/2q4cAMvIcD5SngSJKdR5/8wjn
	 lO7tCkcdZO6m6HgPV5NHtVj8S6fjF1zPEHGc2/o5993D/3NgnUAjslvsRudcu68Y1HlkP
	 vqTejG3iTtvQeoO5LSrT7y2iO7RD1MhjUWG3aWvNfDPCWyGNXtTRhH4qmwI9xyk9VD0Cw
	 cBQRxCc0tupiqzmN/3H4KHq5//gLeC5gsqVl0mAXMQN2AAB1BfQfP7jCShZWr7HAoTq7+
	 QzC3yC1oVW0m2geH1MF3N+XvJH3TcYgnOJYVxB5gzs/5D95OkSVRTnLNg9H/d+tMjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
	b=cVuqtpaoxcHbX5TYOHrRKkh8LRgD+CuGNoKHrTh2xyGMSuET2hicJnXF7kbcuZg60AQt
	 333Cmaidprkaq+sxtZ5qHdOU/8NRaYXwDhWXw1grVisI3WSq4DJkgFB2fUhZxYMLbKWSK
	 0cID/fFOueBWjXSLO0j0S9Gbmppq6dT0yzZdj0dWnTEw6z4waJvX96e175iw84G9MSmEy
	 0IJUjfcwMOjuqewVPMecBdUzvDWnUUYmVSxvs6gLit1ST2rMHvMzKiOlqNoJihsPaz8PF
	 wsctv1mm3Ipcw3zL3+Pb2iQy+3kySPCfdgCKLIwuDYBg4WPTTtcSGZ3XXLRw12hZI5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Z2ethneT;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF5D606A683
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF5D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Z2ethneT
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a192844so311407266b.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797607710; x=1798212510; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
        b=Z2ethneTslwtanhHAWhpeZ9XAwqmH3mB8xmtVoeKPKJyYsu/BRSoZlIUwt8xWksRQO
         ngZxOv+0D+WJ6fHGsdhMZ+KVpbky5zHITdt9k5ScjvcDfLCmXhCBLE8GSSV9z3yTHcGk
         H4FTZ6/mM46IvRjtWOYzFQj4s30nhIoZK9mdb3kNu5vL3unZmOriwXJtCMrgvmN5LKKl
         740wIjqi5qT35IB+TRBdJ4yaaChFkpTMDHco+lUevLscndGkaaaft3TxY+X9etOHOFrH
         rdMFVV6cb/IjoohaLikvGEKDSfj3s1zRkMKLs8ms7w8C+aWgFQKzwGxsx4CSpAR/v9rd
         Rm0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607710; x=1798212510;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kkc7awXuHRFpLa3MItBJRgWXuyHzuu4Dj56n5PJoFuM=;
        b=DyKFrhQ2jY/nmiEG8dj/R+zQU5AQtWRehYMjsfuxsENK29b5yyC7uRh5YEFy/yK3se
         8LXeimMVriXp/LJdIc8Dc+HOcY0CW8ICpiRihVldNNonbYloYXUhEQgCuAJ2sLYWzhFE
         nN/+9to3BY7x/33YXi+PolfNPWo71rt68BsGhN3PK0+dc6pcuRSsANi3DZxxYKilAuYL
         pMFTFVrQ1b7xUQbaiK3PL0PgWBHxKX2ritwch5wAiP6A+0/WK4DLmmG5exkyxdevtb/C
         mhXYCXkJz8oewRH50tulI95L/rXsqtRChBrwUgyKCB03cSgZBLDBPY/1z71XUmajWh1J
         VrIQ==
X-Forwarded-Encrypted: i=1; AL+hErE2cZQy8upHbW9Wm9JBzbKaZLjxFGrZ6B3AjWQfa5+oUuGKP2upma4kLUmnTNtHxb8i9GyihPu2mn8dpwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEERqvKqyGIXKmP2ES/G09RQM89X35Fb8eothg3CwEHzYtIHmyK
	Def/M2IgwT5Yj2S555Lg9hfOrZdnVDbowUrfE/L6KXJRpAP/VdRU6yYgoMiIMhiHmg==
X-Gm-Gg: AZFdTZfdMjjGpqoIPIDnaWqdztPurzZuRAcgRYZsgkTHWSn3bPVDhUEMENJf+3MElw1
	6kYf1AeNxaY3yOJE9A7x5qeGsd4FIidpNfnqUiu+YSXC+tjwRiDdSWaxVpfirpaboGzQOlRAlMv
	iOLXvo9z79UXpb1uYRk0rkFQGJq/Iu4I6OZaIbgik4zUZ7zX8SdhRe0C9dsMeBdf9NZrvoK0QHS
	h7Dm5E7vnPSgwJ0TbOGsb1akp/bFTeInRpmvoH0O2+ijCCurPWUuEqwlH8VhL57xzpDBypjdxg5
	duMx/NWkuO5wApG1Z3JvwiJftyHxgzv62pgY45oyl7nzsf3l6iKI+kk8hr/E7vyWErYNQwAZCm0
	cKrE1KLPHvpxf5Ptmjvpp3uZzoJ9OCXlkxvcFn7RQiZakSqP6a3/HkVr6lR1Tae1jBzlF/uH7ni
	grVOzxStaTfts9TKU7ydnS9CBX1TVEL0g8PIFDs3EhuBltCFDzXF3+YnddKwgzCksHtgfYWTJl6
	t1BQnYDsOWuqOh7cHYRz9VApcqAJhjqdRP4L8GLrFuRxPyR6DKce0a1DCtXAXLvRP6PJ7JEIECV
	oKeCqN2fQ4fGhyzwHOFmhswL/FhbZWKHpwPzyPKIzYlvRMfjodJnRcuibVVB
X-Received: by 2002:a17:907:3f1c:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c56bf84198emr209588566b.17.1797607709704;
        Fri, 18 Dec 2026 07:28:29 -0800 (PST)
Received: from localhost ([2001:1b81:8ef:a200:250f:209f:fdf4:5c77])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e901f1sm270943666b.19.2026.12.18.07.28.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:28:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:28:28 +0100
Message-Id: <DNNYR0Q61041.ZYYF43PNR2AI@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Po-Yu Chuang" <ratbert@faraday-tech.com>, "Marcello Sylvester Bauer"
 <marcello.bauer@9elements.com>, "Russell King" <linux@armlinux.org.uk>,
 "Tan Siewert" <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>, "Georg Hackel"
 <georg.hackel@9elements.com>
X-Mailer: aerc 0.22.0
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <3aa94eb9-14c9-426b-93dd-518b8c2dae88@lunn.ch>
In-Reply-To: <3aa94eb9-14c9-426b-93dd-518b8c2dae88@lunn.ch>

On Fri Dec 18, 2026 at 11:13 AM CET, Andrew Lunn wrote:
>> +	umac->phylink =3D phylink_create(&umac->phylink_config,
>> +				       of_fwnode_handle(np), umac->phy_mode,
>> +				       &umac_phylink_ops);
>> +
>> +	if (IS_ERR(umac->phylink)) {
>> +		err =3D PTR_ERR(umac->phylink);
>> +		umac->phylink =3D NULL;
>> +		umac_cleanup_phys(umac);
>> +		return err;
>> +	}
>> +
>> +	if (umac->use_ncsi) {
>> +		err =3D phylink_set_fixed_link(umac->phylink, &state);
>
> With a fixed-link node in DT, you don't need this. phylink_create()
> will parse it.

Alright.

>
>      Andrew
