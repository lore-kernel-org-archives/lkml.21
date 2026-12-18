Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584591;
	b=Tiz5G/Qvwv6vLOIB9t7OfuXg6V5ZtJyHTQEwYNpK3Dr0CcnOlvFZYlA/DfJwpGhIq87a
	 T6cY7qZGck+LOi+ECvV2gkvDQREUmH72Fr01xUtxQj52BzMm7h7L6zroNCvMpOUQxbBQK
	 ma2k5JXsusuzkvVM8qg/iybSsC9w46vYukAqrcMO8U6yfSolzefafU9wYfHyZbRxH9CeB
	 PDI2mGw3GKAoEZ2msiMQuU4622yBwbo9+jY3IAKg5m4mGiLREP3LirApxds+5zMJGDHGE
	 FfGz+gOxtc2dO4BCcErxFrsvOX9MlK2Py0uMB9XVHQWuzw2e7Fkr9vQNgczel+gzNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584591;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=lrmxUff1GO5Pvq8u8IMiDgep2fSioUtj6itP+dugxxqGaAo65ducZ/ElSv5ioylHyL7M
	 0uDhuqkk2wNk8ydS3Rxo4Jfi9/XT2OgVT953hSmcpF5SJNJ+Kg/bshqJVSlfIneWjcPF7
	 vfqrcuwROhq0dKtmZL9dDHR237zalJwtuyWKPOI/cGNrus9Ommr3Il8z0GGM6Zkq5vxvp
	 qnzmFRqIhy6JzqCWXhuAnJCKrgD8JqkUkDF37sOYfsnM7WCPUPxK56bYY90bZXjbqxVuP
	 ZS4hk4FRhMRYISEKz3Vv5E42GYuu6Pr61ZxF/DLP7/G2OWRSeovdetbCZa+wDrpvQSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b3NP3cm5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lhs7nJzV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF58606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF58606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b3NP3cm5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=lhs7nJzV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797584590;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
	b=b3NP3cm5Td/KT517oPWmj4bAgHWtTY0NnfngAO039zF7Qc92pGjArsBbpFfcMLOy2J72Z6
	J8AAyb8O711LQ2uwUlsOtRZggxu2XXEv9EK9Nije9tG1G9CAuaVi3cf0cPaPSfKg+GXaVJ
	RHUM2yaTFdyFxUr/TzuDK5uQcq4Jsso=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-661-SbEyHDZ_MxG8k74-kLuYAg-1; Fri, 18 Dec 2026 09:03:08 +0000
X-MC-Unique: SbEyHDZ_MxG8k74-kLuYAg-1
X-Mimecast-MFC-AGG-ID: SbEyHDZ_MxG8k74-kLuYAg_1797584587
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso1165937f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797584587; x=1798189387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=lhs7nJzVDzX6ZYfXHJgZ0FrK/ZKa0IwOsXK+3Xngn7TTsI9/QM6OdAki3crj9efcPw
         AQ2y+iYm1erBXUBm7VT2/RjkL8LkradxtRkksueigFcep+GUdCE2BDrPckvAjqK4QGLS
         ITDC1s8PJQdLf+5u8qkkxwUZI2qA8aOFW5sRRORxKPIT5WpkgRIxHCttbkhusw7/tbHw
         sCqfrULKdRoMqCih04D/YP+IhhN8hS3puuKmaQ8uSvToHI2wzBYDNPIsCjRebdZcnXeU
         dfoN58/ag0k1YCIMBgsXVAAjlZZlokdc1sqtsMNMrVnYOAxinwljc0Kysp5XrIE/zr+4
         ySuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584587; x=1798189387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vZSFwL7YvkwZ3LXPWZb2v3igsOj+ZI1jVKysEWvAiwA=;
        b=XPFi+zGP7MdjOcIzwvb/RnTVERbQWyRxUdjEXPPiiP8dJJKE0a8gKLTPEhkUY2CHj6
         hlI9U4POhba3dRKxF4vuYwBYf6za/K61eyRur28dfMzvultVHY8tbauo7bn70KfNGK9z
         WQ5OwnUuxxhf4I1l8MJjjAFcZi2ntx/kSzCHKtQFWxx39JJbKlczZYpwVGxUAEzbCpY2
         GoX2cKlnUr+RngmsgnpHcK/E0ynHPKAukwK7I7Z2CQ+1iYHCHI0ziF5KCL7oz1fZrPmN
         7jb+dQEydY5bFixBCTdoBbuR1I51e6kE01xewDXwhzEpct94PhWZgFOWBgh46te/S/r3
         +ESA==
X-Forwarded-Encrypted: i=1; AL+hErEhXCgYd3vh6mvG3k2KnktseyvH4PEFZSt7Vl0crtkRqc6q7fdW/jFfh9s2fdhPQ4URiFDXIe3+b1X8LIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeQEZsBdwUnjg+V1HWCevvKuNwevbV4+0Vpb0JZXuVMfJ4npLP
	luUcO9gBBq+ZdM/eyQ0Q0cf6zRgQfnpDdhvW5zWU7uVxvJRDMKCKzvMk+0pChAVHwZeL/lGmzPt
	TnoCC+yBgCFNhlM/a5wGWpcC4QWq2aY8xZX64pAQNnwqNOYhJXCyzJOKeEDpfjkFxaw==
X-Gm-Gg: AZFdTZfrfDnn8cKhLDDX8B5GT+k7hVu0lPaits5Y/k0TvDKLO9XkaZkRvBzt54J48G5
	Wv2VygWDn59d61oXa272AMpNAsUfA8Lh3jF6E0m/rQebq6f4nHW2zx53ckE+AhhgI91Yzht++Uo
	DJOwMBm+dqoQbsdDA0+jAZOVxVqkmUIpTCtSzGwFQmrCAK5g0v4yoW7/HRjg5wa8+o8MaGw2o8W
	qPqm6AWHOwS2Q0S9YC82TPEeVaxQJ1HYmwVPkoGiayXD90aNYwVKOZ1+YRz2zGQV26WUjAE9VSJ
	UA7dALq4pn2UJIre5Pb5wQ/fzK0KBixg87E9FOu2vlpK14AAv/cxsQq9G8wYjDc6J3vS1KXRJ2c
	bueB/+2DrYJyPG71LCBZEV9xendbktjoVCg/JSbd/R8CcxG2Ys3xW4TktrjahxNBbfd5vM0zepj
	ia80NWJh2pBZyNQAlpHADStWu19C/kvEKfDxrrOB8iXXODebtAAEDoe6Dp/xYsHZzFF+ppocwJS
	qQwMKd+P5CHfOaoKMNDEhqFhrPJzQIIf9QIhlO+0H+Z5hCX6lNuWhbRRPxBnzhg6w==
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016781f8f.55.1797584587000;
        Fri, 18 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a05:6000:2508:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4ed7201c65fmr2016735f8f.55.1797584586570;
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89f134sm19571686f8f.19.2026.12.18.01.03.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <54541b31-6364-4b6c-9489-3f191196e1b6@redhat.com>
Date: Fri, 18 Dec 2026 10:03:03 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
To: Jiayu Du <duge1256@gmail.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com,
 lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, dlan@kernel.org, troy.mitchell@linux.spacemit.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 p.zabel@pengutronix.de, me@ziyao.cc, linux.amoon@gmail.com,
 shuwei.wu@mailbox.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org, aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
 <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 16/12/26 17:59, Jiayu Du wrote:
> SpacemiT confirmed that setting CFG bit 25 enables auto-zero
> calibration. With bit 26 clear, TSEN reports temperature. Setting
> bit 26 selects an internal voltage for debugging.
> 
> On my COM260, bit 25 was already set and bit 26 was clear at probe.
> For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
> TSEN. There's no need to toggle them afterwards.
> 
> Would you mind repeating the load test when I post v1?

Happy to repeat the load test on the Pico-ITX once v1 is posted.

One question for v1 or for the SpacemiT thread: does auto-zero need a
settling time after being enabled before the first DATA read is valid?
Is the 1-2 ms channel-settle window enough to cover a full
calibration cycle?

-- 
Best regards,
Iker Pedrosa
