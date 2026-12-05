Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458837;
	b=R9wDc7/rDxUJ+tmz7pthfCcysqV8zqJYDM8uP8LnH+2dAJnG694tzUGrdWBq0JzxMt6c
	 kP8mTVKLSPcSs3hwfnuZqELf3xh1JjeOn4cUvO0t09lE3tbuA+YgtBL3u7L/WUn16x55e
	 vGY7AxiDnPrLbNXgMk249nCYGKy+ltt59sLgxIoQqv7LFnMDu5dc/9l/byj6P8ZMfUOny
	 UrSzWiSiiSHsafd10oSUmlNafQMVXG1PFG/0EWSjVCyWOFaADAsDTRsG2rD7ZWna6hzMR
	 Vmsfh088BBM0zlMW4yF5duSovZXZDlIIpE4RXhoksFGGW4IEkg5Q/Kizy8RIgh/Y4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
	b=IgbQX2xqFu8cuKCCtmQucEP4hivX0EYjNCbY3pALPppZHEpq8eHJIkfck44gGhayO14H
	 FGLzkIlJTMAVDgWMmbQEYnscPMLVs4NzTmZsGt5ul9hgdO2Ug5PlQxsI/xe6LpkF29wtt
	 7UvHRSxeuZv/MY6Lk+z3k5CUGIR8UnCplV+P/Embih4cmCKDOhRrdy6xxQheKCA4ceKhI
	 YS8tA6cei58fwjD9/kZP8KfbkXDvay6jlZcoujDKkQ4EufVFXV2WJsbdmamvA3/961IP8
	 jmO8OCixRoJHACR0h4NYCXUUa3L70qziK46LvV+5mNSp+4Usta4uoh/63NTXD4kryvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8NevrI9;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F41606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F41606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8NevrI9
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso2166735eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458836; x=1797063636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
        b=u8NevrI9tg/5DBe2CFQPCGFl36HT3oiSEL/Dm6HkKjSk9tPhw377OrelF2LknVGgJk
         0xzDgJrMXebzgox+/DRJbZxm9cmFyCzb3Ie9yddWTmtVABmzTB5r0pXseTh/PKQ1lz89
         ZgQBfNXjACetCDjsFy3NW5pvnTWF2J6hFWb9eXq+GJRDjjUHmcm6GBt1ePSM5WfaS0F2
         gjVnLcJHqOOt92zKhfQ2UBhAI1+ZVSWrrCJRecMyAQqNDJYVgfuWWhHFqfnoaixfHDYW
         HFOyNtzBpqUNkA0PdcBP8ku/39P0Q5rgitIYyH3E/etRbocdiTEAp8/GeDF5JY9IFh+m
         C4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458836; x=1797063636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NPXr6gmOwsZm/CYL9P5rPwIhIOSRFP/I8Y7VjF7tO6c=;
        b=r+2TkwFt9MfsbvZ8QkSPFymq+s9LMpEL4bf366MrmfGbxCoG62aNQKYvF6rqMXCN1t
         2riv+iFmku1GYRbXdyN58tLugDpCibsfw+6k4AkDdmo2SHeryFtg0lyuXtzfVYuiD0az
         Sq4/Ueu/sv4vLcxi7EyGwp65KgLMUMxvpBLsB/QhdAH/+jOyTSFUxxQVkf/BFOeXwXsr
         a389b3NreD/oYp5f554BzdbDkK+vkUX/LgrJZEySdpKsddLL85xoXvsHTrww7QG+NDmd
         9bwKN88MW4Fey42HJIyHvvz5wXeeqeUu/CIEmKi+B3WwvM+QFIZ8wbhbb+qZd37q5p0N
         89tw==
X-Forwarded-Encrypted: i=1; AL+hErEfGOCXJC8mVRdknjxy8kwFnmO9sgLBqpyOJ335+IMBLijl7IXuHLdImcmLczIuQaGSG305ED4O5JJDfZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9x7t7LVT4HVNGfYQpXSPmDuAwJA9PR1VURIqbjNpuOVnvpqKs
	Vq/VuTKzrBi2L55DI2fAt/mO9rIaMsEDEEtfv6Meo7cV/MZIZ+KMWWDV
X-Gm-Gg: AZFdTZf8voONPcKBa7xPCCrD3ix1MmGGlXuBqqzXs77ogeBz5P+7K0fxFhudGsVTd4r
	HvhVMrtV43+R8ZEQEA2OZHfNxS+E8X3JYAJCOxx2lVtIIU0VMboTjt6sWPr1YWT3yAQAcZq0+03
	Y/uInTjBwpxDgcNw+WYNHxGgJBvf2SuHFHbYfoxU9iixJU0jR01GDcjXT3BevY+i9DmF/ym7m0x
	Y6B/ncf4fZMnZdB1mh7db22G1LNBsfsWw0QvHHe3qhKBaAMvATN7fKMrkI8EXw++L3eW+ZMeryB
	y3kwpCSr0iCD9fsG6C/KeWsuc9wDscKAeWbX8LsAEs05LcmXuYffmu8g0VzT3rAd8Vmt9sQ/+Fa
	QQc9wzg8jbPzLB5WfT5BA9lA48If6GYOu9lveR4VfyKzFyBqTfNk0oWOzrV3PUpCcbFv/OuViY7
	FvQWh81aNBHVKxaEN7xSmhsZWX5eLi6aq8ZBEf58Yzij8zOdxFN8UMQxG6ehTd0ioE0797gDAIf
	hIMM9dO1diWZU7Ef2a69fXHXESdPu3dDOQez/eSuQHuoiKAcot4/BMMV7GjajMt+NZ6K46PIJzJ
	/mWEuRJDsY8eIQcJqrwFvdUdBE/VS0q6jtpeiHXAJvy0wxmF+T7gABL1prIkNOiEjcI=
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr4531060eec.41.1796458836403;
        Sat, 05 Dec 2026 00:20:36 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm15143302eec.29.2026.12.05.00.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:36 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/9] scsi: csiostor: hold hw lock when issuing port stats mailbox command
Date: Sat,  5 Dec 2026 00:20:33 -0800
Message-Id: <20261205082033.2596708-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251143@kernel.org>
References: <20261205063229.2518424-1-praneethb2002@gmail.com> <20261205063229.2518424-7-praneethb2002@gmail.com> <sashiko-outbox-251143@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 05 Dec 2026 06:47:04 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can holding hw->lock with interrupts disabled across csio_mb_issue() stall
> adapter I/O and trigger hardlockups?
>
> With cbfn NULL and CSIO_MB_DEFAULT_TMO (10 seconds), csio_mb_issue()
> unconditionally runs mdelay(5) before its first status read and polls up
> to 10 seconds.

Right. A synchronous csio_mb_issue() polls with mdelay() for up to the
timeout, so it must not run under hw->lock with interrupts off. And as
the other comment says, some reset and configuration paths issue
mailbox commands without hw->lock, so the changelog claim was wrong as
well.

Please drop this patch. Fixing it properly needs the stats request to
wait for the mailbox outside the lock, as suggested. I will drop it
from v2 of the series.
