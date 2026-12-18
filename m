Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797618673;
	b=rQHjPvYAcBBIuXEYLAVOLxmYgThnmonBfQ07pwRCqS/ZVX3Igm7dvTefDaw2xg9Dd+gY
	 7ra26iAN7grsH+PYMmOClo+EGDL49FPtMNRDaNnV8/0/qpLtraHoUX+VOlznwNqBT/DSo
	 OrRrZH67LabB+J/TjbE1MiNiflJBJrHPerc3c5546hJJtV7e1VMFrjDiqEYEQWQLzTv6E
	 d7KxnT5IDEj8CsGnphgZdM2C/GRpSGses8uV8OHGm5t2DhbkqePunjLBnv8893aEsgq9L
	 fw1U/bZODDxkhcyE8cmi6RdrFHwtdkpgfaxTxhptdPUXg+mg5xLZSfLchELhuXH+BDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
	b=TDIv2u+h3VRojo61rXjSm80+IeS8PfR5ijLPHmlrz2IknIJekhJevgwQ3ui1kyBFjgyY
	 qCptyVeNmJH0vZhsbFdjIyuz/771XO4tTPpoWPueghsYmG8OPNmf8lfFaqFZW4K207OTV
	 CVElwr+sYcOVSecMYQdKpGLfsEtJ5viM5mzVsSBHfxh8ZDM3IvvmxoRBtC42FattTJ7tb
	 G1s72kiRoavvIT112fhcKSBAkoNRZ3x46QXrEuiY1F6aJbQV+Z1BshqZBirRTkhULzRyI
	 o/38BXjWpOZhY8+mhQhiHLjbekGXMesL57tUDvzp5erBo6IgMkYaU7GKoZ9F8VZS0pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Agho7Fgm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE4F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Agho7Fgm
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-844a8bf7e25so1347575a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797618671; cv=none;
        d=google.com; s=arc-20260327;
        b=EcnIPoZJA7fjv3JKD57LLKTihixa39d1pTtvO9TFtTWdppjX3VjUyhdA/nPBxpO+MM
         fksbk6LbV/Ao5jyWIcyqghWTw25IvfD2+i3vzmwbOInpOi3LtZZnxtHuQILS4I9Tkdt4
         Z3ON+QEGmog6M5ty4gswBOzSkKxJ1t4CYRThRJgMfgiq+dz2D+QKTZyUmC6xW1ivsJp5
         VRPrMHWi8BXQv1rS4JBSWmXFJeWDZTP+rtq3g5uCVVf5KJlg+bmVOkzmHkADKvBNLYV5
         i47ZNM4oJmekzeylNqCsXlc5ifHdWcb9/q6MiK5s+LVfCZ947QCHLKSmtBFqAJQOsfgO
         6Hmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        fh=Pkeoy68Qcolhiz/utKNLYsXOJ657qrb8wzREmOmfM/4=;
        b=Jw/yH5ieBuHbdw8a32eao+1WiAEUdqKfVtO3IWcLu3RKuazMTSQ1RiIeuk+XCD2UdH
         rtNT4A4HZ2UZEZWLvgUF3b796fjKFUDONN4vsZxJxDC3mJmcBu7mYUKdosMtMd5rd5ak
         I5xA6DpZUijx1SashDk3/9hGyTWJRnUmmMsxQAZbdYGDGgr7mX7uRjOOF47SpwG2mTDh
         rSYc6VQvKr6Rz5fq3r0+d84/HMKedkpr3wcE2ooJRfH+i5NB/6qivT9O3dbw5lgYDBlw
         /9SPFnDn7gQFjYWna7UcjwpX4m0RDZAMRwdduYoW1O/VY1vEvKi4j9fXVp1jI+HAWvfJ
         nnRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618671; x=1798223471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        b=Agho7FgmvCeWDMBFEJrVYFuRxF6vfnOfki87hRho3j2zOqMU8DarmLHIianrq061Gw
         FCR8/7KWcSh/0rVa/jxjnpjbwurg+BP5eFpII+k+//9d1C1dO0ETHRezfyX8bKOq2HIN
         27XK97QsclgH+eea7QCNj66WNu+XGjAv4zFYw/WaacN9+uQZjvKjQmjgkdk8LxLK0nec
         Zdw275ouJ7DPL/nj/LYs8yWgAsmdPSQ/wm2kG33vTQAW4nA63XvQTu3vcxA6zYR3RFQq
         nJDVo/Jp33HZKEY2SbUbS8aoxrdj0z49cArKvAfhhDX+l88VyAJ96YrhiY4gF9UuMfkC
         cJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618671; x=1798223471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/aeNOG74fTayOdLXl+2aMZPFt7n2z4I+adXPmbrytM=;
        b=ddZwqRyGtIBGuFTBY8j9E28HQ5Ioeh6f3PsFZ5APm1ZFNOSGBYn8PAldfUdbFsJSGm
         /z2LZL2xj/lN4uk2vt4i3GQh7jcABOVcqf1mRWq4NGILavL8r6OKCk97Qbm3x5o6Qsqh
         6m6nDbIgg9JP+6/0pDPVJtDDXWrz+tMJHWZjZ20WMp6Mn+SHeE6hrWfvu2TO9c7URX2R
         HL8w2gw/SyZeI0/fKu46TjRCXERhZeYYxhuJVZ0cHykTjAXXF9/HzfvCf37N1/TL9uxJ
         ++UcPO+n8gPTGitH7MB1xVdn/3N3yIJF20icBTLW1P+vYiLR4FwaukznHpzz+DmJXa3B
         D5Cg==
X-Forwarded-Encrypted: i=1; AL+hErHxcmX18JEW/wPVeIKjuuSdIwjNLwqqTp9zxc5s7i9DcHfcgvYEiWds/EfF/BMdBB24e1o7g+3iLbv2gfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIGlUqFeAwxbbH4fmpEgSKmohxxC7u1g2n0YEL3xKRuy9tXB8Q
	iBTAYeh75CbAmuYLJMFaz4E+olLKANyoIIAcVZeI+dLHUd5Zsl5F40/BQ29m1zD9z3ZR7pl0M95
	njM8zmNS8XE9rjxpkCWZWsUtFGtwdv40=
X-Gm-Gg: AZFdTZef4v3hNKoLC2mhfwv0urc63I7zG2w6TQXd53wvAqgYsRITfKdmIxmhvhLwJlw
	8wRzQSOv122BIWLyLcH8wJPdlPDKALkkrbrvd9lJ3mtf/gjinvQv5K4Z1pbQub2bjyOYFbTVbNt
	QHLIQ483neFP3eQUoa8oFFs4PiVJnLIRk0TcJX4c8/adoIhyGASZ4ZasAS5cvtxCz5B+BnFtZNm
	ZeN75Hoous+H7aFXhDWAGVVr3pYp2XkTt97uqb6Bd1odUZh81rs6+wnRPKUmrnJMKmb64fhX4b/
	Y783EGscHdEckiSAhz0PDcbtbKrbm3gCfQATzUfZol3237Gme2btWYNIvgxYfRlZYHWy1dTkjic
	ko/uv38QSL+DfqiVqIF+j8PC7QOw2YSfBPXQhLKyvF0iUKcpo17bATGVV8jPgQp73aMYSSCCPFo
	sdqygG9Y5BT5dBUU2f0s+f3wDrv4oA6oyFO8SoyLfg2Kjf9sVq
X-Received: by 2002:a05:6808:670c:b0:539:e1c7:c04b with SMTP id
 5614622812f47-583c07c055fmr2413087b6e.51.1797618671221; Fri, 18 Dec 2026
 10:31:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com> <20261215064004.2133749-2-kyle.switch@motor-comm.com>
In-Reply-To: <20261215064004.2133749-2-kyle.switch@motor-comm.com>
From: David Yang <mmyangfl@gmail.com>
Date: Sat, 19 Dec 2026 02:30:33 +0800
X-Gm-Features: Aa3M54pKitRzdJTHmCfEJjFgqDNHcgigWNuvujPDkXNwf78GeF6qlt1GIeKbncI
Message-ID: <CAAXyoMMfu+z21JwE4UNW4NXfjgerjxfhpnhP5yRa1+cD37q4dQ@mail.gmail.com>
Subject: Re: [PATCH net-next v19 1/6] net: dsa: motorcomm: initialize
 dsa_switch based on chipid
To: Kyle Switch <kyle.switch@motor-comm.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux@armlinux.org.uk, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	david.laight.linux@gmail.com, ming.xu@motor-comm.com, 
	xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com, 
	sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:40=E2=80=AFPM Kyle Switch <kyle.switch@motor-comm=
.com> wrote:
> +static const struct yt92xx_series *yt92xx_series_lookup(u32 major)
> +{
> +       if (major =3D=3D YT9215_MAJOR || major =3D=3D YT9218_MAJOR)
> +               return &yt92xx_series_table[YT92XX_MODE_YT921X];
> +       else
> +               return NULL;
> +}

I'd rather do

struct yt921x_info {
...
    u8 extmode;
    u8 series;
...
};

so you don't need to embed the lookup table in the code and eliminate
series_lookup().

> @@ -18,6 +18,7 @@
>  #define  YT921X_SMI_READ                       YT921X_SMI_RW
>
>  #define YT921X_SWITCHID_NUM            4
> +#define YT921X_AGEING_TIME_UNIT        5000U

Is AGEING_TIME_UNIT related to SWITCHID_NUM? Better to group it with
other constant macros.
