Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478666;
	b=esZe+/FZQZet2CCq6EIWyepn+zSk2ctFCPOcKZEb9bwxNFHJyv3VhbaLhGUEoUejmqBQ
	 fnr8LSLhX+kVfRbrpg2JSeUtYk2qx/H6jKWUq4OzJtmHOvzgNgc+QyYAH/04ZD9UJqPBS
	 yNUq5SnLeQPE3P1TDSS4GBg9UsUYVnZFRwr7jvUCXEKyhhyv7KgANWbZivLUEnlVGniCM
	 HBqZQnpKQ2rjsPiDa7u7iZAIzScPgw4zCE494hlPHHjsaJ+lY9w/D7mJe4Nm9irxsxTcF
	 4qQ1PQhijS5/1Xo/iYUtmhkhZUfyaspwP5cXt3eLnu1RIftnhIuNfXjbhZrolno/cGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
	b=mRj0b6dtdnK3RBegksYCpweLlsxlc0rJTPCpLYImaYYAosqc5IPj4Ug9JdSK+uIrNkGT
	 TeDeFQ2r0SXmU4Ma1MhXQ4AtHengvdmF7A73zyrx13y7MLjrZwcGdSObDk9dvqdAefzcy
	 aijV87/4VL5EGcCCdNWrpFZtAfLoAt8K6+16bMz7fyIqvUGwrcjrWKNAO3b6UV1vELwhu
	 sVGRMffM1ZdqDo2R6wpPuryl+GB+fbNamM9TEfgyQURe/HMEa9cL0+CHnXRmofM/NTGcD
	 voNu3Dr4l27Xv8B5iOtZhumHFDN6/WG7qp9RILI3nqDdHLhmcWzlpq8xUg4Psiqc6zQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="q/OemE7a";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D35606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D35606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q/OemE7a
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-680a9acf9d3so250593d50.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:37:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478665; cv=none;
        d=google.com; s=arc-20260327;
        b=d9Hf8Jd+4lkMClSV4qqo9O0aypiadt8RKSecQhIgxMM7jnGNtHS9fI4OxemD3YEOcj
         636og1f2GBrs6s67iA469NDT9Ym3g8qG6ebxXOwEkAxQoHp36yrOt/j209bnwhMz327g
         yVLE3QCPHGI4ALqu7eC5TIKrp62CheNDSRW+WJeSxcVD5aJfFB9VtkCPbhr1QbkEQp6v
         +LY1QBbWTb87dmdWSws466wwomN0P6S+sy9TrhbOcvxkTZSPoKyUwyqFxgiYCtgTVWl9
         4ZkyWTtNtQt3JNsgeBBKxoD7msPqCviLZKcDBtaaejgzfFZk4WjryEpiXVF94kAnz5MR
         dfrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        fh=wJTHjE8i/x19Lt6o0qmRMgcGY1qY0xamEeNtS8vjTcM=;
        b=MZ7JXPooVy7/E7uv4tx/FsHNCJ7lhA6B6uVKdTLU2d81lCS0LEpcG1dNIL8Fy5i9Pr
         aWrvKVA7GLSSxF+JhfiPU1FLbAPd8sGRJLxONXVsDlU0jxrjXWLipGnttlnubY4vsBpD
         YRvSRqRRiZ+oEfGMTbpj2+70Z8Z5mGclzDKtshvtjrYhXI/zkpQBahStl8HWx9nN+NEO
         EvZJG3No7q1EEbk2pWxSHCA9dYJ8ZGdUfbsHw3FVWSUz59i5PONH954o4amoWPSaErzI
         SBnxBrocrSFEQnnME+8aZimhx7VxGvppahZPxRxj2p/BXBweWgML0+NayT7UbBPUF8xS
         kaPw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478665; x=1798083465; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        b=q/OemE7aAkJrFsMCa4alqdaCyrQzXktMyCRUMY9iEYj3p8VmDm3IvrbRRat2vhsjqT
         b84EdZUGgwe8k3XX/92g3gr6hpldLAasdoC2Ug01PtxrUpVJsavlqkNAAfKZxueuNXsD
         lv9bRUCBnnqdRV9eZIqk8eIdIFTYr/2BGBWrxnVNaLJF8r6JIGnynVzMUsgYm3K7BdrK
         yThYxw7APeV6QW64i346pkULJWt34Kx6EyaubMj9rS/rHwGfj7oD3Ku25jUouzNUvp3L
         xyjfkYdpLLAv/jeOIMI2+C37WVkAk2/9jsMGhEkmcM/Y98FamYMOGliQyu6+CGdsgyau
         K4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478665; x=1798083465;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uJkaQhsb82ilKawrybLiAfFhG6+TLvqYNONJi9qfr6s=;
        b=FjAnmZdmLMpIfuvwYEErv9n/1I30xoJ875gKX1mbwHH+7hMdT5b42fwnXUI9kYWcm8
         P+3zoKosLYFDXH4ymoTm8wFsyDSRTfVz9zXL2PSdXtEeVKwW0aP05pnlqWpxkWsb27fg
         QWAl8KrXADX/Ec/oDIqdNE8X+SzRmcGK+/UJIeWkHs+z3ef3dsEJ+GqaKzCnBT5dezhD
         ob2ncqWEna+4PNToTwbRgw+YOrJXYrO1l+6eKRMMDk52qNPp+XXBdnOIaMu3MWNMXIwz
         KLz95QZ7VkJAEib5Y/D4X9a6QXRrf3CaioyOc8E03NEHHGukQos/xgUWUdkSQ6Pg42BA
         Y2Bg==
X-Forwarded-Encrypted: i=1; AL+hErE+Ehuxs1/ImWaS+OzCtsA2d4qXNKFSF41dtnZAzhmfBHQXdFF5keyx7OVm/B/MMNPx8+xlHGcVDWbxYzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbLKlZSF+c91ls5H/gayHab/9oC0RLLonb9vGgC1yDVaDec/jc
	T34O4d/9jzz2rVhqnGpz/b/1ymPNTjt0V9BAax3aTSFsXWS2Loa7nqON6eQdjEZern8QNXPGODh
	fATsXDOTdPghpESh1N2epA7ZKo6+lIVU=
X-Gm-Gg: AZFdTZfJ3sYEc5AuaZV8fSrkMZj28mzJ2WW9tdAwAAY8TXCf+ooUuJWeCX+xXZ4h5Az
	V0OlDyczjLAKmYKKHSwOlNKXCvXFEF82z4X42h4nj90BNNWZcd5lRhrPHFxBBcxu3OoAd+SCuvw
	BHm4dIv6xUeMu9NtIrjcNmDHm5Jk7u4B3RPh1T1xND40X4cDD0SAH+H22c89dV5XmN8FMLisKNH
	EfIgbRXwT23TkcWSufojeex7EExY1kd/FDf34s7WXxbaZW8Cfj2JF0JJ80KVjzfsuKhfjPZHY5X
	Jv1wvvyM8qa+d372qQjoQ8FEG0Sy5EaQg0lDBlTmWlvommGxSA5gTMCGtQX8ORYlUU+ljvJMgUI
	TxEenSYDbkjikTnpShHDuwZ9ldX9TZx8KxENfD0zTF4ByC5UtuNTaQitjEIY+1ZxCSdYTKPx/Ub
	FlPpi6bY+8X9eUk5wNWbHZW44YHBrL5z9aYEBY+bBeZo7hiNbFnzRNdPA873qHTyr2EBT9W48KN
	75AZykmiLgKypuHAjUn/ysUauI5OEKCxZZ6IgjuUqVH6cwSrmfxs3cbWPnrUgg=
X-Received: by 2002:a05:690e:814:20b0:680:acf5:29fc with SMTP id
 956f58d0204a3-680bd5d01f1mr152971d50.56.1797478664828; Wed, 16 Dec 2026
 19:37:44 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 19:37:42 -0800
In-Reply-To: <179746007822.3136.12897444930104839765@kernel.org>
References: <20261214091700.500-1-luob87709@gmail.com> <179746007822.3136.12897444930104839765@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 16 Dec 2026 19:37:42 -0800
X-Gm-Features: Aa3M54rJ2vLvygQ-w-lRIb7Ych5ukITGubd9W-0_BkqAg4LTbBkUvNPu37cnkZs
Message-ID: <CALa7h7G+fiRqq6wQzXy8oScs8Jne_sBOA7USWFToy3C7uX8LFw@mail.gmail.com>
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
To: netdev-bot+sashiko@kernel.org, luob87709@gmail.com, alex.aring@gmail.com, 
	stefan@datenfreihafen.org, miquel.raynal@bootlin.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-wpan@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 10:27:58PM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> The commit message says this check was added "so stopping beacons does not
> schedule an extra delayed tick". Does it fully close that window?
> ...
> The teardown problem itself looks fixed by disable_delayed_work_sync(). This
> comment is only about the runtime stop/restart path.

Thanks for the review.

The runtime stop/restart race on local->beacon_req (where
mac802154_stop_beacons_locked() uses non-sync cancel_delayed_work() while
an already-running mac802154_beacon_worker() holds a stale interval from
before RTNL was acquired) is pre-existing and orthogonal to this teardown
UAF fix.  As noted in the review, the hardware teardown bug itself is
fully fixed by disable_delayed_work_sync() in ieee802154_unregister_hw().

The mac802154_is_beaconing(local) check in mac802154_beacon_worker() is
purely a lightweight best-effort check to avoid re-queueing an extra tick
when beaconing has already been stopped, without altering runtime locking
or beacon restart semantics.  Since the patch introduces no regression and
already has Miquel's Reviewed-by, no respin is needed; any runtime
stop/restart synchronization of local->beacon_req can be handled
separately if desired.

Best regards,
Bin
