Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658880;
	b=RFk6bjIqcDkekkNZW1x+zUtdJxgsBQsxr6Px4X1IpY91eNnBzLceOV57+KfygX1JAGfU
	 wCfbczy6ElzNs/SD9Utd1R3nSfjyZ1ysME3fmfnO1lwi4ckRsAtb06ZYn/kd/QVN+tROY
	 GSizoh90Qlf4HQyCUrh+VxvXwXl1ugvd91u1uH5oPM0Yu52Q+SSeqrUapwUQn0bPzfECv
	 7UxC9YGYMxiphnRNKjFpEgUySWcu+NR2YwMqzjBYLmpcatviKDzVaXXYcHSyra385IHMc
	 vvod7Am/ZuCVcQPjb8ccrK845F46RbWq9oY7f1sKXB9gKJa6xR49rgvmdPzeY93al0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
	b=cMMygE2V3ZXEfNm7zmmHsh2JKgAlAOxCDYKXEpD0txdolod/SX49ktskOuL0uhQf+txB
	 n1lYQY3aYdlpwS1cc/QK26gwHJEdq+XKZI7qZyh5gXFgPD0BP5BYPwd/voAvc1xVk12PK
	 x4O/3pZMsAz49QBIoXufRoIgfqR72s+HXiAX6d/f5e6IHGZqxnjxKaapCmgU8+fnrjPy1
	 CjJRvia3GJUvKM/AoFkLMAWJFK8P3Y4aJukNIwPmdJkRWlOoB+e0ND6tadAriLLUMg1gH
	 IioLKHo6Ksr3DlFkamdIdPi9e/65obRdeQe0Rmu7JpEMhdUeKRXOU4sAj5G1jQV3oPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pWkxkCF3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78D2606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78D2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pWkxkCF3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so4854311f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658878; x=1799263678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=pWkxkCF3iJOXXaOa7OwttdAsq2ycQKs7ErSUK2UhajpW2lJhBr4UpfxHmUxIkBXA0T
         /XqiP34QNOD8pf2TyF3LGDkQtS4TqwFoaCRlEmsFL6NwsMtLETJjaVuw2+4obOHai2tF
         RSkBzVr6QYoJ8n62+VXlKovNUKS689UFuV1VQXkyQZW23gakB0j02wZziSFl5gnRDQ71
         aLSl+owME+BSvwURAC8YbTVN6kI09Li97d9va+EWmsn1A9cwxeySOGPXRWWYyMACVnYm
         5m1Y0RWuQSHjTA0auq6edRFDv4Q6D2QTIGiP67oq3BH8dHrJRcZqQCEtXCC6IhBQ1ho2
         rHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658878; x=1799263678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=aCy2KhaGq+h4of/aO/w6UKB4l0BgQxmBzH23RkYZM4SHgUWnytSElh55wT7JhXDGfZ
         925MtskxiS9TmtyDF0C54Om+jbPBlnDXZkyeho2P6VaeCA0CJ8Z56eI33X0/Cavq3Kpj
         mdJaiQV5rPcvAQfUcUIBzXRgHsPyWS/adr17gnLpSxSOYf7ipTx4XoJDvwKu4CARFo2T
         2V7j12Xf2J7U+6chbM/OIJxa/YAU799ZCSCllPNKm7/dICOd7Mu5DaV1Z0wT3S4ya180
         oeRV5Fx3vYEyJaudu0mqKEpqZjVpng5bk35jr5yRYi/pVJZ9gpQzWU0ABpCZkhiW+cfC
         bQKg==
X-Forwarded-Encrypted: i=1; AL+hErGR3WQBaLh6DBMykDSyow24vA1uQmRRx0HZ9l0EqP4lOkQtDeby53oWa4c3NCnq5qbmz3k7OTKmpNNJCKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1RMgBhDaCtOcjjLP3rCCXg7At9MFEpVk3cyjTYZ5QOFRga+NU
	dONiIVI0WDgVjtl6AagA+mMmoq3u+0WVCl1ZUQKxIgxeuvYyTt6FdX77vLTuAkiwf7g=
X-Gm-Gg: AZFdTZf72oFGByEZF2S3xXKf/e93Y9vGsc/BGQS3eqNeh4lZ6AGrQenOkO5ktasZP/8
	AdvcUb4vExAqxbpGjARPjoOd11rUlJlZIirh7Edt5BY22NtcVYM57lz7YFrRdTIUrBzB0qJ5vA7
	W74OnU33j/IgoumgFMHqa55/q2XjXxiR21K7q9KJES+YGSE0qdrMTRKsjm3v7itCM+Av+NtsqMr
	Sg9NV1COu8sEa1Tz1Yi3C/engpvNbLTQu5fwPXunvhtH5z1xoDcz00S7AtP3cTLVPpy3qS3xXFx
	M+tO+xxE6GndzHTbbZpkhgFO7EiXT/3Q61ajxPW8j/6kKiR4oE1mG532RKCElplsSuk0LuLQFt/
	MA8mEZboppDZvflQrxk0KdRZMVVDkz/nhIVS52yBN3eEM0FfHyNtxre1/IsC514q0ltll1Xb2YF
	jluxmyvUKeWS/1Ff3C9kDPUIicd9SrQcsj+/lZ6pmsTgCCxdw150ltTsixalndRarh5xybQuuv6
	Vu/4jIcYMPbBAtkU2QtCOyPzZpQNzmx+5m5fOokdP66v+yyuWlWlA3uRJwb9rAfxOxN2oA+Qj4F
	u90cFQ+NpgeSc0CXmYoSLAqs1kl2rb2JuhQTvlRqsHjdA0OossbOozgHwPQzvPmUAP/M57J4Mzg
	l6WkbuJFQUCBO9STL
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr42982687f8f.24.1798658878276;
        Wed, 30 Dec 2026 11:27:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm20912066f8f.0.2026.12.30.11.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:27:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <875wwi4v6t.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <875wwi4v6t.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:27:56 +0100
Message-ID: <1ja4lmsh4z.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thu 24 Dec 2026 at 15:20, Miquel Raynal <miquel.raynal@bootlin.com> wrot=
e:

> On 18/12/2026 at 20:05:09 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:
>
>> clk_change_rate() has its own copy of the parent switch sequence of
>> __clk_set_parent(). This copy has no error handling. If the hardware
>> refuses the switch, the framework continues as if the clock has the new
>> parent.
>>
>> Use __clk_set_parent() in clk_change_rate(). When the clock has
>> set_rate_and_parent(), __clk_set_parent() can now program the rate
>> together with the parent.
>>
>> If the hardware refuses the switch, the clock tree now keeps the old
>> parent, as the hardware does. clk_change_rate() still does not report
>> the error.
>>
>> Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>
> Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> I don't know if you intend to prevent these fixes to be backported or
> not? If that's the case I would recommend to explicitly tell it with a
>  Cc: stable-no-autosel tag (I don't remember the exact line for
>  that). If you however do intend to see them backported, an explicit tag
>  might be relevant.

Good point. I don't intend to have this one backported, nor most of the
others. They are behavior changes for things that does not seem to have
bothered too many people so far.=20

>
> Cheers,
> Miqu=C3=A8l
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
