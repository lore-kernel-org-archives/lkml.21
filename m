Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796757804;
	b=2hoqqXbcMD9jtzJnEbX62OqlVRu9m+0q3GlwvZ76y8o3q+jBA3RGJN/wmSmiE/plzytR
	 X1oJzzWttgT9jYPdkZMQOypbdSZlDohnKjeKziPygm5R1gpp0btZpaQStJGbhVva6kGAn
	 sD3cOtZUef8n0+Wbf8zcw+M7BSeyCqwGdS2IOxXpVcdCeQaDqFoQcVXnh3KIYm5rivILz
	 kW+cEVlH3eGX97jLYvnPN9iiFybwf9qbD6QZ2ezNegl/Svu4WsIrNpc/OtonUTTh7HTR/
	 Fmhenau/j5tEJQOBDxB9cBY5JFpZBAseV9E2IHpDC6tW0MAK7uPNDWTMXHQCzsqq/PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
	b=1QB/jG6nw1FgvmBlO/35feyOtDxIrn+MM+S9kL7h5j8LINv0eRWz0R2PWAUQ09v38e2w
	 8G3Sp3i1Et87440GMnh6Qi4EOJAxavM60M14gVD20VJ8ydAyaK5s991rNpmis1ec/agW+
	 7r88GY7iL0Y5Yj9UuXF6JpvIG4HRwHe3dQqRebsypU3LLb/C0JXuyQKtbTZwGwQBIrrrM
	 jKi5ddO8WHUsUkXyBr43L9ZMcANV8r9KX7zXxgdfwFFZl0uars/jlOhJne2xxG0pXxh73
	 XcxZwvynBVLIkrBRDHoK3jEy6wxDNX70kvKl7FmORuqbR15GPzTljf61S+UQGkHDJ3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TIm9T/gn";
	arc=fail smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583B1606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIm9T/gn
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e297d7a51so931951cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:23:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757803; cv=none;
        d=google.com; s=arc-20260327;
        b=TgzvGeoVNfAdqCyP4QJhD1sJsOIi/GF9LbZHQjjaBmN5u6exvZwNb8Rb+CRELKFbUd
         bk1xoADY1WagtcCRqan+bd4vopvnPskSM5Vv4Si9eYkN+KjsVtE7YSdwqoW72cxBkMos
         tESUlgdEEepoh3KnmGFyRavLlKFTZl+z9DUiiOIObeQTB3NDYxyFffSC118AOHPXkrrw
         Xl61O+xnNBInQqS+vNsnOMRWlBnPxiiCCVbLmgjy4V2gRrrG6GBN89eYx56sDGx7xfYe
         f0zeNcCgwv2lq+nGnOw8iwYAesYEcE24WLs+yYMLVGLK2GNHQ+d0P8UCIlVQh2/lsBhC
         JA4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
        fh=NGD6Pl1XMmRg9bfDHrpKdz4LHClVdkbmugIQtfa+Etw=;
        b=W6ZmfSeGXc0AhwiKRizuwp5ejgFLquhhvCg57qHcABgiy6MKkLGQ38GYnyf62h8T2x
         U6PeNNE2FTWh63zGJvIuwopYqkGU/Z/tSHlj7tOjeogfywWaHQr9d1LgXnR4MH7lvsAx
         r3sepsBjOnAcwjEfZbv6jFH3uo6HaIfOniaSHbJS7kazreb7PXJQkJlFjiZvm8vHRx0g
         gpxKqGR/dnlsrqRHj1yrr27futzMmfQMiGvU9JsDRhsrj8BT/0D9luHVWXdZL9FaTp6R
         pSpqh6xfRecLndp8+zjoFBpC+NAyAVtx/kJjgBfjaNgZIlTQLIz2QdgvDNkDidKihow6
         xx0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757803; x=1797362603; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
        b=TIm9T/gnD8JyBk+tEWJoGe0N1m7oUvkv+w6cyR9z4BLEI1Ay88p0MOR5Ux1VDYVnn1
         8YXbTam/suYxcqPtFlrV+Lk0gZuZJj5sc9YR49jbcYOmDToL/VysvlymMnAkWF8IuhRl
         9a/Pbf+I95LQCQbTvihzjGlKVkUNGQHz8xTD/mOG990K9W9GCMxeReyje3qoqlYnDkoO
         UVqbpfYloKmQo6xbkDKs2OWR/vgvR1+gSdQpQD78KHq3KZteqg7/HfrkRMCfSGDZgyWX
         Z39oqjLo4zlRZUBn/h5oFUghyaxlscxkArBBo65AGjXjL463G/ToIj3lGEVEQR5pQozg
         Ek3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757803; x=1797362603;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5XwUi2D4nrlTKh2Kn1q+qKDiNoMMCKBQw++H430oZaA=;
        b=PGBluzvvf6KYIfpUe2sJi2k1JBq6ddqdK826yUeNWw5x0zA2SLB96aTdaROZ8kkyRO
         g80pObBnfhMP27uWqKkp/FSMt/H4g6063XzY0wSvMRVHlSEMyAHcAtveZCLYdWa60gHP
         StyS/CLkc0qVu4A6jVkbGvVESfsMfowFvU+gaBF9FDTZzBsVhBuM02RAaCKMn5xow1CJ
         HcOcrgUy6glMm43U6W2SFsp879N3CJ30ZGwzwYv+e3L/e9xET9I1TNE4CjBWeopblTU3
         e/dWLWdKb2wP2vQcgOOHwiWH4294trexwqtMjvdBUJ2Svxw7oRTj/NmFJz7h6sFf3w14
         MSXQ==
X-Forwarded-Encrypted: i=1; AL+hErH2/FrlzM/bUfhaMDh8E4M1ktzBYPl5hJh7pFVKPLu6B8P4TQ+LoSGHTpfjEzdW8/SsMEnUkgbezIrEuow=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xg8HxAAdyljywlio9pIV2PMSEI4Vctwx4XeogBM7jc0QwBWJo
	NfgBusHNwBNM1PdK2sRhzwq5iy9w1XlQZsWiFVeEhZjVO1FfhHxSwX0JWSQykzHzMo8xKhOrG6f
	Iml9yola4WAxg4CQPZJw1hHOjuFwNE1Q=
X-Gm-Gg: AZFdTZfhem7KdbGDq5UqFGC52xBMiOl+2r0O3NyMxxoBvLbV32ardGDPht3BIj7Cl5p
	RZDcpvSivwxIfj+v5pVtFL8hxutnyKpJE6sEvZfqnU6/RRnAZ4r9PCtQ+vbw5qRzmg6Zwz3+Qdk
	GzGNVCZtZkvoRqTSExQhYEik+CC5+w3Iw/zlXFN94KGjEcV9kS3kThY3akw6RMtJenjo0tKjPRW
	/f0t3LOuhoYihC1vbfCriFe1gpCES9ha2HzHKRzpVR2g2jZRXijBSCkvZxtEWaoyIZxmesYCiqx
	hJiJB2gElaSqCdLfTuqna8sa7uQVREK+ptTuTjMB/H2Ki6rjXtil5q5inUa0a07MPzbJlP7tjUQ
	zklPXk7N7U8XAXc2TKYi5ovir5XqBy8O9yplCsb4/Gkn97AEi61qTW9voOqdF08bAqal9TrkgQm
	jm9/YIDk53EtlZiF6bxhpSGH4iPC20eCsiAf6OrKxkJffj2/0RDpRmd8oqMJIkhUGIc/0jlSs4p
	yDrbvDkuHxQrA9cNszERLrOoN8FcTZpuStg
X-Received: by 2002:a05:622a:1f0e:b0:55d:36a7:81c2 with SMTP id
 d75a77b69052e-55e7d8cac11mr1533001cf.5.1796757803212; Tue, 08 Dec 2026
 11:23:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208160626.17200-1-ms1qaz@gmail.com> <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
 <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com> <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
In-Reply-To: <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 20:23:10 +0100
X-Gm-Features: Aa3M54pOWNSBvVA6CygC5Riz0EBRwwEHmQyH0SMN2tEhMlvcSYr9UMSX-xB_Cro
Message-ID: <CAJVRaEXtBKMq=QjiYNGXmLP7WBeFzu-p_UTu9gYcitQWs301bQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:41:16AM -0500, Alan Stern wrote:
> If that is the typical pattern, you could add an argument to specify
> which URB in the array was submitted most recently.  Then unlink them
> in reverse order, starting with that entry and going down to 0, then
> starting from the end and going back to the specified entry + 1.

It is the pattern while data keeps coming, but not after a throttle:
both drivers then resubmit the free urbs in array order
(usb_serial_generic_submit_read_urbs() and acm_submit_read_urbs()), so
if the free ones wrap around the end of the array, the most recent
submission no longer gives the order. Both drivers would also have to
start tracking that index.

As it only matters for cdc-acm, only on close, suspend and disconnect,
and only during the unlink loop, I'd rather keep the plain reverse
order and say in the kernel-doc that it is exact only if the urbs were
submitted in array order. Would that be acceptable to you?

Mateusz
