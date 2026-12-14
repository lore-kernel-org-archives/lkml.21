Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267071;
	b=aZWoDPr1hIi4gzra41ick2d5h3BpNzoaCcmO0t3rjiYXhDByTT0TEJBZ7K2UsVW9G/hf
	 ZK15L9YlOOxLUWUNbwzjXDtm7B4LbVI7XncAbgLdTxXv60IMiu726FJ3gNsE0CpFHbF2j
	 4wA+hYD4oCOelXsiJviqSStzznHAZAVNnPLKLzcePNWpT1lNy19JdWx/RpqM4KGrHeJxS
	 OC7lX3T0dw0Wblu83QskBiqyeksn8t9lwngjxbiJUb5m78mrTFDNgBdSNcwlQcefcjuQI
	 ZGJN2O4Mg581OH3t5FA+NcOwjFTGF74zeT+JD/PqmpBefSoFatzHJZqm/8Eec5o1o9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KLfwZozMWMEujuP3EvA4DWu8//ZnUMSOzEFHjohbIEg=;
	b=ygVnGOxxQ38X+Xkd5SGNOkRE9igWk0DtBbgk1sJVcHIOVf5qr7vvCWnnv6rk5gHAfn3o
	 Ul/p7PkHC70TghB6yzmCpVuaqSYq7dbAklN29QoaIFidL0xGfVl6xzbFXdwNLrOA8nyi5
	 7tU5wY1tyWW4xrBYxNKagLveVAFbelJaQJx2qaQbDKIIg7Ws+6zPFe7QNMnUGuB2DzocO
	 5dPPvZXTBkvFJNIDApQ9gsE6jfX/xfgvqGabRBtUiGdsXV8527WPTjZ/g54XiUm5HAx5y
	 QDKdEqdK934hG5/Uh+5m116I8hJoFQach3Wa0/kzSKZKL9i7Nu3fqYRArDHHD6auBhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AW/hTRAp";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF5F606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF5F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AW/hTRAp
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2422123a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267070; x=1797871870; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KLfwZozMWMEujuP3EvA4DWu8//ZnUMSOzEFHjohbIEg=;
        b=AW/hTRAp73QwKkCXumlA0M+p6wLVGVvc1um+iLryw/UEXbWUFFRv3++5eiILAefrvn
         mJ9SRCFDvaM0IUzdPV3dvn90on19K9XpiFq9lO005yP2LyZVE2200MidE7mKhyCIcRvH
         X+14AIghoolcQJhIZGjTzONOzXMLgweDvuzHaP4DgU/ESd8E6oUk3MS/HRL7QFMIiDGR
         zrtuFfFEW0nY5GedLAWkIzdZrMX2Y5yT2DVy7nkREz+/UNXUTk8Qx5/Q9rvmh40gxl1V
         onngwDX1rf+F9I0nTgdZbGOTLhdGQKI525fETqHIvFAVHnttgdCasSF98CggDWtIossI
         5WDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267070; x=1797871870;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KLfwZozMWMEujuP3EvA4DWu8//ZnUMSOzEFHjohbIEg=;
        b=vJnDjwxy89h6AdzS6ecpS/5PPUyRfCAyatfnLOS7XJj9qg6yF9KmWmA2MJDwmTBPle
         M5veGzXmlDNJAO2gznRxW6rGsQKRcDSRH9b5eXSf3E044G0VAL2onxfCXCYl52pyzhTg
         ypkOyOjKyzDR1N0ESRNr4NU/kxPkaq+8B7ajWiCyP2VMbq37sqTGxd4h5KLpYXl2YwkG
         Ony5hH6e8g35hMsMD4K3sbB+g85pcJxtuYqrIWiNlJD0VPVGJEV2u5Lyl/y6WfXg9BNQ
         b1vRJb69t913MkTWupAyz+aPTB12Fq50fPDbiidd/vZ+AMBqHtCbE0jdGYDitR+fxs+p
         wZ7g==
X-Forwarded-Encrypted: i=1; AL+hErGEeSNsd8rWnZBTlfB4DzDjW2amiFunXiJBHynh9LTl7E/06KnllYR48IPri/6/dpwS7ysqwCpzvb/gEsA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbMtM1bxofsegZ64tX+k7i4U1pXDFg2js6ZkmYxcKjSN04g3Um
	qG9uKJ2XVucYfWOq26f4vWehHWbMNuwzgBetBvyJU4wVihI7hk/OeU3U
X-Gm-Gg: AZFdTZePoMP/fPvTFLfTNl5j126G/n42KMQM0OFn+9X0WkIGxz4eMYAI0xBAUrbMLIj
	KCY7tngiUgJDj34Q8qLHhicuG54tbQj9t6At2ZN83Om51FRkuX1husdpKwC06nRD3LIxdyUL3dQ
	RgiS7aoi1FIl+06UhqCERFqdfgDkU9scU21stGW9Ne78TdzALOhNTCdDdGsApWHyRE9tRJQYUfk
	hdnFQdyjZOKLtvxlkjqiIFyJ/GRL5CTj/MfLH7wiJJu/Ql6sANgfvFtTaKad2PBKbYhVQeVoU8N
	owFGzGUvTfRENjPhaKjVCpYjU6CcTjnXAs/oid5rncHb0USRmq0i2RjgeWg7CIEzD+k5VhprsXG
	MAyd8r3fBoUliH14ylTAA0fMwWhCjoukmkc7L5qdxdTyh0ZWH16sULPX8qoXssejW8e6ABbAsa6
	m0Mv3L6pwpWRQXCL+7LzNQqwj+RPitnhs0FqFgTyewYQmUVC2Rvj6R6lENA9xrMsmqKyTsg4Z1p
	qxYPV+zafiMeXy96WY1TfVU4midoMNY7w61eeHQ7wVxYyh+VzpTurFhCTr29BW1LMI9GfkCoaCC
	fXcH2olfXZf5qv3D/iM5jJUpW7/Tg11iYS4VRd2bmEyszUtN43emVHmYBgSqiTHl+QwdskbmTVP
	sS3nA5j8f+b+lVaJPssnLV7pRPoPX+FlX5mw=
X-Received: by 2002:a17:90b:4486:b0:3b8:b73b:7333 with SMTP id 98e67ed59e1d1-3b8ea026df9mr5610670a91.54.1797267070437;
        Mon, 14 Dec 2026 08:51:10 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5760d7sm780216a91.8.2026.12.14.08.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:51:10 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, Hans de Goede <hansg@kernel.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] platform: arm64: huawei-gaokun-ec: Fix short
 transfers and PAN ACK masks
Date: Tue, 15 Dec 2026 01:44:05 +0900
Message-ID: <179726664515.526.14845185906678747991.gaokun-ec-reply@gmail.com>
In-Reply-To: <8c71e397-afee-2c84-28b5-0efe54a51813@linux.intel.com>
References:
 <CA+m4KrDv0-69kXyM-q3kK1O3dnbadWwDH=s+yH_7uEvVJsj2ow@mail.gmail.com>
 <8c71e397-afee-2c84-28b5-0efe54a51813@linux.intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

SGkgSWxwbywKClRoYW5rcyBmb3IgZmxhZ2dpbmcgdGhpcy4gSSByZXByb2R1Y2VkIHRoZSBmYWls
dXJlIHdpdGggYm90aCBwYXRjaGVzCmZyb20gdGhlIHBsYXRmb3JtLWRyaXZlci14ODYgYXJjaGl2
ZS4gVGhlIGRpZmYgLS1naXQgaGVhZGVycyB3ZXJlCnNwbGl0IGFjcm9zcyB0d28gbGluZXMuIFNv
cnJ5IGZvciB0aGUgYnJva2VuIHN1Ym1pc3Npb24uCgpJJ20gcmVzZW5kaW5nIHRoZSBzaG9ydCBJ
MkMgdHJhbnNmZXIgZml4IG9uIGl0cyBvd24gYXMgdjMsIHdpdGgKUGVuZ3l1J3MgUmV2aWV3ZWQt
YnkuIEkgY2hlY2tlZCB0aGF0IHRoZSBvdXRnb2luZyBtZXNzYWdlIGFwcGxpZXMKd2l0aCBnaXQg
YW0uCgpJJ20gZHJvcHBpbmcgcGF0Y2ggMi8yIGJlY2F1c2UgY29tbWl0IGEwNTQ0OTNkZWJiNiAo
InVzYjogdHlwZWM6CnVjc2k6IGdhb2t1bjogVmFsaWRhdGUgcG9ydCB1cGRhdGVzIGJlZm9yZSBh
Y2tub3dsZWRnaW5nIHRoZW0iKSBpbgp1c2ItbmV4dCBhbHJlYWR5IGZpeGVzIHRoZSBuZWdhdGl2
ZSBzaGlmdC4gVGhlIFVDU0kgZHJpdmVyIG5vdwpwYXNzZXMgYSB2YWxpZGF0ZWQgcG9ydCBtYXNr
IG9yIHplcm8gdG8gdGhlIEVDIHdyaXRlci4KCmh0dHBzOi8va2VybmVsLmdvb2dsZXNvdXJjZS5j
b20vcHViL3NjbS9saW51eC9rZXJuZWwvZ2l0L2dyZWdraC91c2IvKy9hMDU0NDkzZGViYjZhN2U2
NzRjZWFmYmRkZTQ0MjY1ZDdmNTBkNjY5CgpUaGFua3MsCkxlZSBZb3VuZ2pvb24K
