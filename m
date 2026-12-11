Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961424;
	b=FF9KmylUOKXfucDO88e66ICGATYJXwwKk0t+1g0nr7oH5Hjb7OmxGx0ZI2Sqxb5uTFCM
	 VntYBx4tEeec4FPmaymMw0iMmis0q8xc/GDxDyOO/17zhcjoT8sMvR2maXcA9AEesxfBr
	 +PJ7hWgCgSQrcFjCd6calB5hMCi2pFyAd72KIrVkIrA1QDzCCePXjUwQBfzTDYIoMdcmE
	 UAtZLkYdzBZzMsekoDThkKcuPic5GQDLy95SMk1Py0la6Xmw8oqw7dv7sT253ekLwayoK
	 makde2ZJYLEN2t2XCgLpQWUqyF8ngGQCrdSWl4tCvakn8f2B4ZCE/Rq7IAU1l/YcvjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
	b=Rt4CJAyAU3L9zzRvm71CiYogeua4dY3AiUS9JwMpLWKSdAatvLpi2/ZIapFSXeIozj+x
	 tuVoRGkzakfeDU3vhU+rIpJaW70mMLlyYKxZ2fID152+tcVRL9tD7ml/wYVqc2T0Uuyuz
	 KhTDIYst0J/Hfg11Z2iTTn2xJaqHS+qyJbWV6KNILZEqdUjhKHybX43yadmdxn0Pk7Srg
	 kxCHYBvS9UC9jqAyOSXO9SD/oOZf/0C/vLVrUqSWa6mFXy1vHU6d9yVo3aywt7Ep7HY/X
	 yJ4Js3pUote2eClSe4lyQU7PnDrouz0cZy//u/h/WS6Ko0cAHpJ5T/55KlgHFaHB6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXaLQhV+;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910D2606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXaLQhV+
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso321799e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961422; x=1797566222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
        b=yXaLQhV+G2c4sw1TNZEcuAtY58AyR0StXQ5DPdjQIt1hxPTKMzmT9tRQx9oJ8rcpyJ
         dnIw4FQXAsGibw30OLA1ukpJaZw4c1axr7ZC6aAFoJbE1JVksL4cKex4qSIryfj8OJb2
         fWbgUBmZmygB6XO8QHNsqDf7BxNuwdqUAAw6LjEWQD4B/uRS8tYX7Kq8EhKBkyP06Eek
         DN70nvCZhCjDZckSOuCZkoPwhrthtrH7Zg+OfOGFXvzN+mdUF11tCxpEr9pRelPMnBMG
         fSGBMP6+Orm0OKChUSkk1xwt4EkS74rvE4CdeAG0/2NEm+bS1N/0JxFO2ohMhc3goeJO
         lpzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961422; x=1797566222;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
        b=HpjCqa5YkUxUHQpqZM44Tts87uUeAtMrvXj+HC/642n/V1gOCoj0EGl/EaYZRKdZwz
         YfzfK3wPVg8YjhwK4URfubT7C1mwAWz0ra9PNtMltAm2GmSNOKj5nP7Rt/ux9joGaMWk
         O+HtsR4u85xwnle/+HDEkustRIouTaXvKwYjGy4STNtUPHrJaiNNF3hDYdGCxFx0RZqH
         FecT5PMbKhijavaGyo4ch9vmSW0AX0DDLeZN7fQ5TnPT8kHBEtw4F4igHYjGLt9Idx/h
         o8RTJYVObADvXzdGnyntWeRvvAknWcyASSpCUkpQIXOh06YUzJplb60nxtnDGeBHazhf
         aLMw==
X-Forwarded-Encrypted: i=1; AL+hErEr4QpsXc12QE9/DPPWyyn6jbxhqptiuHpv9I65TcQqMYH+eJ34mi4FZl2ha/cMt71xguKfgWW8NNLU3No=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb5KRNNOpWz8ieCg8fkI/E8XPLEuBBYs+Wf69WQe1im+7qeoOW
	1TUXqyMJWFCMnOAiZt4cTYNiLdv1HQH2WcFeqNq/nTUsnNnmYjYFePdS
X-Gm-Gg: AZFdTZf4XHhAI8tV9aTGBGT6dzraqPudiv1f6q8qdDxFDe9ePejOH/5MdDT+zP76HZs
	bWTcaxyECB7vcB2PyAHItnkjz8wmRBxqjbOA2GW2cgtUUQyhzu4WRjBSumcKOeYIm+RFoq2NmKF
	6AseY/3YAD0EHvWGALTuIB6Uq67IK3FgJlPewD7ZvR0EzhWGvn2uXHRssYnJoWMJlOkyBBv5sqO
	IoNgZJuA4+fMFVZnJ8SbqdTDRG6Q9ClTnb1N9okJBZUmTOZ7GkF8oQ/kMaWOwUiF+a/HsF1MurF
	+Ky5nvt2wlJ06/GaJCDM5nN7g+oD1uwWelAimmwRwh6A1kSIXln3uM+QghygmAy51B8tVnVI/XA
	faXYNO0D9j7ivTG0U1rZ5XjPpiWTP+gD4iqxuTqrOR/qGYAwUMakPPD8Uwb+qvU1bseDMhNRYjg
	VU5+S94C/DdgqHCnvJL9mxZgqM6IvzzCh3uo256fFK7Pyv3FWp2bfDw1v0jl3dZD4MVpmjAwiC1
	ShOMhna4GG83XFQIkko2BrBjWe1pt6FYiJc9wREff/4MEf4ORZjUgCjZqaXmQ0CFC8A8I7WLb6v
	AHU1ptRl/ew5l6t4tmVCtfqlruSAT+I0LNf6o9M4m7yA5emd9c4fQ3ce3zWVcBUXdJD70WPPgA=
	=
X-Received: by 2002:a05:6512:6d0:b0:5c3:a142:baac with SMTP id 2adb3069b0e04-5c505569c88mr270163e87.55.1796961421690;
        Thu, 10 Dec 2026 19:57:01 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a66c9bsm266900e87.79.2026.12.10.19.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:56:59 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: Matthias May <matthias.may@westermo.com>
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed ip6gretap
Date: Fri, 11 Dec 2026 06:56:52 +0300
Message-ID: <20261211035653.666630-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3d4721de-96a1-4f61-b06c-192059f4009a@westermo.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com> <20261208033824.215908-6-littlesmilingcloud@gmail.com> <3d4721de-96a1-4f61-b06c-192059f4009a@westermo.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Matthias,

Thanks for the revised test and for pointing out the ARP case.
I'll rework patch 5/5 using your version as the starting point,
keeping the changes smaller and retaining the ERSPAN COS checks.

> I did not expect a failure when sending "other" frames in IPv6 as outer
> with fixed values.

I checked ARP through native ip6erspan in a VM on net-next
d61ae230f2f0 and on the same base with the full v9 series. I configured
a fixed traffic class of 0xb8 and hop limit of 37, leaving encaplimit
at its default of 4.

Capturing on the receiving underlay veth gave the following outer
IPv6 fields. Each pair is traffic class / hop limit.

                              Base          With v9
  ERSPAN v1, ARP              0x00 / 37     0x00 / 37
  ERSPAN v1, ARP + VLAN       0x00 / 37     0x00 / 37
  ERSPAN v2, ARP              0x00 / 37     0x00 / 37
  ERSPAN v2, ARP + VLAN       0x00 / 37     0x00 / 37

The VLAN cases used a single 802.1Q tag with VID 100. Untagged IPv4
Echo Requests through the same tunnels provided a control and had
the configured 0xb8 / 37 on both kernels, for both ERSPAN versions.
I verified the captured fields with tshark and directly from the
outer IPv6 header bytes.

So the fixed traffic class is already lost for ARP on the base
kernel, while the fixed hop limit is honored. The v9 series
preserves that behavior.

This agrees with the non-IP path in ip6erspan_tunnel_xmit():
dsfield starts at zero, and the default branch only copies the
flow template into fl6. ip6_tnl_xmit() then uses dsfield to build
the outer IPv6 header.

I already have this issue in my list of findings. I'll follow up
with a separate fix in the future.

Thanks,
Anton Danilov
