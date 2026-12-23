Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036834;
	b=T4GGWUANdlrimeYrcu111rn3bQkL4fiBzlI8O/UvyM3l367h80gcOGEtjAtoj6+tiSFs
	 UWSyKi43YjhfErlZuKM6UCZ1iV+zThE/HYkdwGqe8mvkODQfdlyWlk+YhfPhd74wEjRsG
	 wB3KOsUiHGB0IcxgvUfQWsd4wp8TV8MUpkocXI88mEVugLCYV8WGNuPxaAxAOrKpGIzPq
	 OTGWckYgxzTMaC8+ma/dP2Fc4Hi6nxztheiRJGOD0950Jvwq/6/CNldHf6JsBXtKsPwSg
	 7eECOvjd22FxyXGzc7cS2nF06Td4qExyAs2Yh0DxJoVVGmENTP07yGKlpCAe1NNk/7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
	b=Sh0J7WNi/+1zjKZP4w8OydgRAUT9BdCkEwFopaV5ZI/Bu9xBlVy964M39mTck4Ok8Bi2
	 Sc06G5WSa9kxGd45esRP+Sl/SJpSFadOdKgWGrlO4eoaW6I9zQFV6J3itJh5z4+FuLbB4
	 YrG4yymoMrXVPWwTgInLzyvjMc1/V+5jsMKooGhgeouO2bBSrN/A8btklbESNxey5PxG5
	 ZjIG53s9ZE6LVHuEVZmlRh4cyXGvwWlg0eAZJ47ifa6ow0lfogvJZOIa5VvoYRF5L+b7C
	 TqGUyOjafGXwnQ86shASvXdGhLlYhcsl1F7e4UzjeOogDEopg6XT0jdqDwJ5cSQLyMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/LOxk3k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551B3606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 551B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/LOxk3k
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f715bcb8fcso12879405ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:40:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798036834; cv=none;
        d=google.com; s=arc-20260327;
        b=ITx2kog4n7C8m/+qXcM7l3k+hSEUPkYg19JCBNKy9lA5ZJ1t+QZZ/p+RanSddpk3+j
         TsJmG+tCZeDcKPP6g6FQbGNud2DyTst9Rt9hvpU+S41JswxM2PofUd9nFNGKW9ZkjiQu
         Xm7e4yztEP1VQu6Hyg8YfisEqUlMDU59VdpXf/PQWZ0oGmAFfe8wW6JKGcCmiKHno+KW
         1ncXR4N3z5K4iWSEb4o0G9nbeEnLxyjqYyyH4qGo49hJ0P7FACqweatASRumNyCbUc3W
         xNwg05KPYtZQ0U/Z3WWGSFrq6XP+BtJSb8aTU4mSDH/EPmcc/Wxyemf37QJrREypTNw5
         jMjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        fh=RtRmykQYGtqNKoMLX3VLpy4hrEslp3QW/Bo28bLB63U=;
        b=VbcNUfDwkvIqs+/arBZxLLoThXbhIHV3qRjKoQpKvEgQhioUUJ02kzB/v5t9zo2Cwa
         VZck1bAVU9KgWcp3CQUZuesHe/R9btxJ3SHrR7RwNbzoBap02BBi/uJbX4N71vZGOKs6
         YpfUoy8Jgt12mFEdseJS8ilR8bBqmgJLvCj9MyiUNUztmx8LJWHyZ8OKP6KWCJq9lBvH
         sZjUrGsMbZJ3NKZfIES6BXKuw+0oR9T66IgqkFUfnfMQEt00MuawPd4QRgthm+NgFI2s
         Ww+GG6nW8pO8+h84beUGbb0L8Dyny8bDnVPmBQTVSatYwzD4/L1tgyy6e62Qx33Z9cRF
         Pcnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036834; x=1798641634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        b=A/LOxk3kqRudEcw9jqQHPTSVvpgYjSoWC7UBUWXYaT6zq+APbq5+nRIZ2ZYgyMT71S
         YjYHZ1o/XyAaKoinpmOBAZv8KXWnS2/dGhrtqYbpzeRBngUeJvAnsiUQBRiS00tYwaJE
         Adu2I1NxN2hR/qtGj6PDP3xMZguBGq62lBPvAknHWO1uFNnYbw+fkcqgDwp+RYuo33pA
         aRLRwhDgCG4cn7ta+jMJBfCwk8AYbGMOZFtFnajQMQAyOjZ8o7kObTy+qZI3pWbiNO0g
         vDJsQfrf73GeG/UcGzk/Ghl4neWCqwjHSJ9hXkUoagiIE1uNVZfLUlPuPjg3HV0AWUYC
         JG+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036834; x=1798641634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        b=FzT63A46tmCwUc7M1YV61+96AQIehL3h68YDWOuXewE8pNKOSGm5bX1yL0fl9MmmNW
         IlXAhz2i5VvapwceQ8nRQOg/1pfz0g/4KiTZ8yMkJnOnePRyJ/zf276QlJViY/Yl8x4v
         oik4Q3Q1WBRdjmCYcdt6fb1s+VaWDyH14/p+5i8zTkz8jK+5+MoKY8FshryegikzPGQk
         029z4aWNm2G3A70Wpm5KWFWiCu5mLv4Xjf/HKhv0BxHH2UYIT3QwO5iyC3U0+iCe5LIZ
         Gd3AqC3Da/f343Qu1vc8iynz7wqtpNaTz8H3rGjDb2tDMFOvzWAf6h5Cikokt4r7ogbx
         gVwg==
X-Forwarded-Encrypted: i=1; AL+hErF6TgPn3pjfeKCIzwxf/dNma0NjNIOujlB0j5pYgqdU4StiRyzHcaaUbcMiFo0SeuCqanClXzdFArDKGos=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP5B3UxD+f8n2hjUyY0jVCKAm1wVNqbDC9if5usLTkofP5Bxm+
	MEr2lyiyC6n1Nf9FGjgvpPcqzR4MkfrY/279JVCmtc8g9Q1rXhBto9kZa8xIXoEsTIMsu0QzUW7
	xkV/mc7oPN9IJJ/4zMyr0QceOgFwSYEE=
X-Gm-Gg: AZFdTZeqGKem6LCHc6fvRvh1PAJEKBTP60YJrsRzc5Mu9Kb+WH+LgSMNONmSlnjYGnD
	PYMSQWpKZEbWAglKqPp9nyXPtgNKphgPPdXyggH5JPXWI/F3wjWauhwJEapFOIPuCTPwlL2NkS3
	72Eksue9jKilQG4gRjS7Jm5qGsxLmJXlr5rYl4K2cbEE4pREs5b1Z31xWRfrmuH3cslpbYhyCSd
	kD1udgyPVihzMBTgcX/95jE/WMpXypi9+qOgmIgtftTGdi4j8A6cM338Xp+7L0hsSNN9nQc8YJd
	InkSJvfK2adlE2gyntmlIOJXlrFxsHqI9/9t7hqN6nR/FEfjKC2ZL5bAl98hE/Yr1G4F3pnNMvs
	dnSjeia79LJsiiBXxlvvVRgUlRsa6GXcIM92HHAQ4yCSoJWWJj7R8DA+yHgiTYnOwlvGhomqyZa
	2xC2WJKIgTGQFxKnvdnyMeul8X0ZOSywvCYCaiKzw=
X-Received: by 2002:a17:902:db04:b0:2f7:2ec8:a778 with SMTP id
 d9443c01a7336-2f7722e78cemr52383285ad.17.1798036833590; Wed, 23 Dec 2026
 06:40:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
In-Reply-To: <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 23:40:20 +0900
X-Gm-Features: Aa3M54pO8RBbdXj_1q76hrl398bTVmbCYeQ0Fxx1kdoJHdqCdVLZzmR7nznY-f8
Message-ID: <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thank you for looking at the patch and for explaining the problem with
it. You are right about the capabilities: the owner of a user namespace
has them there, and that is how it is meant to work.

> Imagine somebody privileged but sitting in non-initial pid namespace and
> holding nsfd fd. With your change it is now blocked.

I see your concern, and I should have mentioned it in the changelog. As
far as I can tell, an nsfs fd would still work, because it does not go
through validate_nsset(). But a privileged caller holding a pidfd for a
target that is not visible in its pid namespace would be blocked, as you
say. I do not know of a program that relies on that, but I have not
surveyed userspace.

May I ask one thing, to understand the design better? ee8323fdc827 and
0a5864ad213c return -EREMOTE to such a caller for the namespace ioctls
and pidfd_getfd(). The pidfd_getfd() submission left setns() alone
because it requires CAP_SYS_ADMIN over the namespaces being joined. Are
the existing checks considered enough for setns(), or should the same
rule apply there in some form? I would be glad to hear any views on
this.

Best regards,
GeunSoo Son
