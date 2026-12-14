Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264848;
	b=lVITj2Df9RgYlMClKRfGv8GkHAeGrhr/i8e335T9ENwz2ZzE7d3yscnqyQ5B9v/iwzvL
	 HMzvBBXuIqGrWbLQUkuguqHU4SiGu9FWnP7AX9T5M77s24RhtvQdeVwKqkt4ZbzLaLhQL
	 G/3nG7eopyD/+b8tJsHtAt1aqU3OHPqluUuh9HJLcW7sK01n6Mn0mSJws14kiHT4DHUAE
	 Knw8qH/4BJrv2ntmc0TNjlIsSsV3Te3cvkLdA2GKzo8CwRCDGtRB8JzEKLG8m2MiP9GP+
	 dBSE/uOkdpx61yeL9ZmRzU6Wsw7Ne4bWNCiA28srZyMPKKga5c2pJvedHSElW/e3CHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
	b=Tt5zanDc1NRd0MF+uVBsPAbVr4yRe3gpPjdAXmgYfn7Eu8nZ3kTDKusjpZMFalacuQiV
	 XUprKAkGH+eG+AB+sunv+jxoT13qj6NYUfSGNwqTr6NU84SqmlG/i9tLAl6tXc7I4Y6oi
	 NksQsnakHiG92pLJIlq5du9dxlU9ZMzBeV57QtYmB0f7gijRwIY+tAKH9gbEZhen81NlM
	 tE/L1CEoGEAWd/vtj2ZuLedqZgiEXOamGGstG8EzuxYiPPGU8oBIC0HWcMVEw/w+BRdyU
	 9upo8fvmDJkzHP6xrxO3oWNtHjJ4iVUM2qIh3gMyW0LgB6sMTBl3IQhToCC325ZWHDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMD6PbrY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4393D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4393D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMD6PbrY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so7596002eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264847; x=1797869647; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
        b=JMD6PbrYmTicMiYV74GBLoOX2GRDmLfxb7aWjzsLjauQvvPwrmDNau/xMF1wAyHci5
         HhOuCvTmqUMJ3kGbq1bWD9IFpzA7BDyFN0T4G0+IpXJdqm+q7jfmP5nLTMgjAkjxWa43
         Tp7CKW1YzgqjWSfI3q7y2Y8gLji18HIkt/REtizpraTE/+nOVjJ1RlLxDWNvbOKEmVqt
         aMCa6D9ZV189coD0ryzamcXB+ZNIfgAO73OmCggWb87UVA/G7/pJblk1CRuUFBKuwh+j
         ikYV+OgXhlUAKqX24aBaLFklEKk7mEzIyiY1mp1JmxHBm4O2knuSzUxsoDSJuRGAferE
         DLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264847; x=1797869647;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
        b=sO5U91p0iQaz0UJYdLzBscoOeP69EYF3VDiXUVFB8uRexGn80K85o1IdmU2ARrLaQg
         mM/d4bIeahKUISzD6s4ZSvV+ja3ALBCIWf11NiTvGbgx5u1B8bdEo3PPR3P/qPOZrSvO
         4GVsFBfchyrRZEUdcSDLcxIyo25bUnfy1k39dADemauUBp9+m3ngbxofqeGYgY5yOCJF
         f7CS9kP2XCysy0druaBNWgmI1BdA5d+45Z92oJEcqjeSyTXrk5ce3jkM+DvT3dZF7bLS
         LOleGOONSLPhiNddzBNoMI6CN/PleeJkhSvKupk0TO7IiOXEUdPUQoKDtDLSsEn4iAri
         CiVg==
X-Forwarded-Encrypted: i=1; AL+hErH6Z9tOpLNDGQGGJBXacL5TT0SI1G7ejo8KPf7IkhQ2tms+eQtg5M2fLpBaMp29UmlPv37y11AURwpjtJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9clgDNdWkuvs+Zt2KHrJWAE5WvB4r9MqQXzZ7gV8flsDLS1vVy
	xSUWNp7fZ/KqEingfmR3ZBX1BwyWtPC+v20Pb/ylikgBrHdcLI3g3h2N8RurAGjP
X-Gm-Gg: AZFdTZcrCyctJc5mO4GbFLQ+cTYlikdaqijN8ejc17wc+YZFWIhcAJ0H2mFE+8/V6P2
	IwQedaynv10cjbUvOQB4KDVPwBQHWzfdoEiTYuFGt6PJR9N/RBV3ri8iQX9xO7wb9Qc1NABtfxF
	er4fciVbYj1SxpYt2L+45EpgJeTE2kKXkagNn9LklKbGgcxXNZ3YRUX6WHGB1F8mubQTMkTfUJA
	/7l0HO9QVJhac9U1RBW32rQiC5CJms8ddODWiMKlPAaC454ULNoMS1gYyrLe1OGY3h+tjHHCpYJ
	9iJoOeSbeVMv2wX4Yn9pf+0Lv+QYqNp74pulvRVB7LGX6lZb8eb+iqR+hGuy4F4Zox47TNFJ4x0
	pkxuG27zD5BrflNDgnVnwdtA3ZUV75ibpCYWJqtvGNSriKowcxfaS4oSwUQ5oN/saF9c+nz0vqP
	lU/5gZ+PJhTFot17TORYw47agEhjySfd1yd7cLeNHp16uag5UQHX7pOfpGGR/ZwL14ror94u+d9
	M5bW8XkNzaQLTHf8zblNLtMn24Tiylp5c+mczQbq9O8ytw4SzLFpnxTHR0lSwDGHzUjwtM=
X-Received: by 2002:a05:7300:80d6:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389fc9372a7mr9479870eec.17.1797264847306;
        Mon, 14 Dec 2026 08:14:07 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm31885996eec.4.2026.12.14.08.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:14:06 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 NeilBrown <neilb@suse.de>, linux-raid@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] md: serialize SET_DISK_FAULTY with STOP_ARRAY
In-Reply-To: <20261214093309.1219-1-zhaimingbing@cmss.chinamobile.com>
References: <179607220165.564818.9943258872613147725@gmail.com>
 <20261214093309.1219-1-zhaimingbing@cmss.chinamobile.com>
Message-ID: <179726107515.3891226.16496708590243233858@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Mingbing,

On Mon, 14 Dec 2026 17:33:08 +0800, Mingbing Zhai wrote:
> Kyuwon, a run of your reproducer with this applied would be a
> welcome Tested-by.

Thanks for the fix. With this patch applied on v7.4-rc7 (commit
0c2bc7e77f8a), our reproducer no longer triggers the NULL pointer
dereference in md_error(), while the unpatched v7.4-rc7 still oopses there.

Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>

Thanks,
Kyuwon
