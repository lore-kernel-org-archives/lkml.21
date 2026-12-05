Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476007;
	b=DaBQxTupAwPEITLU29RNHD7IVZtp3AlG2ah5cqAWWd4xer+66HCRwNr+7p3gXJM92PAt
	 h0yDUfWRnSCiuepJRD65A8FZ8V8YSPQw0Ki5odHBRWk1FIzp+bUu9x2PFNTGJEOt7bOr0
	 b6Chu+uVmxvpMic6BJ7PMtJYTINDSct+uLq/PrBL80y0WEphxWtUWsQCpbWmlGbxfRXkY
	 F3aVifQ5qaDsAPY8Ye+wHGbvHhAcZyQJKnTfobVTDfg+6yXIhLTE1VZ5p10fGxKn5ynR3
	 xLsX5QhCtPdb0P41sm8Ab1FlsGnJVQbGORmGkgsDm5bymcNqb3cKyAlzlSWo8xGsx3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
	b=Bno9egIO3jCHGhOjlH2IPEXEgOSxHIO6Wty8iBg0Zw60C1p40JY3/Slnfgx+DKk6h4U5
	 fTy7ETeN2NNZs6hm3/1a0okwIMDUGZf3YyioS+oSFSr5tZeqIT6QRQK4wfDoh9r4bqHgW
	 lNI6QWpnY0+JU+EzdPbi10s7YhjkHrwPRjSp6/ixd7wIhFqeSLsvRKWKzCeGVoA+fZNrM
	 wcgWwA9++U4itk3WaizM6N1s8LgXcFxKHNKr7jz1jKtjhKFGlF9D1p+z2iU1WHLtG6yC+
	 hOFjiy7YaTA3U6o2crQtefIFEOmgLCaCnunKM9DWfoizt6OIPiGNBgWZHK0pjIel6XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UP92YnL/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD646606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD646606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UP92YnL/
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da564d9f2so2085567d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 05:06:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476006; cv=none;
        d=google.com; s=arc-20260327;
        b=aKq5sKzps+sskTuzOsAEP6+ENYhPM8z4kvNyUPOwRH3Q5Zg4vAzDcM+Po7C7BkfOxT
         d3if4Ho1ntey5R8OHoYq5O59FBDhw+Hd0LjqX6nRFW1FLfcWUBFKyhJQ+AQ635UpuVrQ
         WvJQQQbxPJq4isgOyJYGxIGPrX+ihKt0AL8SkEqK34dYQyrHQfehKWgp/iigTxdE+McQ
         d+FUAu1VO0xbCQsQnD7NvRfm5Ed5+YoYdcR/f5zlD2ZjmB/xcunym1vr2BG357bWx8sV
         gHuC/V+JCKOQUkMWAzRxMsT05vgJDocpivmW8XsGUSCdyyUJfGEZ6p6oYoE3lT6cXDd/
         wG7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        fh=AJ1W+zQwPtfKOxFb4uwb5lphUJgzhWjDGhn0f2qDzmI=;
        b=MmiYhlM5Fm8G65zarjtOyLu4qhnBPD0dhFPguSG5N7gopf+YJv/nmZ3ZfnQZHiqHzx
         I8J+rV7WWc6cV1FqzXnThfQMlsMfr+YnD5mWgqE8yvGqUndB8yMp1/Z8tmfnAIMYJYir
         3SPReUq4mNEeLBz+aVDmYNuV7kY/FMtj/XCGlVT0PbMq8FT8YEvsNwg3dL/Y1m/7pCjX
         qRTEY6jJ00xaWP5ZJ1tNKYDTriUwsWLuDzjnTXDMpfY+/z5Vznyxh6JAUOEziDevnGYr
         NJlUOjhN5sw//ZpGAMgIdU+2KG7Sns2KUtHjf10hm/3rf8M2vJfp0jW0hLM0pBl2Vsbj
         Spww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476006; x=1797080806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        b=UP92YnL/SkxC5Qr6RyZmFIcY+Bug2g1DrqFebyGm2DMXlafIYVdEJC8xWEhGJKGmsd
         tj1K/RTXBbqXI9RcX3GDIs6gfgGf9x7Xf6d3kXMzD+C4vWQByHWbzrVu1cIk0l3693OD
         u95UJl+BH548XSFRE7QCptpyrgmjfGxrH09ts/6MeIML3TbkzyvW4i/ZojH+r0hmRRfm
         wSRa/fp7wj7ZKe+sSZFY5Du3yrjFA2R1GqYsmGUXmiibdERdp/Vad+HcbfXVNxt+/xU/
         uD2NBwfVna8vwCyyShs5FcIKPR1KvFneiAyhmK07xpmAq0UzurfabwtaiyaSbCIur3eP
         r05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476006; x=1797080806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        b=qM3veaiAhtGw2bZp0AOQ542CoZU89GMJLHkpPXDiz8Gx8fFIuR8VWN4cZi3E7DGP9x
         WqXW6RLWYldCjkiX/0piNEVkGKNuuoKYf7fZScY8Q7YCGrTreLs2a1lJtis7LJkI20st
         MvZ7RMRPFkDm8zoCLlCEpKsw2Fhc6/Eg9lTXErX3abykuQRlsK/YehZbChxVugMxaTZi
         jxJA3GUnejoF4EML+6n+4q/0lB3GELtc721IATMyZAXFQf7vPNBfKlau67Z/23wAI5R5
         3H+iRTO9P86VP3RBCR77NEmPGAh36X3za2MsGF0N/Ojj9HhfKcasQlBm/spjwVAOqmli
         FdQQ==
X-Forwarded-Encrypted: i=1; AL+hErHWPo9i3EIzTjcvvpCh1aXJmt1IEpm22KSaSSijEJqOZJ9AWIoVgASs1B8l78loNi9Td9Wp+YKc+gDp//w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHar0rBE0BNeqHz/mLWnxKPvuJuA6WdTVAG2Hot52M8De5cIGPr
	5lGq4KxmcxP5QbGsVkpLNDxU5nbMcqzM1U8MelJQVciHPEKhGtmoxLPeYf6bmUSU4WDrJaP3THk
	lBAqBdy4zq6Ewadl1UcOYt3mnt2XTa28=
X-Gm-Gg: AZFdTZc8SLDH0r5bwwZc/6pT9GEGoyoyjnhKU2mPx2Kfwj2a6Dg51nnp9vfiJtLWwmR
	8BBt3KWm6s+AEMuVesQ2b4hnN51MIpCCm9E7ZbaMcq99ZL1+c5x8zwq47+HnwjO29yilVV0n2BQ
	57ntnlQhJ3EaA+h7Cp8FwH24UUf8YKRBKIo96POxLLi0VQWxmx/SuYtS9TauZnj78aTyE7nqQ9+
	PWxEfSPoq35RDmb4uewa76WWRkVkp0faKycgHB/yY5LaBk7yCoeMNInOAzCXVyIcMznbv8/AqDd
	wdQy0hYNMyESp2pWAMTnv8DOFr9xfsKv4vtoc0utHS/ErtYGDFOQMnOzcIEWF6/p1L0sXgJaKA7
	m9as1PUsCw0+wqzknzNk0LSAbEv44hAjTGXpNHJtfLL4p59uPAguDGfO0suYDsoRXYA==
X-Received: by 2002:a05:690e:4399:b0:679:93e2:2002 with SMTP id
 956f58d0204a3-67f724505f3mr1565257d50.80.1796476005850; Sat, 05 Dec 2026
 05:06:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com>
 <179633199559.40644.16064698474384532671@jamessawyer.co.uk>
In-Reply-To: <179633199559.40644.16064698474384532671@jamessawyer.co.uk>
From: Michael Bommarito <michael.bommarito@gmail.com>
Date: Sat, 5 Dec 2026 08:06:34 -0500
X-Gm-Features: Aa3M54qNP4jRlqqZUH4t-e9-GMdycOpLi__wLSYEF_tpbVDZSq290KY7GJrbdyg
Message-ID: <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
Subject: Re: [PATCH] ceph: bound num_split_inos and num_split_realms in ceph_handle_snap()
To: James Sawyer <jamessawyer@outlook.com>
Cc: Viacheslav Dubeyko <Slava.Dubeyko@ibm.com>, "slava@dubeyko.com" <slava@dubeyko.com>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:06=E2=80=AFPM James Sawyer <jamessawyer@outlook.co=
m> wrote:
>
> Hi Michael,
>
> Is a v2 of this still planned? I couldn't find one, and the bug is still =
in
> mainline (checked 2026-12-01).

IIRC, the question is mostly about what Slava wants to do.  You're
welcome to submit and take the bug, I submitted enough already this
year :)

Thanks,
Mike
