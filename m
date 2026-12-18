Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616580;
	b=f8qAyzd2TXN46v7BxX/7js1bHDYQL68fjFnqlXEn7CAP7F8X4CMIEFGfqCmf5131Mwra
	 OjwCiuVtLLo/sRMtmeFehKMNobPdO0h6oqdC6ciU3WKN59TvDzrmsUnhIPlVmVE6KLAZJ
	 QYqQDD8aJ4t4myJLV2/7Pu8yaSEOftcZQuX4GoWUiXSkMFgAm5zxy7YrL/KNCvlJOIXRF
	 n25/6rKyDpu4hSg4ZlPYkL1YWJu/JfyNpOhe8jxMbjdOhfXjfr6Shk/fppy6AaPa/KxPL
	 hk1hJN2Kgcj+TjLWhZehTAGUihgpIy0iqyChvR75z3aZ7WmGw6Qh5J84ZpooHtT7weg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G1GLqcUcSZEhSV1fkI8J6hubeANstmct5fVp2CP4h+U=;
	b=yN3YTgQ9hQ0/b6Sok/33CteW20dUg4e3hlSiv/VHps26xE/QwIEFAz1O8AVErDvcDqCg
	 XpGkCXToV0WKlFYbMI7j3MI5Pf5Gi9sJzKqeVyT0Yz96bOYULzMDaVmw/geF4pxhpLILe
	 KC93dpPtWt5vtyR91v14SJpUmWdaUVyL+U9OID9K/wpBpUW0xvJzDokGc4iMC08y0d6eu
	 mFZqEcWgsD56fiNy3/U9cXnOe9bLEgKI2EhOBOCezhmX2qInYIY65/VSGxlrEqPiCwWkh
	 3w1mLZRCrhiwrUcoeSDOVOhnXjwtlbstBue+ktKnbXi+2z6U18vCI79hZosUj8VW1tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2wsYQX7;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971AC606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U2wsYQX7
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1957302a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616580; x=1798221380; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G1GLqcUcSZEhSV1fkI8J6hubeANstmct5fVp2CP4h+U=;
        b=U2wsYQX7CMOPGBN28l35N2QMGGwhwclqGJsc2f+xC1ibHM3Y7Nvner0bjXmEG/9x91
         gS0Q+pcixSzrGZsJb2BUf5V35iKQgrOfQHTO8ngfI2jjQGuTTTxNzVWCvbAEIxLZU/zy
         gz/9quqyC86QmKUtQo4GG+7JVDX3Gpo01zZ2rVNmqZowoD14G6TBvVKD+CJxOngFiLxc
         7Pax+t8YSiuAtr7WsInFzoDHQlj3n6x/Pk0cYsYOYEKnD9Yh+KzLCoTlr46UjXxJJ/Rk
         tiSFoBDuutMzTLaX+xHYLgkqWpP/p9xgCIMEIEsYDxouNBkuyKx45JYjHLmmv2/BTRDk
         dfNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616580; x=1798221380;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1GLqcUcSZEhSV1fkI8J6hubeANstmct5fVp2CP4h+U=;
        b=ih81bPoY9hBBIp+0Z69Xnd99fIf80hCrwwiDoAIqzzv99zAPMPV5UrODBRhUVq9HTH
         9q6GaUVT+/nWZspwdwT6XeIUl+FSZkkC2RLEBwGrJRkb3oDbuDcWsoXyMyffLTar7jW1
         350FZ5+XjJRANPy+5PBNV5/9Iw3xmmcsLIZ56dgCSvEAGgvze//GyupoS2P5QaUTaKcD
         ykqTuPPSaBq/RjabXOk2K60pmiiUbxdd3IQ3J+R8MscZb2DOm1h6Nssblwh54Ar7JOc1
         1ow66VqZhu7lerYkQpjNGKgkHgtU+d8tkjtICW2LwzoVhNZ/4mApcSncrgAp6Q2mKr9F
         Wjfw==
X-Forwarded-Encrypted: i=1; AL+hErEaJJy6vScEroVk3RBvodgply0PVqPTniUGsHQFU54cGEkccSMhelhYynjD2N4RzHI+TV9VaTK9D0m+OmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6vl9i4dLSvxwhyHgqRJOmKwwVGEq+mVE1LGez94ykS1UmKL8l
	jPWl7ouZQO/aQfwwuVY1pp2mFcorQi/uQWR+6+gpOrum0/oRgLBU516/oHgvjqOZXE0De2qPb74
	okn8FDkIzJB0twzioLeoQybeO3gc502kx1A==
X-Received: from pjwx15.prod.google.com ([2002:a17:90a:c2cf:b0:3b9:7f85:dec5])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:ec87:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b9702da23emr5149313a91.51.1797616579517;
 Fri, 18 Dec 2026 09:56:19 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:18 +0000
In-Reply-To: <20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213-kbug-l2405-v1-1-fc211ffdaace@illinois.edu>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175619.1886037-1-rathodpriyank@google.com>
Subject: Re: [PATCH] efi: pstore: Skip variable names that do not fit the read buffer
From: Priyank Rathod <rathodpriyank@google.com>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Ard Biesheuvel <ardb@kernel.org>, Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Weidong,

On Sun, 13 Dec 2026 17:49:50 -0600, Weidong Wang wrote:
> efi_pstore_read_func() converts an EFI variable name into a 66 byte
> stack buffer with ucs2_as_utf8(). For names that fill the buffer the
> result has no NUL terminator, so the sscanf() calls read past the
> buffer for names with a long numeric tail, and record->priv is left
> unterminated.

Looks good to me. Skipping oversized names after
efivar_get_next_variable() advances the cursor cleanly, and bounding
both UTF-16 length and UTF-8 byte length below DUMP_NAME_LEN guarantees
NUL termination for both the stack buffer and record->priv without
affecting anything efi_pstore_write() creates.

One small note on the Fixes tag: 5ee9c198a420 was the old efivars.c
implementation, while efi-pstore.c / ucs2_as_utf8() / record->priv came
from 859748255b43 ("efi: pstore: Omit efivars caching EFI varstore
access layer").

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
