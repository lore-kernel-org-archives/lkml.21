Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746488;
	b=2moIRh+fkW3+xmB7b2htl7sOXKSu7TFnxaWbhbBfFq5GzHOC/RJKwzcH6aAfuzVG8Fxh
	 gCO4Tamfw2yyRmbl8jdEqPLnqLl4R72sKGTn6zT729lbfIq5hRQ5g0hO8cgJVZB5MHdt1
	 KNFzZQUFTi0S1lIki7i2iVJ5yAMzRA+lzXYbNFx2WxEpG75Jn0h5ZDHv7p3qSh1iOxol5
	 cOTC7iS4bz6AJkXs3Dj7CfIJTkwq5bOQAblBKgIrUhO8v/Hl9RA6PPCQrcqSbua/Mljck
	 AJdZ9FlwYs7ajDtSBYT0BZSbU90GNKHNb5Zo1V8Xc2r5A+Qi+b+y3HMIZBY8NuLV+vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
	b=b7pzrQcUb2YhziWMnvs8WjSMkXi37zECqdUSEpnbTNlyPqWe9tXtu2kNLJS8cspK9X37
	 EBJUQvN4an5nGu/gbeCj62BB1DQBQob4hiX4L2Avjw49i5XkqQ+Qq1VnxCWuF3rOAnjZN
	 UwBMeYyjew/fO6nxo5gUbHzw7NXwk3HSOmbKSrTFDR/dGxCDtxCyN3Q6WcXVPwa27xAc1
	 Mi6IRW6nf9j38jlAXogsTGGBsmZPWZRTRiSiNJH6giEYpZWz/5jI82wGDwF4c6cGjnpXZ
	 N2T62omfjNOcNZGH+y9exfSikVbgVhFkghdCTL0UrFoqEtGLg92iLZFl60m3LJJlbJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW5iKFvP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D203606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D203606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KW5iKFvP
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e2ec4b42so280707b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:14:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746487; cv=none;
        d=google.com; s=arc-20260327;
        b=hpJr7qwskB/8XKGMvdKuDQRvL1D/fBt9zTrwGRXMlaa2a2SVIuw5/NyroaWhHqzxQt
         ie2zn50Ioefpm2sZaB7p51S0nUnfkmYiYk40Ynf5oZNK1dozsbD1cEKyHrWzVz8Oxg7M
         AHgmttSk6i3/kN9RbgSlIFcrFcKWjVevfrZZAfvdXuevnqkZ85WrpjFL/cvB6Y9rVWnb
         3Reym9yWsGKK34t0EYb0NF1A6mHUI5o14ECMg3loZwJ3d4SlM2tNoaTQtG2n17U6FCkO
         jmRpLByYEOOTsdHrPCQMWGyX6uhuiQZUBJ+fvKNTk6F62W2oEsmymi5qwxHXbD1PNjUr
         zsqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
        fh=A8mX2ex32D3h8kD9e8n5g+wOgcWPMywsKvXg83/K9Ns=;
        b=dhx+3f/js0AtJFKSxJwPx+QMdXkey3XhVQgYYNUF2ItZghoKmE1PLEw9UQZ372AX1A
         XQwxnt6rBCl9WWft5KePc+1OYfawU+uoOY+uS01SvrqKGDdoMaaSJv7VxQgi28G1Tpht
         YCIAEk0ERTskAcWWYOUYgrAaj44X2VBTLIwAPjx46zakzltOuLZFNb9D39h0FUbWr2tn
         CpWGyT9r9Rv128dwXmRq9C8qM2uOubaOmY3y1t1P8W/TjXhEnvMNH0qDWk/sRTOHFDRV
         S2ZXp/9l2aQm+PAQ34rB8UTEDkRMhwCIsCZgppMF0gW+PFPAbE3Znde3lRNytup/leNF
         WMfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746487; x=1797351287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
        b=KW5iKFvPdKzN4OjQj4JU3Ia1Mcv3L5AD20vTO/Uh35qOWsKAhaJMo/z0kqEJ1+cuTv
         B3odqLntlopj3UScHuWcM5w1+TbwYEnR4RaKS+lv0udGzHEnE0euYDXvt6Sz+FTsWl7I
         c8N213tqRBvmfWCTisiDLQK1RRuaPX2E5TzkONImvredthnNInapzAAHvYCt3sFtJ1GI
         AKPeavgnCJ3m5j3WEOxJxdi5DDYiUkkSX4blg2d8wJVfeyMavh0jadawnJCA+SIpUBpS
         Vy41m6z1QDANYkmj1etY0kUNZxIJJ4ZJ6cIMy+KDbHNE0IONqa4J3i1A7a7+nztVSOqU
         /HUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746487; x=1797351287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZD447y3TV1TH3acG9wMHlDU3BsuDy6j5ShUyPhmy4No=;
        b=M2xcIeWnOHZz4LVpkamxuLTsxqiaEJix3SS6lVJX7nKUUVQ8FgGV/xL6M9kfhc+1dK
         r2//QUEfGaXqssf/5w9NE11ZnZWWp8JenBRF9dqfyWP4lfCbTP8/9LC+VK//wqCU2onL
         /MRi/dSJBGbpq1KFY/S7sh7FAOeW+L/fOiFNfIYs0izJSR4cNc7psv2qQVYl7IRvAf+U
         gHU6tHIHMRWjZ39FX+GFS448Ia38WvI2S6pHHYiyBrLIiSULrcpnKibIBvyixcI+Yx3k
         6b6CIdHC65btMWequoxZyN5uM9jGII4wOjgz76Ytelf+Kv+eMYEkVl2LUgNXgQzt/L8M
         ndvg==
X-Forwarded-Encrypted: i=1; AL+hErHzEjCY2WSyOdAH5o47vXbSSjUwS5mBKkzX+H3BFAikfpLRpxvPS1B0ZNToLOFHY8td3eC9vZWGLdR1oHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+/BfKvBki/BEHPJuBkMxzsBBrcXSmrnl56B8YvBmTyrOlvsHm
	Vk3S7UYbCHY9poyj2zOBUy30FxYuz0VmqOlVjkicXWUragNNEpiV31WotPdOOLICggN9tGFXdAl
	wE5j+GhN09yZFYgEyxBM5P6ZK5643P+Q=
X-Gm-Gg: AZFdTZcUn0ipurNT7lpnrME6fkw/UfBIKoVP4m51/4OJ9fKUkErLCOD2ncKxPMbO+ta
	g42BCkID8DYUj/kUcOT65KSilFJArWdrYtIN0umSQz72S/rcH9i6nshphOPp0Dj7HH057zUdqJg
	uoKuCNFE1jhLoW+AeYL9YhRXI184AX6jkxTBrZo+Z+kpXVO4Glj1jyRBDLGQsZoSkHp62V3fQl6
	6RPgPP8oCAxKvFZeNazTGPHKh7ALGh40z6rmD1SQO5t03VLAOJxUq/XoigHooe7D5nIMBK9kB8z
	YNcPIUa8yOy55b8ntzyMjU9/y1EJiKXu17gfPq0+WO0UvY/G1ft2Sxrjx6PRIYnzb2GEupOcSCE
	P3P4ICunQRuo1tLr4n2ipvhiILTJ6+Xu4JuygyfxfH/S1iyN6eT9+p5nu2OjDLX+ZFDfGmgAIAb
	c24FmMZu0w9nBw1LE4QkGHExEoXR63MT2acOVgfB7XVB6dp5aLiDhZEVrPAQ==
X-Received: by 2002:a05:690c:3688:b0:8b4:dc54:1d37 with SMTP id
 00721157ae682-8b66064063amr67618787b3.19.1796746487300; Tue, 08 Dec 2026
 08:14:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208151606.62341-1-enderaoelyther@gmail.com>
In-Reply-To: <20261208151606.62341-1-enderaoelyther@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:14:36 -0500
X-Gm-Features: Aa3M54oeDo0PmkUjZIBLTqPg2U7fBhr0xVEgeK0zCUexbg92pdcxQv332tspt_I
Message-ID: <CABBYNZL4qvtvKar58cCW-R4FbR+uf-6pc2pQ61XqxHTMoACV8g@mail.gmail.com>
Subject: Re: [PATCH 0/2] Bluetooth: Fix BR/EDR link key PIN length handling
To: Zhao Li <enderaoelyther@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg <johan.hedberg@gmail.com>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Zhao,

On Tue, Dec 8, 2026 at 10:17=E2=80=AFAM Zhao Li <enderaoelyther@gmail.com> =
wrote:
>
> Legacy BR/EDR pairing (HCI_LK_COMBINATION) requires a 16-byte PIN to
> qualify for BT_SECURITY_HIGH. Two bugs currently break link_key->pin_len
> tracking.
>
> First, commit c82b6357a546 ("Bluetooth: hci_event: Fix not using key
> encryption size when its known") in v6.15 made hci_conn_key_enc_size()
> return &key->pin_len, overwriting the stored PIN length with the link's
> negotiated encryption key size and reading the PIN length back as a
> cached key size.
>
> Second, commit cb6f3f7ace0e ("Bluetooth: Fix setting
> conn->pending_sec_level value from link key") in v3.19 left the pin_len
> argument to hci_add_link_key() hardcoded to 0 in
> hci_link_key_notify_evt(), losing the PIN length on new pairings and
> zeroing it on HCI_LK_CHANGED_COMBINATION updates.
>
> The series is bisectable. Patch 1 gives struct link_key a dedicated
> enc_size field; applied alone, it fixes the BT_SECURITY_HIGH bypass and
> false key-size downgrade checks while returning 16-byte PIN reconnects
> to their behavior before the key-size aliasing change. Patch 2 restores
> storing and preserving pin_len for legacy combination keys. On trees
> carrying the key-size change above, apply patch 1 first so restored PIN
> lengths are not treated as encryption key sizes.
>
> Zhao Li (2):
>   Bluetooth: Store link key encryption size separately
>   Bluetooth: Fix PIN length stored for BR/EDR link keys
>
>  include/net/bluetooth/hci_core.h |  1 +
>  net/bluetooth/hci_conn.c         |  2 +-
>  net/bluetooth/hci_core.c         | 11 ++++++++---
>  net/bluetooth/hci_event.c        |  3 +--
>  4 files changed, 11 insertions(+), 6 deletions(-)
>
>
> base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> --
> 2.56.1
>

Sashiko flagged a problem with these changes:

https://sashiko.dev/#/patchset/20261208151606.62341-1-enderaoelyther%40gmai=
l.com

--=20
Luiz Augusto von Dentz
