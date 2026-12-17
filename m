Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532669;
	b=vV6ExAwB/kjmyx7qxLdMSo2fbt6cVUDrr0Zo/wmf7byjeSU7K2BCxhtauSVlKa2vjrIn
	 lCbB4A/eq2h5XeYi1O2s7LCsIpVidSvPF/zezMQyBUjpTuXniWK4MJi1yuUl4Y2lhdrVx
	 ZrBSudDfh5RgCqasU4IfslZSMgyTaCjrlSLxJ1cHcr/wF4LWeuSAzzNE3Y1A8SUjXVVG9
	 47X14Ex9k+qAc1dufH57zIyVIikGPpBSxvxteMdwEOYQjTMMqNDum+U3944eoM7CIb6xm
	 nUYfEe5jD7BV+gEtx+Tpa3DA+FAwOwKpfEPJauNm/l1LrRX7vccmGEOZkzAIPLGgSsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532669;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=yrapWlMuffR2mqwlhA36w7HycVYMcdM5N+CPYPHOD6XpIQFGRofvDTl5SDh2t7/MHQkm
	 viWuX/E/KKV3xalmC7VVedYV25+00m5VgSIqg8PEwgxfn8zTNF9x9rAgr+7lV/Fr9megb
	 UlTsQ9tUp2ZLH+SsniwTfy0rMBZHRypVMvJN/lku93YJOJ50cmuRHLIhNAtX8QT+0I2in
	 /p1F49gLxJnf2YE+Bnr9fV5kw2Lhf/jf5wN011bsE9FxwLhiC3Yvhu+r3jEzOc9cHjl99
	 X3QVaIeEgTJG0K9jvgRRuWFEtAN6KHYd7JTcRyLtBslkv8EHVChY6ZYrhwd19t4jcOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hyo3I6cB;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDIb+C5I;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BAD606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BAD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hyo3I6cB;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IDIb+C5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797532668;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
	b=Hyo3I6cB/fU4CDieDxuscn3/kMbUCU2rQCbL82NXGdc3JMHVH1n3i3C15IiPWtZ4fmD3/8
	r6b+JXb6zBaLVkKlrNRqHmyht5feJS7S5V7HSYTXRsYULpZ5oEGmXBllHFBd5VZenempoN
	lCKS/PdDtAh28cb35x9GJ4MWy0I7rvk=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-227-u_BSpo-0OOaNLJrNcfc_vw-1; Thu, 17 Dec 2026 18:37:45 +0000
X-MC-Unique: u_BSpo-0OOaNLJrNcfc_vw-1
X-Mimecast-MFC-AGG-ID: u_BSpo-0OOaNLJrNcfc_vw_1797532665
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a16dc2323cso9890295e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797532664; x=1798137464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
        b=IDIb+C5IxuPCIWvt4T8COFc8dxNWi1onScy7jGIh4/BIUu0mSE2TUSF8OzQuCf7eaT
         zAiS2MRYwTp3VY140lm3kYKvxf0YhG8WUfTtvFvH9Z/cTmq69kkemmJMbtw6GU97Sjyk
         Jc1A5qwrXY9Ee7JaeCSJ2GVzm7TMQXzUxV/hhxs5AKBldakiZpR0bJ3mqmz0lFCV+W8G
         mDfFKTDS3BqtuXooVYnuZ9EdIvexARj8bCl8yfLpTHh0POMpE7V4l7sDVyoWn4fbltTT
         VUnqTZu8mhm88zV2/FZtGhzIqJbvUigBvueACvMVD+/cG6aohGqvBmioK4dqLOPJWPLv
         /HsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532664; x=1798137464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTtrNZejDmvWE4Bebz9/p2VX9iOejobkd2FPUwGPAGs=;
        b=YzlBOEobCKRNS2v978+RYRCBhyIbaSl6+MaHa26kdzz4mbeyXSVvxXd7LOiPNrLiza
         AYlt0mzL1cBYBI9Tu8SamjBHPkz2CEDJekCKwLh9MyjtLbyzngiJ7OLgyDi9cNL+IURm
         hK0Gl/wToA/K2v6ZE+ts+xzhApa0mk0vBMd8YYUkaQfKvKB+gpD288UC5jQeqJ4vjcbg
         Mu6GSTRzKU46V6aM7/x+b4669w8VpiDXJhvmuhvLhP5wVUb4HM8ESBrkCubxtSajSOzS
         BN8oqJkevWNQ9kNuuy40Qd5WKuOL8x25k4YcFtNFRi4ZoFxJbYlcmcKX80Fs8XbPQCI5
         jDpA==
X-Forwarded-Encrypted: i=1; AL+hErHK7LcHe2hwMw6KhfvLzWLU3ocaWuLgJq94eyt5qWk8it1iy9exthxKtfopa1pDtm2CLGpc3tJtaHq2Otw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/caVq/HCk5pzmXRQUV4VXZCm62Hf/so7BmjwFnpkIlKqmd7+M
	hRh0sooOKlWlRvYRphUVHwlA6cAMA4nHp6LUhvonnJSlZCBsnbTCvZ1kw0y5aaa54z09Fpudevm
	HA1Is+CUUqycgKNA0Deq6AAs+r42qXDCxdxk+qEYKQIwK9dVUM5zbTUiFc4nTo9WZ5A==
X-Gm-Gg: AZFdTZfrK6OBVaHCIWtHmJ86GjEtn4MLddzKlzZZ/DUSSQDYyGPCiG4aw2HfsXfOU+N
	AYEaX96eruMcE+EBgddENo/tSybHxNBYsfOdKyiUqTO78SQM7OZIaR/owykmVlq8eQzWE6zrBqr
	PgZuGh+2sZ+tJ6Yhv/NOIuAJgnnvxhpHC1jDWTlAJLT2DpVEn7IR+KnaDb/KoBfuAw7fkeRZHDY
	OtFbuz48vqcWFenh7xO8UEgs9GmBZYZZq6MZgK4hcFdUWdenANwnSPBcWrw06k00A7DKBM2BqXW
	kqt37bH3v6YGBNJ7jMaah+I3Aqca0PfCijYs3OM/h+q+gTl4o//DxAv/lrU6yttIjRvu65ISapK
	FMTB/nr/vW6NNZdA3TBRE8JuRhc0d1gegEowsgFdCSh3MlSNiKT7Y+jO+mlsypHEPayNJ9G1jFr
	uhwifUe+6/BaEECGx6hw/K8iUnEY/MGrBJP5LGj6hy6CCzVYw5JCr3TTI=
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16298185e9.4.1797532664665;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
X-Received: by 2002:a05:600c:3f14:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bda312216emr16297685e9.4.1797532664264;
        Thu, 17 Dec 2026 10:37:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm253094315e9.1.2026.12.17.10.37.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:37:43 -0800 (PST)
Message-ID: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
Date: Thu, 17 Dec 2026 19:37:42 +0100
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
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luiz,

On 12/16/26 03:31, Zijun Hu wrote:
> Broken HFP over HCI data path is also reported for the Intel btusb
> controller 8087:0a2a
> 
> Core spec requires [Input|Output]_Transport_Unit_Size of
> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> but this controller rejects 0 with "Invalid HCI Command Parameters".
> 
> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> controller.
> 
> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
> Cc: stable@vger.kernel.org
> Cc: regressions@lists.linux.dev
> Cc: Kiran K <kiran.k@intel.com>
> Reported-by: Adam Reeve <adreeve@gmail.com>
> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
right now, do you have any objections if we pick the fix directly in the net tree,
with your ack?

Thanks,

Paolo
