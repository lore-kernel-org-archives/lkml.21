Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533027;
	b=OsHXjtpp0ksQ6rpKBZ3s5eEglC3pLyZO2pPi5hnaCj4cPqdxDRcmfHSE2ZOrkY5bM2XQ
	 FDqINeZkBPqjHA6y9qs0eBI4vLQmDfa9Y57VOpOj85Wj7GMHwHQNFwQirjLsTzSY2q++m
	 YeCSnhK3dJuz7ZBDUMTRbggPoHnrHVi5zK3d/adEFrydorJSkBbzTNgPHXZIj+Pnr+Sg/
	 wbuLyetoBbyhGNtcxKk6KKM64MJJ9vivNFz8nS4vqVxG8vtpmfCV+uEU7y+HuhMJAM25r
	 twV+q5s6OguyJkAqv3CFc4YXPcamldP5PjLD11WIILLzdpVeMPXITuDjbWgc0LH7Tog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
	b=VciMsu8VoHuOX16mxxGGT8Y9d/wkPtZ9HK92hDASQ30cGU9I5E+wikvpN75L/+LQPKQZ
	 bBscTFnrrKOwhANejK4S5ZnOR3Pu1NQC69sMfH1/szlr8Jex700p1s0hqAYc9hyH2M4U0
	 SYdf02EBQvYw3RUFlI0LV39v5QbhbD0BePxQgT7t0rg3hK5plAjlKvU/dsjQyLR7/mgsR
	 i+NTigRZBsynmo75pBGKWRzlX1mKznAQXDYDUcoc/BtMiG/juDEUqVy42CLMQoV5iJQ3Q
	 NMyPfCtmU5O1vGTCDluVf/NZvBQsGs7MS96Trz5c6VzdWmxq7WsNBXYVugW8R/VT1ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EINikgLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE76606A6B3
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE76606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EINikgLb
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so10261737b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533026; cv=none;
        d=google.com; s=arc-20260327;
        b=Og65OZHLgAk4CvG2LLc+CmNyNaS1ZvmdTI/V0oRQJqWnD8ksfhMAUeICZRiN8RXoNP
         podJ2Symu9drQhGRNAoyO5LH83PzOPnbm7q8ByYjU8W//12/B5Vi7lSEYSEvwSRDGuLM
         ywjewYKVFM3Ss+9lVDHiysgwflhlI3e1lEgjt+bwpb0YrZUuSKvATbTWb5Uog9HLvNSF
         vJjqXw9Oowc++m+JXLF9a7Ho7r2Mb/LREki3a/Fs5R3SOXi1CuRrwFcikFo0Y88S/Cvg
         Uwo6Lbf8oUTWXEnChjOU5/537EhN9MWpfjJ85UAIFESgESxBeNjfJ1Bvqaw97Jnt2FJb
         okdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        fh=aqLfnE7LhA2dk7zHWDw9F5FezRRVRkYTXd3gp9U/dH8=;
        b=Hz0XfhUMUvLdGJkKm/J6aVPfINBX8/ny+H6PR084XaxZ6Uh8y771yaX6f5QeAza22T
         N62h0kS6ZdYmtIGNd7ICB9KkCcvkCMbtNmX4awRz+4DMQrxNoyYTXJ0w9JuKtUggUn1g
         tZRT2IE90ArHAINsZupbmwvjQLi/Rl/T7z5kigRAlx+Egv6kc2t2tNWXr0H7Itz9iUja
         y7W4zEYQk+bwjHL4dupNMPnhYm/9u4fb2yFDRb0imB9mJemWA2b/XQfHxAhfsehrcTza
         SPrQDy6qals0bpmhEGj4syXidaCCH/96WIhc1mhXFRAmsZaJNnT2o7DM8a4ZLzPi/yJB
         lOFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533026; x=1798137826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=EINikgLbb663+1oXXOnHl5/MU2WSzl2CX66tkpeABuaGgwPlYKXqkhPfxgxkg3VAJ5
         EBvapVZV19P1JIPwO+ab61t3t4TsI8sx5ebnR9rjvWRrL0FaCfuhS3aoVPD4zgg0p+IA
         xXH2tcNdt46YBYKAbb3q3HeZBR8coig0UBB6JpOyp5OQ516GYYVqUY64oxgzKThGP5Ei
         eDn9lcG98TiekPo6Ajb8HIwKswscdct8wCsfvs7j7ip4XokspL9+CDxeRXlj3nJ/lTOJ
         8LK53jDg6c7oQV1Ny8rjciyH29QSojqgBvZOcB+fQb136GFM6jEAEEgncF2KvIvRl/5J
         61Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533026; x=1798137826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=LXY32XIQLbIT8Gz1ugQ8BrktfM3n7qp7t+/rM45dzU0fgq5gKn77JXSJ8htjUznNBh
         2x/14IPSFDa0YGskNo5q1I6wvmsc5LBb5VoV1N82zcPV9QbCCtLRPusH1qydhYwzkOGg
         fJYrOyGeKsHTTY1cESCBCuHkSmSF/4tcG3zIHK7JwSDS+gg6684kNaYDDFfBX4MXxOls
         3r9zWo9PcCsATEkKKSbluzRJBKo8isQyKVAxwI5NCTFuJ/nXXXW/LbMtUGnsTd0lLiTG
         fPozOsazK9IBZE88DuP8E6kNv2tKRS+VzhVT0N9xrFPWkzDx1qHWG7THio/kT9lNJX4z
         oxWg==
X-Forwarded-Encrypted: i=1; AL+hErG2wEpYFFS5QNQAifVczg2aa84cos3PcS0fD+Ox5Cbjmmafkb2ce0tPodtmBByH7vlk02x/f4s7SdHUM2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN98rRdScGnT9P+weXzGEcchr9WsVAis8tbF5uzJRw+J1IbOYq
	s6e3//37e4pvoJG4iiJoI8XAOQZ1aqkjQWo9lMqRJD5ev3z35gKpeJ3ISgEJljbAiGlgRVktoZS
	cWmr2XPYCRTVk7krgNC+MDnKHe1Ui7IY=
X-Gm-Gg: AZFdTZd99PeqNOlL8CUwJX+P6FQzl5x2ArxJHFsi8MbV1Jdpusitm67m5j4OOCvTwYp
	ocCECJLp6b0vRWT4S8vlIQLQB0lWZIi5vS92wU2Tp/xfip56GK9yzZzIjYpU8F0tUDGPZPgpWDi
	D7POLReKav+oa3v/vuL89EBNjjZLPbJTH+UOMdJ+0zF4wCFhqM5juPjhOaqaEixBplDCQuqlQbv
	Ckf5FvBSUm3Nbrt/0lMB65kPindMVyE2W0v3oAVFtyYsLFNHPCwIaaIlV6+EDBCJLLokqdkOwGp
	JAkUbdw8Ft0hxDmRxCjzaRYbe7FCu7BHRSZG9gey009q7BeSUuJ9ap/cMVgcxdnK3ddTHuFtdlh
	CCIxnfHdbxGrkKDQ5dnQ3QwOpBfs+zw4Gz234KXRooDKPS2UEC+OEFdZbgsbWo6y/Gk9aWneBhk
	bYylhtOllWz+p/c1WRooO2njpmIt7wN2mtHfQjJk6pu1xCEy3okzF6XFilKupjafqkIX0Fp1UXf
	COCdQbrJw==
X-Received: by 2002:a05:690e:803:20b0:67d:b66f:dc96 with SMTP id
 956f58d0204a3-680bd5f89efmr695889d50.118.1797533026007; Thu, 17 Dec 2026
 10:43:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com> <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
In-Reply-To: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 13:43:33 -0500
X-Gm-Features: Aa3M54r39GFhLg_xAP4ARZBml6A64Mv2EdcJ3o21o7S5Lguc8NK_ULaoQ9zi8zc
Message-ID: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev, 
	Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> Hi Luiz,
>
> On 12/16/26 03:31, Zijun Hu wrote:
> > Broken HFP over HCI data path is also reported for the Intel btusb
> > controller 8087:0a2a
> >
> > Core spec requires [Input|Output]_Transport_Unit_Size of
> > HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> > but this controller rejects 0 with "Invalid HCI Command Parameters".
> >
> > Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> > controller.
> >
> > Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_=
Size for HCI data path")
> > Cc: stable@vger.kernel.org
> > Cc: regressions@lists.linux.dev
> > Cc: Kiran K <kiran.k@intel.com>
> > Reported-by: Adam Reeve <adreeve@gmail.com>
> > Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gma=
il.com/
> > Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> > Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> This fixes one of the few known 7.4 regressions. Since we are closing the=
 net-rc8 PR
> right now, do you have any objections if we pick the fix directly in the =
net tree,
> with your ack?

Ack, please go ahead and pick this one. I assume the one from the
Fixes tag has also been merged for 7.4, right?

> Thanks,
>
> Paolo



--=20
Luiz Augusto von Dentz
