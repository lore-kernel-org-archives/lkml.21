Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427800;
	b=yDp7mZ535m0PbHLXRQfD50o1f8ylL911FIxGyfq4Yx3KGlzdGk7iMNUxuZVvxmL9YSEp
	 hBBT2AhmsrbJsYnwDQxYVWaMjnrzhuGScGFch7k9mk2Z2qcMvIQdha/CR83w1fDa8RkPA
	 4oVJfIt5CGbOI1ozv8NU9xQzhOSiE2PpfA3OHQWhR7+KXdyNv+x25mokdQ02hnp1beMrx
	 L8FBNmkUDjhT9WREWufyO/s19ayssc1Iu+eqGULTw+rNL98UljlFDcUyBHSyhgbvLPqMB
	 X2gMI75seIIPjPVH82T8vPm7JVZlQqno1dm/FoYJsJi5YyT4PjxHRxuHHe25BR/Rh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427800;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=80G/Q1E6rFHvq/e6K63bh8hx9d6G7Htht8T3h3oRN94=;
	b=EuGHHo+YPCanw9sLc7r0Ot+TgzAr4pNyPfeDfds09IyQdL+o3J6PKTJvOdA+zjXBAiPc
	 0TbsaCFDoqGgPbl+WjOA3ANOnTPayYLtUr8SiStVUPVGSPIBwPEzd+A6igCXX9NtTcJXD
	 sD7X3OzNJ1GCr6IvnvsGRzu/DpksYQX1AgJQvxnFzVkPmgcY6akoTIrnOBdFGI4H1skMj
	 CAfXVJ1BKFfK6Le+Okxye4/ksAEw5gXW3bVqSr9rONTdcHgncJU2xT3UinNexQ/oYSDJW
	 tPKfKhI1gx6MlPfyr3A6BRg3J2E+hYJpkKWJIvSlSs2AeLFsNH8BYjSSYyvQ0RTgg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ILOHgUS7;
	arc=none smtp.remote-ip=95.215.58.32
Received: from out-32.mta1.migadu.com (out-32.mta1.migadu.com [95.215.58.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39260606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39260606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ILOHgUS7
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=80G/Q1E6rFHvq/e6K63bh8hx9d6G7Htht8T3h3oRN94=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798427797; v=1; x=1799032597;
 b=ILOHgUS70nC5pkL6IL0gboKq7KLf2FqiDQhSAbpXR8naXZ4g9EbhuDjbyKH02nyGc2E4tKir
 cM4/uPrd4EdkL/7g/7PzmJFCvsMy0CmddvxHqxUf2Yd3p7d3hLeNtTzdzn5ZdLZxoJBNi7KYUH5
 ZcFDSD3gd/VfnGxrZyaSsyr4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 00ecef32a7deab1c;
	Mon, 28 Dec 2026 03:16:37 +0000
X-Mizu-Trace-ID: 00ecef32a7deab1c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 04:16:29 +0100
From: Denis Benato <denis.benato@linux.dev>
To: luke@ljones.dev
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com,
	corentin.chary@gmail.com, yaseen@ghoul.dev,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <f20a64b7-688f-46ca-8de8-53113b765157@linux.dev>
In-Reply-To: <20261227214655.72641-2-luke@ljones.dev>
References: <20261227214655.72641-2-luke@ljones.dev>
Subject: Re: [PATCH] MAINTAINERS: Remove myself from ASUS notebook drivers
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <f20a64b7-688f-46ca-8de8-53113b765157@linux.dev>

27 dic 2026 22:47:17 luke@ljones.dev:

> From: "Luke D. Jones" <luke@ljones.dev>
>
> I have not worked on these drivers for a long time and have handed
> the role over. Remove my entry.
>

Hi Luke!

Thanks for what you have done and our jorney on driver maintenance, it has =
been a pleasure!

As you can see one more maintainer has joined me and I hope many more will,=
 and with great joy of Ilpo too reviewing a lot of crazy things :D !

If the itch of fixing things returns you will get a welcome back!

Acked-by: Denis Benato <denis.benato@linux.dev>


> Signed-off-by: Luke D. Jones <luke@ljones.dev>
> ---
> MAINTAINERS | 1 -
> 1 file changed, 1 deletion(-)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5e41ccacbdb..0153f367af3f 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4261,7 +4261,6 @@ F:=C2=A0=C2=A0=C2=A0 drivers/hwmon/asus-ec-sensors.=
c
>
> ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS DRIVERS
> M: Corentin Chary <corentin.chary@gmail.com>
> -M: Luke D. Jones <luke@ljones.dev>
> M: Denis Benato <denis.benato@linux.dev>
> M: Ahmed Yaseen <yaseen@ghoul.dev>
> L: platform-driver-x86@vger.kernel.org
> --
> 2.54.0 (Apple Git-157)

