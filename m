Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832076;
	b=gI6sJK0j+VbKIWWDe6G1X3WsndGMe68RPvz6yngu+XU3RH1LMcicN2+eKAQpQWLtc9oK
	 jJPwcIg1j+uzBkzYCcxaKY5FeDH4qmgQO4K89BDmDhKm/sFy1cKHAIMCJ32veLVTN/vMY
	 lrQEf4po+4wbiJxQH3FYB2auHwwBLqHBI6vzHRxMZ7fCPZI8vdtE5cP6ThzDpvzdGa6MY
	 S1bWgUb27iZ3/EP60Wq0Nyh4uCAM3Q14uo3bROidFMC1NYBn/Un4R5Ub4fbsVIGhKhEa8
	 d0GfGtT31A6JCgnIQAA0JVwRrSooxztiMOeXteck2c/J1l3pVMK+hvprZh4Ymygw0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832076;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
	b=zjQ7LR0sI/jfsUKs0SlbyQOyL4tElobL2BkdBTOmSWqBGgBY+iyyz2IRFdNlZiWZSxCr
	 K/Y3GNlzqRu8T7V2KQ70Ck/pGrskaG7A4hx0WX4v3zeyJAbj2usKeUC6kuue5eRBqouM5
	 I1b4MxVLKhTDWw8e7I/MeJgNsUklSZbB7Bc5fMJ31hOsFkAt6dwN0IFGJoxCwaV5OcLf1
	 KfG6Po1lA2muYH95vzkzSypBzxVxRvlB8DOd2SUQ9vdDsCpwpPGItkAll/oDB7jylei83
	 lA09GX54TkpZRxPO2TIyI7AecNHabi7rwBQneOl9VAsZ0A+HH05veypoTG1ha44Vgcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gW1Atsxy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QtGNImKz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CA5606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CA5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gW1Atsxy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QtGNImKz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796832075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
	b=gW1AtsxyQvHaHK0GQ9zDCpzlYp6jQhxkMI6GLV2Nwn6WrxIGlNBvq/h9un3Qar88XzDB+t
	dHdbXy/z6wryMVuWV5arLzjqSvOtzKOfG6tbN7BfFCuJxMscPOxCn9/UwlPfa5hu/knmRZ
	Ilp51nhz1TZSTwfdZ6DhFu8UG12h7t8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-358-WwlEPZvTN0Cpk4eAmtsUIQ-1; Wed, 9 Dec 2026 16:01:11 +0000
X-MC-Unique: WwlEPZvTN0Cpk4eAmtsUIQ-1
X-Mimecast-MFC-AGG-ID: WwlEPZvTN0Cpk4eAmtsUIQ_1796832070
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a7c864000eso751234f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796832070; x=1797436870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
        b=QtGNImKzuweVv3aXFl8Vxq8vye4gJJ5iYC+YdHYzG8wG0/n2BCB7rPBJhuw6/LPcjD
         OYWrTe4+/VmTiJCK7Lo3CKl8yjn2qV26wzxkoPAPAYa05oHtR9zNtYLie7w+6+FIP+IN
         Uap2NOJa4AZRDy2UaoYpDqz5D3DoDsPaeTgcgN7K75x/9Y4DZjJhF9sZ6PotRAZM9g7j
         Ev9e6FXBkPD60CjjWEIW6P1EuDAiEuCJAee5bn6bxZr9oOx+ApEpmBJzHVKGJm0l+ncA
         wQArxyoHgLlcGCG/aWuVLjHgX5xXQhtTA7pIRWci47y8g7lpU366wW2i2Rov10p4ArjO
         GWOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832070; x=1797436870;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQPA9lxuWplIoh8PSHDRdKuw9Jc7j1ROmRAkb0rJkpE=;
        b=umcVHCh6lVqL1lqd1XuqXigQy6aKmGaPKkwrw9ULP6uO5Recdx/AB5O9HdkdT9Oxy0
         yNIzDZjFLUdGRFEvWimKunkYz+ya8bJ1nlCSyGbLoEH8ysp7WNqGSwzZmeFnShN4OHEq
         VDmc0VIAZQ7r+6XAenWRysJBjhO4Pk+Ub2gFoXcZobF9k2NB/EE6PymtVyLdr77O4ebc
         a20rcEQ8a9CW5Qc3lR66Y2vag88REOtxrX/sjUJkDWBCl0xoKJIPgYlfAXkBvPSc9tn4
         r5tbIRWYnRqBlJTZUgB6dSgQbi2+JNMbltIgJCmFbAGT4IFwgEFsNX7/xOje76PDM/lV
         t4Ew==
X-Forwarded-Encrypted: i=1; AL+hErEW/x/RwfKjI6rPc7dVl8QteqZntBlOuCrkBqEcWAxxOpfT12r9qtpCC6Vi7cRjZ/9S30mlKmCstepCI0Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QKMs0CbkBIw2xbAyrQfzl7v7jxbbU7HiE0zeSI1Rk6hZ1IB9k
	43fE2BZTQejuq0qi34mUvJrL8kLpLgLIykDUjXqaKssYJNsCTfd07xx0uEANctcYL0oRwAH7fFW
	suqMOR6JL8sJyRH5ZqJOWFPr3rE1K/cGFWb91/GOS3n3OaU5bBpgYs8/2cV5aX+OROQ==
X-Gm-Gg: AZFdTZdpNmvwWpnqprytG6wfVRyjCcAhZtiHbC3QvVWX9FQjSgzZYMd1gm9wX/BBGPS
	H8d+2Ud9Zbh0z4HPxjLylgmFXNYD/xYH2UHBN8v45kJtgqTI99QLWui7Y57dp9FI2oJ099f5ttA
	KhvpZagZb9K/tqUu73AvG5hkBzrWE5DPK2H+zyYsSS3Ac2A38DBUO8jag8Rg+3vNFNncltUhqNX
	fbxtaFZ7RQE+2aZq5kklH8NJbYTtlCOjlf+5SolOyOAMACDAJ0R1aPuvfYIVjGlUofmMftpI+0z
	29SR7ZHQJAHV8f7xENBcnBjq9yE/lfCB/LR7ePMyzzXrVmTBeRaaPTQmdVQ7jp+mhDULhvSD4vB
	TNUBYyuG7QkXIGaHfSUGkarG99cfnCP8zajrLLtxqg3W2t8nKVmR3hL1GNxd+bhgQdGaRTFjXhb
	viz8krThOMbG+3uzzHp9uwgBNpwRsQ+vytz5Mm96evzeA1LkdjU1fIXbzxE9c4BXbfbuGya6ePD
	5xFSJ8Iu1uvTYQH3EnQHeVuScXi9zl7dL5ZERZgu/rI806N8yLRglQ=
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256775e9.10.1796832069746;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
X-Received: by 2002:a05:600c:5246:b0:4bb:ea05:6f19 with SMTP id 5b1f17b1804b1-4bc0ed1248fmr59256145e9.10.1796832069194;
        Wed, 09 Dec 2026 08:01:09 -0800 (PST)
Received: from [192.168.1.10] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f187870sm52004375e9.4.2026.12.09.08.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:01:08 -0800 (PST)
Message-ID: <2eba6cf9-7f5d-4ca7-9ce6-f00fff9477b7@redhat.com>
Date: Wed, 9 Dec 2026 17:01:06 +0100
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
Subject: Re: [PATCH RESEND v2 0/8] mmc: spacemit: Improve clock and tuning
 logic
To: Yixun Lan <dlan@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Trevor Gamblin <tgamblin@baylibre.com>,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, linux-mmc@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vincent Legoll <legoll@online.fr>,
 Long Wan <long.wan@linux.spacemit.com>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 Iker Pedrosa <ikerpedrosam@gmail.com>
References: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261201-07-k3-sdhci-fix-v2-0-6645f4fe6eb1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 11:54, Yixun Lan wrote:
> This series includes some bug fixes and improvement to
> SpacemiT SDHCI driver, which relate to pinctrl, PHY,
> clock, tuning logic. Most of them are quite independent,
> but put them together here for people to easy review.

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
