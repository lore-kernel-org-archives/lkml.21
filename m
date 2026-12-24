Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108021;
	b=yAKZZ4OzOb6NMXMvhSPBwBZufbeWtskm80XoVplq7zHHieyFjE8qjGeHTT7ep9F0xau4
	 66Meg+jubHqOnDEwLZXKyu1hWNV/S5xbb6IEv32g1xKCXBnwlX7CFf1AHN0bDtEhA27lG
	 L1Kou6c72B4LqYYwbFADTisCd2LYnrEmV60eaxoSoKtM2sVtwQSAdqtw0VGnDWQsW3nk5
	 HMrgYlbBuR7TM4ZkDXUZ9+zHe20XXGv9fpH8Wkn38kTr6MnJjIalBJhhYQUSp/Sdvx3JD
	 cBsAh3s4RxYldYm10M9yHpSBfNQtmDQ0xo97lKZU8tM4d2FhcYEIienSHdkpRu/C3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aZKFWJKYxE1mqQNHdOaalcaiWt6yKnIQ/zuRjXWb89I=;
	b=Pc44KyUH3TVm9EFA8n+lXUEde785PuZcoUL1IXEevS6kzDDo6f5f5UzLVQPrnyhlXjjD
	 cQeElMbrKjWueLTBOCcg9PiBGN8DXMZwjXziSjgVRgpcXoTLwe2YnaTHlJIyoNNC/7bXz
	 fVUiobu9TP7pS5ViKWv9qdbgsz7JBgbvC9Ee158cyQbZiEEN9jtZUJGlzhzOBc9Z1nLWM
	 y81af+s1dYMBB1eNwjTIrxvW58++QhT2Z0rktfP21yl7a7s0hg6g6+7J+lq+KR5Cr7EF7
	 2E8FUn1rtLvRcu3o7oVR3LYkoPRZYd1rxq3yP+BFjVyfoBinJUUn2MQuKepZPDk7iVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWGdfjs+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE98B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE98B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWGdfjs+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so25248895e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108019; x=1798712819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aZKFWJKYxE1mqQNHdOaalcaiWt6yKnIQ/zuRjXWb89I=;
        b=sWGdfjs+QvqXZqlfLu2sI7/ZH4q17MKmKIvUQRb2rjlIivtOK6YR06UkyAjbnzlVPw
         nMAeqPt51hi2fqhr4oCZP8mFYy2W3PRv66bOkaaAyJnLQ2xQznQvYh8ZuUjsSclpwk/W
         YXMWortql5S1XPNB1MmxOAvsoc2RoZFpqMCiaFQYK57H63JnMi3XLyxoSXtbH+kMVBEd
         Pcyelph7ehHm3HaKxvW3lsupvrQuIQ+WhcPDskmeAqg90KzEDEjWxt0/vmYoFKgJMhW3
         adnXOuCsCNu4ZLNIsDu1XQZCjO5Mi7VSapwHnBQrrA5CgrTN2N/o0sDlK73UaNkKn/wO
         btGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108019; x=1798712819;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aZKFWJKYxE1mqQNHdOaalcaiWt6yKnIQ/zuRjXWb89I=;
        b=EzmtH45F///e2qUwAWlGidJIxwvj/xZgwxqcGl+mJ0Ocxd+BMW4luvi91a6Z8rWc+m
         F1A1hvu1M3wwNq6QASibBkDw2aAWq/MVtfCpK2TSK6ELwkQsb4I0bXz4nBijEcw/ljPb
         oEtlyjn9T46XnagnJNB+zfF2lpw3OgNbOtmVWmYV8FutEoCtD0kFWLud0c+77tOvq0c2
         68C/qJX9U6z6LsrFyY5ihQjbjsQB2Z3oHD+vG4OEr4h3mvHUec0KQ4jau3bzYy/oZo0H
         hXhIzrq2spKsvOzMPgoaw5OVyHL00+q5FoUwDxqRtH4Q1oSA7YkX0RzJm02GHCTSVUcI
         bapQ==
X-Forwarded-Encrypted: i=1; AL+hErGKUULY0TExNRtC+KdxSg4l7v3nfURcNEhG72qK2KNsxU/bx6qZcK12/Muj9Zt+ZHHPnU+R1CVvHyywu6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaFQGT2BUxAxnAjc2MlIHl2L/C2jq5uQoDS4VfcLn2hN5dOXQn
	adTuKS2atQ45qH9J7D9cy59OZ5sYInB2Oyf0C19R2WKPDeGIFIgfMtNa
X-Gm-Gg: AZFdTZekk6GtzaLI+JKBjWBceE142Ygbr1KZkXokx/GvVE6y76yeszj1BPO1BwU02xk
	x+IOngPoydBDiX4RFNFx4P6Vqav63HKv+kUyNLCINxSnM1Y3nMIL1v/vdNcpmQ7dTZKBESfEDbO
	HI1bwX4hGrAodZ1LD7q5bhkizfHF0VEck5ObVw3RNyoR0jYIV4FMmBduXg5WOY7zpWX7uns+/rN
	1f3kmkbjYHZ6dyguEVDU3ZMWlQ9MQZuQfg2BB9iEq6AREeGSYH4uSydMCLc9kAU1ZVs+dn+K8Kp
	kSwIxWu2viz8unuwSClCxNTUZMeijSFOKxBg3e6YtVOzSHGt/2jabE5jl6fpQjW8Rtvj/f0mUzg
	dUdDp3gxJgI1VH5FVTbdJ5omwvC6nxa0dL5LJbhOsXE1ioCk8b/QooxNtVQo6/jv/ZTRNBuBtUL
	51Q62VXRG4vTuElevuCRdk2oTt9+u13NN7+TE54OxSYo8uEjaD1/bdugrUdcQuuLJdCpxcpUCMj
	RS2QGop68+p4h37cGY7nb+oDO6KDQB8W1HqWG5tpW3/HD6+fCYHQow6ydttF4AAcDkphlkzCkfH
	AnAfWmAnbUKNIjzVbVm0y+3EOQq4ZgRsBJPcrhv9tHTxzstYuveEVo4fsHauPGTZhf7QXy2YAYt
	7f6Fa94fyTn2MPCs/WrD1atNvz1gKSCLLlSc5xg==
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr146194105e9.21.1798108018987;
        Thu, 24 Dec 2026 02:26:58 -0800 (PST)
Received: from ?IPV6:2a00:23c7:df82:3001:f120:83fe:2c65:7247? ([2a00:23c7:df82:3001:f120:83fe:2c65:7247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm29367773f8f.25.2026.12.24.02.26.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:26:57 -0800 (PST)
From: Paul Durrant <xadimgnik@gmail.com>
X-Google-Original-From: Paul Durrant <paul@xen.org>
Message-ID: <cd3746d9-6dae-4559-b9b5-eb67866b5a5d@xen.org>
Date: Thu, 24 Dec 2026 10:26:57 +0000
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
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jgross@suse.com, jbeulich@aol.com,
 sstabellini@kernel.org, wei.liu@kernel.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Language: en-US
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 07:29, chunjie.zhu@citrix.com wrote:
> From: Chunjie Zhu <chunjie.zhu@citrix.com>
> 
> Wei Liu and Paul Durrant are listed as maintainers of the Xen network
> backend driver, but neither of them is active on it any more:
> 
> - Wei Liu confirmed by private email that he no longer works on
>    xen-netback and agreed to be removed.
> 
> - Paul Durrant stated in his QEMU MAINTAINERS patch that he is no
>    longer actively involved in the Xen Project:
>    https://patchew.org/QEMU/20260224112215.83355-1-paul@xen.org/
> 
> Remove both from the XEN NETWORK BACKEND DRIVER entry and add them to
> CREDITS for their work on the driver.
> 
> Thank you both for maintaining xen-netback for so many years.
> 
> Juergen Gross, who has reviewed and fixed xen-netback patches for a
> long time, agreed to take over as maintainer. Add myself as reviewer.
> 
> Link: https://lore.kernel.org/qemu-devel/20260224112215.83355-1-paul@xen.org/
> Link: https://lore.kernel.org/xen-devel/73655b31-46ef-4492-aad0-11302e3c30d8@suse.com/
> Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
> ---
> v2:
> - Do not mark the entry Orphan; keep S: Supported (Jan).
> - Add Juergen Gross as M: and myself as R: (Juergen).
> 
> v1: https://lore.kernel.org/netdev/20261223020640.119272-1-chunjie.zhu@citrix.com/
> 
>   CREDITS     | 8 ++++++++
>   MAINTAINERS | 4 ++--
>   2 files changed, 10 insertions(+), 2 deletions(-)
> 
Acked-by: Paul Durrant <paul@xen.org>
