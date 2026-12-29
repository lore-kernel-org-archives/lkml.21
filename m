Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550385;
	b=kBinaoswx15L9XxALTILIsf2MSo4bVvZewW8L2S4p0ndP/FjATUlEZM/ztNYVWXowrie
	 le7jY/SM0np+wWMUQ69jDOb3hPQp5rWAWmyU/dlPgH3MwSCI1ZzbfCP956SncAYkL7WmV
	 48u20ObnjeEReFBWbek+jvcITLg2i3XByB23hwo9bRLWrL7ZeuH0XDmmuMR3NqrrTmM3A
	 oIRuqMik1gsW4ZnGJsGHmrdO8SHTR1qdECksXAw8keSbB+2e62g+Bve48sizlolJkoJPD
	 nB5xFJnBnuok1x8xIZKz+Fwm9bdUMD3iPjXbJC0PE4+KfV+ZXTASc0ABamtlltSEi2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
	b=OGYxhULefAOuD/mehQVZDN5PgbbEZzjJaC3abIQSlGB+V6Hoy+KV+HJclgoFzbMTwE/g
	 Oa6nyX8iJ03Sz5pUUcmC2ldpeDU1KQJavhjO1zHBomlz+FzCFqqsnfFZXSs9TRW/uIoA+
	 MK4UckZbzE3OWkmZzneqtZFjS5ZSv8kEZWAQCp2DSZvTOFrBZK2IvZg2nj9OuavWjeXnG
	 vZhL1YSt+DHkQEvgxphHC2/KBcywpiGhAvkosN6MJGIAa+FtmVNDcIw/jNLMzxGEI3llt
	 RcJptJVnPqZGTggUo5s8tK1+jSWl7xbmXimLZxBBg0ceXnt/jiKj0WfvAKT7sRevxaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5348F606A689
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:19:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5348F606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yZNyCZ2C
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so290680166b.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798550384; x=1799155184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=yZNyCZ2CzFBnLFub2xq6tgP3mWSkzKzKMzxAWEC/4vPCVAvXIxNJu8keCpeHTAvKrD
         GhtqM7HbzzArVS4m/ZbI6/em/efStGETQ7aKJjofs/km0kdW6XzI5OcRgp55AAdnSfb2
         GM4x3fH9pVnag6tu3bNnXVR5U30QTaNxMyxY1vfrDVlyUW1jMg1hXb1mLnNBY8EJ7png
         vuqkhz1R9aZbHVQ646b+hR3p4lRCVaZEVwxGr++4fIbuPjRbKS7m5thKRhFpFo46/8v+
         tdbW/JCv+y6dbAfP7CoVoAl4y/4s7oSd8hkSVNtKbf6pJjSJUV6nesE7LlMVET0aboAW
         ne7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550384; x=1799155184;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OO5YYQIaNf5mE6+KQ/xg2iKQkLgPkcib/ATJujM9KSQ=;
        b=WY5uei6iJaXMrmzJley4Kia3aW+tb01Uw8auxV7gdM098hmkpVo95g+6cBG4/Sinms
         dIVRKAr+FuhJD5fcZxt7jyOKIEHFY/DPiD7gmZS3CFSSlTfG0ZTzHND6fWy6NR3PUV+W
         HAjNB/l/bFI7HXICPaQsBIqTagUnEHhK1qr/z3BRkzles7ImdRRrG1Udf76etS310OQR
         yDlnp69ZC451PDCYs93dwzh1fcZqoUv0ia9uhMDPDFFCr4S1GRhWYQStiJAhfYCOPRN8
         ovwQuiYP8d/ZxixQsnjP+j1tVkKTTJwDcjj8rHYdxphUx0E6tbo/9YkD2Tj5cWl8G0OM
         TazA==
X-Forwarded-Encrypted: i=1; AL+hErHHBjttGiBExzMhFI/ROND5YZBWAwblhtxLM00ecmLgxdcGuniev85JqnWHTm6VHcO6jp6P1cbmjMvP/QY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVFmHVCAQl51AcPOlefAEisoxaD/rVcR0Lq7+mV72YrJ6SDDN2
	trMwZmrwC3bGp+rr1zvsSB8/ouWBGElT3bt1sNQ3RL6HWWkAzKEczwaFms2irY5Oqw==
X-Gm-Gg: AZFdTZfLXXMFsrcJFwsA6P6p4DiSGqk93Nc9aOiaajT6vyfwcRGo1Vj3Wockg2q9CKh
	pvSOKjIhGRy1aTs36XQgRiVTK6tYv8mQ2md716ZBK91I0h2MpGeObfz2Lm1RSxsbCX9LqI/CZ8l
	ul1/AX/oEKuO3D1LyqQ2vo2SBMQzUiBm6OJ30MfHM1X+fpxKVuHfXJgZCemgrwSs9TGvgo0RJeO
	PXTQ1qVhoiqLbwu5T7Rcof1nL6ilgHeOR8xR03yi2Ff/JvZBZ7cHkw7rn1SLZ1ViZmzJ8rfx/Rg
	6ZnuTLK2rnYMgnR8YCvp4aCk/vDG6wfDKkUzCRCL7bVYBy9W4Pa2LtWQ1SvEb7oDP1fPTEix24u
	oKTgrTIXTKIKg37i32eq0cJkeIrve+Ma5TtayvDmH5mxOuKkXVmdqvGM+uIAzAfkt3Ca4HIu7Sl
	770hsT+hCO06r9Pah5iPoFhqZUlSLsj5uBzQ7SRfQTUmJ9QNSKOpZqNhiEZkG4eIyYiU9au+OFU
	C2KbhIK/axoTtQei+SPfYfFIqTI1yeAwZRxC2589P+URuRl/wtg/nIdXD2Er3fAoMnqYWNDMzdv
	QUMEWQSlghdks+s2frEGUwV56MnKSyK36ZEI0X2mrPm2RXhW+/heOZyR4Exrv1HehfyI/35PKW2
	h+Go2mn6i1IWIPZp6aXpFXaktQPkE/z6Sc6EX2hPeCl1pvdbImWNADXHDr8NFuwNsh6H7d+leOl
	HCfsJnPl/O3y5ezrkeJNKNBoUP+H78CUTS6QsZujSRxx18FuBl4FY0ahzYUTp98PrpnMaoZLHXq
	YOjVhEvtCGcGwQzuvaTMxz09jMjn+qkosc0qXkYEJlp6dqJlCs7RcsI+D7gFOxitbzgb39qcxD5
	kU3762q+JesL3RC0wTYHDz+N6i/ksSOUfpesf2XRojSXzRPwGbJ+1Eh7PEFmd8o=
X-Received: by 2002:a17:907:dab:b0:c51:982e:28be with SMTP id a640c23a62f3a-c59ea815e86mr1317592166b.26.1798550383671;
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d76.dip0.t-ipconnect.de. [217.81.61.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbe8asm864944466b.13.2026.12.29.05.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: krzk@kernel.org
Cc: andersson@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	conor+dt@kernel.org,
	mr.nuke.me@gmail.com,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Tue, 29 Dec 2026 14:19:41 +0100
Message-ID: <20261229131941.6787-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
References: <20261228131600.pil-v4-1-julius@bairaktaris.de> <a7ac1329-eacf-444c-91a4-b14db503d731@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 09:55:17 +0100, Krzysztof Kozlowski wrote:
> It was reviewed, are these above reasons to drop review?

Yes. The version you reviewed asked for two register blocks and three
resets on QCS404 as well. v4 has one block and two resets there, makes
the resets required, rejects cx-supply on IPQ8074 and adds an example.
I did not want to keep your tag on a schema you had not seen.

Julius
