Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284110;
	b=ZvNtBa3lcIN0XjSKsjrTRhThD6NKLrvVT5yyXrmyKr8aJGeHmSyRf0bryyzjt/fZZbdF
	 7c13ekxHLUg4W6E9XnHsIIpOMssM1wWwnMQ5y7rx2SmX9CkRL5o4IRKFsiIMj3WoNCpJ8
	 tcfB443Kva43NijC1QwbbwId720NzgjV6qnFIcRSluABGX+agzOUG3WEj4dh4AAFZHwKf
	 FycbOmuBf7cIJAJgxbOcNjvlNM6FXEr5srslrQT1+SlQXqFvUe0X/CB3HMk8yca/CZMcO
	 dg5vUUDWMvtBru2zym4xidWyqNPXKUZnxzllef/BdbxmgS3wXvmsXfpZr7t7dZUlWxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
	b=OWATMrExhMvBkYqq7Log9lcXghJSz9Ftdp253+C7Lj/AasmKky0zwlJFFGvLL/Bai2R3
	 IuIVMjVRjNLY+mrNx3T+WVsFIGXvE8iCVR4l/18qcA/EhEtBATcMI0kMAJqcy5gn1QVqD
	 0MSIG8J5ZQf9tSRzHQFPjkuvQ12Id52ZUxekrcnUc3TJO5Ix0/pFQ0SoKMqmp0wFCHd6w
	 G2fV4CaTojGBH+88QrsdIIB8diaUFpsa68k12a6atZ4tanok5c+la8R+7X0ZYs4lnY7aT
	 0iDmomlimn/472NE8lSwIrgWUnb9ryiK9mavSIAzLTJJqqo+r+lavMZG+151iOflY+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lUH2u/6E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1354606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1354606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUH2u/6E
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so1176821fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:35:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797284108; cv=none;
        d=google.com; s=arc-20260327;
        b=em9/mbD0wnIaEfth8YAfFgdni3oyoNcL16xxLwK+3uixSrL0T475rLz45gFupyHHRC
         LINxmbn/C6eEwACCzyFFvs1MYsZcP9bw65a+RIm9Rd5LhhFoj7C3UiuDG8LTCpw2Glwe
         +SbId6e2qTvR9SQATCUUdZaxcuK/3lG5qk9+GTOowq02V4T4eZRFm+7ts0qBGPCPjuIM
         njcXYOkJC7y2VeBkZQ88CT7lI49sRh1XGJCn9ojoBgKqN1QdilFEzIpRw0Qji91FdRgZ
         To1s0KV5PdP8hRjxOwQs3FZWtf3ctivBjw+PJdzhKdqwgQsHXO2lScWjN6Cye4pND1km
         766g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        fh=+P7od1s8eC4D0yfHUEjC7fdb7GxQvHncYfRrdKIbqVI=;
        b=p2vvECjpC49dMujmhAAE/5E/IkHTa4bhZ3UWE9FwEL6+P2zCrfwzn/1HnSno0EF7Id
         cZmmfReSVMS7E9aF8/FDoygzlMUmVPIQtottnVtwvJtDOQ3meENABECQdrN4zPvPJAf5
         rZAec7mGpiZxSvtITbtzyscuOQhfzzUHg2gtjKNGrfISFYmaQhZN/nFF86zdRAi5BGMg
         ZEOEYCJRXT0XYZKsQW8QAXerbJoun7dsrrI8SmIsoLV5DJgcx2D4B4fbuH48x0qfUf/n
         Nz71Fkx0tAOgiQnYWQcibJiKurNPtIb0TyQUD4EIXfMRn44BL9NtFquC4sxmtz6iM4Ua
         Zb+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284108; x=1797888908; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        b=lUH2u/6EgzuyoDZEKtORzVE47SlTL7FvplZVxlrM1AwWHyD7LOncsNXro0u87z8/dS
         6YvfV+UT3FiN3KvQwP+A62KaJjWwd/UUOgyby7Hx6kOvrnQW/AMz5BC+DBF4IxU0TXsU
         pIrzIbiiIHemZgakxTru6px925A+p9uD9JwavvhQ7jW0++ceAYst7K2s9iniB7hVIwrf
         LWdvkPVx99C1LE9exHAWmwE78nbvti6x/ow2fRdBpFn+U6OAJN3Ya8yBtzL7JH5vw6yh
         fAzDvvjh+VQBhgB6Xfsg3dwfimkYGp8P4+sB35Bw66eIKqNJLJGZpw3jgaJ1Fe++EFBx
         fg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284108; x=1797888908;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MKkiFmXjc7CpyRGH7SZSDkrfibAilBfCGI7I/qAom1w=;
        b=V87OAqOgId6be0e2xl6nPiz8Q3YnI5JBGgUWNBwpVCZ1tDOi9CP/cCOTDf2DDfKmYI
         LF2G0ABPZiYoR4EYkk8PwVGqmpzsOLKEMUePJWnJxhLS9fNMiGFNGrNXcvG7I1qTt8u+
         wpG4yXAh0gQjlKEmvP0jNyfG8mlzIZgh5i5Ngg+S27n/+3gLKZOTDUVJWffQ7+637/vl
         YCrdn6Wdk0Uk70OP8nzsu926Lbkbzy+NS3vKQXIJYdwK0zGguWoTeZU7NiWAbqXytXhk
         1FUghBz6LKFqJlUVxq89hPjJe/HHYL23OJp6GOSnBXU9bjjUSZ23ccgs6nLC4aeJ7rrk
         9nTQ==
X-Forwarded-Encrypted: i=1; AL+hErG0mMwHOQ5t+y3S3XhzfpTgYCdJQU3jORjJr4a4ShdbEP4A7/Xqzlu2k1Oi8Nut9WG6+isATSTqX0E8PRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTMIUjM6zEIewVv7TDJQSzcmiVJqmGh18b7v4xDJ2Zi+cXjdsc
	KIfxXLDZn1tVNyOofnbzIt6Ox64KwSKphznh7ehFlT5GVLEfiTz7KfOrEV4RmWa2WzsicQvLyB7
	J9itfSexLjEAlp9/yG37ZaAk/5xN6eV4=
X-Gm-Gg: AZFdTZfYBCvpC57cjaMEe6tNY5hQFn/OuEFW6crp5MoWEhRFTd4SJAsb1+cmAZVQ+Gz
	riFgWllWnrHJPw3Z2JZqSt5L/de71kqVEFhVMui+iZaq0U66pG1MM5ku4pJJQY/iflsitLCU1fQ
	1NU+fwJUKIzQbvtooiSeAH+ody3StpBCHgZr/jmsCrZ69Ays/wogOqOWujGyJl/ueJzEsdCQ2ng
	5Q+P7c6twa8qHfgvPAy0nrIlRsq6gbmLVfITmcAOf2ozvg+rdf0zAn0McOYdDX4GAzyUg775PY2
	ORIQzJly3nLlQ1O8qZWOmbU6AmhE6IXW6iseMKjuQMInZQb3gqgSSyPE0pcy+E5PcYVIQ4tx+cS
	mwVebU5Ui8U6mr5uDIO1ZjQ4gxej9u7XwtpacGyutn7By3kbMcp3oDSFoni1d7XGWSmrecEUm3x
	/xUbv2BGviB4n2qaGKGg27W0F1KzuA+ZEUB2/Wxfs=
X-Received: by 2002:a2e:9a0d:0:b0:3b0:2b04:e3e2 with SMTP id
 38308e7fff4ca-3b871bf3c55mr1324551fa.3.1797284107722; Mon, 14 Dec 2026
 13:35:07 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 16:35:06 -0500
In-Reply-To: <179681961181.3148.6741049814710989823@kernel.org>
References: <20261206-qcom-ipa-sc8180x-qsb-v1-2-07c845ffa369@gmail.com> <179681961181.3148.6741049814710989823@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 16:35:06 -0500
X-Gm-Features: Aa3M54qJosA-HIa5wA1dHAZob5naxa602NXheHUxeKUyZE84Q2LwMbK70lZPrz8
Message-ID: <CAPcTEm8WOLc7T7ruztF_wrS5woq5kwiaCyfxWnDX+zV=4r=X=w@mail.gmail.com>
Subject: Re: [PATCH net-next 2/3] net: ipa: clean up IPA v4.1 configuration
 data style
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, elder@kernel.org, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:33:31PM +0000, netdev-bot+sashiko@kernel.org wrote:
> With the designated initializer removed, limits[2] is zero-filled. For
> HPS_DMARS, X_MAX_LIM in SRC_RSRC_GRP_23_RSRC_TYPE drops from 63 to 0, so
> the register value changes from 0x3f003f00 to 0x3f000000.
> ...
> Should this entry be kept? If the change is intended, could the commit
> message describe the change to the register value?

Dropping IPA_RSRC_GROUP_SRC_UNUSED_2 from IPA_RESOURCE_TYPE_SRC_HPS_DMARS
was intentional (suggested by Alex Elder during review of the initial
SC8180X series, as source group 2 is unused and allocates 0 packet
contexts, descriptor lists, descriptor buffers, and ACK entries), so
programming SRC_RSRC_GRP_23_RSRC_TYPE for HPS_DMARS as 0x3f000000 rather
than 0x3f003f00 is expected.

However, you are right that it should not be folded into a style-cleanup
commit. I will split it into a separate patch with an explicit commit
message in v2.
