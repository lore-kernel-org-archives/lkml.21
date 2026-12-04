Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414819;
	b=ZQRSZJoMjubEFVv4P7kB+XQyWnj5n5no42NWE0T/kUBgbjDJPSp0yF+M4fV1bE01FM8F
	 uimH3VZz2SlZL8OGaCydyBdLEfYYyBi1bRbiPfKVltYBTRndrj0R0cjDALwBUezCZQ+cG
	 sSLUv3e2RqhjLm4aW9TOMFB3/3MmuxZslNM3Fdkch65E0oZQpiyocL4q2aXhzr3Doy9Ov
	 M5tDvg7yBkSt6qqTuXB6h6XXnV3cSTP4hW9KJC/VePT9OnMTaVjddqrBVt0FW3mggw/vy
	 +kf2wCVm1KLtNs9rsZh+JgQLmFMlbsvAyTrFrdItf7OlO5Dy9uCp2yhAyBFtZYxuSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6AGQA/CxCGZjMlXZ4eVmewK9NTJuHsMr3F2MyCWcJ8Y=;
	b=MTT2yQDFWc5/H04U73Hdv4bqlQGa6h+tE40ZAUKhCFsJEzFfLpVm0tQRbUsfskGBiSW+
	 TuV5YsSdDiwIRHXvsddVFXAupKdn4bVhXmuoft62CDspZNzQ9fLKkjAhNWbsMx0WoVh78
	 zcU2FO9mBhehdyUXNb8VOP+FPZLbkx5t1Fc9ahpguPUfTC4tX1iNsEeAuhohnsIZKN/6e
	 LH+6LETgc3n299W8bJRo/J+Ji83P+U6hJE7tSb8AsfbUsOUfcUr07K9hNcRHq5QJ2tiUq
	 dJqrle/8Rh+Z/zy3iTWK3dW0rI/h15hK+27AiL9Rtp4AQ+RyhLhQqcMcKfn5Mu9daeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ioD5H/jf";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3797E606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3797E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioD5H/jf
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0621eec70so10120975ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414818; x=1797019618; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6AGQA/CxCGZjMlXZ4eVmewK9NTJuHsMr3F2MyCWcJ8Y=;
        b=ioD5H/jfLkVD3nGeuuGIO8MqwQp4UU3LBEEsJERVBsMZWCNXEiCBj/cSe2VZANiWRu
         yXS3SxU/5N2nmOG1ka1i2hCFht0eW2DxysGT3XEC7ECZ1uZVz7a9jaNmoEFGSn2E8h5W
         nLIK/PPMvD/7br/qv1peq/uE0XlyotcSv7Slof417AgFNGCALVQMl4lVDK8NUU6LIe3B
         Nl8fXyeLVRlGTnjT3k0yL9/Ym8zxBBpJKI2CRvSAEYYQAnBjqwY+fvPpFNFKE1hgHoJQ
         +D23Oblw9Lfs8Wu1kCg6YJuyYVAIdywOoZViUyLBBYS0Dx8RUJwxWKkOMNDrXBUZEHC7
         qD4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414818; x=1797019618;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6AGQA/CxCGZjMlXZ4eVmewK9NTJuHsMr3F2MyCWcJ8Y=;
        b=KRIpV4qEIPODt1wrxj0KUjcRoHXqNIr4laTFetqQxGzUSG8RWhWwID4BhtD1bmorEh
         +CGWB9zn7zM4nk//5J0pPUEcMym8zYy2RBp+Hf8BrMiIuCdycX3wCT8lF/KXc3ViIs91
         RZQLeQEl73PufEQgzjmErU7Y32A/IxHL0IVcUZrhtE3RKy6KdQq9diRLgsyDDhYkayPb
         VodIY2bwpH5UCcdf1+V5sA0OKVA0EMj/p4IeJ0LyznsVXGoQqX2IDRob8nIIkCKPf2YV
         ocbJdBhsFSESBxF8zBBAjPzNTsktkD3Hdk0/zwWNh0USarlqlhk0w1t9TrA5RJN6DX5N
         0TqA==
X-Gm-Message-State: AB4q+uEROOTNwXl6gMKFPAvTOjMVDe8On9dmDBQ8zGR1isP9VnkxjBUT
	+2sucMHBM/QYd5sdkWdHUYchIlvZF+DB072suIvyzay4fzSfmg+WA8Vc
X-Gm-Gg: AZFdTZclf4VkE7gh64SXXE/9wnPzIK+Sj9ZgB1VHer6cuzVSyXnsgauXQeOQLRpHXMO
	t4TV+B8GgGMOYmgY/eEYw9SxfKT53xKihOS0Yx6+zYASZcfJF9Vku5nvZ7KUdTOuguiIrHKN/Ex
	2e53HmqZ2V/Pxu5+W7g51ZE4QR21Kls9PSkJTVeOkGoflWfuHwDAwvx5YVybk+u4zVD+JvSq+vV
	6mFczHIDiOxuOeFfSclXN6AMKRqSMuvYfcZyMo0potnqj+SRAVNTuv5lxCQ9lQadnUdUBdcSz/Y
	OKcmSHaowxzmZ/bGp/G7yJIabCTBUAN/FVUnLsVFypQxMXQUogDhK9p/aei9WwyXOkuEZ2NeZsz
	a9lBbDVgbmijiUZ9MgMO/6HiLN54TxjuGi3aMfRAMGPH3rta2bJ7+G8eI+iiGkQZIQAUyltdIB0
	FBtJ2kDwMhvQIJ/6v34qik32PI3uqRzFuUUMYm6UtcCGjAGpN7GstxiW9p1H1e1Wcn6FxUuEwH4
	IdvIxqpcRQW/i6q0PlAJEfYWoE2AYDvaZGVdjkUgx2sRpfqOKu+EBhtgoyhs+LQ3gqzYTcptfwI
	hhhp8UtIWltxMD5cIq3zTSEwY2aTc352o+aBP3UQIREZfzr41Nhq7JRTtABLtMStR0dggrD0u5D
	8IRz1ApqCqLHvp3smLi+UAAi8AAoH4X0tsA==
X-Received: by 2002:a17:903:b0d:b0:2ef:e9df:2422 with SMTP id d9443c01a7336-2f1ba135b13mr26171215ad.16.1796414818324;
        Fri, 04 Dec 2026 12:06:58 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7961d31sm17479315ad.59.2026.12.04.12.06.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:06:57 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 20:06:57 +0000
Message-Id: <DNC7WM60THPM.17F6U8MGWR3V0@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261204042919-mutt-send-email-mst@kernel.org>
References: <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com> <20261201192254-mutt-send-email-mst@kernel.org> <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com> <20261201195613-mutt-send-email-mst@kernel.org> <DN9UONU9XA39.1482A0DDDYWDR@gmail.com> <20261202020853-mutt-send-email-mst@kernel.org> <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com> <20261203014921-mutt-send-email-mst@kernel.org> <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com> <20261204024719-mutt-send-email-mst@kernel.org> <20261204042919-mutt-send-email-mst@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 01:30 AM Michael S. Tsirkin <mst@redhat.com> wrote:
>> Apologies if I caused offence, and thank you for the suggestions
>> at optimizing the monitoring program. I intend to forward them
>> to the vendor.

Is it falcon? Known issue. Get rid of it.
It can consume half of the cpus just doing few parallel linux builds.

> And needless to say, should you have other suggestions, I'm all ears.

Did you try cpu.max? With systemd:

  systemctl set-property --runtime tool.service \
          CPUQuota=0.5% CPUQuotaPeriodSec=200ms

or by hand, "$MAX $PERIOD" in usec:

  echo "1000 200000" > /sys/fs/cgroup/<cgroup of the tool>/cpu.max

