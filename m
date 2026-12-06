Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796540445;
	b=yC1I5M39U0BZkXm2PJabSHvkEQWxns4AwMyL8DHY9NKCzkyDy1SATYwxmLtMjKmsyrJr
	 mAwc071s9ubvAqWpESPB7davOOfJCwnc/SFzEe2qT0IEA5H6H0rzw5r0eYGKQEhd+qjyn
	 eOGqqT/lQa7eK5hokweAXp5WWrA0iz7cedU31Qcq62Zg0L9VDtEHE8YqxwGRPE/mS8ORG
	 iWHelOsgsg6O3Dt8vnh26bAtZnUgrETTvTT+sytmvhYed6gViJd9vrQS6ldraAIjhKGjx
	 9ugYgHkIv+f1FFx4Oqy0kHL7rrvc34XA5KR+qSp3vubK2Da/yIjNvMVUZMb2tQXkusw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796540445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
	b=pyU9M+cTpDXkeDcGxgiaCXS43cYNy0bcyNge7vGLSJ/qpICVtrm/vl4+kFt6BMf7Fw9Q
	 XzuFIN/OFoEuphEIHQ2DDPsYLLWl269VPD8wAshPvYxGJxvP1j+PFbKheebfX6dkdYbdD
	 I8EIYyNpexHcE6QT8BIBu9PhRPgJslvUASgMJ5wrhzxfz9WADIKTmbZbQvwhfU8JGmSoj
	 Wm13h2XWuR9sowiF86w8FCzdeYJ6O0l42FMHXNmHebsOemATuFZ8nZdGN5UWfJOjeq0l3
	 KBNWvLDXUOCAmLPv4P4Dup3HAfsE8SE4+rHqET2/v7Z3uHA2vLUrFfbryqH5dLahNTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzt4wLSz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B59F606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B59F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzt4wLSz
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5394541a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796540444; cv=none;
        d=google.com; s=arc-20260327;
        b=QBCFSB4csoIjCzlS8xkdOzwoSXyV8OcIXTzZucOf7N9Jlk2U5B3kx7YRjiGRr+ujVR
         u336q3yzDnKjKCJqYSmuG+eo/oD7AwtfH6W+wI/cDvnXC6gkJAw3et+1OCaUI56Dr8KW
         5qFJXyO5PP7VcYm/HELtvrBV32AgbDCndL+49DWLwavaRaiUMp/jbIvVQ1kr1px0FmyD
         MHvwkhV1n31dOyTVw98JVsSxvo3zACaXsDUgfJ9jwSusxxLNasBnPxh2JnA0cqHwOiqj
         uOcSBQ3Y2Zpz60il4y//NsRNloqyzzdnXePYEmq7UvOIXVwN1WrNrAdQh0dMcGWI0r2Y
         0WqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        fh=I9ceFtnQ/QeHesxjzcf5Bn2p62RfGGCLS7L4jBPDypc=;
        b=JLyzPWd6CHC/xQ+rdeCV1g6Xs2QiEODnz7+Juokyb3ILCgCkCqiGCQZQW27QWHQUqY
         4TGQYi8BMN/ayKaTXLf305prA0zVv7N6iYFXL9GhG+MXf7LreV4sC4H1wNrYsejM6Pj3
         ONx/5u81IhswIIy2vl/xI/JLEyCapgdUmbNFtNYCKJ44D4h4Yn75IFBzMY/RJZOVkkHQ
         l1OzpC1GlJcbS56OaboG1l48YYjisBbqg6BSzV+OtP7U/Di8HP6ZnK8GHCuKhG0P33y5
         IsBLSR/YnglQVItE1+ZybJr7md4GaWHFV2Ia1EVTqvVPBPJ0+T4TfZ/hqLIFBoB4/23i
         cDDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540444; x=1797145244; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=Hzt4wLSzhcFf1snG+/og9a7svUhjsG8GRTq/ypaMLbB9Y2DOwKZ0ZRGO3qiCLoX+s7
         c6VhXfRBReOIyvKq/H3F0TN17rl4KvGEI9oZa1tWcwmojn2EpK/0MCmuD5ycY4nN0uZ0
         BcSPBlHJVASfXaR3KujyjA4MyF+RaXcKMVZtI7fXhCyyKtIp4VkU3zAOByDDuKdrG61L
         QwGJG8g+l0WsOp47uQBDqdoQPcVGtxA/KekVVkJjlHPym5uXmVfhA5PoBrEBZZk2QBHD
         vly/Tjhshut2JoEk05In6d5+88ZFbBbqizBvTnIcihAXj1Va1Xm2QncgprA6cWU60wh9
         w3gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540444; x=1797145244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=AtlvD1Qmlvd03yKY0v9pBUA5oLyL2bhSeUcJjRWEKhttAyoXntFh286yPQx6csWWFt
         UfBM2fkrxXoLFgePCr2EixB+6N2vZW+U1m4kIyBUPnWZXUp6hWZwh+/O4QTIqPA3LufB
         5EIdAFTveLT9W33fGcrltgxxgCWSaCj/788bU5JJUl6PHcV0Krx49NZJpiLSD/3RylQv
         kg4x5bFql5QqXtaSNRJA1IflILFP9GZqwHRy5sjoXziFEwJfBRSgThmXXGB+1Y1sufmF
         Z1XhBb1G6fkgjVY8+APQELuHm3nVmw78RfUrULC2DuuuXY02YB+tjfxJQA1DDJxxwsz0
         3X6A==
X-Forwarded-Encrypted: i=1; AL+hErGTUIv3XstbM5Q8yg7a7iNCMtavVtWrjfCq4KwdfySxllBUmAnwkdLeO55ymGkmdtbo1P97I+H/3rUu4Xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE596fdaYnwMaYZxnYY2i1gtAUOJEvKbiiuQcLqis1YopMEAA+Y
	UPz2bEp1UkS1qqDPrQaqOHawPvhm5/yR43wOJFXPy24ZzSl0iEn2AABfBogvKXco9xSjpTpInJa
	n8VFRiNKo8F/7H4o3RWDaKzmqu1B31uU=
X-Gm-Gg: AZFdTZe/dnA8Z3aOwJcqMZ9fqWI8VrWED8gyXz4w3zxp2g9+LrmLWQd4lV6ukEUo7XZ
	YRFqFZSjzNKWCSETfe3zb2vNt5NgAe3Uv1BvmoX2dR2BcvnyTRt8X7x2KSunUcnXjMiRLymcQvU
	AB0i4Wm1P4Z8wNvif3cJZps7wzlLiZeo3Ss2ArqVDmt4xtkgOyNpRJSmPu0IbHkuKEPkUz9ae31
	dGYMoN/W/obVOjQDRjN163Gq7898GVi+rcYKfpKFb7VHB98KI6Kt1UriPG3yrzKmRWUmBQEslE5
	pYoirPiGe8dRgRG/yIlqZIbICIabei/kInaQh5ndc7WrCwiDvAY5BV5wl+98rb/wTk3fEaUEtYB
	xrX6jAch0//aQzHnHWaU1fo0eku2xHFzvAVA=
X-Received: by 2002:a17:906:9fd1:b0:c52:58b1:aae4 with SMTP id
 a640c23a62f3a-c5258b1ab7amr519571866b.21.1796540443456; Sat, 05 Dec 2026
 23:00:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 08:00:00 +0100
X-Gm-Features: Aa3M54rdb7MBrTK4f1CogygxdXq-0VsJTZ1fpuc735jcnrpDeqRbb4X4f2N5NTI
Message-ID: <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Florian,

 > This patch is making changes in a non-hwmon include file, so I can
 > not apply it, or at least not without an Acked-by: from a maintainer.
 > Assuming it will be applied through some other tree,
 > Acked-by: Guenter Roeck <linux@roeck-us.net>
Guenter has Acked the hwmon portions but noted that the series also
touches the non-hwmon raspberrypi-firmware header, so he prefers not
to take it without an Ack (or for it to go through another tree)

Stefan Wahren has already Reviewed-by the later patches (2/3 and 3/3).

The series is already based on your broadcom/stblinux tree. Would you
prefer to take the firmware property tag patch (and possibly the
whole series) into your tree? That seems the cleanest route.

Thanks,
Sander Speetjens
