Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350997;
	b=IaFT7Cuc7i2eApVbVIGYZbfwfsHVbG7kfJW+cE0RmoXaJxuUsXjqvRymZ6gNO8m9+SL+
	 MozeUU5RkEuvbVavBAwJhLrlpZFIETR8svTvqPAKkwE3iXVZgeu8d3AcECMIUI6VsTfVD
	 UzNNSSQmyuGwkqqfclZP1NFAd6VR+GcrCXLSulLqUQULPacZMy8GgYWjCMRg6kPAida0H
	 5DksxhRj+bUgWBcXvjqc1XaxizfKxFcWv/5w4bR/aO/6pn+e2pJEFP60kR1GnGuPR7Qq2
	 gfL3Z4prNccjv871NO0rTsn6je9uIphZMCHAcILx8pe8hulz6CE8zzM81eLJVEblfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
	b=Di98XV88nOQWUC7egMOSHsAKFRCVhx5wbF+4sGvurdkHRjHkHrGDAZFoFzFMJBedJ9Z+
	 IJOtEhHYyEO5mg+v02GX+Wo904mZwWO8Cq9ctfIfynP8i5riQ5n5rHAE53gfWFMT39Qzb
	 2asLbH3GiuiEtBTf4FOtWiAPGerXy0IQi3zaO7SXJoE47IG5wEYI28IkTN0d/egaNUtW6
	 WViSr1nWYswez0HDdEL6hVVdwWKWEn90h4E1PcXF3H6tsV6w82NNIb7Z2iQQuQWyrGJx8
	 UW16GTJ3mJpa1I93cipRfKzIfyeEQyqL+VXXfp7K7cienOG2Llr5khg1kBN22jxXPYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/oWQZCg";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07241606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07241606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/oWQZCg
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso518559f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350995; x=1797955795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=y/oWQZCgDtGfNl3iMRWkWGb2ZmZf5RxFpNzb6ygf0d5o99KVtvdXU7RLrMgKvPsKGe
         gfCgg1I+bIVCzKebWCOHTP+EK8GvUtfFJe9+En2z4niqeQok4k0J/hVAms1kUj6aZDQs
         tZZtyY6CYsfuCSUOsu10k0hR99E3rFGGyJSLVCXpYl+SQmtuefVzkpNGh0Tu/SEkI48K
         HPQQSjaSm3RUzFKW6eKHpZ0wsM8y4m0dxu3ypxCkm+oGEVnD3/3dQx901hNpjy+tKdbE
         Sdkyxwz2Jun68f3h/5czb+kxfV137kjF23KeNW4RxvrWzk5EZg3k32nQ931LZuajTygT
         8xqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350995; x=1797955795;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOKjsfu/OZJNc9ocH9B0lsaK4IavOfm7lpNtWe2dl9Q=;
        b=LBpjV+s68W8zF8PafSKHcO7U3Bw/fFs/74p3ZAgpdTXfGGNptvHAUO3Y9qeDzpsYJm
         iyy9ytfG8W6O7+Dz/z3R3PPnKSz25axcHm6GPJElHLrHIyEtqMFE5bLCwBnwNsLgHbBW
         kHZgysLHjdX2WL7/JlR2gDwhLXDmt9e+INK7MZZrZkJDz7p7IDMZz1DUeeatG6beVqLh
         go6m7SYFGetkhWiTSIDZ/PDj+aEHU7PXJNE2X7ck46OwG8J3KO/3UdgK5tZPTF4BnWO/
         2t+k1NiWTpgAPotluqp39bdhqLIY4GjZY8LGiVC7CuoJl9vk8n6JahwFwI/EuTIDnQMz
         HPCg==
X-Forwarded-Encrypted: i=1; AL+hErHqU9fVVKy8oT6RORKEI+Dy2OkOaoSLqEhztID5AvOtFn3e+F+O7KBgPSspDfp195zokcG4fiT64sOIfcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw/NTa1Io1h7jVMyXG+Wt3y9xfgbkwcdCLDVg0bnADe1Ih7KpP
	PPbc2lCcVc8qRrrjsYGHvr7L2sBMnUTSYyXVgf3v3wpY6am8Mt38Onwf
X-Gm-Gg: AZFdTZd/6htVmzvf7CauG32mnjJCA9cbdqJPsWTUkCNM6r++pm+k0zy44ys5O+uI9l5
	T1mbPp68CO8EROxqX4OZEnRe/sVaNDq8aJeq/VBocbiRGmzJJd2/raVeHEc/n2NFXRm+Af7PUd0
	V76LMqB/jtjO7JWi84VwZFq+6jxM+5OoRcoLZ3gc9kZ8l+gMi8FjZ6R4VxXGM1ZKOjhk2Zvo388
	yMQLiZnS/2OEZPgse8EwhUsnEHBL0yiv8cwOxczzef+WMicU5ri/F8RDKLua4Q0EAuiQCpo557x
	dAtpvhCrK7MmoQ1AhywZpO0G4uaWaPyGLAzlpsn7Tkdji1Es+IX1mr1ieM7+rC+XGhbaIPSE4N6
	d+cxYPBvZsk3KJkG+QjIPMBBfvC5/3sLdgu+mF3XqYuMvSTRVa7Ur2dApCdfKyU2Tk4Ge29jALJ
	88S8TlCzW5EuX3mIMGmy5w3XTsH+6s5aQ4K00Hepf5Uakjoy/ML6m2zbJ1E4E8BsA+Gnf10mAUo
	FYYeK8WhWJw42A0AxkXPQaxpak+HQ8fx/pSpwGEN/G4jH922pfCPMzXwgXuV4PNqWwQFhSR9pnr
	gaNHp7i+f7jBfOSWjvxaUYDmXY65MtJhXKTDiD/+oaVAoVM50F7WVQVdurMSQlHsy/bUyWMb8h0
	admFE2s7whGxQWT5ztYSHKt4UfHrKo5IEFfDwPJlviKtyIav7GDK9KLisqeYKA5g9JOnti+ErDp
	8jFdFw0F/4rL32xqYc
X-Received: by 2002:a5d:6f15:0:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4e925da2584mr5216404f8f.50.1797350995186;
        Tue, 15 Dec 2026 08:09:55 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9e96d4347sm1598211f8f.9.2026.12.15.08.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:09:54 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	krzk@kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 04/24] dt-bindings: clock: Add ZTE ZX279128S CRM clock bindings
Date: Tue, 15 Dec 2026 16:09:49 +0000
Message-ID: <20261215160949.2137542-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215081450.828949-1-ghahramani.navid@gmail.com>
References: <20261014072109.1759502-1-ghahramani.navid@gmail.com> <P2sItgLkRqGZa4OOeZAnJw@gmail.com> <20261214074654.1277033-1-ghahramani.navid@gmail.com> <nSura5MsSLGCgD7f9h5mUA@gmail.com> <20261215081450.828949-1-ghahramani.navid@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

One correction to my mail from this morning, and a heads-up about v3.

I wrote:
> The boot value of the word is 0x218, so timer2 starts with both clocks
> off.

That was wrong. 0x218 is what is left after Linux has switched off the
unused clocks. I have now read the words in U-Boot, and there timer2 has
0x21b, so it starts with both clocks on. It is the same for all the
other LSP devices that have both clock gates.

So clk_disable_unused() switches these clocks off on every boot, and
nothing guarantees that it does the work clock first. Today it does,
but only because of the order in which the clocks are registered.

For v3 I have a small patch for the shared code in drivers/clk/zte. It
adds a gate type for work clocks that names the register clock gate of
the same device. The register clock stays on while the work clock is
used, and when neither has a user any more, both bits are cleared in
one write. I tested it on timer2: turning off the register clock first,
which locked up the board before, worked 200 times in a row. Your
zx297520v3 tables do not use it and their gates behave as before.

As it is your code, please tell me if you would rather have this solved
in another way. And do you know if the zx297520v3 locks up too when bit
0 is cleared while bit 1 is set? If it is like the zx279128s, the router
freezes and you need to power cycle it to make it alive again.

I plan to send v3 when 7.5-rc1 is out.

Best regards,
Navid
