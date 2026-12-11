Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993219;
	b=cKsTyrJek2B9M8CIxqTI2JGjsp9UYZjE35KxEws8neUfAPauSs671NzbcouWkGRkbTy4
	 wdLtSCer2qnNZM0mLQxsrh17FESnb80qODypzJnYCsUUU540TZbh6OOZY++idNWTvOcAC
	 mpVYco8l1L4LxSH6phdlmTfTLy5ByRj7zOIYUC1a2Sl+Rf1NQmKKWLaG2JQc9iwrQmfq2
	 LbgbDjjq+V0Vtu3rG1ldcDPo4Zz7MQ3rvjeA3uDad9olZeW9QHf6R/kT7v+r9zmLhT8Du
	 AlKE4f39J0gpelBv+hz/3BkypROAzlvyTB2nnSSNZlX+Zhbkb/7r9+7eMZpqVNqmI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993219;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Iqd4wA5DA2gxy35L+xkJ79Q8SoabhhaYApPe/KVJ+qI=;
	b=iMzBy6FMRqGOY0Zb94CjRGKH9GexemYYfK1yoXK5hjfLrisT1l3AVuNr0PcXYfOPPon8
	 k6Rne/Nb0JxG+RZEvackxVlHIuBFRxa6GT7s1wb2i8W/+glLxcXIeDnw3MBTkm41VvpMp
	 TPcB14gYsbTeKiQtsqEy05EJ9GlLjPDI9nGKcsNsfxc/nPBEOh74B6DUtyww5TMPQGBTY
	 78rG8vlQgdIInhVquRQGiMPJFz+IP0Ym7tzTQAvmG56dp8Oc2OoqMqWXVor/AXq+0vx8e
	 ynA0mEuz+D7cZiYwGzicYR3pgie2w+IbUJdJXRGsPmqXez+4EajLFbbnpQ3UtY0PkvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ljW24SFZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cH0Qcl3I;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFF5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEFF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ljW24SFZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cH0Qcl3I
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id A2CD01D002D2
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:46:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 11 Dec 2026 07:46:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796993216; x=1797079616; bh=Iqd4wA5DA2
	gxy35L+xkJ79Q8SoabhhaYApPe/KVJ+qI=; b=ljW24SFZIjqxRqRIBMA5bKIIeP
	rciEXevPAl0v5s/RPBMEpmw4E670yVxCLe+bPqsi3DSlVKNzA1YF3G/8l4lUbrXU
	MvbWqUwW6odHlmNmbodQsUg9vVf9IzQfdSBYJyUKbBAIBnbwfoBJgH7/ji5Ly5nu
	DDZfk3RqjMKP42mRF5HaTuiSAXrWyX5nQciy9n6a0xy1u9qQyfWz12g6UmJ6RmFb
	undqiihefGFMpqd1511Tzz1J76mybp03+10EQD106fs18lDJ0LWqPJZIHS0A/YkZ
	D/BQ0cJXA9j00ll2nyMl2u4ZePpsIfx3bJp8xsbgKv1Rb+HsXJX4QWwx2rWA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796993216; x=1797079616; bh=Iqd4wA5DA2gxy35L+xkJ79Q8SoabhhaYApP
	e/KVJ+qI=; b=cH0Qcl3IqqXQJuiyBkFga6CxpT4kYFBGYA1/bPTtGE4Clsbi4SW
	d+8ByHBE6D1QCNuznyAvAMhzuXludrnZGVwzVUl6v9COKrk3wh0609bRFwd7WKRz
	fbiN4F7J8QXSFTBANSxfqkiskfMgbDR56ECeM5b9zrbhZw4LrRRqg/HJGkoa1bCc
	hEYu9YYTucAZrIAAPENAcDf+oltvC6t3PMdQpPwl46dywJN7fkJLkC32mNNavLwN
	bG+7/HQfHMcBAwce2KHxLmsFmA4wh+84nZtiQqwiftOg2FlqpN+Qz9WC2JEpRq2u
	ZCAQBQkXitJTA6g1Al4EUPZbAgMxSDYyo2A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796993216; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Zbe7MNXciXmEen3Fi+0R1fiWk46gm2V8ZTIcRBgKz/vFI1i
	V5MhwVmj94oqcbvXsyIhJM+PV0talDvicgbdtTzNk/Vmt4pcC2lIlIFhrUsaGkKi
	4w4MqmyjvaQpIj+98ukwdBPA5VImToFqom1qteY/gh+dQr+Fj5Bg/eibyel6jg5c
	y5zzTRq6QUUmI8aDDsxoRjlXVOYylBaD1xZQ0+Nm3tUF7kjepb8D1SLtQ6ifWCE+
	RGX56905OJWomOW29AcL5gaQN6c6R06ptYNgur/Vpg0YmzFlftOPqdwMZMhE/wbH
	FkjZqZv1NCFFcM+LlywwL9z1Z2JQ6upRGD+uvKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:EwIZVsJbTJ7blk3mCQusm2rzMKu2xkF2KxK9KqbCbZM=:fpeY/NZr4FydLzJh0i2mxJ5MEPQhcBQDaZEd9k+f5oU=;
X-ME-Sender: <xms:wPAbayXxSlgVell34TchT4eDd0sFgoU-b20scfonJ36S5evufUfgiA>
    <xme:wPAba_CxGGyjRHgq3fUUR6vwnuR7p-YXItlEcmZC5DxSumR2nGN7UfPKYt1NCnLfx
    h9JjCWZcUUZfjUIfLWn-KcQ_toJgqpesf4NjwdQkLox6Yb97oY>
X-ME-Received: <xmr:wPAba72mXzQpBg7Ca-NW9kEG2GQaOuoKr4oTy-2C165B6ngX4C8kf7fWwR0a3Uc9LvprK0G8Qj7aCB2iuLEiYae8>
X-ME-Proxy-Cause: dmFkZTGwUJybShemNwQz6yXW4jIjdvbhXV/3m2unifufYh9Kh81hoWqmBDk8owanEZhOYL
    J5e9cPhcyEJUyA7tKtIGabQJ7/7gh1FfAzVu+LLAaueW46wT/HEMIls72Ajd038JA+8sVx
    6X352fNe8GqZJ/hSHMCAPm+TH6Y7yeacTErSZT3EbW/hmGzNWhdHp7iOp/X/W9NJUZ1qvo
    u/3YyeIGzaDQPS9rNf6XvVxTG/6BpvYtq2yswcOGW/kWO2vlno1qLYNdpYkZdpwvy3medz
    OtA/qmLt9NKktA/HjpNXTAJfOjbOQDIISUwkN5vC3EnCysIBwimVKJwxtlLXbYZjn2Y+G0
    U7j0WC9PJV+IXBUdJzz595fxlPk4kaZX7z1Uk5akZ7HEMBXqTkWpno7B3zfrjBVdKzMiDG
    74A6B7aXzSPP+zOFT1osBm4h9z6auaHFepHx9gt4utsjc7IjsCOls0CaHt27+Y0DSv7id7
    vwRJ22udJKl3vaaU0GVCQCigmMl1aUM/O5m0W3bKrXOok57r7lCvDIwjvNHoHvK7+9Ytt+
    asTSQmyOL/PYW5aNxK8W53gWfw8tw5wHqKezuw+5n8SkMa8K4/R74dKpJCmtG6X4EBSKAm
    ANDXgNbiIJdC3HMDD4C5WzsBftqyayHaVvKOMmNavGkU5NukDk9XRNPyjIDg
X-ME-Proxy: <xmx:wPAba3Qj_O4-7Hb9Fxf2tYULOIy6kMMK_T0IOXLO-tG_HvSXXC-Geg>
    <xmx:wPAbawbJ3IedRFZ9AwmMLTMdjp5Sxglyh1t_LgXqSfPOV9vouTKHHA>
    <xmx:wPAba9AC7tDkVzI5luQOHqaSmOF8LX0Oom5rcO2f42K1cNj5OUprRw>
    <xmx:wPAba_D3XyrNy13ftP5UxHZEV9kAKGrk4Jlsau8pTorvNsZQl7opvQ>
    <xmx:wPAba4jRRkYQWJyMRpI9X8gUzHiDVUdkD4-hAKAsCHFbAnVUWCX6q_fH>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 07:46:55 -0500 (EST)
Date: Fri, 11 Dec 2026 13:46:53 +0100
From: Greg KH <greg@kroah.com>
To: Oleksandr Shulzhenko <oleksandr.shulzhenko@linux.intel.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org, dawid.glazik@linux.intel.com,
	maciej.lawniczak@intel.com, iwona.winiarska@intel.com,
	Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
Subject: Re: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
Message-ID: <2026121133-dioxide-endocrine-b9b8@gregkh>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
 <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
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
In-Reply-To: <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>

On Fri, Dec 11, 2026 at 12:56:02PM +0100, Oleksandr Shulzhenko wrote:
> From: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
> 
> Userspace may need to know whether a target device is still available
> on the bus. Add a read-only "status" attribute to I3C target devices,
> which sends a GETSTATUS CCC to the device and reports the returned
> Device Status. The read fails if a response to the CCC could not be
> obtained.
> 
> Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
> ---
>  Documentation/ABI/testing/sysfs-bus-i3c | 18 ++++++++++++++++++
>  drivers/i3c/master.c                    | 16 ++++++++++++++++
>  2 files changed, 34 insertions(+)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-i3c b/Documentation/ABI/testing/sysfs-bus-i3c
> index 19f5cf8b1b11..90ef1fe4a6cf 100644
> --- a/Documentation/ABI/testing/sysfs-bus-i3c
> +++ b/Documentation/ABI/testing/sysfs-bus-i3c
> @@ -155,6 +155,24 @@ Description:
>  		See the I3C specification for more details about these HDR
>  		modes.
>  
> +What:		/sys/bus/i3c/devices/i3c-<bus-id>/<bus-id>-<device-pid>/status
> +KernelVersion:  7.4

Obviously this can't go into 7.4.

> +Contact:	linux-i3c@vger.kernel.org
> +Description:
> +		Read-only attribute that exposes the Device Status of device
> +		<bus-id>-<device-pid>. Each read sends a GETSTATUS (Get Device
> +		Status) Common Command Code (CCC) to the device and returns the
> +		16-bit Device Status it replied with, as a hexadecimal value.
> +		The value is not cached, and the read fails if a response to
> +		the CCC could not be obtained.
> +
> +		The Device Status reports the pending interrupt, protocol
> +		error, activity mode and vendor reserved fields. See the I3C
> +		specification for more details.
> +
> +		This is useful for checking whether a device is still present
> +		and responding on the bus.

If a device is not present or responding on the bus, why does it show up
at all in the system here?  Shouldn't it be marked "gone" and removed
from the device tree?

And does this have side-affects for when it is run?  Will it disturb
normal device operation if a driver is trying to use it for something
else?

thanks,

greg k-h
