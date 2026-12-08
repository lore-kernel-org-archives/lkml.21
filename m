Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738534;
	b=PREq0wyA0Bjsdk9Pb1JuR67XFRtSnEBwHPNRMwqkFIkPg64usK7/2YHCF20gCyRGBM/x
	 TudBXfxXXCiqRMdtmGCkrreY2Bbj9VU/yoXMyOJXjIa4qKpp3qQ5jJV+rJU0cE5Iz+wlk
	 Z18Yh+XYUURc2YYT8Foe40EDQ6J8ZEgiQrf39m20taW1wKavILcwEU+zGgkyiR/WCiNsb
	 bHOWVQV2v6KxHdEFPw53UW2PBzGf6WboErU3n/2GRXo4/NqdD6EebVmKdpTukKlFzxoXP
	 wb8gcUOPfKD8UN7ODnW95rU9c9BSZLGvwTbK5TloKXAfk8w0SQpfXKTjbKbPx/6gTYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
	b=s4SPF5LSa6++gkVcZGZKDBWINCipw6xLW1EjFiaYjKKWuhVqr4yg9SSguA7UyDyipU3R
	 9Z7cD2PzpJKBQZxtT1c4M+2RKonTBUvDjn7pXK+D7mZNbZjkHg3pv9Uugi1JglXzVh4rv
	 tXaktzngFAONBV9qKY14gi3nfqTzlUVpTA+uZxhvosjPsfvXDadEhP+qXQsIS3hATlA3R
	 NtVuGWKnOY1CEDci9WYfg86EmJlYiUaEnMxokXZMidthbZGdnAUYTAiZlizcl3iU+K5qo
	 tfhX+axpyd8GMjSreCtRZIkTW/Z9dBgNClMaaxMvEWqehUKL0mDv93K7JdBYkcPhyeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0788E606A69A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0788E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c554de631e7so391593966b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796738532; x=1797343332; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=JRJFeIXDmSNMyd3vdaveJrufCZhmHTgFZEZen6crYMx3TJhGXjytmQ4E4NXwmSsBh7
         +rJWrdq3Nc1I5lULa1AxafPW4B1LpbTw9ja1Q28kV6Zvpx/XSUJ+wu0AFQfhalVoadbI
         CzYQKKuRFhI8sLfPj5yxVFmsPvMZAg/BI/lYsa5MNYmLCSVddC9mjoM8la6/MibOOITJ
         /QQ4hBZNgLePS/GclZtPXJU8y7bKW08vwrzV7/Y8AQJC3hfqmRZuoEh9BUzhzCb1WWX/
         L01PK0YeTOjDAH+llV1bw6R/KU9NsXM1NW1WHMpmS+Vwkbn/SD0gkG29gAx4qNfQ3afL
         +YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738532; x=1797343332;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=FuBwdpJOT908Hyp5OhUxX/FaCjph4Ix/yjrf5xofTV5A1VI/kwTBriMpYsbCTSTshe
         8Shk0K3hOqP6hCwoVoLnnCUZke91TqjXq8yLwmYRKtT1tT4Pc91szSxW+Wjp0gUR1cIM
         tCKeVmH8Mh5RH6xRJUeyZTiV53RwEQEilYJx2ELWo+ccYcg8Y+FqY0ByMIfeO22NZO1m
         krZtxKbGEJzFYq/Lu6bzGzTl08AAAKrgEYy12IR+lL+ZLHSEypHAqFGHomYMvcaXlZmR
         K+EGVz6abJWBvhJNNMO9kZ5nuQCRM7rIrpfVsIVljE7v7Yo2XHCKU/E2Lztb96eRTNaU
         ZIAw==
X-Forwarded-Encrypted: i=1; AL+hErHhmLH/dqcz+3Kz7yAJQChYg7e4feUACi9re88gjI3wuqAxQ+NhlrnEdvBwQYpKaI3OlTup9HXLV9L+goE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gxo7rbhPfBLKms0Q/9YOMja8U2U4m64C+HvZGBVOHT0CMhSWt
	cIBR+/HYm8IgN/8KVVWG29m32Gom+l+tH6dxZ7oxZAStYB0ptMnftiNDrAjMqpjjk5M=
X-Gm-Gg: AZFdTZcMvpsNua0mVWvNSjFrBY5DWtAO8vX2BKSrv0n5mhm2hba2WTiv2o3QOxL0cvY
	T/knqrLfzKV2+rDA7BsJqhYw57ShFrkr7LsmYxXCtJcn0+dj5z8ICe6aiXbrCQa+rCtbo5MZrS0
	7MFjXpvgnh0V4jN42itZc67Afz9X366lyC3PiusgH89sFoUdtS4tElUORomrkXd3dAgOksoPo4S
	11bqG2d3dWEgxhHLNzP3+x9xkt28ZtPW4G21ZbybCJHwVJ03lZwy/dECyVFLevYckY8YmHfnm7h
	T7bHEd8+zQgWau/ZKH+4+rPiuL85Omirhr444o48WdlRG0aVPXOnRoXQYoDqwFlo3WkZWGX+nVA
	bpqEbWrjM13QzNSwtGE1maphewI7YlUEZ/CYqigkpad6yDRsuRGSmbp0N8ufckdHjMnAEPWAgr/
	N2tmoaTFzAY0nOFfuglMm4LwZiadqePoJ7goiKFHQEXXZHWdwS5PbptmLw5owg/mAWxmz4MyvL9
	KnNimPoV87gu8SXd06xdqfppCMfjpRKS7NhTLPg1l9lWBoTVODpcKs1EGZ8Ll/Wvtdop+WLV8vc
	SfvQlTZLXwHLSi+fK0Hehpre3nfGu3sIRFZOggw6Yc1VTys7/amPUBiuo8WrbTV/H6Pcw7w=
X-Received: by 2002:a17:907:3e20:b0:c55:8c17:377e with SMTP id a640c23a62f3a-c558c173d8dmr99183466b.6.1796738532157;
        Tue, 08 Dec 2026 06:02:12 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm31304520f8f.27.2026.12.08.06.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:02:11 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:10 +0100
From: Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
	Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
	kernel-tls-handshake@lists.linux.dev, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <axgM71ja7qe_czQG@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179666322281.13885.3137418719651229732.b4-ty@b4>

On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>
>On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
>> As discussed in [0], this is the DRBD 9 rework series, for
>> for-7.x/drbd and linux-next, and later the block tree.
>>
>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>> replication, a transport abstraction with a TCP transport, the new
>> state machine and meta-data format, and an optional DRBD 8.4
>> compatibility layer. The patches are grouped by topic. Some of them are
>> large, because they replace most of a file.
>>
>> [...]
>
>Applied, thanks!
>

Thanks Jens!

Just to make sure we're on the same page on how to proceed: can I infer
from the naming scheme (for-7.5/drbd) that you plan to include this in
the 7.5 merge window? Originally, I think the plan was to only let these
patches sit in -next for a while so they could get some exposure, but
I'm obviously also fine with it landing in 7.5 ;)

Second question that ties into the first point: do you want fixes as 
follow-up patches with Fixes: tags for the above, or should I continue 
to send respins (v6+) if any findings show up?

Thanks,
Christoph
