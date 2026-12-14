Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234506;
	b=bekloo8xJcA/X9omJA17SRwtulbuvxDmtR80LijBK4s8SNHBVBuZowAis1+3yb7C5To9
	 M1AGO45UQsGZ4WHTXT7Sx3WzC84rVRVmUlzcpq8J9Rq124YT9bnrrwkqYkBeCWVn9UV2l
	 y6LQcjoe/BnmeoFZZplx1YKaKfnFgS7KhCrRp5BTpMGnWyeGzGWNlBCXmnAJm8wJLStpn
	 TIE7htBCRDKkQ41/xDV774/eZ2Fc/s6gPB2qqMeY31XQyvZERgoyAvJBqcdBuO+BNtIeT
	 OXQFeFMkLq7U/y4XWuzTNpYb8qTWou0oCTMoCssJIRT3z+f24alsO9xoYQRp/wbJ+2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
	b=etXb2fyPCHR2EXDjHPlVKSFxM9I9vqPeL3RTyslfIUtmy4K8JQtsbgFXd2+wVekKPbIJ
	 MPb40XsyCrlGbOgOeJcvedkDoTA89zuaI2D6GG9h2/xC5ZU/E+Vu54Nsl2OD6IOkXwHzN
	 fcuenH8CWzOSLUZ7VEkWDUevDuEg1B4j7I+8Jllf6sxulrMxz4wDA2ybNfk75Xswv5Af/
	 AsVVyYljDZjMmxBoEQ0zfn/NLL3fRF7/r5/gjgW4PF7pgikEL4z4Sj+eIHfgHQqfLNqvi
	 kDOQ7sFxcapcPvPnMk8aqzKkwdhgRhS7J2PW+w+gKOCvCyBpnlto+ssuC8+mY86thjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC34B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC34B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-923f5ac8741so19983246d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:48:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234505; cv=none;
        d=google.com; s=arc-20260327;
        b=rfkENOGzOCihNDUu6aKkh45i+2wf4jnoSynnJZrC6pT8kS8kfinFdEy71QRbNLDDBh
         tyT9c7FOYcfpxC+54bxxOzfKKzRnvXaQuYDZ5w/iKBDkUHhZpQmwBDox+xYiNWZ0U4DU
         ti/Kc7PqnxEIZapttjN05KXZHYHWLLIctlFBWoSsYMWvZA9FZzj4P08EFjoW38ethdrk
         WWRJ1pZbMd4uaQO3TUjgo0OjUPhIhtonYVPU7rQgYi5r7/fXvJHScIRTgsrUbBlrZo+E
         xCkJMAb97IWxfFBB2yRD8Z8LMJROVRI+ozFhgGUiKI4WS58fWoZvRZCWlKdjrtw+/vYh
         /5oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        fh=GVYsT9tO80W/Q36c/LpuOKYaklWMhu0H2xMTt8TgWik=;
        b=ryhRB16c55QarLfri0yP/n8SpprcfQid7jrqc+dEvmDdxdWxUPFQwEslh82gczmaOS
         asf+eOKXwf9IHweijaimzX0pcHODVu1VH2DMX7LQVw79ftc5tfV3jMt9OD38onFc6xug
         8MD9pICgRZtmAszlezmPt4vPtwCAD3Q27kep0iyhAButzcO3FnOqfboEkSs08cO8vth5
         ute2bfpibFI0wxZrcKmDPrgzTUrdCeLblQ191IMccTv6TCf5gIFxAGZP3WzLKVhMXPv4
         dYkenzZgcXWUtylO4wnPJqBGGzjEALaFdrzDrwYX8PA2jEAPQQ8h+iN5XBOIBpsKfaJX
         iBWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234505; x=1797839305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=sweB05LUoHMcI8bzcGw5r7Zj6dhRS1W1oV9oHhP+p/DtzR8psEfpCHkQlRN+vPOLix
         taE1YclGEG6b79r816IyZUWRnUGpMecyUHoeyB5EB/AbHU6qS+YFOpQ1OzXi9gvXiG5Y
         AGLEvZmn5HokHwdF336JZ0ol3ey6ubYIy2RADCFwXt51dk9QQbI1RkCskoBQSSS0Dxp4
         Y5sev5JZjUveUzf+UK19YVicWv22DqdRr+6aHXzd68X46Dz7SKe+PnzkNwTUPXPoswHJ
         hyJTJUMP8Bn+JM04yxBvZAqhCqFTtPWGiNn/KXqyjaKm10w9+JzJiYph6634WidoWyZb
         tgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234505; x=1797839305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=pROhXi9MmgQW5EwP2cqdbT7ADBmUulzyWF2AKoAtqxgIiEJDfUzIIH+FYK4LWRe/K4
         WdvKjg16dJ8ZTwf+VmdJr4jLNOYvFsSICNV0Td+wD9e5RAKeGwYce2fWeNNSIX6Mgx0U
         G80yYNfUVYPDL5Ghv88XHLT6wn1sl6ZJdaIqEveoopekoBcw3YHLf6g2brUxdgAQtVKw
         wi6vL7qCm/6Rfkx3NAMhmkko6afTQTKizsqdtxFJaT/GuFGK4XIIAVgKaspIF8EAnGln
         ywVdrg1yI2L7GbvMj5ubYxBDHCvEd2MTlx1O+zhCG92R6ObQkCdVyUJIICyRH5AH8HPn
         TuRg==
X-Forwarded-Encrypted: i=1; AL+hErHa16M/bEyyQY3U1+nSsflr+WXXg9naGBOzrnwDhhIKUiyoSIQeLfNzepWOe17fsR1NwtXy4/eY53feEZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfnUPMw8ceX2/V0+pOd9ajhRYhWkzrgQkTKXu0SFyeiW/P4+H4
	gwP28HA/Ua3qyMj0OkS/KzNWY7uR0mC7INPJTQj3kvQMbDEivvnUfge5+945zh5/hOQK00R5rtb
	e2fU+eA8j2asL0bhSeh7z44TzGAxnGBg=
X-Gm-Gg: AZFdTZcUyZJIt3YpostextLMqJm2qdjBzki9DmnjZ0ekKIxZZqyKxOp4wbTp2/I5iwI
	7+ImvPNA1u+7g5GJnD0OeNyYm2/9+H7yPrb8RwxrPcEYWari/8M3V4cWs8qyTvLUv4LAWhtjeHD
	u0jxEx61inZf1+1DjcnRt2ACRCjFCqQ3FyQ/MudmmRP9P0Z3nXOZTCNCgzQKsG2xe9u97qFyOIy
	96fEfxsgxFWwEuoFmeTCRwW5INjWHYKDwpC95huup1MMEtbw2alk5ln9bZVirRQCN7Zn20nAmx4
	nkvMOxwL5yHTV5jYiuiKFB05js3nRjn8Zm8BbxkdciLWknxiMa1Vcl7iR7Zct0F+U9Cm91FkYTO
	eoCr9LY2HeFUUnaRUbWWUeKTk880P3eP/TlQGOd2qi47UjPbFFyOSCGIQcg==
X-Received: by 2002:ad4:4eaf:0:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923f5d15c94mr112988006d6.6.1797234504725; Sun, 13 Dec 2026
 23:48:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210123421.2340826-1-zxyan0222@gmail.com> <20261213112220.533100-1-cyyzero16@gmail.com>
In-Reply-To: <20261213112220.533100-1-cyyzero16@gmail.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Mon, 14 Dec 2026 15:48:14 +0800
X-Gm-Features: Aa3M54oguiG3gEeJhs-cQ7zrWpd0tmsPrkFK7Zq7ejWoCMarnyeSNIq29k4325U
Message-ID: <CAP7veTJmm+sB-K1FMiUmmNgK3jea4oVFg6qHE_rs7qFiTDfxOA@mail.gmail.com>
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch, chenhuacai@kernel.org, 
	corbet@lwn.net, davem@davemloft.net, edumazet@kernel.org, jstultz@google.com, 
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com, mlichvar@redhat.com, 
	mohd.anwar@oss.qualcomm.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	rdunlap@infradead.org, richardcochran@gmail.com, rmk+kernel@armlinux.org.uk, 
	sboyd@kernel.org, skhan@linuxfoundation.org, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Yiyang,

Thanks for the detailed and very helpful feedback.

> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter.

You are absolutely right.  The mmap scheme interpolates assuming the
PHC and the system counter advance at the same rate, which is not
true.

> Whether the existing auxiliary POSIX clock infrastructure in
> mainline could be a good fit for this use case.

I agree it is the right approach.  It reuses the existing timekeeping
and clock_adjtime() infrastructure, phc2sys can steer it to the PHC
with both phase and frequency correction (no discontinuity), and
applications read it via vDSO with no syscall.  I verified this on an
arm64 board: CLOCK_AUX0 reads at ~44 ns via vDSO, and clock_adjtime()
with ADJ_FREQUENCY / ADJ_OFFSET / ADJ_SETOFFSET all work.

So the shared-memory mmap ABI proposed in this RFC is not needed and
I will not pursue it further.

Thanks again for pointing me in the right direction.

Regards,
Zxyan

On Sun, Dec 13, 2026 at 7:22=E2=80=AFPM Yiyang Chen <cyyzero16@gmail.com> w=
rote:
>
> Hi Zxyan,
>
> Interestingly, I have been exploring a very similar approach at
> work and ended up implementing a shared-memory-based solution
> for fast PHC reads.
>
> > - Is the fixed 10 ms default refresh period sensible, or should it be
> >   derived from the PHC/counter drift?
>
> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter. While periodically
> refreshing the base timestamp helps limit the extrapolation error,
> it does not compensate for the frequency offset itself.
>
> This may introduce time discontinuities when the base timestamp
> is refreshed, resulting in either forward or backward jumps even
> when the PHC itself advances continuously.
>
> Similar to the current proposal, my implementation does not
> compensate for the relative frequency offset either, as the small
> discontinuities introduced by each refresh are acceptable for our
> internal use case. However, for a general-purpose interface in the
> Linux kernel, I think this is an issue that needs to be addressed.
>
> I suspect that addressing this properly would require some form of
> frequency estimation and clock discipline, which might introduce
> considerable complexity if implemented in the kernel.
>
> This made me wonder whether the existing auxiliary POSIX clock
> infrastructure in mainline could be a good fit for this use case.
>
> Auxiliary clocks provide independently adjustable software clocks
> with vDSO support for fast userspace reads. With the auxiliary clock
> support in phc2sys, an auxiliary clock could be synchronized to the
> PHC through both phase and frequency adjustments, while applications
> could read the synchronized clock without a syscall.
>
> It seems that this approach could achieve similar goals by reusing
> the existing timekeeping and clock synchronization infrastructure.
>
> Thanks,
> Yiyang
