Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755650;
	b=wgqS3Q8u81tYVbeLgfhvGnV47rQF4viMqYUhi6BdYCCe2e6dy/UzDInNIfxfhMEYkQ6T
	 AztErfeT+TVYa9BXAtcWQxXyrwzSMkgOAqG4f0ULsx75Y90wq0tDQCBMl5FLLn2oDtabQ
	 JGUyPqqkx3xlGxj1p7H+EwG8x5AIZzreCxkiq8eiyCJsmYtPKFeHX7CGJ1D2w5PvOT7bU
	 oiZLStZW8Ar/LapQ1Y4/zWvrtqZUsUYCbeXMw9GYnQXwiCoGdNnWWYt2Z6ESU/+iSTavO
	 +1wYVhOuO3Q7vHEQqqUXYKH7fJOaD6bZhqa/XUqMNrCgmcpQtmc6TIU4XH9eVpE5+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
	b=Ks1B5dG+bpIzDyQ360+dZAamrG0TrhnIOIB3u2207zCWym/kQcVLRWbGE/YBg0yabHLB
	 vYmWSj+UTuOuXLNMuaH/EFRl3v0VWUvqcxIIQcAClfh8bzCNxmyPMjnOZzhx0/RapLZrn
	 LgBQJm2rB9JSfIqQGy+TSgCuRxI4QEvSd2TpE4+37f9Il2dV9w65r1CRqmLZ9zRkBB1uF
	 fXxacXRUQIn+DmQ8Z7e3GtmTTMH/pz1qmfQDrgjPMI3p0CJnjHONlUeMEhpcfAlWNeN9V
	 PtBh1YMab+QEl13+VVl28vKFzVDXys6Yi7HvQH6H9p/ATZUYN7GuYB9Mta1hoJU9YTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ozl5Wchl;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032AE606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032AE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ozl5Wchl
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-70059e4dab6so4337720eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798755649; x=1799360449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=Ozl5WchldCR3F50Q65qzMQA+jc9EBlKOymM1ovlmFEJTLc3+ilHP26VDZsoXT+EFem
         xAYs1365SoZSaAj0RHXtZpgnPLSE0O9yKlVPuDZr9ugz/IEsNoE+ASGuyrG3x0jHH5In
         PCX2RAMak22Y2UYR/HmYTgkTq93ZOWCxo4VGW1k4hbQYe3vtk4r9V9gRaUhvGyYBOTGu
         g87X/bqNQ1vI6FjwwYNxGd7/oR9grNZ6G9Lb27GxLBY2elzYlQ+MVs7kHQmMiYxSS1Qm
         j8EhOkTBHVLz1saC7J3fRVEUQYfDWwA8qHlYRJHX7z3XHL9C8GIDAIpJtUkc+RsI4KeE
         DIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798755649; x=1799360449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=Q81UBDHPV0TOYy15Yht2utG5iiu60Tx7NFaL4j7eQ5ful2JhxQMgxuLboKuWtdhTcG
         Jy0oO6yjM0c7IQZDHebW0sI10CWCyeyNb/c4vB1Lh/Lwudc8R5VKhDaCoeOF6Je/vPJp
         bIhLlaE3IH3P5Peq/vWRFmzge83Z++TC0LezVmZ22kzLkuTeCPMAuWH2XBpy6C2nKMzF
         ZddY6ry8rxkZroNeTAzprYSYXtfg/Tc1VL/pHlWed/MPN4tp0ttiZHvqLtWS9bunWiuG
         gB0ywQKrZlPy/XZtwv441Wz+XVJzUZAUbYSeDPw4Lc7olpwbdN1gOz3ksMc8Nz1+43Ta
         unLQ==
X-Forwarded-Encrypted: i=1; AL+hErG+TXa9nf1S2vM5nfLA5dJA0r1SYnE0C8Y5VTjycyiQ4t1OqS0AGW5rirso2A5QSK9yOvTYb5zHXbXItDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uELXO1S8Ep2+xIuRNaEpNAn/DcFdwyQE870HTdRtFqP5F5h4VR5
	o3Osj+eStX4oJ+RwIGRYUON2jGyEbIdC0FyipCpEpd5s4bqG6tlI0CLL
X-Gm-Gg: AZFdTZc3jZB2O0qGZfgZ/Q1X+xrNdkifAAQNVyK19PQG9Kp+RrX7jsHbp78B+zf4VYG
	tAa+n2Xa2ZwbRTjgDKxYL7P++QkYm7LvNymc0rPbleL3bcO4j2t51iNGaSmCiU9CS9CudxUUIgX
	4sCSEcXNHPx7mV81DeP48rTnqhFSg5cmyH++20+ii0AVnse47WVVr53uhU4neNHu8YdgfkUuR10
	D8SS6l/wqDNXFHDIGHYGKrckaWqXNAtXKBAkfVIGcBqjpjobCXerLnUAZFqwRkSUydXacl308ei
	EBDSmTaDHbdRNy8olEpN/Rb6FE7/p8TlaU3dbG+4KFTtxGjEGshRy4aXV5H37AkToMvRrOgdnp5
	zz9Bsf6vW0Phu8MlK69HMHTFC3AHOMqqmRzWezZjRog/ljf98Qnv1KQlc5WQc61/cYXAKQbULno
	m1+zFEtgbHMk9ebcj0INauKJWeu/AVSuCS4QN+Hq9uQIGn10v9f6l6RqYXgaGkfA9nuBY8scBTu
	JHrWhWa8UrnUKVweqYulBmr4l8816jqDK64vvyYXIe2KQWrJ8u9zMM3QYEY6ZabJYE+QFkYgefT
	SOYGTpIlHYMn2j8d8f3DSdJii9Eh75MxmGuKV+X9FaefDmUwzobHdfoaZ7eXZJRMCvrt3A4ouTf
	CBrHk7eOjOvFLz7Q79g==
X-Received: by 2002:a05:6820:61d:b0:726:f21d:d2fd with SMTP id 006d021491bc7-73ac49a2620mr23786890eaf.19.1798755648935;
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm37097685a34.17.2026.12.31.14.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E . Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr . David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Thu, 31 Dec 2026 16:20:45 -0600
Message-ID: <20261231222045.157917-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azbI4ydIgHV3WwhX@hallyn.com>
References: <azbI4ydIgHV3WwhX@hallyn.com>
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

On Thu, Dec 31, 2026 at 03:28:03PM -0600, Serge E. Hallyn wrote:
> I'm curious, what is the goal of this mapping?  Is there a reason why it
> can't use a different uid than 0 for the nested mapping out uid?

It's only there to mount devpts, which needed uid 0 mapped before v4.9.
bwrap --dev still works here without it, so no new API is needed. That uid 0
is just the user's own uid on the host, not host root.

Existing bwrap versions still do this, so the revert is needed either way.

Thanks,
Danish
