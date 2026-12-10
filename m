Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917168;
	b=wYN1kiGPvttr//FUVUfL3khHT0TLVq8frWeCzx5ngMdQuI9vQhj0XVhcqAYgkhibvO1l
	 mvLntLrU9cyRjZa9vxaN/+xsX5RJvZed5JJQM9jAVGKIffY6jCLZr1xkeqRji27BYXdG/
	 il3ngziOgk0044KpCoaif0LGnXxJU9VGxUbAbPKZDTZ/bZ9Dij1fneVJp+w2xw6M1pWSN
	 0dzPpcKAl+pi5pHhvMWxNWz6gedNWXxsbp86OtleA+jjhr9zeAS8iSfR7Pxb4htjdWhqW
	 1Iy6g9h8g0nng8NALFF7UeGoqzCYbSnapdo8ign//wTbN0/G5xxr0uOgS/3HiN8FhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
	b=vNKIaHX7nWpGRFcrg7YuOk0tBIExcPk458vbsB+GIBnurdROIT5uq65VXZ9tSW2MxRyo
	 x1ODZ1omRq4CQ5Jg6fb812062OkChMEn1Vx3ww3O5St5EAxa+qz3T9xp6MEvJ5hkfSyns
	 A8gwrkIUcdsvxGPaWofMmfa6Y7Xc9qNpg+Wlu/iazlGFpS7KynBr+l6v+WrYUYKyEsVJm
	 /mXXEpGinuDrorP2IH4xtYiwgxfZAtoNNXjDRNTu7oZJcs8bE33KAul0qh9jr+gqynDN9
	 Gr2gO3YDsxtG23iVGcMQkchQ++/B+BmBV/93hGoRXnI+/Rwhp/ZBksByabocLyuvYUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i;
	arc=none smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DC260A2603
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DC260A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9gu+42i
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67da3aca3b8so1034553d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917167; x=1797521967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=o9gu+42i5jey9CKSCjggoaTjtdM2k0Oux9NoiAwzTqeOkwV+JREPumjWDa5O+TZ2wI
         a+d+2xCQuWPXVXNhHlWYVcq0AA5Dd5LIL3VZCaMb9bbQhe72W6r0NXt/vu/SotGLpsjV
         FTvvB/uZtr9zakzs7PwI1tMXwiWPk5q99jSSWeAJgGtMD4hTb607NqN+3rVwz+e9prrs
         PzWhwIELS45NMZ2nfmB2OQDGgxZkmA/cimBXIylTt/TglEsyJnfuD6JmIFfen+N/QDcN
         Mo5b5HT6TU1/PA6yZL32RYOgGIMy1z4Z7BG207OYtEntj+7P6ni+fpQJETCFY31FLQbq
         RZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917167; x=1797521967;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+73vJ2yyzin645axQpzs5vlhrOO11XTj3ISOFVNLB/Y=;
        b=OhCVdLlfYoQ/TVh5P547FtFSan2+/msBcTCyeY4KyoNunv5R3Ac/xWifx8qh/+If7+
         qOkv+Qw9rne/wExKwxWNev5ElJCTcpoyx14jvjO5pSECRt2qy3B4GM+Py/Gb+Ps10+7+
         6/8LAEezTXYij/QxCQGKXc3LzHk5F5Ux09NdVqi4hkFcrZ/rYzkksanWANn7Gpq3v5UT
         l33ZayZrvUOxxs2XbD6pZX9oFhWfGzUojHUya73dgGKlMpJNgLMAoybG0qEzfxs0rLHr
         UxY9Nidaz8dNTIIcmZUZ1FQe8eZd3L94iq0X3CgnZDGoEOO+oxP8/ZHMgQ55w/6+S2YP
         7wdw==
X-Forwarded-Encrypted: i=1; AL+hErFGf+sTKmqiZ3NbgPmRVoA21vT6avYEhN0fjxwmXJ6Dgyk5S8r793B8LleZ3BZ8aPA7CIiVu61IO0tL1/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b18EFP32gk7zLVFIoahFOWBhAyyukdaDwkv6An2kJIMjKPSmh
	qA2Nwcy4Hu1XpQYghcQM0QcTIdlnP1T/ugV77WDheyiqJXGxw31fGg/B
X-Gm-Gg: AZFdTZd62u4NQbTyk1HgtM2/dgQYtekjsmiZyYxsLnjUo+nfys/bHDEPjRxOBpf5gMZ
	4ck4bHFt6IKwaauJKirY+gkLDz9/dFpl9WrKkUXDqF1cHeG9+btxQASqos9a7rfItsxUa5WFW8z
	rWQzTf93fEvVOb8ju4JIpsDVFUy1l+sX+5wawFcDKXTTViSIA8YjcucqOk9ZkRv+SLCTs/+uWA1
	chj317S9vZSBf14dogKti0Ocm6Kq4g9AIbPH6x2YO6L+nx3bBaZizm2M29K5XV8BhcI3T42XH00
	JbsjCDBmVy/y5bSIFq5O2xalwP2QGmRR7bXZOnaIXXk6ooEWXrpYcQ+Dr0+hNAGUuKGDPAoqQMl
	LQwYi1mHXx1npcOFl+VpG7VrAgTLx9iYAFvtoM1wuujIzn1UlTTU8bjQCU9tH1yXrWk8dh9ixkG
	taO5e+Y/jJ8o3HEvmQ3LWHQIrRp/5xMOIT8uUA6DOiIqYSQ4LckX6lMB5fuA+51ecLle5ZZnKl1
	jM/Z0K9Gx8MvZOA41b2X7Yv9ZbiLIw9eFyKPcqSg70aZR38f9xbw++cJUMGVvftmPtPIj9pUN8H
	ToSbCaU+JF4PaRRqR/EQbY1l3lWucSP0x2U=
X-Received: by 2002:a05:690e:1286:b0:67e:8104:676c with SMTP id 956f58d0204a3-6802db11579mr3509599d50.85.1796917166693;
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb12cebsm3011696d50.19.2026.12.10.07.39.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:39:26 -0800 (PST)
Message-ID: <49dfb23a-4f22-464b-84e3-849755d4171d@gmail.com>
Date: Thu, 10 Dec 2026 10:39:25 -0500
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
Subject: Re: [PATCH v8 08/15] nvme: parse dhchap keys during option parsing
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261208-dhchap-keyring-v4-v8-8-78b559207d47@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 07:21, Hannes Reinecke wrote:
> --- a/Documentation/ABI/stable/sysfs-nvme
> +++ b/Documentation/ABI/stable/sysfs-nvme
> @@ -166,7 +166,9 @@ Description:
>  What:                /sys/class/nvme/nvmeX/dhchap_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_key
>  What:                /sys/class/nvme/nvmeX/dhchap_ctrl_secret
> +What:                /sys/class/nvme/nvmeX/dhchap_ctrl_key
>  Date:                June 2022
>  KernelVersion:       6.0

Hannes,

I would like to come back to the names of dhchap_key and
dhchap_ctrl_key.

They are new ABI, and the file is Documentation/ABI/stable. After the
merge, the names cannot change any more. Before the merge, a rename
costs nothing.

I see two reasons to use kxchap_key and kxchap_ctrl_key:

- Base 2.4 renamed DH-HMAC-CHAP to KX-HMAC-CHAP. New attributes should
  use the current name.
- nvmet configfs already has dhchap_key and dhchap_ctrl_key, and there
  they hold the secret itself. In host sysfs, the same names would
  hold the key serial. The same name with two meanings will confuse
  users.

The existing dhchap_secret and dhchap_ctrl_secret attributes keep
their names, of course.

Also, the new attributes are added to the existing dhchap_secret
entry. That entry has "Date: June 2022" and "KernelVersion: 6.0", so
the documentation says that the new attributes exist since 6.0. A
separate entry for the new attributes would give them the correct
date and kernel version.

Martin
