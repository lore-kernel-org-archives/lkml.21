Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830450;
	b=HQt60tkuOwv14MxOxQHtFVA/iarbPfP3zBk8Cj0EtfhnLoGFIBu5FplIfDVdiPfBgq/Z
	 4N+hjvebxYtayX7TIT9Y3aeap66NHOxG8x2biUZKsSovXiLsfPp5+tUlBeMAn40VbOKw4
	 zGJxe3IZokmGk+fzUoHQkmAjBiRribI+eB3airaM0fKrxcx2pDwmbutTslZUrgXMwLBaR
	 onikbU3SJbRD0LPyptOgymc8BMBZqhTrMpgDbJsonWQg1d/wrvUcb47fJ5FsbYQc7zhBR
	 vprTH454Mkq2fKixerySdnnVGs5Cxi+geVFIKWgPxxtnxCX1079cfJm7rtTQ8YdahHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
	b=MrEqlT1ql94VZD8v9E2mKTkJnQ/SApLUrKkFGLl8E+/HI3uM5s9Ysmk51DkgMzaKBHdC
	 TT3PUYOBbqfD9Gn8ol3nceDfFzQRNelsRYrcxxRq7WuCj4wuiFuN+PThfuBZERW/sSyLn
	 j4OpoiVZ6lSICjIA92+UlNwbmRs0bzaYHKJmgmuQzLrib3MPn93E8PJc/jtJB23gfb0dI
	 NHp4rK+a+WHgb/CxdMjjfcOqwsoG3DW7gPbZtaj5CUf9Nk6L7bkBv9xuP1voFnFmRHD5o
	 mHDstyXXLQ1QGtx2lLFsOACRgorCYcoiy3J2Jexn7ctyNyVMz5H+Z6jKHarH74IvXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diCKmUEp;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69031606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69031606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=diCKmUEp
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso9531950eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797830449; x=1798435249; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
        b=diCKmUEpN/Tq7IKq5HebJjdPS2H+Kwgp0EuHF7+sfLB4Nh6H1nQtycKaiYNOC2u0ni
         dvMoB+W/fSzAGydKPh2rlCKQWCdnn2CGCmiYlnotqaAOUdxy4E5//NvSAc7zwu6ttF23
         DJg9dmL+Q44etPOZXNXoA4MRj4OEdH3u7I+iiRYJ/+N4YEFfC0Sr2AEdPCSwFZ2lesFH
         b8x31BaUK2MiMPhZ8bI49glcN/XvWxTy2MxSj0KiGWWOSN4zNJ21r/6041yqOUUnidJX
         pxtohkWQ9JuBiQIacLmRBZW490Hqih9pbGpuW6nG4OwRcL0QrKznNTa1Lye/pyovDd9P
         tiwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797830449; x=1798435249;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqZ/3s47mKnEJYvB57EdKfP9XujGWhP3W2Adis+2K+8=;
        b=qae/HwkIUyuUWZS7X7tJBZOSgDX/5Ouu5HDhg3fr5oE4IrNtmBZC0Kg6FuiFszo5Ng
         wW4X+ZoA86BFZgMoLX4cZQjPB6EsGYJkwk+dlOcBB/QwCD4l/sdCJI7rFLWi9z7tpXgv
         +8nWR8kerkrKX3iB31eEkxSXPQjE3YfAxNT8OgQEB4rOSKz8msELHsGALTISlHTJKyJt
         qZmxBGZ/ygEvLlTXU2Ip0f+p7Eu8deVS5RBD4YxrbsO6sbczgtig22rHCaqj0NV0jTcn
         dEo0WM+O9km4kYobXhbQtZa0GZ9Q3YoMpnw6vMAwng2QkXRcmPqGDCg6Qm/ZAnZfMNTk
         lRHw==
X-Forwarded-Encrypted: i=1; AL+hErG6gFcSgrCMz4L/eNWn4GnCimE2nk3Dmdg28uaZ88/IBN4E0JpxfzV5ooT1WciFIJxaT4MWxacDZsxCoEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFtEEw/vGY/CXy8NDdZM7Bjlv+jrHrwqbo7EXTD1frYvb1rfb1
	i0N7x17ChUSgHOT5qFVOHPXxUdvSpRMbJbFjEJ3rcnzopg2lk19pjbMQ
X-Gm-Gg: AZFdTZfOXy0u11WwCyalX5gK+qstDmWEeXVMjBiB7YmvuZ3rSbG3MU/W3/M3NQTe7wI
	BAVbTq2/06RlyrlW9OCOFxzE0B2poQPZKu/lT1hPMDV2x+SUu4bC5ugcqvAZMQ+bNma4U4aU/a9
	89aRNxBS0YEUNwYeNR0HDgtBxZUgeLAI763ywUOiAs8CZWXx7hWf/apc/gSHUJQ125DJykPFLRr
	xUfYhY0ftBWiEznbpbReLQHrXDI8Ehrft4lm+9ABm236JcFFv0sLWUVWumQgvFbn4SMOTiOXjPh
	BAK64QiXr4BTBWhNwiFfzQx09W/sV0DCj8//7fIU6eKLQ/Tdw3MJhJU85VZ80Xfdz4WIBRqMpPD
	6UcHKh3iNPg8tIvUwmhUwzJzuf4vxovPO9KSwoqKLZuK9V5hdoxP7VF4jT4yrxsm8Gl5SRIy4go
	UBm6Snvo96Iej8qK/xz4spI1NjtacGqz63B4RsAq6G1TM8nHwjYAls2JIAJuwxM0rYzG205up9S
	wRdBlL0fPayHz8Pc+WmaLInV9Wd1xkE7kYNgW3yWD96lWMVQ+iBIFSFHiOrE5yjpjzpXCw0c097
	aPU1KQnskUeOvnzSvE/7APw2uF4M36HTYiAsYHK+RP4Jmi9LLYTYJy7ADUZS6wNx6+9PGopkRKl
	VF5yX9AMKNWdT12z0
X-Received: by 2002:a05:7300:578d:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a9cfd8ff9mr9049966eec.31.1797830449390;
        Sun, 20 Dec 2026 21:20:49 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20968186eec.3.2026.12.20.21.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:20:48 -0800 (PST)
Date: Sun, 20 Dec 2026 21:20:46 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: jiangtianyou189@gmail.com
Cc: conor+dt@kernel.org, stephan@gerhold.net, krzk+dt@kernel.org, 
	robh@kernel.org, devicetree@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Input: tm2-touchkey - add Samsung Galaxy S6
 (zeroflte) support
Message-ID: <ayi3Hisa8TIbLTO6@google.com>
References: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220-input-tm2-touchkey-zeroflte-v3-0-bffffa0a47f3@gmail.com>

On Sun, Dec 20, 2026 at 09:05:03AM +0000, Jiang Tianyou via B4 Relay wrote:
> The Galaxy S6 touchkey controller reports two-bit events per key in
> register 0x03. It shares the TM2 power sequence but has no TM2 LED
> command interface.
> 
> Changes in v3
> - Drop the private key state and suspend-time release loop as suggested
>   by Dmitry Torokhov. The input core takes care of both.
> - Keep the binding unchanged and carry Conor Dooley's Acked-by.
> - Rebase on v7.4-rc7.
> 
> Previous revision
> https://lore.kernel.org/r/20261218-input-tm2-touchkey-zeroflte-v2-0-3fd597b5c092@gmail.com
> 
> Changes in v2
> - Ignore the reserved two-bit value 0b11 and emit a sync event only
>   when the controller reported a valid press or release.
> 
> OpenAI Codex assisted with the v3 revision and local validation.
> This revision has not been tested on hardware.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

Applied the lot, thank you.

-- 
Dmitry
