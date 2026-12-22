Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797979194;
	b=aFM9QZ844rZsrQfV0gN0PKE8m+htp2bfDjRREfcaQqiREqm6ubJpoeB35IUUFB8x5JjG
	 MRXoUvarrPuTK05KnmFwIpDl0y8Lhk67YlvMoUttztdGHxAcoSJ6n5CwKV7DyHlzg9nDo
	 MCNxUNYxpj+V5uguunELYTtRx2ayPfi7tf3gFSEcaJE0IWAyK4Kv9Qr7PjgJDoH9E82n6
	 ChhspnPsgPDF2prGERzOy5XjJZAsH+pCoES8pNyFgvX4AE2BcLswzQAXmVAH090B+4JUM
	 oHKgkxsqw/XhTmxDfrdL97Tn5rUZqJX7OTVju88aAW4Qo7MO0qudPcnijW2/R1ctRlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
	b=kTTQf7KR0cd0fuTezTAJF1AEMzz4E152Iyq27vTo7eVeU2/cqHYsySKXmLL3z/lmG8gY
	 cs6ZJ0q096UxSAiJFwtJac4jVzjyzKD8XAu9S3AOTU3HBXwJfWGEtLSVAHQ0gjEwgcuzm
	 6QTXPrVtEixR6ii8dJ2xLDg5xPu65k9HMD3ruFl/cdDhiBOFwlzZho3km/vZwPQmDnwJz
	 XrMwTodzF8B51N7/2DF7DMP7K9wLIR9/v2HmsVbTnmtZEVLflheGli7g7Sxckv9iQrTY4
	 M2gZ4DcEX/p0uJaT8Sgbzq7iHUTsgVmGv/3QrJzG41FJhBWj22daxqQNpw+ibGGjc8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwsMtCdH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51FF606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51FF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwsMtCdH
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so4141971fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:39:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797979192; cv=none;
        d=google.com; s=arc-20260327;
        b=H5CacvtsV6uA23rFq0bYq9qQCOPEKGksGk2XbtihxPvaj8Vs7buKxjQ93Dy8g/VYwy
         /5CvNhm/8BOHWDfBKBhJwFB2+xqGsh7nVrwx3+GEy0Rn9ZIcSHX+5FXlVB3X5xn9fzYK
         45h/LgtwqfnkfRD1KZznrAnbK9ZurwXC5gz2s1y6GowOfVCudAP+jzHhlabsIVqgroI0
         04CUgGP2ZEIBNKBMIpi9xbE+zq9hvWWlRvPaI+7wkRvcB+CTrMnBZsYbBpk/0PZjlcNd
         4bOgN4LXdGlTHh3KWg1ifxfm4f8gEwn9OjnJN9zzskuh4jjGhOpPJwn9MQE4cKTlM6c+
         BNVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        fh=3roJTMBMfHkbUZkKOvy5tSHeruhI6qB0XO4H+SGpWM4=;
        b=tD6DvEQHonUX+1bmFAm7RfJP47P451MU+3JcYAw4sG69ZCGwW9Ym3JbX7bDO4856Pj
         VWNnTDMa5ejLy1gdApTDJrU4xEMa6eORVTx+R5P0Je7gO98tH9RsHKGB7TNquyr5JPEe
         AhnFAebVY2z8Q+1mxhkNWteLnrQvRcVH1whd9qTJoEtzFNCJq4kBeIjVDxr+gbHYrx5H
         E1BPINtKpdvNUgJXeQyZWZ+ZlxQ3v5eKwmtntcjLZS8TFgmnzNL28TellBdRuEI6vrxu
         zjmRgJguaXk+O16ABJVoLe279eiOOzIjGh8dbVkCMkTPc1EObIJXC1UPk8Lsp3OSGi8e
         ewBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979192; x=1798583992; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        b=nwsMtCdHzX58hfJgPJb5yHeSGHb5C9cnaEjL/6JdEvWHEucb5pw7vQqQXK10I9JOCR
         t6PDGQPqR+uf6VwRgC8tU4faamyyZ/Tad1GWTKkoauSpHcALZ2181t/LeJ9rEa83n2/7
         DdeL8TKd14ADu+oSUJB/j+hs+Y9Gnn2F6Ed52w05EEcUCZDsgFRuW49FsF85CL1jaZBy
         hF+lamAcCRVVgIghyNUySlcuVYQMrUWyUHZ40eKnzdPg8UV/kjfmFspExvu8sxEA2b95
         J7iKNNBX8/e7S1YSwZKIeDBaCbjbfahlTtIfHK4SWjllPZ9dwZw/ZNdgTPkO1sss3wvO
         Ejnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979192; x=1798583992;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TWVeaEaOHeJqpIBEu+ZjXiRHUlUkgTt0+qzwGzpTSoA=;
        b=ltd0gPUomrEyQRBROAfiZvkJNGVaqc7JYyQbDpSqcPu20/bVx3jIwcGWgf/kOTlYyQ
         Z2hy3S4FT6kTKuAu+Jhe5dOFJqvvjck2JLTy6Mo5B+TjJe3uPI20iH3QJ937S7c4vEhO
         4+3+mHUkszFo1XHJo3V87g0GDdj2Hdg6bcTXW38ku7kf51gLb+jh8MWwgACBnRwKKcio
         HnOwpYmF7M5xoal1ka1qAqzG7Yseo+Btyg9JloqQ09lR30+0fM4bIjaeVci96U6QcgHM
         23z5gRpLX0yOhP9AA67R9PTn7MXXJ+NB4OT9fKIeJzxci2PK40h7eyJmpORADc+56Zpe
         r3xQ==
X-Forwarded-Encrypted: i=1; AL+hErFgmtU5sZ4Pb0bdCAhpwdjGrlq/YWbCtlmR+vN5qnNOSbBHeNRWZ722Z/ojiQc1zGUS8teCCnmWau/tS4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPZHPBEbJpQbajFPPl+kFflN82Q6eXPqFfwdFqtuAZp+33PKWh
	2CXt+NJCLWz8t4fDZdol2XCPuQu2c2cM6B6KwzoiF9rt2fNabil798Ppr4vxTtRR4q14z4CZxDf
	3//fVN6ZTA6oPa+yVKiEofzXy00CI0d8=
X-Gm-Gg: AZFdTZc5aYBHU3Qp9FvKrTsJeiNiQ/zU645tOkQqbWajbMl0bZ7UrbDvYKdNdc5ynaW
	MfNhalyGYOS4grkf0okZRtu9EaeyTgMoTMlvT23EGO/P9FFV2drlJv8PMmfRfSqSSziv/3w/2SW
	5sP2IGPsPeRFXp2V4hSpfGc1TXUSPrRgTqnqnWiczpimOsjO6eRMhe8B+9yTyjlgRNy341vsUKm
	TGpm2U0pLJ6NjiCE+wKs7MSmrJ0+h+5MOAaRnLsBgVCSB+hhGl1duWSDBOZjWeRQi82s5mmoRFC
	gKKfCDExn/wlsM6Epwszuh9xGu/wMxYHX1Fl1T59MkmLO/I9qwMnHpws/LCnJs2NpUNML1tHBZu
	4/4Ikqa7PGLBFdSf53uDw3HbKC91jVZqbjg4baqqJ+cPdACd01dsH96RxQ3gORKKD06JNxZuz+m
	y3WbCRuVo/OsbBI6gX
X-Received: by 2002:a2e:9a09:0:b0:3ab:40b1:c4a4 with SMTP id
 38308e7fff4ca-3c1eff08f1bmr9599841fa.14.1797979191633; Tue, 22 Dec 2026
 14:39:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Date: Tue, 22 Dec 2026 17:39:40 -0500
X-Gm-Features: Aa3M54onyJPWMhpubpqBGXYqLCni85aZzcPGuTqDco5wG7xvZxX66a7WwZHSUTw
Message-ID: <CAESH5oeS0WSrahYDAOPRg_CQ9Y6mseUODpyPhG_izHPiOfFR1Q@mail.gmail.com>
Subject: [BUG] rust: device: renaming can invalidate Device::name() references
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: ttabi@nvidia.com, driver-core@lists.linux.dev, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Device::name() assumes that the returned string remains valid for
the lifetime of the device. However, kobject_rename() replaces the
device name and frees the previous allocation.

On 7.1-rc4 (287afdc7671a), I reproduced a KASAN slab-use-after-free
by accessing the reference returned by Device::name() after
renaming a network interface using ip link, while holding a
reference to the device.

The issue remains present on 7.4 (c912c0c963de), where the only
in-tree caller I found is in drivers/gpu/nova-core/gsp.rs.

Would making Device::name() unsafe and adapting the Nova caller
be an appropriate fix? The safety requirement would be that the
device name remains valid and unchanged for the lifetime of the
returned reference. As far as I can tell, Nova operates on a PCI
device whose name does not change while the device is bound.

Best,
Georgios
