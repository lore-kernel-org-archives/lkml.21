Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077783;
	b=SWqbxI/aHqoehE4AIPLGYLPqBCnkWk480WzsEtlNn1npSfXvUS+sbj7QxwEy2zu/lgQA
	 Z/vTuxoGx2rEjgRKxU53aiUjYtqmtOfiTvwb099lzm+JKI7+IRk1ntXVvzZNFUbCQOAm0
	 1dNF77l2S6CWgEUz1polfSWuMM6HMsRPyWCQ4nMAMioYNsjSontqOTk3Pmkx+1WZoQoZs
	 dcAp4QOXgJB81n+XEOICeHpwXcQlcs1YyMKZMUStV7Y26fJ3TSLGXJicdyGTyisw/S0AL
	 cUbMqHdUljBONlLwBwjvrwPjNCJuTRK4sJjK2mZqfPzEJJG+iAX2d2difywHK2HD8gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=dQBTX0jrhrFXtlUFUB8uYasV9NXQ77RXzTWyQVxB9L4=;
	b=OiTQGW134kf2hW11Zhq4Fk4FQxKztgXLRc1kVTOTSFpLrTJtcomwI9dKjkAtyXI6jdpx
	 TzPqc4Wjv3ywcHayGsqm9Qbxf5Gdirf/+oFZXrz7y5FKck9pVP6CSVJIV16BU2XByKToF
	 cHh1oyc4TxkehkpSV6hhuikXmVAAnoXfibjwNETUvlHIfduHUt8HP8undWOK2vYc5F541
	 C9nPSEgetPmcvU7WenU1LxWn3Y3JsNnTqATUuCSqQLX0XVPzVvGnhSF7mqFGOiyVPgYYu
	 7t+FxiC4rhQk/XGDB5mjebjG8DZsxpn3I9QEuAm+YNhAxa9PapfiebbnRRHJDcrcY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=fGyfnjyf;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CC0606A331
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CC0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=fGyfnjyf
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92116a3ef3cso127028016d6.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796077782; x=1796682582; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQBTX0jrhrFXtlUFUB8uYasV9NXQ77RXzTWyQVxB9L4=;
        b=fGyfnjyf568gNVYEOGsIE3pWgR66bFjPS28JCFo35Rp4YEQ57NFHfHIKUY7UCu2vOd
         r3ItPmsAx4cg7qkS/Prh9yhFjuFWKEfyooWGkY+uVYhL70ZtZZBCuNFU9LACqsDlajMl
         JpSbNBpid1Qn8+iPKc5n2DgOmyDFFOTezYOmWqaRYalqK8qvE2/n9T53WumfpwabXq65
         DWjY3OJkJDyHsp698UTNleEc3xiegE/pecZ+cyTwvFY1dGs+ZdQ04jAM+IEfT69544Ez
         JaoJH2mU2Xc+kZUjyG1iffHFV/u+NusGfCvEZ5W8QQ9tK4rguHRy9aBzx95hF+cSHt26
         Ke9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077782; x=1796682582;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQBTX0jrhrFXtlUFUB8uYasV9NXQ77RXzTWyQVxB9L4=;
        b=rs2gzp3vSTnX/FVrAdo4TTqlMStYSf6XVXATIYYsZDqa8ImVIP+eK9XrPZNuhuV/zo
         H9Xp4sVslGI7usuBYjGgKbcLuP9Upxd1drhtfh4ilkou4A7ghJxKRIjhEFb/e8E15uha
         njjHyC8a3DQIuw/bShgAd36DrGqZFwNKmCTMtc7MNVhXD2lqGQW8/dVOjyEw4r66uPzu
         En3kPTA60ZGbV0zl6wxZMWrsmcJoItmb+CnFbX1EqdutOvZhRsizIEZC9/1KJQ1pYjq5
         obKrwIA5++C6H2eAo5L/UImPJDXsuzNkVVGJ1PstvzWmrIk2YXZ40ZN0MMJ5x+cnQ/YL
         G75A==
X-Forwarded-Encrypted: i=1; AL+hErEcDN7Pwg3VYg1ReJgp6RlmNNo6mpRahqidFGndnQlsWv8NBcuUWGovhYJy9hy7sBx7qst2QMZonUbZw5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z90ot0se6YRwjljZCvwtfWp+KmbovgSfsJyeDlUmR60+KJvlkmx
	5/2ht77FpGDnJ+u6mDfo1DecoNzTCCcrXfzU0tNv2gDUAY8iI6rEDz7e8MlPlqo+sgx289qWspy
	lc72Hgw==
X-Gm-Gg: AZFdTZd4sudZhFadI8mLEpYinbyPaMc/h3gv7f2YCzct+HFmxgEsXljb25RNuHVonrH
	YDlCIgcWdR75jgWAWX3YUDfa5UfHThJBGoUanDgf/CCiA/DG5gS9sbtQRvOaVPVrZ0iWVeaJ/VY
	snYvoTmVknfB4ZdJCBW09RkFITXswPW1gzwkLAbZYtGFZSvGIk+a4XaS7I/oSEzBoPGsWBPwqBw
	oBHY/p9HQ4RJBgnzRGq7M6qlVIpq4AHybqvCAkDXsMh1WpnaswarUlvkjPUg0SW32HrRLwD++z4
	bYA9cLAQmCKyUHGDdDyLVtGYDHacjT2FT5MlUwL/YqhBibsFRKR89CzwGOAN6zTDwqOxX7KNlid
	rkKKa4Z0nZDa4AaapUVGjcRhLLYF4WbAzZSz+VYBtK5RK25aj4tgpNzlHi7sJNY6sz8nlP+Nl4/
	2FDVNVkRoX4CAtIlixOpWDl4QpMTy/WN1sFM4nF25rhCGkT8WQ65ThyG0hDt+XbPZoPS/gyzV+k
	9NOQfwOVai+zXNu2P0W0hFZlglmgLQGirCqxlBmwnWRXguZo0gfR5VYGs3yVvsDU9RqHAYX91Va
	iO+i7Ws+StDgIFHSpbQHs/fulbJWsSlqqsvp5wll/j0WkfSx6cVenRSQQrLEDYROphhPa9LZKUq
	+AW/Gyyp5IVYRTH3fWIRiz5Ze2KOUvA==
X-Received: by 2002:a05:6214:2dca:b0:921:1255:4be8 with SMTP id 6a1803df08f44-9212e07819bmr697289216d6.6.1796077782529;
        Mon, 30 Nov 2026 14:29:42 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92181384803sm150069796d6.43.2026.11.30.14.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:29:41 -0800 (PST)
Date: Mon, 30 Nov 2026 17:29:41 -0500
Message-ID: <2ba6d95e9b717b3fbf37c03009a1edcd@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] lsm/lsm-pr-20261130
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Linus,

A single fix for the LSM framework to ensure that the
security_inode_copy_up() error handling code properly cleans up after
itself.  Please merge for the next v7.4-rc release.

Paul

--
The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/lsm.git
    tags/lsm-pr-20261130

for you to fetch changes up to 1868b4bac64325bf0059bd141d0185c0de5469c7:

  lsm: put the copy up creds when an LSM hook fails
    (2026-11-20 20:23:29 -0500)

----------------------------------------------------------------
lsm/stable-7.4 PR 20261130
----------------------------------------------------------------

Chris Mason (1):
      lsm: put the copy up creds when an LSM hook fails

 security/security.c |   14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

--
paul-moore.com
