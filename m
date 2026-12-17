Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489867;
	b=P4x8RzCwlYTAhYWEKXVUTw1H8PGdDd3cdExpYrbAivtOP7w2FO8zEoXgWDRTO/Eys+4F
	 qvjDve+1JUbVCks76t6/eg2n2/+r/J/BW21BZc15KUICBv2s3LBp7KPpznMDqftCMUiUA
	 S0tBIUnfliXAAOcE4Y37FFvbIUHM1XycxgSC20dLGeXKH9HGGQRNM3IgfwvWvUeODF71q
	 BK8DpilMsyiTiVQ7YkPMF/0gdwO4wlfRv7uaW9NZ8/4bXFpV/hb7/osbkBN7LC28G5mb8
	 pVIQcNle/Fl1Z7IN0XjEnSJaIJv11nZ/PJs7dlTEYdh48EztRyUrgRacFL9itAPjxRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
	b=v49tJTM7XPSjNuuF1+K84vaRFdmRVYcIF3jAbW6IkD6/Bmj20ttJlpddrZuCigaMCHSP
	 xr/e444N1xhS6xWfobRILSKs0+04xl1EP4BIFkGbWe8stkodLtgHcoVPWJDxcM3WVbKtH
	 lBUVGba544y8jD2sViQVnqLo4EoQF7DGQipwWc3SR6xb0CzeILbjwIeckkU6Ch6BA39kh
	 UlSl3+2dfXkCJQVuwnYCKj1x6Rh9YUbBbOF9ov31KsZmemyPnz8tIoDhh6JWN09RDLjHs
	 JmihF/Jyiv8zcyClfuoJ3AtQToMEyGjNKbqB+UPkYX8km4FWPETrwXdtYrGi7W7Z3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryt3PPxw;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D09B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D09B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryt3PPxw
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921df7e7f36so4679346d6.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489866; x=1798094666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
        b=ryt3PPxwEF7tc8IyDj0xilCLgtwqHjEQpKTPegNYk6l12dGbpbqQPQVGg91cztvKyv
         VzL0RhdWmsPA482T1lfMi6i/RAezF0vZGKIdGl7glnDtsKFUG7GWeE6f1NAHVPBuLwNn
         fQ6eSt4Xi6oT/zdaq1Y7/O0PO++FqhtYuuQnX6nxCkV7OXq6x3QB98hLBIPYJaKUHzQS
         emXNdaltv7ZdhiE+slRWLlDkYC/yGNHi5epCXq1b4c8GipUoOsZHe+9FgzP714tVvK3d
         cebaYo0XVdkwxQAgYVWrkETFocdyhj/iDdZkGs5Gl+5d0Wg/51H/BBFPT/44V+XBIbzy
         cRag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489866; x=1798094666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vlYW5+JvdPe3IVvFijzYx2atBMEPktY5q9IG4GCmd1g=;
        b=WZ3HsyPxbcoK3nj8gxiNNriRW8BZ9EoeseoQo+ssN8lMPQqnmyP9TYY9DIwHnEN0mX
         gZ4WE3eQ5hahGeKAFAhBSHZfAxu65xWqasl2F+uTU13xsKTLyaHWkZHnbT51spIynsrJ
         IkQc8qL1pew1eP0IA5rWhKCyS+wjrSvcge0jHIe6geZFB39vlu2shdK1Bj/oy2JasHMF
         k9jOZsGh9mweUxM8521Bd+BsK9lRdgOVH+6nPjeu3dTi7ARdvU6mX6ruMmTj9frJlYSy
         7SVh/xyruVLFvfKnjTqt63mXov2eYLOkaXhGAikLtbFjNqpwsVOXPQTaDDbJpasQQYH7
         jfRg==
X-Forwarded-Encrypted: i=1; AL+hErEGrimZ5EXTgVNByMQoOJgym7bubREdpnfBP0BQLFPz9dH0osAKN0O4gn7/AjkE8FdrXihiy6uNukG3Z38=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqvkuAk6od5UXh8T8NvqknaEwR/asB4UyATIy2wHxxF4fvo2Bi
	L4Zv12iaM5XOQ9hZ7F2jwmtnVt8zkiIepcLLQLq1a3HFLmWq8whG19lE
X-Gm-Gg: AZFdTZeTT2b9SycCM2UVFYCq0Mik8t5GVm5MMFdtOSd5KKJRdx/Bzmg9nrJDJy3WjtZ
	0zTn6gP+5Sun3W1GOgfMdZefJfLmyuKlDDurMp8k6b+KVyAltCwQ8G3WOKuSLEPUNGX8A73ml71
	Ep5xm0NF82q23I3xcIvpyIHrDN9nFO+Zs4B8oRAz3xgucAAMas6Fivxwnlbz/Cfo3DYh7U2FhsU
	lrHwAp4/Xv6V1UMuArIHFvYD7e+UeCuzze957ruKgV3koE1uIDhj0zTO9tBMkxZrXlDKweuBUGN
	Xrrkv26KKc5IhuKJfYIF+hFdgiQe4JThA86tXIjNuGgMy4O78bUOo/JEpm+0a5rW9KyJMq/A4e5
	APoaPoiMmW3QlA/Anle1SakRwe7Fn+ZOU/Y01vAQH/QAU1FeCbhvopX3smiwwY+dHGy2JzBti35
	z1WqgpNyxBbn3fbnNUoJEDk7YdoiEOxjaHDK/pT37GdQ98GbBAUZCuDmm/0KKLCty52FFai+OnS
	wrwVrWVQ0GIzf/IFRTXDplPaceDOYHMc81NGzhSBD/HNTQu9WHti85mUWmGCdTbOaat6mBWqt3Q
	hAHf/YPX9GrDTfUha4Hcr+CKX1XFAHnEXDw8pGo2plNcENYyKApkPw8FhbldCTwMh51InvDBTVr
	keCEcLp7Q548hE2dEWJFQih+pH2lq
X-Received: by 2002:a05:6214:2249:b0:924:435e:e2bc with SMTP id 6a1803df08f44-924533bf377mr15372826d6.36.1797489866092;
        Wed, 16 Dec 2026 22:44:26 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581c88bsm37009126d6.26.2026.12.16.22.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:44:25 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Michael McAllister <me@michaelmcallister.org>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: qcom: q6asm: fix 24-bit PCM level via media format V4/V5
Date: Thu, 17 Dec 2026 11:44:18 +0500
Message-ID: <20261217064418.51891-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
References: <20261126115738.1765949-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I tested f29b683543cc on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8
with local DisplayPort audio fixes. I played a 1 kHz tone through
the speakers and over DisplayPort. On each output, S24_3LE and
S32_LE were within 1 dB of S16_LE at the microphone.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # playback
