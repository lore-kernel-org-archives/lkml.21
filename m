Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505750;
	b=hr15rTBAbmvWI0K5gA5+udHy2xSiD+Irb/vBMhbHHRPlfUbJGrjT+GYxI5GZHNdo0/sk
	 GwekFuyqo17HOprjep04hNMMO1ujqa0YX5pKoLbK5UsxBnXQaQLsUnAgnPUjDtQdtItV+
	 wnGLICLwuKHgs9pMAQi1PAe68GI+eKhJYLa31j5C6RUm++BzeWANuvlroNqLBAl5utnrQ
	 cWUgNQ+C4M0ltNNQGVasoAlJ53t6iNq+MfggFLO+iJb6rZl3wj8diTNIWPl4PuDazJ1uk
	 HHR4W7kXj15lJHZRe8850Ef8CO1pnBRipF8L4gGfuqP79rxE2WL04rgAkDfQOsnBqYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
	b=dJqzWFTz8yeHiH3tT+06T3VFPo4RDiMPR3ePusbXZuKxPdMLlTvGa4Z0VykJeY8UPT7X
	 Gct6tD2+G9a2E+tejS3U74vj1uHkNxr48rLRNxCpmGpIItOe9xZLdmRtFFF3GmATtgfz3
	 6h9j9JXbujdLwWB3Znk3g1G/WRqsq7NhlNQ5KnJ67zeKx4NxM50I1/dC0PtyfS7prBE6X
	 m9RcVIch8CjiVKrNFpyi/In5ExUBZYz6dvDXNi1cFYXNR70jNNNU5zkxhfILEXMgYMSNK
	 k8xbNED9+DbdhjX4e7xC0VqQqDcBW4dU1uXeMV9vYM+j65V3mibXp/pWNrPG3EMjvxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8kjBHf0;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924C1606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8kjBHf0
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2331609a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505749; x=1797110549; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
        b=j8kjBHf0r4CyFeuQbMOuY4zekZSZ38CDOvRpsCiRUf2nZ18ZtmVEMf40ibwoMVnEqd
         PEPmuLLBxI+5MMAIb8ov3/QzU06Ns1Ytl5/Y5Ctua6zxKhDitNs8JTkP0l1JzFnk6opl
         FjLy47odj8VVRA6SDElse0o3mEnCV3ZhaEcf10W++LALPQW1BdpRh1uupWr1uIUIBspn
         lIvKKiEARTyxOjObYl7ZtuYqzJqC3l9++YAWku6uS1Qg8pl40OAzJisXYP/9SeD7N8e3
         tEDCF62p4wt9oD2LlCDTx6v0Z8Ac5cq0oiy77/6+pEkQNrN2NK88h0g1Uq5aTUpqGgDB
         WNcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505749; x=1797110549;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrI36Ddkg+pnCfg6rbzMlpc0MjoN/9tQ/P2Z8hQJ/sw=;
        b=1ydVQGOtqMlSFAb4Az5LJgwkLlofMmloFjM9YVIGDfAhCS635/ArPSKDAxnfUbx3Qp
         /nc5LVH2/aMTkNu0zZNk25IazT2X0qJaD0vISSCbz3WHlMSC0fue9CthJfHnRgb0n/dk
         KP6JmXp0AuDj32UJkPFq/YnapgXQTxFGyk8KBoBPp8/sw1y5vpst8VFjY1+JruFganjj
         Jp72mANvS0mWrmh85PzfBxbEwYdGsS756ChZshCLCVjzSEiVAtdN3U20TNqGeK8Lu2FV
         nVOW7kt+uIiFmDwAYTXCiBOegOdJGqdh9uialGudl9SDolGwDWFAgBGvBAd2zF8Nqu0D
         26qA==
X-Forwarded-Encrypted: i=1; AL+hErEnSEL94Aa9wYXaj+AedZeugLtTlUSZOa24syY3KDLFT4vUZl6f/F9vWPPmCXlMqAJqUd6GZUWjjTyAd+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvbWgLlQgSSYf3MJ+pqlAF+CD53JaICnKjq9F2pnfsP/4jJ8g1
	4rmOBMFDgQ8iDXavN6FlfeVoIvitOFimQSYJZFpS62hRNAaRJUMt5uCF
X-Gm-Gg: AZFdTZcmAvEe/zTtAknShwRKoMfE0UibKb+YnSeU9p2joN8sw9IE/w7Qg78nKdNSHqp
	nH8hzEff+EBPv3vF7pTMan9BJEYszehO1v0M+8zKAdrUJNGQ3j6xC8qhofU3Gr0O0OjrJeAs3p4
	XcWNtYK9tctewi84U6vadP/f1y9LPtXeGTTw0DXV65PaW242bBW2Q/dpCC83Rb9NACyRcLFJY2j
	7c+kG3QxA9ng6RN6lYtZiRSrqUKmNiow5vIsllBtwd2DeuGMo7Kx/hh0ckmYu0X4PKUZGiKYGCz
	y/1rf/WD7nq+7KgOi0iHZ9LrAsewYhMT7R8/bmxG1DA/KcIkMjo6cF9BIrcQXVExkJWFWL6zTUt
	r8T1/jDMq/DQdInyEZujwGMHWAvwW5DNuEIp9s2lyStQSADMMhDAbkTKhVn2vImTCFnD5VqpPLp
	HHL+VUkmYwJFPEjePawe4DWX7QjCfZ0PvWrOpG//MUD6gF3hlBE3L0fd7hPWMZkWrV9r3zG9OTa
	vJjlPAAbXWtGQvbhTrPQcv9yE61zuTPOnvRm0IXorFKXeiwELIAYNUSMTQ6+Wm8gpII8KcMA6Q3
	5y+7JQZCqSwJSfgZk/DRbgc/xjmMz6KteNphBDx3t80lxVJti3g/+bOwGFfFprjfKmkVVImJKw=
	=
X-Received: by 2002:a05:6402:3719:b0:6ba:b1cc:a16b with SMTP id 4fb4d7f45d1cf-6bcc1f2b538mr3176414a12.19.1796505748665;
        Sat, 05 Dec 2026 13:22:28 -0800 (PST)
Received: from fedora.localnet (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa1eb9sm2030853a12.12.2026.12.05.13.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:22:27 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 martin.oberleiter@netixx.it
Cc: Michal Pecio <michal.pecio@gmail.com>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Martin Oberleiter <martin.oberleiter@netixx.it>
Subject:
 Re: [PATCH v2] HID: steelseries: Fix Arctis 7 battery reading 3% on
 overlapping requests
Date: Sat, 05 Dec 2026 22:22:25 +0100
Message-ID: <npYpZnmtQLKdTiiymy9qeQ@gmail.com>
In-Reply-To: <20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it>
References: <20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Thursday, 3 December 2026 19:23:07 Central European Standard Time Martin 
Oberleiter via B4 Relay wrote:
> 
> Erik, I missed your "[PATCH] HID: steelseries: space Arctis 7 status
> requests" from 24 October when I sent v1, sorry about that. Both patches
> target the same overlap. Yours spaces the two requests by 10 ms; this one
> waits for the connection reply and does not ask for the battery while
> the headset is off. I'm happy to go with whichever you and the
> maintainers prefer. The testers in bug 222298 ran this one.
> 

No worries, good that you missed mine as I prefer your solution over mine. :) 

Cheers!
Erik



