Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830359;
	b=Soz6PtMy2FJBgJ71HN48AyGGoxU1cpUlzSQSJoo7THfQVdWdUqsASJl5rTILwLXXqkGE
	 Axj64DIf+SihN4lZyl8H7EbkhH/OghapTvqzFac3JIL7LXhLuZW5dMMgxnLA5QLX5jW/f
	 sHoWzxr2e8AIkanBOyOz4L9cx4aa8bKOuRvmWSgIqZ7VktXm2yX4/on7lUHPR6gBvLs9B
	 ur5FrTL7aQsHs9JAPmKmVTgc7rplGG8Ug8unA4vI9wyQVw+3Khvaqqrv6t5fm4YnPPBzJ
	 ADGvBIvbY9LaBOHq6UhJoCZzeLWPeMXD9MCc0JmHvCAb/Dzcvbt1Sep+H4gb1wYwBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
	b=B65lvBCWBTTl82bl8jMGw9EikcG84TbxfNdj1HZlWODSJllxu11yaznEBt98SdmlE9Ak
	 UpBXuiJYUINn3plPIFAY8FwamaeDtpM7skwLUrNHNfbQ7VTq5/HkqM1XIj/VjC92qyUSm
	 IDjV+TsYyjYWk/ci/V9/VusScRK858iD4B9PIkLs9skSLLn78+QYn5pA/ssJjnkApgaHC
	 6groasxON+dyn4+Rx45y/xUNlNBWiQmeb3hmRxjVVUkegMhjVMhO9Ip4xOsHNi2Xa/f0r
	 5Mhi++QZp9FI4pezqVW5ZV0VjdhimFWMHCrHBozNUj+jFilvCzwPZmSuCS4RLk917rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvVsE6kT;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE71606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE71606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rvVsE6kT
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso531505f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830358; x=1798435158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
        b=rvVsE6kTkCz0osgF87kOTxufzwCeiADv3tS5pwK2PPTF6MsGbwbF4nyxTb/KyHEabA
         8WujdCI++yh+mcu1f2xUFMPBhepiSpBG3qRz/AciRzmc/7zGaiG0gG3TTelYY+4EcMx/
         J3eQryNVjNmVhS0YSiYc/ql+YS+hMHJhVPYABPn+49Gfj8Xs1/aQ1cif7admRQwIGmKp
         v2ryCFR4/zvMgR36FlhblY92YmRpd063S+EnxRpQmmwFPu4V7tctvv7ZZtMf9hQyeNg5
         B8KExEn/dkzn2Bc2XR01ZI71kLRCo0BB4iOswq6mERCX7brOa65K+P2iy6NaLskSh84+
         Ah9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830358; x=1798435158;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bv2D4GmQcCrXjZEqR1tkNvppIwWRmI0dfuCYVjaRjyg=;
        b=Y1/XP2d6a8PBuoD3LIRTcJPRYsxwR2XGwhofHz4R4pW4iCAUtgiZxEEUYsth2ik8S1
         d8b+MOmuyoLiZKcvaLM1u5VxUqgVsy/flZxnnOkvScKe3Z8EouNfDF76f7nA/XKzS5ls
         TRRnfdOb9/M0RpYWgh+MDxNE98eOp+d4GWGVBFWI3VgN+2dBNyyuMC/cejhiFjZVm24+
         TGSuCWpHfz5faeupr2XKNJyEIzyWNQeWbVaBtxOtM+3l8+A/RMPLw0k4tL60O5Vy5m52
         3b3CtF2NtxnVSKChbbrhdvFdBHG3/Waxg3BS3Mka7vqXyr5E+cCPoOfom8sIvgztWfIZ
         FduQ==
X-Forwarded-Encrypted: i=1; AL+hErGyTlhGRjBBU20Kxq60uXdPFG83FDOFBn/D0NqK0IYkTeTFJHF75j6MiEdU11QaALP2WHw1ARawTUvxQ00=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZHMWHaqF7pyZrx8fQ9PfFIn3vQrpk0mLV59Paw5dpOJe2Zd7+
	s+azUTFHez/f9Egl1vIbTUNTl8EMuqSQGWiO27Ha/WSjC25jvkZ+7uCA
X-Gm-Gg: AZFdTZehxIOrQJ2Fgk+n1alrtG8vQhz08sNtPC6xuhWkJt7MHrVS4LaU+s1AHUy0OGp
	PDuMQXYqLNdNOoi1B+dnR938SDnS6NXAZNVlI+8o179B8n4IazXyyk+rzxRA892GrMz8CF2w8D6
	m3yn9CenCLm2ZplUKvssQPg+8k0P/ahYPxoOe0qgqNj7ZeAGe8W1zSkrBwCUsvo9rcggKMep+WW
	BSxqdrLeUCIWE3ygzS6Wrt+I/FriHNJtE1FjbKnv+dwRtuwC+BmLKEQ2hrv0FBvQflLRK1WlkJJ
	wzbt5Rfhq6gEKk3bGXgW6V3MnfkwMkKOyvftm0gGg6GyDblWgSOedu+yLPZ3CAMZjIv6rbuYms/
	7HqCgIU375+WV4jnQjs+Ck1IlTP/q5EwGfNckjUmPCgDSNhq6PadnYw1yQU8PgHb4Kb9qJy8RZ+
	dlMxA90fi9oiyYQPUFNbSf7Egm0x9xGKyISMrRqbnmkqoLX3ppedoPITNikucGZ80lZH/kKWmsw
	4bhyuthWlJhn2JU6a8bypczwyCprUJ+dgjeT09g+gXMVZ9ykMxCK6U4F/8yw3PDON+wIyIeOwD/
	EG513UAH24amKhuYWKtyPI1PWFw97qdR02/cttrT7gCkmOwbM62X1T08WCr776qdL67TbIDeZkz
	SU+z3I0tHYiXPT7KmBiG0YyJxqzjtT3qPrpz6rgqgEdTvHHJVCBflezncaNv8VW6PgIbr4C8dAY
	2HvnQGa6d9HkJ+VuJazZ0CuCEfbybud4qVA5M8yUo8jeKLZg5USeEq8PRXZRVhCMSjMH2TQYDzc
	Lk=
X-Received: by 2002:a05:6000:26c1:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4eef5a4a031mr8938693f8f.21.1797830357650;
        Sun, 20 Dec 2026 21:19:17 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-dd42-3097-e84e-c465.ipv6.o2.cz. [2a00:1028:8388:a84e:dd42:3097:e84e:c465])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm14475533f8f.4.2026.12.20.21.19.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 21:19:17 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Thorsten Blum <blum@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Marius Dinu <m95d@psihoexpert.ro>
Subject: Re: [PATCH] crypto: atmel-i2c - find the bus speed behind an I2C mux
Date: Mon, 21 Dec 2026 06:19:16 +0100
Message-ID: <20261221051916.16280-1-pepe.schlehofer@gmail.com>
In-Reply-To: <avHVv4LscKrE4b7K@solitude>
References: <20261029082616.53365-1-pepe.schlehofer@gmail.com> <auieEHLkx76881ZL@solitude> <20261102170141.54660-1-pepe.schlehofer@gmail.com> <avHVv4LscKrE4b7K@solitude>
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

On Mon, Nov 09, 2026 at 03:34:01PM +0100, Marek Behún wrote:
> If the RANDOM command was the only command the driver is issuing, I would
> simply make it so that the device is put to IDLE mode after each command.
>
> But if there are other commands executed, maybe the implementation needs
> to be smarter. Depends on the commands.

Hi Marek,

I measured it on the test Omnia from user space. Random takes about 35 ms
after sleep and 12.5 ms after idle, so idle does skip the seed write. The
drivers only send READ and RANDOM, plus GENKEY and ECDH on the ATECC
chips, and none of them needs the state that sleep clears.

But a single read on another PCA9547 channel wakes the chip out of idle,
and the watchdog puts it back to sleep 1.1 to 1.4 s later. Turris OS has
I2C traffic about every 2 s, so idle saves nothing there at one hwrng read
per minute. Do you know what polls that bus so often?

Would you rather use Random mode 1, read the chip less often, or not
register the hwrng on the Omnia? Herbert has already queued the mux patch
for 7.5 with the stable tag.

Josef
