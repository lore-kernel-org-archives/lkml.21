Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690578;
	b=jRl/8fFDwRsOeJRI/xxoCgj8/Ol9MgoOgM09HssgYes7VTq8EQ4TJUrpZNJ3YymVx7ih
	 fhNlQDviDb0/+sdqI+QTlEUNlN+z2P7WwpPGJBzOefIaewi4gfgj9Tresyjc1TOxvhcTU
	 myvDItnu4KwI+OBiwlwD090dT6hSnDromvZlb4YzCmFuy4/b4thLvVeXYCLnI/1SMrDcd
	 gZdIu02gAp0ld5dbbNujnKFAVnHY68CiGsuIRHiO2LuMe4RgV/bmUw9GDu9XXgb0k7Fo2
	 Fi5MhV81dPpW9sWzIrOQm4fTQbiKNcX4E9hck6qDfLVweK+wlEYz8uVUYbgCjO8MuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:In-Reply-To:References:Cc:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
	b=EOPzua9L9flxqwILgtSXZxqQqW+QxLXJ62U6E794BKV/TIx0uckdhyRxewuM9EuFFfYr
	 4zx/stwXQSKhyUTxEYTzBrGIJrjDqKL19EBGTGMDErK7NEyy4UTMNHOFf31WF447Ne3cD
	 7vbI5urxf4ABkpLCzq9eWgsjj0N0BD+ho0/7u9Wnme9Uc730mojuaSy5/MAFpvL2jov9R
	 m4H8JlHDTpAqEvW/qKjb09DMVfzsnt6dzy+bQdKVwu6IbleMvT8Qsm0T4VzMOdAlNdAmY
	 VSkhHQ7vIbyOjo5BhZYoOUIXe5esz71OdAdSzaW9XqUxHAzyGGa3cM70ue9Jii+hSXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113E5606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so18062161fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690576; x=1797295376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=uEbYLdx7ZUgq3rG+uMh3FPiBrqJXQ2Vba9gNjaMR2IvfIyN1lbu3zduMMjD3ng4nfc
         Ir/OPCEJen+9jCd4GZHuOqJHtnZM0gl7TgVDkf4oRqgVBu43kblcrj6rYzf39F6Rjsz1
         EjIB2une/T+BC/eCjjjMjET8tNQ0ggYmGkulEI2wF4OmPqTVEkV70OT2w7Sa2fV/8SZH
         e1KMLpjpbLgmyzdhN8Wf6GocSdymUx9YmlaIMu15i87TkuCCq2UVWO8yrCMllbxOgfkK
         UGKZkkTB4lsW6rfGEpKnbOESO/yRYn8IWi4r7lWlp6qKRXpJiE2I//xyuuKPnOhje00H
         iRZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690576; x=1797295376;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=a72XZXZwXSgTEzRVz2akVGkLwxg5NkyMsRL/1tQBzBB2cXDnc5NEHCAzEYM5u1QcWg
         rA0XQ2vImTchnRlsg4+2W1jLTXPH5H0hJnCipcVng+Cnxo+FmWDjlOj+7UO0naXvdyYW
         OOQHIrZ9EpfzKhdGcaZDUsD1Zu9JaOdubCvaMxAwk1KoFFClcNPABFmsKZze22pJyrfG
         bVjWWb1/djf1SFcatleoDWJFWzFxrEX4zbq9TbRsey856srriY+nRL4TA+h+e4rpOZLl
         K5YBSnGvnsQdsULRu8VfIsPz/Y1PjdqI/0Sj31QdqfJ55+kMTBhSs60NEfiNVQjWNPrM
         gotw==
X-Forwarded-Encrypted: i=1; AL+hErGPG1G9AyztJ1EgXiMPrQgm2kQre5X3tk9/ZwseYK5c0dMExf7ejVVk1uDE6znD7zYrXhHfHjCExXr1YoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx6M33oCCNW6iLud9KvaiAIMGX5r+8OR3Ry5KBgIE2FBs19hwb
	ta+tsJ+mNCSBW1gSa+Zq8feKYkEkjmE9xpJmjd35t5IAt29umyxHAhRo
X-Gm-Gg: AZFdTZc3tDtamg/qPX876gqWF2sAgacscx7D0xjalhMxSh8XPjAc98d9Mq56hTt1lBi
	l87r+9b8h+IZrOkJi/p9nbo4ys/hn8mYfXj/wcxzPk3cE3rCt3YkIEQFuTU1ioEXpvCgROK9VYX
	EUkpFqLfiRW7s7M1QSGN1fQCiRiwhpyeWPDzJd/wdklgFjNyx2CN/5S/Lkbxf/5Sx6pI6ibAHMw
	6uHoos9uo9T50iNuK2ISIWs+z4Q+Uz5k6FU275Kfy78ZGJQIXCdehVimxYD5BkMmYxx7lKOscQx
	5+rH1hj0xesXrhLV6FFzTdypoF56HLb+GTPVeYVgdDsMuuydqXgd34P4AMpv4LemG0Rog4iafn5
	ePsbTyiEHbfHkfbsTrE5SKYPcUtykOHNxWrDEZ+R0/+d2bZ4q7nMQm1qCk8uPs/RJjNrSfe0JPV
	uio6qEj6ZywoxY9oSiEU+yhkf3+Tk9OXZgkNerfAIDq/GRX1urNP0btwANKqJfa5Ou/KAqzVOlj
	elxQ3P9TVUgvfNP5VxXVAI1c2KNx9Vo5iL5l4BNmiEoFl2hCKAoYO1OsC7pIBPLXEFtOCvuSa2R
	EyGWdjUw7pdfd9wLmAtZAuOFU+Cd0QJL8W3ixEMKuIbCUTcNosBb/ag=
X-Received: by 2002:a05:6512:b14:b0:5c1:b12e:9767 with SMTP id 2adb3069b0e04-5c3861c9e10mr3137938e87.51.1796690576172;
        Mon, 07 Dec 2026 16:42:56 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a96ebd8asm198109e87.42.2026.12.07.16.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:42:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179668337328.43109.6911296838204536087.b4-review@b4>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Tue, 08 Dec 2026 03:42:37 +0300
Message-ID:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Brian,

The ARM platform series adds ARCH_CORTINA_ACCESS for this SoC. I will
use ARCH_CORTINA_ACCESS || COMPILE_TEST and default the early clock
provider to built-in on Cortina. That also avoids a recursive dependency
when the platform would otherwise select the clock driver.

The global syscon platform device already has a reset driver. I will
put the clock platform probe on a clock-controller child of that syscon
and keep the APB clock needed by the Cortex-A9 timer available early.
The PCIe gates can then use enable/disable operations on the MMIO
regmap. I have sorted the entries and fixed the register name and
local declaration order in the draft.

The vendor U-Boot and Linux code both use the same seven strap-selected
CPU, APB and AXI rates. Those tables do not identify their physical
parents or the input to each PCIe gate. I am checking that topology
before replacing the table with clock relationships.

Thanks,
Fil
