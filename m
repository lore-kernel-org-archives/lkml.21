Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940989;
	b=O6ASGI6CN3KARYQG7+0IcCLpj8tFd7FpaxsFTB0EjJM4hty/MwZt21P++JE8rnMX3aZg
	 otK0mv6nZhYvEpI9Xp5fbPp2SUesIhsnfZhuBf1HHhgg9noAKfJs60EjHA/P8RBCOvWtG
	 mBVnRxVBVuj5JzlGyQiMSSFo/3bRZtGpkISB0JAP1S/R1DvTGdSkL3JHkv5FPCOiMyXnC
	 TTlS2MEQsh/dl1Xu21CHmVDtqOeS1ueR8Zvr9b3+ZjxYgQTyxdFTjChryIrbgN99kUMqI
	 w9zQEPCCyf9nWF17qWFhrTFwkEFjXMmQDuOzWwyTtCmD9cjuxkmnsFQwbUTV10fnu7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fgTMqh+ru1IFPgdlzDf7r372yg7zXBBvUM1dpfXzzP4=;
	b=dOemhGHsBsCJQTXv1/PzkwNzzxM3dkfMkTvERR0kIYkrP5ptQzRZMrdoV4z/fH4tQKFP
	 gAkB1eCjNB7HexiYHz/1U/R2qHRR8G0hu1i8L0S//WSg3f/08jPK11HOIZxNtA6b58XSl
	 1QWDo4qKoclO/8gkVvNPhT1h8g4suPZJ7xh04cBlQJBRmI0kB3f1H6j1WZ4Hw911yfsG+
	 Qjjuo4rKwtFQuhBXkRC1CDYr81XZO0HdqzKn8az5IWHk4nkLWr6lAZjswG28rOMqM4B88
	 rw8S38VQ/l/dtFY6kfS1KOPv8Nj9cr1jfK0Wrsm+F9GY2rdcGE04mJHOFcOk9Jpwm7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDLQgzFm;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A286606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A286606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDLQgzFm
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso339540a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940989; x=1798545789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fgTMqh+ru1IFPgdlzDf7r372yg7zXBBvUM1dpfXzzP4=;
        b=gDLQgzFmNkqWRz3uJX7t5GiRQSteiCTGz0CCgBjWesimi93drsYRLwOv5lnySpcdJZ
         +T9Ip2esLmZR+yLNbkh74M7kHfIfJBeCIUZmXskhMi0Q+lWIqdv8ruP16cigOuU+JloW
         1TOJY7kRlNcfJMX6NLwJoUlHivizHu+WcZYrK/YUE5ZZrlCinVUa5QUS717Z+8ItJXee
         DdKeL2YBL8gg8v2O75GD+Y6l0SNnSekFusr7Bb8GkLcjAg5+UJuXbz4MpStb0Ut/y+cG
         4y8EjsiOiuVRAbHB8kJtVpwqqXoDj0KbH8zFLm4RNiBpAnFEsGNW2KTTcat4EtrRnIJR
         60/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940989; x=1798545789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fgTMqh+ru1IFPgdlzDf7r372yg7zXBBvUM1dpfXzzP4=;
        b=UbuSH18EQOgT6jFelMAr5ZWqjaoeo9FAWh8ClrVacYvtbPa5PufK/ZHKrEvrv7hLcH
         WOt0EhXbBLPyJMCIwnVeEAM5z4FRaT8rNvF+/0glh0Ce0r/K4KaZ43b9gWrIca+TQ30R
         mr4FCNK48KDN1gFPfOG2jdK/2dJQKLar3jBwQybI/u6n4SYf2DhoEluhhaHUH0E50pN8
         fbgTpQ/A0ED5zbOd9Ziz4fVR5pIwgDiljN0cnjvjHm6iQzoVkMnZgx8+NIBCGPl1jdW+
         3E8mrHGKqTe5TsV79pJ3VRhW6a5epjz5ANrugcNzQj2HCIZkRoXlzQrr3+/cJ3nznlET
         Arug==
X-Forwarded-Encrypted: i=1; AL+hErH0i5E4og9QHXk0X1geEYRkbXum4/DJKkoS/tgyzFdmNkA5VxhsRMRbdYfpQGCZ6G8TQz806Qsi9NZOHgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuDqH2k7Po/tl3ClGtVndy6ul6dDGqY49mjupqhSyophMSqfya
	camPXWaX/sLDmyGOdD0Cg3l+O01IjIb2TbE8+fdQGFhPNyoimB0zTRLB
X-Gm-Gg: AZFdTZeViRbg8IfFe4d4azf7CJjSt6WKMUaTrGjSVkgwAHVqYT+lNWvgkthBlN7Y5F/
	tg455Afka4uIFxYKy/+eCk2d/sRvjhhMCjzWu0N1uw0F955/P8224G29D2oD9BOTGOEH1oTqv1s
	pHPPYHKnH+cZfkNjseLV9VbbJv24NCcNS2bURkZHNSNJt+9XS97Hxw4rNEW24pieYCSVTvMJHc6
	q5ewJ6tgyLYFo5uLK8BLpmAg5JVlNzDy2e/CJgXwUbv7S/eDtXSyR9rJIZgAeN9s2rKiJTFy3p8
	ype2lAhpf2ZojBDBauRWPpLr/Sny83L9aTbiG5rFHsu0StvlfITEIJFYFk2aBmT8nDx5kv4cIHM
	1OxHfeAYY0lUT96mreNyF5QuoQbE0vDCAkMEzLDZYOnJAH7EUpswmvJsRcVRmnO8ZR7KSrfynbg
	18yDiWmIC/O+DXh3tm7YINvFRDozFG7MxPo/NRICi3ZbqfG6nIL/S/Vbish36xwPw0vUHjiM97a
	pK4jrRB2DnLQ5Lsf6VVG99H/4+z69sPiFSt9Xn44Wt/UvZC3PiNtr+6w4oJf1fk5GU3CtTsXRnj
	7yLjfI7gedRVeJNOT6SmTUfDa31wyM2fw9OIhEjh7Tv5S3mY61//N1TRJ34=
X-Received: by 2002:a17:90b:1c09:b0:3bb:af05:8b5a with SMTP id 98e67ed59e1d1-3bbbb7cceaemr1657041a91.37.1797940988598;
        Tue, 22 Dec 2026 04:03:08 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm17674399a91.4.2026.12.22.04.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:03:07 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Nam Cao <namcao@linutronix.de>,
	Wen Yang <wen.yang@linux.dev>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] rv: cancel HA timer after RCU grace period in da_destroy_storage()
Date: Tue, 22 Dec 2026 20:02:58 +0800
Message-Id: <20261222120258.2507193-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222102227.2480342-1-xyangxi5@gmail.com>
References: <20261222102227.2480342-1-xyangxi5@gmail.com>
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

On Tue, Dec 22, 2026, Gabriele Monaco wrote:
> Thanks for the patch, I believe that's the same issue addressed by [1].
>
> Also from a quick look, you seem to be doing something strange, why
> would you call kfree_rcu() from an rcu callback instead of serialising
> everything together?
>
> What you do seems to be working by chance because rcu_barrier() waits
> for long, there's no need to delay the reset to an RCU callback unless
> you do a synchronous cancel, which is what [1] does.
>
> Or am I missing the point of your submission?
>
> [1] - https://lore.kernel.org/lkml/e55a9daee462611cc1261e067473edd0cfd175d3.1797263673.git.wen.yang@linux.dev

Hi Gabriele,

Thanks for the pointer to [1]. Yes, this is the same issue; I missed
the in-flight v9 series when checking linux-next. Please drop my patch.

I chained call_rcu() into kfree_rcu() only to avoid calling
timer_delete_sync() from RCU callback context. FWIW, the comment in [1]
also notes that timer_delete_sync() must not be called there, though
ha_monitor_free_env() still calls ha_cancel_timer_sync().

Thanks,
Yangxi

