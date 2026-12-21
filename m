Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896731;
	b=yigf5ErMuxEakpHOwq5pqCQC/NkqOZweiKKSDo4sbdpUDENv5RxMX+D3hO/Yvc7u6Jvq
	 9of7EA9WjHbSAxKBgmwU8K04p6Jf7rVMjTcWPD5d4LM9/wMskFh3gY0uN7Bvq/yvMsDZM
	 DpwyBn8LkL4jiMKCuRhW4fJ1kDRXbrpit3dfDTNf0WJ3YWvjPvZ9E6gbmiTeUQAioTVu7
	 VoMuf3ZDSmwJzFzedk/xD8UuLW9XJKbrZx7MCXOGSn3aqFy01qAAxnoKZp128r8er5mak
	 MqI0h5B6ugkgKBrcFltbdQkC/isTyuXEdeDwav+lXwP1JA4w2VrrJL7Ge531cXYas3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
	b=BK0OkN2N9LBwxkdrRDsb30gc5kXnN297dbCOIB/c4XZh0qW4BQyIwWuco77+v+9vYk6z
	 j28A5b9kc2iJ0QnfkZYdfeU4TtVUcu/jZ8ses0AZEwkS5uuTnNapsqj8posU6Bv9bfBpZ
	 SesI1BoZfRiY5AeRzVH4xZEhAAEAuRrZs4uEYJkz7AX4rDFcroSbg1O/A1ukPImJVP3U6
	 fYx5EiAs4aW+vJhkzovcXeUzjZREL+72oUD35Z6lrHrv+POpgdAtM+k3sQviBq25XXnC/
	 WsTzrpHvaQSB/gUIXBXzrkIAGMm5SZqIxn6ZVwtWcaLEeP0irT8EEDc56PL5SdvaI0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914B7606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914B7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jo4OQn3r
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-48e9476e26aso83978fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896729; x=1798501529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=Jo4OQn3r4e85uuRJOzM3udEX4F5r13MzMgOvHuGzfyMRPd4Q94PsH4ijS5eofricst
         YwizVLCFt0q21Prgeejx2xWh/9YJ+gBnKhbZ26t8suOcFsyueNx1Um6Z6gy2t+IyxHvV
         Dxrifg7Uiw2udmlShK3OSx95qT+lWdi4LuW+8Ij0hxzw/10lAmhfTrVyG0zZjClMH71y
         FyXM1LGDBbvpvyScxrS984EGS64VWYAkLJMXrX3BLvBmkPi0n5cVEOQtj9C/qwQo3AAN
         u4SL8qcbk/VqkLYrKarVOEcZcIFjK2ZElFSPwm8ql5I6lh/1oWSDHGYfoAbMAsUZ6xom
         qI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896729; x=1798501529;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs/SlHh837i8S1JHXtIZb3d0JyO/nr/CuyjXxWdZgXA=;
        b=zXIb2sghgrk68RSFT6e+MpwJR7/RiEdyXiOtPUNY61KMbUD8cdGDmHNrjSKEvLeZan
         jf2/zIplEr1BiABFbmrBoL7ylG77S9AH8HmDloq26kUqQPq/mDIjwgGVc+A2QhhPBtbG
         OTdH3iTC6cwBB20qTdJ5DSU5ZzmsuSP2kteKrsv3fTinvHPAFqE1pqHln9Fpev4Ijf/0
         Y4QDX2PVvoQ0NvcID1lBDXsfFu2UhivWbDOZvm9JNaRha6dhMOjMQVS2i8u952S6mIby
         OphoTbtNBsVomDNonnzrkHq9jedzcanMgHVtXfP+Gip2E8Hcwo4jeiieDHLkBXA8yUN4
         7glQ==
X-Forwarded-Encrypted: i=1; AL+hErHCkDd9xU+IKzE/Zg6t3N6yIBXWQ54Rao/1jMbNQuRCzqQRezUjqNBT2PCqv/vGujkyGVnT9cJvBRSn+80=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGmkg77uz464sDqGjG0fkTn4ZIdRpzfzVTuVDAkXecMN/cBtNd
	FcOY2VYzuoi2Y0FmKgXZsv+t2tm3SM1CmbhvTN2hVJeSY+g3V/9Nh253
X-Gm-Gg: AZFdTZdsB7TcRS1swIEiLk48ShUdh+POkTIu2HdxunJOK0n64B9VYdHuZnGvPFKSWav
	e9xc3hsSCFECpW+mlcMWZzGMLaQGjH3HtrjPD39JYXbtfzDqhFcpPVxys3c2XKO6fiGx7RJ67nJ
	aMircdRRwA3qsOuNn8HBnWH/gzhq7t5ApivGka/5wtZpBxhcKzKC/jMhNQYJT/hleZoGF3mLMWj
	M4DTqUctc7J5fUgsf9TtMT2DLmRt6AhhquCT8hPL9nWpGcY8tmdXImxhGGeRKqpMfK19rWpmGbO
	AhbBsV4wkyfuO5UK5zKhBPpEhA9ifFf7N0fc75PezUIi1iJ6RRlZLMwPaqY1dWJEAKx8bGWRR+n
	JmJp0/Ohc4oWPJlGzi2gNrnmXZ+iyi/0ej6kXEBkMvJY3LWkNHaE1FQII2BAmsG3vZ8bK7ppKyv
	2CWmRi6EIAtNMPQF4lC8IpE3xpZQ1oYsPFYw5rYp05WTotQjO6hGxUWxjM7++cdkcyzha/bLFus
	nccwiwCnT5S7pyKBNfbMj9Og6mDW9z7asF1yF+Qy8FOt4HC2+SM1SimyrH6WpQw2a3+OtOeNUj1
	h7loiUaXpVbVKZCfoBA/1IAwhrKmv0LrI0fnZ4LnOBi3qAS2k7nQv2OywKdZvkpoBSSJ/sC5aXS
	4zyDWokeHpkqTmmuvGc23STu9tzqAH9F5bs2Wf1s=
X-Received: by 2002:a05:6808:508b:b0:57e:911b:93eb with SMTP id 5614622812f47-5899d8b08f5mr305143b6e.11.1797896729509;
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm5868087b6e.11.2026.12.21.15.45.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:45:29 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: =?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Mohammad Rafi Shaik <quic_mohs@quicinc.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wsa883x: Disable vdd on all probe error paths
Date: Mon, 21 Dec 2026 23:45:19 +0000
Message-ID: <20261221234519.1011638-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aygxkxYo7yHzhtlZ@analog.com>
References: <20261220170019.3834498-1-bailuyao1997@gmail.com> <aygxkxYo7yHzhtlZ@analog.com>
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

On Sun, Dec 20, 2026 at 08:52:36PM +0100, Alvin Šipraga wrote:
> Just use devm_regulator_get_enable() and convert gotos to return ret?

Yes, that is better, thanks. It also gets the teardown order right (vdd
goes off after the reset line is asserted again) and covers the two
cases where nothing disables vdd today: unbind, and a failure in the
driver core after the probe has returned 0. vdd is only used in the
probe function, so the pointer in struct wsa883x_priv can go as well.

I reran the fault-injection test with that change: no failed probe
leaves vdd enabled, and its use count is back to 0 after unbind.

I will send this as v2.

Thanks,
Luyao
