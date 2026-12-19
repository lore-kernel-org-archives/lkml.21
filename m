Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675641;
	b=ZTOsLXiSJVPxnyD59DE3fJCtKUyFPr6NYEYYca627RKytyvqFALjQm6PgdTM+zOtyqwo
	 bPZ7gpVMEKSF7OkYtHZiwW1HcnheWgUqOl5GXPVcFC0FQbwyi1cQUkiGZTlYIa97cs370
	 7FLh1S+90OVwr1pFgUVui1Hr+BiaxVhqIoeRc8vGlRrcM3CUL9wB1x4jXvEbaLAL+/tRG
	 icHIpM3x3xK/ogSQQqWVxJoRx59QoxRHOsPgcOyOKMvBpbhNfMZkxgKCo1qagHroueXP+
	 92hh2KdETV0bBr4EYlrWOeCludpTIGYAUFNxnGMqB4S601Me9etjc7/17tMJxAX1BKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
	b=LYbAGl9yCrZcm469r1Uhbus9toGEUDbiZdbCOXvSugdgIbaa9r1hG94F0vjRNkh6qy8V
	 w2yXKEN2Y3PZU6sehRhc/M1cInzfZft3VN1XzOKak70DcoFUVsM7vLe4NS5INTe8GgD/h
	 25w8Q5nbWBDFWmvsGBZglgAM5KGJN3aMvT08SaazBs+JAWqR9JnzgO/ZwfE3Qihjj0zL/
	 DV/Mf92PyBycWbVUR2q7I9Q8nqGKw0xpAezMkiE8rd7BptBDJ8ltNHQNUo6IR4fGA0vPN
	 e3aFlp+EJMhXjgoqDk6jfOlhVrQHJ+rxwThvhd/sIq+iIV7wMVG83u+9BX3g3tiwVRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pn2/+80s";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3826C606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3826C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn2/+80s
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so388417766b.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:20:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675639; cv=none;
        d=google.com; s=arc-20260327;
        b=X1qm/uIY+0BF2Etm+GU/OQft54zN+zzIzF1eI0B7AtisFCVhviKIjSwJfGmfKTrzMK
         Lj1XONZ0Y9PxneD0VvTlVShf3iU6MTF02Y6lxHNSY/GMV97V1fYKqhZF0AZaPBRcVDiL
         YqTP77vjqcJ+fxreO97R6OHhmbyWv3GaOYNFB+EwQvw4BaSzVKdLW3kg3vJz+YZ9DkTG
         KXCL88pLUM3uNOV+06YbIOFUfYLJGLfzCpVaGfPhsxIGfOpdmoMBAlUrxILkwAf6eu8q
         /Eh4o0COgxOnQq2hEvL9Kl4PNtTlUgwIdzirMyz6D7utkX7rBo2u9qFm8NqQArWCS4A2
         deag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
        fh=luGt5HMGUZ+3qskSTwqTl2PvWDMtdWNFoR8Yr+eibko=;
        b=c/g1BURDTZHb4zekXL7H79awmZMqzbYNvW/uuMUKoI3TS5gozoCAo9qPsTc792pM73
         DD1Lwddzf8r6LVWiAmSXvsKwf/LZ+CsMdP77yNUYqpwwBFqumgcZ3vBp4VFTBuerqaUd
         E8TiAJWpLHbpZtIKEsf7qQokjcA4EJiPUs3bALkc9gs/OS67bOI7GMOglvEMey57g4RC
         B5fJqao8v9kaUcZ4cfE7RkgnkKNdBQ5AOO8DIaU9v4q5JBiTy/NZ3ecDvXJwt9+FE86z
         3UjTar7E1uMLaB0fXMCtOpCdIIBe7UCPZE5MxJo+ZorXC/GZD0MILUDCQiEKLhgm8+/3
         0yXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675639; x=1798280439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
        b=pn2/+80s8Ckqe72ksYDHFXQ8agAM336TfhdnfRZxJjvZCOVLufzBJ16ROpiPCJ2lbq
         wey9iKGE8XSHd/lPcZrFhiNkpsGW6Th09zzicCbFrx5z0tB/NVv9SoCh/x5eQQwMgXHM
         45txY0+n+ps4dnwboo7LlG1gHBluyQfFVDrvf2cIIYyud2/L39znTbu0o7V8svGpj+AR
         0FIcT5FKCsBVthKq47+C+XkKvRb83VKvKnvv4C+RUijjG9AlqAIeH5B9QOhsMgVkpTTe
         FSaxzvTjScESgNqRfFIu452cWyaEjY5nqUlI0Cn83tHpcclk4BeQdgvWGYzKc2a4ZS6+
         sBDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675639; x=1798280439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eb120eIURvbG2CHcv7q+X/+BwRzZmPoAfQOVTrkJ6h4=;
        b=pxpkKIcweYnaaWMmOqq242IzxmODP/qy+feaEd5rD+AsI6VUTuaQqklK9N4xx8yZmO
         I5IKK6ZiGvTpt52rWr+vZeIO+Rjxw4OFXw1SBt+zIbw2cHUatQNTLQWbKPxsZYU0A+J0
         uT4zvFYdlv3Jn8RxL4xh0nwpqoHbZqnMYYN22QZ+1MZ320QtvSIFXZuY8SVTrY/Whqnz
         qfVFOxUyP4VI+sFZkCMRccWAiDyDqIyCqUFJP1T5BRaFlO129h1ssfMkk2mShhLcPTUh
         lTyMqnCCN52wrR8Oi2Spnh5swN1nBOFsHw0aPj21Sc5EEzLb0bCcdoRE654yYIUHmU1g
         b/zQ==
X-Forwarded-Encrypted: i=1; AL+hErHeffrwmdGVC6e5piNW94Ra4eF8iOCcy0msX8iyZIjyC9jJDPRVf5kXOQOHMSqFg/S5P2CA755vuzK0NCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfM85SQ1Mjs3vzVbdn9Aq6au/QmN2QXVjLmCq5/lV+7rM8BiBu
	9anu5MyZMFl3/9AU73r6WsnWInsBNpsGIteSPO0DsZPeKF7PJtPkMQlquB3ei6sNEsfxCDgw1aV
	gOnyCsJRfQPCLEGj3bgfH+NPG7/OS1cg=
X-Gm-Gg: AZFdTZcsHYTbmU+Vo6P2U1sNFIxQOk7Poe35cHb6M1qGuqDRgq7KrR4/4dms1Yd+IR4
	XJMsjUEvr7ZZU8li5Bu0jDn0q/qk+mVMCzewoUdDh7xPvmFkHCu4Xga8er0y9MQPGqsHeNk/FjX
	rW3pI0NgUpmVJfEBm8H6/SVyimzIYaXJr6nNOTkarn7nlghS+WB56S3Qt6Z97eEOuOwIMbLLhKT
	IuzzfNtJj3/JyGR50dsUsJOyaaVxHkFn/RpSjEhCHSg4qNJgS8uKN7JUAco87sh7OyQxsrkDMzQ
	17gu7g8Z22jrT69K3aIf6m4AevxDFR2vkSeudNK9WuhRtfBPpCxTEUw0hPBKybto+kst3D4gFp8
	SuC1iXwpOkRuJg53mASBxRlhZNcnT5I6ks0bCgW/cykzEPMY9PCKGvLhdC5zxwiuwd0wQptDEa1
	9PA/H0VsmbTTx11vbscg==
X-Received: by 2002:a17:907:c490:b0:c55:66c3:72 with SMTP id
 a640c23a62f3a-c599c693624mr62586766b.11.1797675639247; Sat, 19 Dec 2026
 02:20:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215073121.565149-1-jerrysteve1101@gmail.com>
In-Reply-To: <20261215073121.565149-1-jerrysteve1101@gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Sat, 19 Dec 2026 18:20:27 +0800
X-Gm-Features: Aa3M54rvj_quLm_ordmJiUlYai54exWtFlLhAOZZ7NkbJBtlnnPBrhBzysGdook
Message-ID: <CADOC9A8CYzusAAOkWO0PihNjsDRChDq_8G7D8QuBs6jk2_QU7g@mail.gmail.com>
Subject: Re: [PATCH 0/2] leds: is31fl32xx: Fix chipdef entries for is31fl3236
 and is31fl3293
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

Jun Yan <jerrysteve1101@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8815=E6=
=97=A5=E5=91=A8=E4=BA=8C 15:31=E5=86=99=E9=81=93=EF=BC=9A
>
> Fix two issues in the is31fl32xx chip definitions:
>
> - is31fl3236_cdef is missing brightness_steps, leaving max_brightness at
>   -1 and skipping the PWM register write.
> - is31fl3293_cdef leaves output_frequency_setting_reg uninitialized, so
>   issi,22khz-pwm writes to undefined register 0x00.
>
> Jun Yan (2):
>   leds: is31fl32xx: Fix missing brightness_steps for is31fl3236
>   leds: is31fl32xx: Fix undefined register write on is31fl3293 with
>     22khz-pwm
>
>  drivers/leds/leds-is31fl32xx.c | 3 +++
>  1 file changed, 3 insertions(+)
>

Please ignore this patch. Sorry for the noise.
I will rework this series and resend it later.

Regards,
