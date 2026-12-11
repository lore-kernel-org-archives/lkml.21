Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961678;
	b=re+eE9J63TrvIsy5e3FICGH30zlsMpYhzDopOmQjudg3iKLS6nUHIKOXe2ZnOpCo4n06
	 63mws59v9BVRvIquw8JjPWthWq378xoDweem9Oqj6Xsp4VfV0FepumozdqVX70jNRbksJ
	 fm7SlGy8T9prRUv4sWUz5Ksxx8rN/pDYs40yItVMgI3dkhpEuoNBgTCyFYQOStizxPGPR
	 P6lgubqResj/eza0JV4+RXC0OMHE+19w7ebq+wEAfcOpdZQvlVycIdlBCuYoTUGH1AO2i
	 73ALXeuhDjNJKrFgLtXFDReRhicN9RI1unTpKdnUTBsPjQJd9f8hGmaowoWvWXmmHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=+u4UUiRtvxpkFD+9LupXHTP6j8LkcrWNkreywcrLkxU=;
	b=0rBwzkASthDE5Rw6fV9yjo4b3LmnDMMByEBuJKZxM1EUrL+SgkRbKjitzpzjeDYgNnlr
	 MhVk8Zxz9vIuahOsN5/ZobuPw7uCARcwDO9lprz9auvpVSgFo0RaZfj8s/IUXkTxYXYi6
	 XgfNmg7YHSDgSdJ4MAWde4MOxQUI6/xwtNsXKxIO1Wmn9hcF/awvHmayORfCM2MrjE7yB
	 /HPOgOZh+BY0UFTIQYsLAB1lfg+px8HQd5kpHV0lRilV5qeWfGY4i2cB4fnG8+F/sk/cY
	 iNQ3PrTZC3nXOpAX4hTMdfnR1l9tF19pclDzQd3kkQD7Pk3bDpGCe2pejI0B7PVkmVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNrr+2sf;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC7D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNrr+2sf
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so301126e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961676; x=1797566476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+u4UUiRtvxpkFD+9LupXHTP6j8LkcrWNkreywcrLkxU=;
        b=zNrr+2sfbHg3AKJAgzE0nfZRs1JZde5xDSnwwLGaNkhAcAEnJrsTgjlsY148wnSo1h
         rf/bQ+p4AGbI2rfOU2ccLPjzihhpj+sO6yrN3+TPEnZh+XgDoGSVQT1gsrQuDLJB8v4M
         u61kNRYAt+UQpR22uxUkgQEZEf0uHovXtYxiYF2/bcz8tgSXbqhRjv9Anhavei32yu1E
         VlR8E4s+ggO4hwgqCQ60xyEhxDJG1oZ1MmAKKXB0g3lNZ8zm3FoL17CPulONkaXZ+br6
         BKnYXFaG6I/rzKk8slTAQItodHHpKduWiYaaulOEkCuMO3LGGH32ZkfI819W75C3BbRu
         Nb8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961676; x=1797566476;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+u4UUiRtvxpkFD+9LupXHTP6j8LkcrWNkreywcrLkxU=;
        b=dTIOuvR9GpsMk2Hucg0Ul+LH82mhN6i85To1oHr8DGrPBdv5ekSMSwZdbErjAQSRzf
         /lPHzVbPWf32MJxk+SZWA01YZ3oas2sk3c3KQKICzNvrKUhEoEAT3Bl2eIhptMazLLdj
         PpIwz/aDVoxRgPU9lCHF34O+hSMYf0fE1IObAAm9tNSgVP0CLReZAuITCUMy/IXn4KQe
         JdAc6jL1nK5BR10w/IXkPSS0hPkiO85fEsR4Qmit/e4MW72rfjAC0Q3mVOBTWioN47GH
         DUGEsWuWAns+RELt5gqUN2dSk+sorYkv7SjnedNIttaBm9g6In1HK7pDl1C01Z47l6+e
         YkXg==
X-Forwarded-Encrypted: i=1; AL+hErHLkkqiWTeVKXLqKD/H8gdddlCMo9zIq8IkxzQANUmCuKrwePDoBSI2ekS9TKUzEjosP9evyiYh70B6opA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoGB7YSf5hj6d5BoXEFN6W2LinMUMYR3gLw4CZhvNRrEYdL2rX
	3Fr/Iy4kNB9ZCdavCSPley5tzBOl9ZBnMl3f2JA7mEsr0NEQPXgLW2Xr
X-Gm-Gg: AZFdTZcRkzoX8KjaStLkhR+023i35G/y6gnljW7aH1ZHIybc4i84c3mjxUrxBhONDyr
	Y727TTtMTBWuxCXooTZY3abo5Q391+tRRh0aHh4tNszIvA3nVMoWz03DMKgTF7Vj1Zrs+G9QPI+
	rFCfBSrfN0KgLavRCU3l2jx5bagBeo7GVuAZeHyPOqCAJqzzLLBEb+jN2NR33L34pGMT8x2HHcD
	DqLLtiYZ93mZ/3UXOODZSE30juGlnp29FNYyssSFFxVf7tEabHoXQsJ3r+jmptUeKmuOvxzhShw
	gWXufKi3eKFXJO4IY6NKsFhmymohiogutPBfE9w46GdRwOV/nE8LE0ywoex6X5Z002YbB9TKws2
	NwkaAC4WqfSr9HfpCurLg3/nTd9nB4QFoYutfm9FbCh3lQE8TTA0gZCHLoJHJumLXJo/tfz9LCP
	iR1IY9/yu/G6kI1tcuHEkvpbq6XO9sv8A7juhv6ixRV2uSB8mGATOGS3ApE0f04soLwESKn6nXi
	mmQ82n+5hP8K50fUBj2FR6RtD/DoeJISewwzxJR3SyDsm8Kjn2a8aFnIxzPbCfOPQf8kqyO+W+4
	loRPvA33SRmQt9HZ5POPsiP++I9SVs0iqsIddNBeuYQE9z3bDvnt1/ONtPLRoRXHwSn5gAG75A=
	=
X-Received: by 2002:a05:6512:3da9:b0:5c3:a4ef:df25 with SMTP id 2adb3069b0e04-5c5055012e0mr271311e87.32.1796961676260;
        Thu, 10 Dec 2026 20:01:16 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a38400sm265921e87.47.2026.12.10.20.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:01:15 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed ip6gretap
Date: Fri, 11 Dec 2026 07:01:12 +0300
Message-ID: <20261211040113.667418-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179688482825.3148.4206522565918019949@kernel.org>
References: <20261208033824.215908-6-littlesmilingcloud@gmail.com> <179688482825.3148.4206522565918019949@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

Hi,

Thanks for the review. I've reworked patch 5/5 for the next revision,
using Matthias's attached version as the starting point. It keeps
the existing matrix and table layout, extends them to keyed GRE
and ERSPAN v1/v2, and adds a separate COS result column.

> Does this change the exit code when the environment lacks a needed
> driver?

Yes, the early ERR=1 in v9 changed that behavior. The reworked patch
keeps ERR=4 during setup and preserves the original interrupt
handling. It also preserves the original exit 0 when all cases
are skipped. I checked the setup-failure, interrupt-handler and
empty-run exit codes with fault injection in a VM.

> Could the version-specific test results go below
> the --- line or into the cover letter?

Moved the revision-specific results below the --- line. The commit
message now names the COS and inner-protocol fixes exercised by
the new checks.

> Can a tcpdump read failure here abort the whole script?

The capture and pcap reads now have explicit error handling. A failed
capture or read produces failed checks for that row and the matrix
continues. The capture also has a timeout. I checked the error paths
with fault injection.

> Could the cos variant also check the fixed outer fields, or could the
> header comment be narrowed?

Every ERSPAN case now checks both the outer TOS/TTL and COS from the
same captured packet. For fixed outer fields and an IP payload, the
inner DS field is 0xb8 and the configured outer TOS has its top three
bits different from 5. The capture filter is independent of these
expected values. I checked that incorrect COS fails with correct
outer fields, and incorrect fixed outer TOS fails with correct COS.

The expanded matrix covers both outer families, fixed and inherited
fields, IPv4, IPv6 and ARP payloads, and tagged and untagged frames.
ARP expects COS zero. For ip6erspan, encaplimit is disabled so that
the capture offsets are the same for IP and ARP payloads.

I ran the reworked test in QEMU on net-next d61ae230f2f0 and on the
same base with the v9 kernel changes. Each run covered 144 cases,
with 144 outer-field checks and 48 additional ERSPAN COS checks.

                           Base       With v9
  Original cases           72/72      72/72
  Outer-field checks      124/144    134/144
  ERSPAN COS checks        32/48      48/48

The ten remaining outer-field failures also occur on the base.
Two are keyed IPv4 GRE with VLAN and inheritance, four are IPv4
ERSPAN with VLAN and inheritance, and four are ip6erspan ARP with
fixed traffic class. The test retains the configured values as
its expectations, so both runs return failure for these existing
bugs. The ARP traffic-class issue is on our follow-up list.

Thanks,
Anton

pw-bot: cr
