Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428540;
	b=czJqx4rW0iULtHqHNd9+uvn3V/NwASAz35S9oaPJGRqeeEdV5r6YYBHiG18CZ/8pQE/4
	 Yj+eWaDMWkmdOW54DKLl3iz5LBpQlQv+v8qYWDvl8HyL/6IVX0XaDuSmwiLm6dF/HuOhn
	 2UeE7aUvMvuxwl6/SdWXkMvCz+hP4OGOSmtYdqLGO8L9NGDQgt1snkqC9jjo6o+UVVDO2
	 u9s7+Go9KUAa65h8VRPBWHd61BUjP8JXfL7rCOHCK734CwQuZqd/IvPCm4TW6zdA82uhi
	 p35Q7EMPtd3Rs51rRKQkm7VFBj8HX9NORxk93sdQP5dQOmQLkG6tCZhPNbVqi0vL57w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
	b=HYUSF8q4j9w1ErHqRc6N7/w9PzQODkXnRfZbY6ZvcRtbOd9EvNjmp4o/n9CCqWeKdI2r
	 J0hVgVbhl6UancC8owlLSlM5cE8hTgmbhOv4zZxthuA5e7fYUvuSNvCnotF/vlxRkz2BE
	 8ElYxrluHazW6LlNzqLg7EI8O9c81tUExKCcdNKzYX+ghD5mnnFvDS/QY6qmea07GFRqT
	 Lz6WqZ3VRJRC5rNIhg+2AqKeyMCdTQvOAJAjbyf0rKiS0Zysi1v1d3uFpWoR8OBpQ+cvr
	 c4tM5JE0F6diCzCcTefKED2xFn+rh7hBLffeumnUEOreAb9CoHeIYT43RAyXLI4SlLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloud.ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=MgRyrIlK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34173606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34173606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cloud.ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloud.ionos.com header.i=@cloud.ionos.com header.a=rsa-sha256 header.s=google header.b=MgRyrIlK
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87040a20bso270359a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797428537; cv=none;
        d=google.com; s=arc-20260327;
        b=WubGJHb54JIp057QGQSF3+wBOYsn6KkBvqGbZNZxS1giZ78EixSXJTQXcREbCgVMPw
         gloC+VtWfcnkhy0mgTrq+8dM5nfLMuJ+HdMD6XKjA7ZAJ7FitsaNheonU+1Vl+HdIaNR
         J+UN/gcWfbuwqfSv5TtGwhri2nfbie5XOBhFYJcaT2S5SO50VYG41GJDLxugKKfZIHgi
         t8ICuFphjnozrkK75vzZBmGa7xRey3drEgsHa4Aw8uxmkba4nihodRwmQjmPP4P/JW1B
         qVgmAkw5daC0ube+EZ1ObMGXqU2/J95WnRkPJTYuM8OKIYZ2Ui9Yb9JjaM0xTC7uYTpa
         O/NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        fh=l9fhD2/vYltxHV+0SYQjTuTfO9gx6x92Tr4a1+RSr6g=;
        b=sIohwz1XPPmPni0RxwkNhV1tJqyfw8E9ylvhRoMmKY36GO32Q+SK2ddEeqd5Ljt4jI
         VE3aCOF/ZkxK7Cm1B3uaRVeK1A95LkcQNnlaENgXsib90q/tBTymNFtTyNook5ogXAYU
         MpcaERGs6OKlgBJFACXdZ159cYQWCPBC0keSdAeNzgxaLwysTBggZrnvSh18is7L2B7Y
         AYY8nZhblMyzP/OdQD48n+MQYZC/mf6PnU09e3jjRdMXurBX6BcEDl2FoKm0/sqNEGKA
         JBNxuZ9exTliVBwi/pUK666jXToucG6ga93EpzYYwj+NWiH+WFXZ8Ztvc0bV6QHrnWFD
         PlbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloud.ionos.com; s=google; t=1797428537; x=1798033337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        b=MgRyrIlKhMK60VfrCvsolH8fdX0/3Yn26nTSunc6BgNuRXOknhgQcZv/0H1CQVWxcW
         FRJCtQjrLw/jGtZVj/TfWhlaTmZMoIKR2s5t0kgJ0mO3fglQ0PPEbLJk13QkfN4pvrwT
         5lgCmQ8HvmPwA17TMna44IOaNUKO33khtyfukTMQNrEkH5GAD01YQo5D6Cf+U7fjzawB
         OVpnvSnsnnpBd0OtDcgtTSdNAtDws8rBC1ZHQ5rjy+GeVxHyGwa6kZ7wAR3Go60dPpty
         eR/8DCm48oZwhWF7MZ9w9nmCdBWi0qMcRw81yvmLb6TGnTmAxt97WFdK0q8i38QUQ6Vk
         dNhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428537; x=1798033337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8nP4gZlBrIBNex8M0nvmOzgT4NTwD6Ys14e7/dSPTA=;
        b=i1FRa1W9m/oxbi4lJ+2HIE7N7Vk2l40YwDkU8VYGjiIBhRtiagd4ObFrZhRHP+rKB8
         MOucdGlRuNaU3VzfzPsA5vcaPIOqRbgWZ8j64K+G7aUHme0DAAJi93+1iXImz263b1x+
         Dl0bErElC5djvEiqig30YuQS4ER5QUAjCHj87FBT4Mkjid0++G9ZmV83Xzjy0E5gCeSq
         kMCwz9WZTBw96v1kLD25EhJBlAThOuk3ypTc9GXDdtEU3T6AK2MIP9zvlwa2fqsT6MaY
         yMYw6PWcFUtjawKFoBlq+0FGRfMQQKAbp+Bas5lRAAhla8vqIypT4BY2HeRgh8695OBf
         axBw==
X-Forwarded-Encrypted: i=1; AL+hErGI/oaGj2aRXIiZ96C7pkUuVBDybx5gUHhRHGQLinIfPoC0boDHZbN675cjw4kgQa1Mad8XkuLL8ULOYWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZGFIhCVwysbavBfyMiiJ0i7Z7u20qrYuTo/n5UFyjZ1RirBJP
	xkUdyJBdv2C79N0R/0tMQLHaYU0PwWwICuqDaZgsqRStH6+RWqoaBL34O2A2Dj3/zF5QIrqr1zj
	IAn3IK0UrwAyABL4T5z4okRQrh8lRugJWghAEdEw9cQ==
X-Gm-Gg: AZFdTZeM0ZAx4g1WBDoGALIOwtj9NDYe1QGQj6DyTOkm0+yDtXvDeQM6lFDLFuVBBuA
	nuhv67Ua+yubYLWTRSczQ88snwIKvy83ElQ1ZixzMVs7+RP1GvGBPpGkejpR5T+Ad57mG8aIU4V
	ow1/nDdQ1PNI+8BOzPcvm7p16ewSFRCxWZZf9/vdK50rHDgxQPkemC9wp3LeUcfS6XUDfZA3gBZ
	ajN+bvDifowXSH6ejLEUcSbitDO7NhzEl6a/cLgAKB7nnva5Ox1eEe37x4A59DlrLLRQ0MxdJgS
	/BoW0cIxRJ1RdubuTZz7Y3nqQwNw5oOxGTLg0QMjNspkA1tqQnVGhvaSHZQwjN7EuthjUUrK26x
	PMVr10d9FolwAGuCNOeClTCUAYwjnl18rOUf9p1oKTS9zCcjrQHKyfQMuaQ==
X-Received: by 2002:a17:906:2814:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c566e432953mr281833166b.1.1797428537512; Wed, 16 Dec 2026
 05:42:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216104908.609655-1-jinpu.wang@ionos.com> <20261216104908.609655-2-jinpu.wang@ionos.com>
 <20261216131331.GB3279@lst.de>
In-Reply-To: <20261216131331.GB3279@lst.de>
From: Jinpu Wang <jinpu.wang@cloud.ionos.com>
Date: Wed, 16 Dec 2026 14:42:06 +0100
X-Gm-Features: Aa3M54rz_3RSkuxdrqTS_nAcfY1aNY4nijirevScXEWmU07urWOE2kGqAaFqpzE
Message-ID: <CAMGffEn1SB8TVYRTJgiLfF3BQF0gvkEL2qi+-d_iAZ=0JRBihA@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] block: suspend bio based disks around queue limits updates
To: Christoph Hellwig <hch@lst.de>
Cc: Yu Kuai <yukuai@fygo.io>, Song Liu <song@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Li Nan <linan122@huawei.com>, Xiao Ni <xni@redhat.com>, linux-raid@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:13=E2=80=AFPM Christoph Hellwig <hch@lst.de> wrot=
e:
>
> On Wed, Dec 16, 2026 at 11:49:07AM +0100, Jack Wang wrote:
> > From: Jack Wang <jinpu.wang@cloud.ionos.com>
> >
> > queue_attr_store() freezes the queue under q->limits_lock. For md this =
can
> > deadlock: a bio parked while the array is suspended still holds a
> > q_usage_counter reference, so the freeze waits for it, while the suspen=
der
> > waits for reconfig_mutex held by md_start_sync(), which waits for
> > q->limits_lock.
> >
> > Add optional ->suspend() and ->resume() block_device_operations. When
> > present, queue_attr_store() and the integrity flag_store() suspend the =
disk
> > before taking q->limits_lock and commit the limits without freezing the
> > queue. Other disks behave as before.
>
> I don't think adding new methods here is an all that good idea.
> We really should look into making queue freezing work for real for
> bio based drivers - i.e. don't drop the freeze protection after the
> call to ->submit_bio, but find a way to do it on I/O completion.
>
Thanks for suggestion, Chirstoph!
IIUC, you want to hold q_usage_counter until bio complete, so we may
need per bio work at completion in  a bi_end_io hook?  that would not
remove deadlock we saw above, so md still need some lock-ordering
fixes we tried in v2
