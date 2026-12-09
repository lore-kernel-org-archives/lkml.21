Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847624;
	b=PWvjyInDVCOK34nB1HhlPnDQTjGs20yXIQGvum+WmnoAk3m8LS/TkpCPP+/gBg5ddwMN
	 juSNSqdTf54ySTrDXY5O4qAZAUH3ARP2eyGs4qKtGr/m3b69RDrGaNZOjfblAMXLddaI9
	 HNWwuM25LZDGnb4nCZhaI3xq+VPOjk5RJc8ABqSWxMxKrNLWRvUukLbpvXbUEIOvbK6vo
	 I/YImhISOo+zqrFJwc+JVzbW3TYLKJvFoWEVV9ZQuJZ8tlQ1D+PhBwp6r1OW04jIcvL5I
	 q+77CAt6LD1APW2AMsP6a2q/y28NeqKIOozLeOAyXdsOHwdW9fH9rkjAW4VVCteXaGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
	b=OdGDaQa3wUS3zbdu0jSbVzA4k5RFneOZDrxtAB+/bB+geNIL6EDYp0KqFuLzB2cikhsl
	 fW9os5pOlfB4VviykUoWeDi/QFtxcU2aMfB2gayKUiZUsYNE8Ca1jGOkDAqvYko+j1LW5
	 WwJkeo5DsxHIMSqLaWeinPFLsskY3MXsZ43QT1dYP3r1/vK37ys3xbv32pmcdyljdP8v/
	 qa0Gvk6qVSPJDU0rQeBFVJjLW8VZdbzxSXJWbYctuJEzFIUBgBdal39umRGyOXTekFvGA
	 EAwV4Pfu6Ad7FSRQmNsuUkloyDiqTzrC4CdM5xD1b2/INs0ap5yCrLjZ80wd4MCbE1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4616A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4616A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso11574555ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847624; cv=none;
        d=google.com; s=arc-20260327;
        b=FDHEBCP+JCvRc4eydvABQv5VBX5yzj5Thg4EOjHDp3xq3IPuMrZ8j60sepeVhTuzbF
         m+k9sGk+pCVHpmQ0kccnX180N4xDhJmwrB+I3a0Kk1O918X+96y5njgv6CoWAAvG1WeJ
         3zLqYK2fpOWVJH9k65RFEDbReZn3XPHOdiwuurNKAaam44LnR3fRHPTkp6TZYM//eTdH
         TdMYR/eCwAmeCzAwzXcKPD9BOwhMuEv03YPazTG0KkkauazWGWqw+w6hNl6YdK9jWqsc
         bXWTpqPSuBMhCoinqwVKgUF0i1j2RD6GsO6fP9plbQxgMn/r/78l1jKDIqxaLt5ywWED
         Km5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        fh=4tn00TBU88tJ6kBVPJ7AYNnUH9hnhrY5H9eQYLvGV5A=;
        b=k6CyDfJ7sb+CTbr9sZR2bcO3R6YXyydcECdUjsRbR8YGLtYu6M2PZfvzzOGxfS10zv
         SWYY1YEDZeJhza9dHDlnYoawNvH2g+XWGfx3wZAQUfjaC6tatut/hHkq4oUzFhjs1h5f
         TMT7kK+i9U2nT7Zi9F2nysjto8jM9KfWsoTwIdWVj2dcj5/+QgnylICccOjd1+Y/dNYk
         p1647+h3Wea5DA+GKCdCckiJVrA02iMJpXiSutZoMHDpbFxzwIdVZfF6WRP3veKoakDu
         +HA/PR1kEdixrhT7/vTY/Q13NYcP4tITas2H1NTzCi+b6DJ9zAZl/j3ZGpa0wCzhURoI
         GsPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847624; x=1797452424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=JFhdqVQYmtVkA8lB0trpFjhNr2azYUrE4wH402YPt/PXWqi9yqy8TB1J0l8nR4ep5w
         FG64RDkqjFIYVTnhSCFeLEX4bmDhtxzIvbxrsjJGyPVye2FIRcK/DxHzspG3wQGaQmPF
         vhgwhQBrO69/YIh9AKdNl4Vq2BmqmhqKX3i/IWdaV4PlBquKiG1mIjSv2YXGqv9xeHTw
         FfE1S5l+1V7rSnZeNEXM4yvd7Nj62I5WlUuHpUvHUgmyKWNjxlGA8FQ4f9qAuanJSQqX
         AmChUVuYllqAXfO6EKyFVF4NoIKecgvr4WW0OT+eLdhoPcbPAQKIrX8loq1+HAw//gAD
         Oj3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847624; x=1797452424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=1IEds9accB6o+sSUYb4R5KP2NJawNOIjhNXG33KvocC9n+puA1o1r9hoV1wtQlcX0D
         ZpMIIS7i2vJa/EceXwlY+0QAHaArHTV4sZ16ACX0k/SOoUKJrhrM3Wj3Xm16/6H9UjpP
         dvSi6NVSeZ/0yqL/9cL+F706kMsgGwv5BBIQMSXcYcMm8vRAejJWt9ILxCqBL5w1/CNa
         npjoJ/pwbpVKNHAl/b9ZgRRrh0SAHRAEkl6m7b4tytxw+8Y9P+ILAtVtxl09OTNJ3Wir
         Flx2iznGBr1mQZmS3lCxKxR1Y8lUFfbY608oGA3G0BKlwueZGQegVbKeN/UqjIp026B+
         8jYA==
X-Forwarded-Encrypted: i=1; AL+hErHGTYLgCTxCn/qUBeiaCfHF8cWg7F8dwAhdL81BKPa5/FE5Yf7hPkqMxTvmhNuBrvvJ338I5ELHPC5H1VA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8Bg+r3cQXSNZPNoGszdwajPW81MJBP0UJNVH732vc4L4GaQMx
	JmHXLoS1c4Lq9HSZQtFSAbGuB7/br8r0vbIC4ddiZWrlaILxIa99GpQyoDoSxAbR2XcO4JZeXRp
	hNPxL0jzRCdWLlR4fmeU6/j3ySm1ANKrStwiPYWYf
X-Gm-Gg: AZFdTZcmtlLy96BOGuA/qkCW0MUpJIpuF631+caHXXMj/cuBUDFJ2BhBugXQL6gPh8Q
	MX4LJ/XwuTGKgVCpwTuWThobeQk6Kf7ELTgGqEqG+sVQtabqx4Pl8DeAjbbIT+yq793fHlxUx9D
	httNp+/O1IGGDuMhUctBSrRfiyQjwkz/xRbJ/I0KcaPcN+JXMRx52g4+AaAZHJecM3EJuyFitmq
	bO4YWkdW8prZdDnnovzTQ60Hl+CACL/dAhpBHCdg8vvA0JWwYq37eJjr+zb+9MZqcucQV8teLmD
	PqwfkTNAJjbIojN/WH/7p3WAIPoU9F3hslZKbzdnxae0t+v30TFHXPxASMnqsOyc2ta3gTrTJx3
	mmJCXZKkJjaZ7c7qWUC9Tag4IdYLrGzH2WXqDwqiGS6PVhCy+fGCzaxCxFwznaEHgsHv8
X-Received: by 2002:a17:903:18b:b0:2ef:e8f2:ba28 with SMTP id
 d9443c01a7336-2f42c556443mr41160565ad.36.1796847623729; Wed, 09 Dec 2026
 12:20:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-6-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-6-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:20:11 -0500
X-Gm-Features: Aa3M54owmuuIIyepniIMywp02yzFVEgISTaNeLHCMQ4McxfLNFCSXuWc4EL9DAk
Message-ID: <CAHC9VhRF-8_nNWYGNobgMsXKXTDMwB63gugN25PTDNCgJWvr8A@mail.gmail.com>
Subject: Re: [PATCH v5 5/8] lockdown: drop an unused include and move lockdown_reasons
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> linux/export.h is not needed since the file has no EXPORT_SYMBOL() usage.
>
> lockdown_reasons[] is only used by the lockdown LSM after the audit data
> was removed from lsm_audit.  Move it into security/lockdown/lockdown.c,
> make it static, and drop the now stale extern declaration.  The existing
> enum comment in include/linux/security.h already pointed at
> security/lockdown/lockdown.c and becomes accurate now that the array has
> moved there.
>
> No functional change.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/security.h     |  2 --
>  security/lockdown/lockdown.c | 40 +++++++++++++++++++++++++++++++++++-
>  security/security.c          | 40 ------------------------------------
>  3 files changed, 39 insertions(+), 43 deletions(-)

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
