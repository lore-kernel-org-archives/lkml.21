Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797832523;
	b=wV2B/r7GcmSFbYYIpiurm+D5Jwx0CDFu9Lv9/uKfHwy7rlwOeppIf+pEMZRFpkugPnDF
	 fswNDD/yp8LEaWDnUuqwhnG8CI6357rrt/jRIhDoXjl8SKm7nXQ25g8tmiFxZrnTXhtRm
	 0Vn66ItubAmohEEKrZszoRuKYD/BBtIhpTJ74DFoSACyUWeFHM6RzM8+hHWfi5DG+xt9W
	 FNJGXPL6uCTyTbWQKvqTSAjs740w8THUCg22pbMjYBN2BPI7HGvgwMRksD8u/NubePx8t
	 zGARPm9Y59GXnfwuQg+CgxiXlb9swHbzjr63hlBXOIayC5mhagnuB6jxa40d6VvXWWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
	b=TdG5d/EuGbvfCPvoWk5NJHYWph/XdRrJgJybdser7Y0glXsp55cqxspc37WiGW+IIdiJ
	 eJ1h0FDrUD/zlO0fStvqA6qrNl1GsioxPIgsSTgdmUM0oVHQsaQNbcmS3avEyk0QhcbRs
	 nwSg9Z7Bw5etwZsM53eWHOsPiSw/0HKnpz/xE/2yWgH6/dirDGrz8+8sLyuSrGo43MSbu
	 eOzH1h4rkXQ8XxhvangbwJ0N7YWKSTpODPcChhvpQl0YIIBZG6swheeAFSOSPiyrceUdh
	 4D1zu0siJ3OWPvC1pS8z8Q2YTvXODhN/weVJYfdq6aKFjCa75csrY2snTMHgQOugaRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4s2XU3Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B687606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B687606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4s2XU3Y
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39d5028deso2531503e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:55:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832521; cv=none;
        d=google.com; s=arc-20260327;
        b=cBVV60VWGPK5xXK0COl/k/hAoRUcYpd/xU0NJdfLc5A04HR9m02hCItXurH98KvhUe
         vZXG4i6aY0eTS2N4RWW+o7f4EwoK94XzoIi3whpOhi9OudDMa5wlDvZu3h3yR3fbaIoy
         0FO/UF7WwsF55vqxeVu/9kd5sRKFo4ENCBImKGso8aDhlI9mH8MR7IjNOWdyE/LcShqC
         2kf8OR4z4/u4SJDRfbsAMVRULd8b58lgQHHfhKj1Xy8/yM0hNRVvfJ1R9UjUflJrAUGJ
         jru3dyqXvlySLclVhO0YU5qEsfdMpDJefnQZLvTPSaejGbgL2lHTo4wigsIh9yUdDOK2
         BYhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        fh=+XI0D7r3QUHn3PjbnDQc4A0BLfupbNks8KM5JdA56HM=;
        b=CLex/ReSRuJL1kLd2KBeo4/XjJP7UMkJ1VjOBuPNcI5BdtL5lbvFewTkwzM+J4RDMl
         f4MI5zhJUkENSb/BO68iM2GSegSVestetCv9P8FkEgyZfDgxJCIngahTGzC1tp6qYH1M
         EUm8KW9Ljtrvhe1mne6f2yGUTJcqNKJH8/OaQZGCdIgs/wbxsUKT1TfKgT8fxzuIKNYA
         TmLLjjoSKVrOcTYIvSgADR1yvpl4ECzl3xhDsUz73B8e6Yc5I/n8kpSMwaqxy8wkjr6A
         uLR2vImqr6bhJeMU73fzeE0rSACe75B30arUSHkYlmTqwu00qkkfMBtYJT3nH4v//fJ5
         K+tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832521; x=1798437321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        b=n4s2XU3Y09HIOxqQfqw7s7LgzUCPEy2UheihqYCzTb0O+6OAxXgRsZK9A6rZFmqbyg
         JC4RfoQ+m9kfCB4ByWmtXre44hgzgYJo40WjbDOVrZKo73YmLFsfdH6kfOMaVeB47UWv
         tanJnTZz6HVGRH8Wr3T67NekYUenRLtAeM1JWCHiGPwce/QkJl/naJ2IMH2zYKKvFcGf
         rWlaUQS2PbwbD2/vMtCtl94oK4fFISS4vgeKv8FXipRiKF9qFckVUnKU11DmEhMnROc0
         sdN3UrZkDrilF3rDN8JgwsjdMiYp5JCeCopgOLfRa+ovhwJoYffEeLMQZ57FSd47ADTK
         y0GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832521; x=1798437321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        b=FrzIvXVFk11G2L8Zs8jmLL1k49ogJ0DPfzbg5x/Tr3dUeXlP+vefxTPSt1yZEsvYmG
         3X/Teq3ukBYbKt5SZ7GWCX855iYN3cQVKL+F0ulveWO2D+2IswbGBy0HHq8C0P4Yxjwm
         hrm4tlma4rfbiYXldXPGynZEDjbA9LyBu2uca9Yjamculsh1q8MUPk8k9sQ5PDXpergh
         yuiqdWZrYYujS7D3MTE7bqc6wxZA2dmVWTnOZxQ+1D95Z3PvMZgH4UR6LqtoLFkTGNEu
         o1mu9n+5EWM+W3jJUVgqcSNhmIBlQRnT/iAp5739vRg3/htQ3GB8HkwNcubWX1aJGyz0
         XRSw==
X-Forwarded-Encrypted: i=1; AL+hErGLLZt1Ftr4TH62AIHBGQy23vyPLarmjs/us+huCPfoXIuvl1qlogXdYXy1GFYERVyNCnlbsRkTVvzuHmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzWMkvvWCBLXRDcxep6hTaWnS+pZzi5Plk2vsr9MxMNkTQuKbB
	RaYGjEVPr4HVFA/XqjIy2bo4lKVv4HhYd+PAXzmWBz1htDc7GzmQvWxGjc1JNX6qiA9pGvAA7iT
	FkThBiTI2OXBCSVsuhbIRrKbPEG73IgA=
X-Gm-Gg: AZFdTZfiyrMFrs6nkG/7jL819k/8+SYtenmDeMoM2HunjhA2wWkqXcoOKZmSELEqo4k
	fwSrnWQhczuQpCxlgkrFeKgJlr1tOS4iGE9WyuTmprbpeLEV1FIGLj4kU9A5XbW3IkrBJfIZzWU
	RoYUTn00UTR5uMIFpVRXqiqb8aL+z5wmb4zC4XEktiJgevIIW/Gjys6dyt7kzqZwIdgNs7cNl0N
	TsgxPeFzVUhmYrt/xcDrEP39PH7h/4ZLeOBwlJnXw6mqFRsHm6bNFN0NFRy3uSxeiIC39J3UoOl
	hrh+pvb7VSqTaawJyMIl9qe2yypytVd7Rx+bymJLuqeChZ1IcMZ0b2vJ6qyvF/ppWd0A/Uk+zwX
	+FzrF3dX1nEpodvDXaHHXhr0c1YCMCCP4dElfi1ATE07cCy3rmKkSUE+kiiW6VFwiOJy3fD3eHY
	0xdZbKo/nFTG6LczLCmWraYvp+Hu8KRB60OUx1mxoNPPjvDBrKrXg=
X-Received: by 2002:a05:6512:3e06:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c580a2a242mr1220753e87.12.1797832520396; Sun, 20 Dec 2026
 21:55:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221012820.74133-1-evanfengff@gmail.com>
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
From: Hyunchul Lee <hyc.lee@gmail.com>
Date: Mon, 21 Dec 2026 14:54:42 +0900
X-Gm-Features: Aa3M54q7_MhBcvm_PRPqY3vJsSSoDddLRQQhJULp31kieWsifFF_lMLs9ZO_pnk
Message-ID: <CANFS6bbCFJjwh0mRHTOM5ePHyXTPa8pG8y2i+06OfnozSDeyMw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 21=EC=9D=BC (=EC=9B=94) =EC=98=A4=EC=A0=84 10:28,=
 Yifan Feng <evanfengff@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>
>   # mount -t ntfs -o windows_names /dev/vda /mnt
>   # touch /mnt/PRN
>   touch: cannot touch '/mnt/PRN': Invalid argument
>   # touch /mnt/good
>   # ln /mnt/good /mnt/PRN
>   # ls /mnt
>   PRN
>   good
>   # rm /mnt/PRN
>   rm: cannot remove '/mnt/PRN': Invalid argument
>
> Check the new name in ntfs_link() as well.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul
