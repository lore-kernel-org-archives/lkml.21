Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233827;
	b=ECYRJxHn9CdbBz1+nD2itZG40tdN8DgB8uhvVGokVsyXoS/Fq4M+Dsv9b/2N+qv6UDVU
	 U1SvVF9PEgBO66ONc5HbTtBnOky/2n7giUZFKfUq3wcK+pIvF9b6oaxQqC+o424j1cr6U
	 Lt5Xk5SrQwZ6GtzxdkLBXgOds5dkVInYf9Nxd3FIH5Pqsgxi2hGiVipaoFo9ZYJkoMRH8
	 DFJuTf521tdfFHYdCQunbcua2DM0KsKS01vP1tbDUrUKcyABJYqNvD4Q5wNWvelON0WZp
	 TvQiulRIGA1HBczn8rqU18d0mgAPiK7KQSh3NtWfwUg/SSqnN2zE5Nb5sf5d42EpXSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
	b=GBOFHJ4X5KJ2UMOgnlPU6298Ci8LB4xb3DsiDbNuGLeJn0DUvXM74G2uAL978bHgqWGO
	 K0wB17qSOUEkmty0ZYWRw89zirlNru6ojRuBIziZX2qAq7G1Rbfc5F9NAKa7S0Z7WGqkh
	 beovUy1zoAnQtFd3LrkPAAbTiestUDdXcVHBoxg1M14izyWJFgw/YOCwQw6PaxLgsVEhw
	 LXoQ54aUxvJ2VHz6TKPboPHE+ssY2Py/6ibUdcGOt1yuBfvcLj3Z3jP681sM3ncva+D2F
	 cH3iJAzCUfg1chf1yR5EnhAmmwsoogZI3DJUdEp1LCql7oipqZ7OtSJ81PlLPmuW0fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSjCVSkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4098A606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4098A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HSjCVSkV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a1623d0so1734146066b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:50:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233826; cv=none;
        d=google.com; s=arc-20260327;
        b=HSeBduF7XCdrWfIyVdcG2f1ETTqy7eL1gI0hdbDYJUSFVuRXYL/ftUM0jW4mnjKHrh
         S3jfK1VTBLPoSm8FuN1Lz+cfu6LnkJ8SGXOzN7obhJ6PUyHukAu6U5sC+JRSVLgQgYvM
         j9AqX2RHZXa0qA+fzA7BCflflLf6icjs82Dn0alpNJJf1VVsmN9m9+NhKZGW7RAuSQTr
         lMrM7RkEewB/TuDFA6VN2i6g9ROYBET6uLXNne9dnN6OU37zBCyqAWupwiN66xWr62CQ
         a5AD4f0LiDtXz44Cx2LWBkUTx6r4xJs/H+aunv6KlEJVZWmsWtSWFqOdeh0/EdG94twt
         0VxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
        fh=cvi9e687NNtOij8bET3HoOLmKeTVjxZUTzhihopSv4w=;
        b=pvxezgBt3WUKlwaxMZHWVUhOy7qb9Alv1ntvCxjUTbyaSEjixAM477aAPJ+KY032Pq
         hZ1zqdPeIuGQnBCkqMeYUdlm2dD6TvpE5bMHk+CR7GtzG0O52qG8RThNuC2i52R2okfd
         KIZ6JBHCzcKUkKCYyjRPOzx5fMxORi8QMqvXGVG9XEMVnTyce6aFkCQaEJ/V8krDDwjf
         4njaXwVcVW0sqzaEQotPu6AIT33wB2jUGEN/oAJ5t9CJjR8JzfIJHqlonNwsszRfrIBA
         3JP92V4WpmDBQzzSzvO0ZwvOTvvr0aub8o6COLG+Gb66CrNfYacjPTlrnMCEFWRqGBHQ
         qYTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233826; x=1796838626; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
        b=HSjCVSkVCV/T0dbeMIMkRNSmhfLjK+GYE1DnHBOOoWQCYK9wOqFmUwKCrBBMngq3dF
         ntvzCAYnWunPZogzt9h/XN8zwyFdwMJqGxm2K/d3eYlNzQlT572jAujzVybdJhUtOv/a
         /u8QtdcxS2e+fJWnL1o84qItYyIjSQ9qxOB0zNBqc3JX5kxjfW1HqGdo+VpPVBmxp967
         it1q+PP+cGpK2Uo1ZqVwevL1PCP+/pYytkAeJ8ovAsWgLIvAfLwwExfdy5dlg/OFb3VA
         aKsUtwyN4oQCwA5CWvVUNDhs05ZQ6thoxN3bcj2QLvZVLcSQTMsIbZvbmt40r5jP2EbY
         KpFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233826; x=1796838626;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jk+bt4p30cGu4jrssYERUbtfl33ZGXRQyS7XnLltm/c=;
        b=taaJWHVngsRKewMYRWXto7ZpPWHo0RKu2B4/U6xSn34psDjMRfZvwBpLNKbtu5KDxq
         OBkDL/94KQsLXUwL7kJEsE8DKFVACQdZUtNDVIelZ38e/i5PKFXYOQ8OH4ts7Rxzbill
         Y7ZtHrOk3Bk0O7KhcBYLvpjUFaLclaMUNR5AFCc7XNp/JR4PQIpiq2ZlAgVVfThpNHss
         NFT+l91yBgn8O7TZEAe2XyKuUWaE7V+XtEtuvUzEpF7PPMeQA3eJFtALQI6FsTI3q0/3
         /NLy3kVx39uqGoLEFBwqherVc3DORULVeAmgTyynUpug1KfkbJ1M4AFOS8O98lYMiol2
         UQdQ==
X-Gm-Message-State: APuU4Z+s47wNW7FapMYe54rV1Kd2JkIqAkCfRXNAsI4QBk6swpATtR6N
	XGMQYg7grqeIqir9NoKPLi3+r+ODGMFsa2TO22G8K7BiXdeKXNG8yAwnX37EWlMxEcW2Tt785l7
	9xI0GMT46NoqyWjy8gPCCFw4C7cXeSFCcEniwHIk=
X-Gm-Gg: AZFdTZcojA+mOvXBCw+btl05pK32jykRg5bLZI+GZJ+GZ41u+idYw2TVRoEGRB9ujcm
	9t0+xKYh1ebMFrnNt1QgZ9oUbSvxp64tg4IEWjPTJw9vVMsMmuRxeWc+Sym/ZHhF70LMsYoHU4r
	yW6Dllpnpv8fKcf8G3p2xMULHeIRZIOg9fInX7JVPkrkEcay3GQpR/Gdt0CScX5lfpFGJgA39MF
	g/jC5ooQ/3RSNk+KIsXTcAwT0Cd7gh6ihrfxl8FYauujDOsVgzgJ22peU02Qano5bUnYy9KiBEg
	RgkiXX/gL1Ta90RbGbFXNhjESqJUpF64azDif5t8HKeF5Da6XwWE1OQqPAgoIdvz+HlqwJADMYL
	wXhXlXopCKy+9CUcIWg4IzPcJq0Zca5njwvgXBNV+PnIHHO+Vr8EInslI
X-Received: by 2002:a17:906:994d:b0:c3e:cb50:b7c8 with SMTP id
 a640c23a62f3a-c513a5e1cf5mr2775625166b.12.1796233825500; Wed, 02 Dec 2026
 09:50:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JDQvdC00YDRltC5INCT0LDRhtGD0Lo=?= <andrii2014hatsuk@gmail.com>
Date: Wed, 2 Dec 2026 19:50:14 +0200
X-Gm-Features: Aa3M54rAHkqGZRnsXssgcXOT3bZ_vUv7Nw93YUk0KcxdEGgg562vzdsFn8PcAVo
Message-ID: <CAAYrM+rpjes5_HKJbGJ0Acp4wkDsL8Nj3mCfYUFt2yyyUyUK=Q@mail.gmail.com>
Subject: [BUG] hp-wmi: Failed to apply initial fan settings and
 platform_profile error on HP ENVY 13-ad1xx (board 83A7)
To: platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am running Arch Linux with kernel 7.3.6-arch1-2 on an HP ENVY Laptop
13-ad1xx (baseboard 83A7, KBC Version 39.35).

During boot and runtime, the hp-wmi and hp_bioscfg drivers report
errors, and platform_profile fails to initialize:

hp-wmi hp-wmi: Failed to apply initial fan settings: -22
hp_bioscfg: Returned error 0x4, "Invalid command type"
platform_profile: Failed to get profile for handler hp-wmi

Could you please advise if board 83A7 needs a quirk or board entry in
hp-wmi.c, or let me know what debug information (such as acpidump) I
can provide to help resolve this?

Best regards,
Andrew
