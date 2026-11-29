Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961893;
	b=FUPtxckKaVM9KzzI6E6A5wA5NvUw+kIg1yg8EfyBVkD0vMMuPsiiRjV4x9eia61KCCiz
	 AimyCFtY6vuwTFE6J3KBMIxHkH9MUpTHWLni1qXCQBu+o13ZDK6c6EIYzPmLy8Mf3XbYM
	 KY/hbrMmUlQR0GC0eYHz3Wexz47Oh8FYxkh3CVo7ws614QD56rfxQYGoyy/H75xZzjQP/
	 hj2qlhHuaH+BWPHIM7FIefnMnqpQG+LarWK8ZTTll2ZCDdtqWqJNKHpZ4NqnKfUVpNIjP
	 WaxzuDQUSorzcvOhBJsbNDoAit48icv0bAh4zyozoIkoVu8kY9HVYh70FTvYQAJLTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961893;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=ksTUsk6ZPJh/lVMujr5J+YSZVUoXI0arP1HjXecSiQI=;
	b=4z6EAu+0Z1Q+HSGAcKbg1dqEu53k/TZS2WRnDwqksj+uI+i+LD1FKgUkPHEHTlcNu99X
	 UpAGwKL6OtOp7m/afJMCeWQSK8eusmM0CqY8lwRRURfYS5sOAhqs6kmOyzc6aQUpo+MGl
	 LyFP/nLVGCR2eVstyxwvm+PUi8N7Y2m3g3lw6p4i3/3QSXfeF7LyxuhkwU8G7z4kn2iGP
	 KndqqUfzYa3A0ziSjvbF/SxFjBwxRPhGBG2oxH8NCR9pntkRET3wu3weQ5P1lqHldlfTQ
	 Hbhz61rnOVvCTU187maw8MZWE5TeBEO7Tmk8j/hqq8MewoM867txmzOfrUzZfGFUOYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNvu9nb4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD55606A325;
	Sun, 29 Nov 2026 14:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNvu9nb4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38BA91F00897;
	Sun, 29 Nov 2026 14:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795961892;
	bh=ksTUsk6ZPJh/lVMujr5J+YSZVUoXI0arP1HjXecSiQI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=jNvu9nb43PH8bbD9zf0jjvWJzz4TESvcfuM6UbyCTtIS6OZZculuFRBe3it9pEdJZ
	 5ljeAezO4eXOtjeKbb3Cyxue6PTNWJkSrqQJbUBb2Mcm9hzTT55GIoTfKzf0nsxt0C
	 70K7Ns1sMUcp9sXTANipbTrmMcFWZLLjWMiHARPEp3Ls9J5jdIpH1gAuEiq5PwclcK
	 p1HgC+gKxyGlLfyTA4qCGLlfOCpQHOq1eV6PVt319eU+JlD8iSPFHZBnk06M+Exf2r
	 ipBbqIGiziXm1EqAmTJUAQpfsxbZvjsBvmyL+6E9Bqq50rNEq081PIxzmODtADIISl
	 aN8IQ3nj15KUg==
Date: Sun, 29 Nov 2026 15:18:09 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Mark Brown <broonie@kernel.org>
cc: Benjamin Tissoires <benjamin.tissoires@redhat.com>, 
    Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
    Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the hid tree
In-Reply-To: <awmTvGNur_ENfpxT@sirena.org.uk>
Message-ID: <927q1450-20s4-q884-0o0o-238402p05rs1@xreary.bet>
References: <awmTvGNur_ENfpxT@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 27 Nov 2026, Mark Brown wrote:

> Hi all,
> 
> After merging the hid tree, today's linux-next build (arm64 defconfig)
> failed like this:
> 
> In file included from /tmp/next/build/drivers/hid/hid-core.c:37:
> /tmp/next/build/drivers/hid/hidraw.h:30:37: error: 'HIDRAW_BUFFER_SIZE' undeclared here (not in a function); did you mean 'HID_MAX_BUFFER_SIZE'?
>    30 |         struct hidraw_report buffer[HIDRAW_BUFFER_SIZE];
>       |                                     ^~~~~~~~~~~~~~~~~~
>       |                                     HID_MAX_BUFFER_SIZE
> 
> 
> Caused by commit
> 
>    bed04b3b8a67d (HID: hidraw: Make hidraw.h private to HID subsystem)

That was my mismerge of two conflicting branches into for-next.

Shoudl be fixed now, thanks.

-- 
Jiri Kosina
SUSE Labs

