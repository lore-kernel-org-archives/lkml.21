Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583059;
	b=aLRLtA4SA6vAThh8dA+4Jh25wK6xXRtO9wQLhkAaSybNewaGQ+l3WE+d0e3PnI6pAJKx
	 4RS629qdAzyrQOMBcFU2CCnjV9+2e1ageZD52OF/7/AuW4sJYNrbyPTmAOem6QaiZaFNs
	 iiOOTO/lMJ1Os7VIpXxiTY6iMd9+NuOZx+uvTwmFqD04VuKibhdwK/lub/zs8tQma2+wx
	 sbt9DuZuOXtwDOGBXoYfB1YCvNEhSisEudz0RqqCGLR6lEacIQ9AYVw7dl9a3qSgx7wuI
	 qRtgLmktrYnJAp0s2wHWp5dmztg/yjyS7hdibD3mYCFMX4fBoSPNn1dLvxzlQS7mQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
	b=d+RCw+GRv4rizxQLu6h8erik87ymggXU9ZXwSMG0m8VuBnOHwx42NphhtKkDRvfBkY7+
	 ABvN4RmDppRcXwTu66DjIgw1ZhXwcKYjnh9byetUbA8dxaJsogHrACGdsX7pJHt10r12A
	 bOqfHtWcCjwdgLufTlDXVNWIVbMNCnu//V6sxE9DLsfFclOXsNiNgpVf6tiaZ00ZZPAZW
	 nqiAk76uo1mZDB8FUwj9aFFJYUNf55cdAYijnAWD+ltof/xC7fm9pLebZZcVj4qAjrqta
	 JJkiy2W4vplRxGLJuItWlG9ook69aSiEYsE/oKrJMYt/WlQj9HAJWQ8QQns1nXE+Dpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+CpYRvl;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB98606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+CpYRvl
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so3225975e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797583057; x=1798187857; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
        b=s+CpYRvlk6ld09N2xCoDeU5yFNSR3yvuXzinGLq68UjZ+2EgEu5rcDXPms9nzoH2p4
         lXmo/pXTfChnY+gEJgiy9n/NBh2pbXMZcG/USo6dXC6Tp/BRzr8zBD7JNtJ5yiUZ8tWO
         mvR5H7rKQ8RRG2EYAkqYi7J73k8oS3MzqVWh7IPevK2WCz9Rvfocxd6y/lf14ILI3hgF
         yv6odR4OtswhQJPhd5IfA00HqWqTNLz3Qg5z022jpdY/MNOecggTSESwUsqx2jcY6LPW
         bDEr43V2IJ8YRCOS0ctjOqpPpb0xI2SWasEnBNsKdX+Y6f20SefvjGseAXSx6T8BUX6W
         1gVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583057; x=1798187857;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GKA4a680JmhBglhQBIvLawaJM9SUpY8TzmY28915FJA=;
        b=eJzjAJ+pqciJnhFQ1rQZCb3zSYr6vONAlXZdf12KNl7xijuRoBTF0sXDXmlOzZ2dcQ
         hyDMWZFnqn8C1bHTyrtdJCvdh4wjM0kJXON87ZrURDDjs83xYTw2qo5fbecDqVqBXVmY
         u1RPMx73BnwFwk41LfrCkj9hR/d270QMWrm/OU5BN2HLY834sbh+CxZZjAIF7XizQwct
         KWvt+KXd0Ednho286N0lIhS4D4v6e1/R1X++S/v67WgHFRTlc1+GOn4hGsCIgdeZAic8
         kt81Z6TqVRUA+kcrTtPYX/xyA67++GOJ4oXcT6SDTj32h+9WXIKdZzTRHO7rLQLA0l8B
         nwoA==
X-Forwarded-Encrypted: i=1; AL+hErEZ8tmog0Vs0kYgZL7N4obFtQ55u44r5UwUplWaFtcXRII9+qGjMty9N8QfswNTAm5WICZpkaRpvGJHtME=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0l4QFmFpoHVYzGaIgmkWF13VBcC892Sa1vQ3nJt7yl9LmxpOr
	b4wpK0pVTYGF9AKPuhmewnvbtNWtUeEcaQbortrDUDmY4f27izTIhAq9
X-Gm-Gg: AZFdTZet9eXPg+cg3Y3Vp5dDD1yEuZ7rlD+Fq+bNGBm0PQeliq8+TJvt5MLTeV7a3q/
	ER7dxJYpmbdrpNKJDpGeY8owMul+Bx8nZRSq5XYppaQCdJzktqpkanwBM81tsrfH+PUaV4E1Bb8
	56tmfM4jb/6nKCsWnT6xrTJltboseqf8qSV1TFFe7CusbTui3LGEcx25H/ssWQNOw4+5iiPw54l
	b96PEiZcR09prn+aPecLWOXWdgyGr5ukqTgCA+jrmDtVQ0+JWaLc8bTKpik7YAMMuTSQj5H1cYm
	QibQMgCvWpeZm+G2cwluPbQcUeq9eMExJ8BcpcVgG592H6UTz+5NPn6XV7CbSU8NIKK7jAvVtwf
	D2lSTe9VCoZS8hDDcQtibIGI/yVenSCTildJdpg1BAdfpyQRERindMpuwTxKAeSHeDIxZLafvJY
	tKKQAUb904qMvfW8oo/T7idM9NX2BWzNGzJsh6W4/ngoew4ERKtQAP//obu7HeDWZc9Pco6bGbs
	1mX4MwxFiSxUHwGwYAD5Q98cfEPlTDsb7R9PbbL/KEZ5PG2vjv1VXQ9lAko9JHsGNxNAecv99Ax
	xOD2X6LZF4dFCrSXTCq7y7dS5EaLul92MhgiVhxBjfsPmm+xV4AWVnkoX0B1fDk/x8dcTJteGoQ
	=
X-Received: by 2002:a05:600c:8283:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bd9e12966amr71506175e9.15.1797583056744;
        Fri, 18 Dec 2026 00:37:36 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm329636405e9.15.2026.12.18.00.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:37:36 -0800 (PST)
Date: Fri, 18 Dec 2026 09:37:31 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/27] landlock: Selftest fixes and cleanups
Message-ID: <20261218.f0698999ef34@gnoack.org>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>

On Thu, Dec 17, 2026 at 06:10:50PM +0100, Günther Noack wrote:
> A collection of Landlock Selftest fixes
> =======================================

Apologies, please ignore this patch set for now.

I missed the feedback from December 4th and that some of these commits
are already in mic/next -- will send a v4 that takes that into
account.

Thanks,
–Günther
