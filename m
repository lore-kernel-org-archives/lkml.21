Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426669;
	b=dk2eURivmM8ykSQS4WPc444YYwr/nCyuZeiVPkZp1zl9wShawA3FdE0inId2nUSZm/ja
	 0MAAaaf5+YGRvZIfQ+QaECvRfHz6xOayzsKhfEfcs6RDyxPU98FkmTt8suVjF9oyK0xSj
	 Oy1v2muBvVK6FX+Lg/vxNumd6mN0vFmgjlJNs6+6LSgks74tzFSt2j2kzfbRqSVmQaag4
	 VULmMR19Fjjl5W7O3R0cJG64ZX7atVcrCLuyvVrMJI2oaW9gIKoOykN/THGCFprwCEAnu
	 Lu9IZZvzLwqX4CV7/E0+ANUsJ47HnwcxS3PEGGhzAzJx/pg7LbMT/rAPMFdTriFItMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=VpSKLSjstA72s93Fq+tHaLp5by/keCqd4qOsA5apLgI=;
	b=DncnXvO9IPRdQOzSax0Rugn0hQULfCEUtAFkaHBypIjpxHFjoHZMpAu4PAKZhhOlfcNi
	 tsgcqafyE3+BYxkr/KRELluvaHJqUhFCgY2i9uBSt0xS0vegOOEk5VEM1fvJ+c77RPWzA
	 BNjox3hAMYR0R7s8KU5nkcYMNqNYs4/OX6hAjCsaUaB8tCQ21WuSrxYJM6oXwOxnYkMvx
	 LyZKu8T60z+Ag1OY8XEACDfueF4EjKrZ+Nh2X5VcMdKXVdV5WKAdpBbkDe4iwHWCm0tW8
	 D7PztCJhlFvAr6AIC//XbPZS3VfsjrIEz8cVvZqBaGHlYByPzp0ygJkvfvvGGxS3A6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="bJcf/cEg";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410E7606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410E7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bJcf/cEg
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso1111837b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426668; x=1797031468; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VpSKLSjstA72s93Fq+tHaLp5by/keCqd4qOsA5apLgI=;
        b=bJcf/cEgQOkyEhuBxJBol/CS1vgFYLNDqJdVdBhbYawRHEip41KEcth0WDKX32my/T
         4UCOh4Hc+kuR34FVzwiTQ5HeTMaRPIxG7H3+UHRAhiCwVtGKB++G5h+zMT8LZ9u0BnZp
         3WdTW1A9zg9W5hJm3/YBVKYyUn6VujY+z7hEXMy0P0jHDTKuEU8JwgGLVFFTJEnAW9YN
         hThrudRLr49iMPgU+e2ck7E0XynqsxIqSL/ckgn0mF7RkLPChNLCTU/rHMA++VAw1qwD
         JEERD5SzseD7Q3qGnI82qkCh3DUgr3J+dFDLU1vQM0Qf97TNPEZRbaqzUosIa70oyhgU
         QiJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426668; x=1797031468;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VpSKLSjstA72s93Fq+tHaLp5by/keCqd4qOsA5apLgI=;
        b=bYLzQ6zIjglTu7/EhMcC5ROuesbmy3Z5TAwBgUPYo8S3DL1UC/b1iOqhWvuz/GHb26
         ziu/l8t3qAHYCiD+ko24fO3M5yayiquHW0vtHub+ykmRKgT0Mlfdpoy1aQSPLhu2pXai
         FdR+YIou3fZl+DfYxdoWrr2MMp2Nzmky3WoPb7NPK2ezSxuD2r6wxhFLmgKZ/f43v0RE
         QTsDoMKzaxFwqqZAVEp6+J0ItKsPqhr4dtZDv/qUkr5FhUbJFkK8uGp6QwuW8a4kts64
         m49/hhV0rionwhGuMNZz2ziGr8IPvuz2Y7VB+Lm+8mgNbnPxylbdVDKJbxmiTw4JGg8h
         9l3w==
X-Forwarded-Encrypted: i=1; AL+hErEAiSN6xub1WbnF5eT4ACypyYkJa4DBySRhn9UROdT4R5lhDfTrNxhFBcZsvYsXqeoKxhh1uJdqwCBIeAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYKm585utJYibTN1Ce0ek9y5x7D4l7y+WsCTtAxAe3HZbHkkRN
	2yRmWkBcS5qnXZSHzBcw34+RySUsDEW0WlsL+zR6VhKtzsXdLPJsqundoe4/TDvl1xRWNRCl2i4
	xROZBhg==
X-Gm-Gg: AZFdTZcDjEV8bl8kxJBey+QGNje+78dRKyceB3sSAOpeeBN9PAg5aWleO5S6FG1OmXb
	eidMSrkR/nqQTp0F1Z6hNMw2CVgXaZsMEXyOwyaI5lQdaf6RscOTt17FvKy6Dzm9I9+q8dFCTBF
	04iYEJdaEGhJfNm0HBxcsAddYS8Hns3MIE8zDxbLdq9Tgq0jHTW1mJJAO0dXSjke83IBKAR2L1l
	I/+QTevetW0vnTPsyJ1/mKk4Do/gmoqHEbhFmTF0a2OC+ijKjE+XHEoEvsz+vF90QyuXTdyd8z2
	YK7hBsitZWtc4ZBgVit1bF/ODX21pgUWRsC5V3i3bCoDntbtucLhUcgzaqnCl42IaO3QHNZZBXj
	Khqv5OGTNp8y1cg+QUkkxmS6dhUhFG/aPeoKEdB7mXw3kkh2KeJrT3BIiNRGLrzANkXSsy+u1y3
	KCb4gf/uKRt0qw/5HE8BPr/jiIlgNMPm+zMEyj9cE3Fhn6tpFwa1GlCF61q1/mSWfIlRjwwPgD/
	hN8mOkMn3crP3whGubXp8VbAgh7HjfPTtTuTOfobXaExSg+bMbNIYQ8o1Qychq+hyFRkQlg3o1j
	E6yPxsn8WyCliPSgTeBhSb4Y2a48y4hkDKaRM0Kk4tsybZSyavyoYr3IkCLJqMD0
X-Received: by 2002:a17:90b:5292:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b5e06a4d05mr3114198a91.59.1796426667973;
        Fri, 04 Dec 2026 15:24:27 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm11870436a91.15.2026.12.04.15.24.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:24:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 15:24:26 -0800
Message-Id: <DNCC3TQXZQ0V.2FKGV65XWF146@google.com>
Cc: "David Matlack" <dmatlack@google.com>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sean Christopherson" <seanjc@google.com>,
 "Vipin Sharma" <vipinsh@google.com>
Subject: Re: [PATCH v11 0/2] vfio: selftests: Find supported devices for
 testing
From: "David Matlack" <dmatlack@google.com>
To: "Josh Hilke" <jrhilke@google.com>, "Alex Williamson" <alex@shazbot.org>
X-Mailer: aerc 0.21.0
References: <20261203230106.32033-1-jrhilke@google.com>
In-Reply-To: <20261203230106.32033-1-jrhilke@google.com>

On Thu Dec 3, 2026 at 3:01 PM PST, Josh Hilke wrote:
> One last patchset to address a nit from David about verbiage. See
> changelog for details. Thanks Sean and David for the reviews!
>
> Changelog
>
> v10 -> v11:
> - Print "No usable devices found (run without -q for details)" when -q
>   is passed without -a and no usable devices exist, instead of
>   "No devices with a VFIO selftest driver found.".
>
> Josh Hilke (2):
>   vfio: selftests: Require -f in setup.sh to unbind a bound device
>   vfio: selftests: Find devices that have VFIO selftest drivers

Reviewed-by: David Matlack <dmatlack@google.com>
