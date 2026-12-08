Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701237;
	b=gYV5ICWUjCniS9zea9uLj4d0qIObZ2P+mSeeH/RYC06BjxK4Wr7DMYuTWAj+p5ZCt/4m
	 wd7ixotNw1YhtKf421owAkl4aGjO1O8Fd8ZgLcuU4f1BlaiktDLdoS1lqkKPGn4o3g6+f
	 ufD6ddxVxPR6JoMxGC0HRE9rh8s2nbgT96NngUnL+P+MPBLoZK0XY/vZv9eVik2XQJhYP
	 2qsSle+BUAMia9mTSUq8nSY8ncHxU1aM6JLLq7ZizGYY7447eZ+0xQu4ihUX6VRVIjyEm
	 CT0KRw3H8AA5U6/IF1Pvh7ULF2Mel+arwUI8U5E2+8sGAgCEnocSnrdrOF1Y746/2ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
	b=RD0kLP08YJNWSrU42L6xg1krx9vFShsKpIjn73zWvBeI0v10D9aqiswpCSHKcdRfhwGT
	 Hxgv9tFe33lZBvr3cXRO3e4vqunAhM0f1Mr0vRkWuC+V3MXaMkjoIEON3dg2jwIBhc2zr
	 JFlbJaHSgqLI718d1rQUviDL7wtSCsZT7C3th18OIin7HIQJjIvLkwrUQmukfM9Uc2Zlj
	 ph66JqgBOKj9gi7LvUHBZWAzsSjmcWCNtMzubIdWKxmoWkmn6gnq9baot/WAlrduyu4ve
	 G+xYwni8U2EygYos6JHnE4Au2t4M4b/LZ6q0f3ha4Go5ezNweZPHC1NOWYqYWDLBYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x366sIs2;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AE1606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AE1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x366sIs2
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4915921a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701236; x=1797306036; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
        b=x366sIs2oE2y9+EQqti+I5Hm4wvuRdz3DYH+ANB9z21NRIHzgkU+ZaakcpeHuAL1XO
         x0Es5LZw8Z35WzT5ZRpeL7+mV3xeqkLjOW3KRpIfLmgA8SstAGzNk7xSK9sI4pCkHSFB
         tG//diA2eaHVsVgeNGX9wsRfgL/r7YP4QKwMXvGy3D/ZCVDDHmQ2C177T3J4TGUgabtz
         c9hpCzhH7Uj1gbe8gJ4Qv1t2xGjsse9IdxAmbAbVZhME8Xj1XEAJgBZC4FNfkGW3TxY8
         gEz3apWl/pCGjC473qOdKjK0rvY95+AJF8IKM/Em1hr66fbaPB123CCNDToZiMlZ1GHM
         fTCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701236; x=1797306036;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XbmeS0g7B5DEp5jijLrwiywxfqPr7mTwR50gbIEoI1g=;
        b=EGptjfdmBBL8frOholUYlju+ry5hTvF/6RG56yc7+gXVV69YdgK+yTiKitotintpN0
         yhFFI3CSNkjsn4vauWLJufF1ymZgbqIqK3SGsEKEq7pIag2PdbCtPtOkt6kxZvBFzUZ5
         GwGj+tggNh++AX4HU3S2Q1hdx9NahOXQz350GPyu0pShC6j7cssLu9JJQsjuqjUUGqEn
         QMlNBGt9DfksGUBaA78+V/m7r1Ah4ogvyvHTtM9BkZTy6PeKQiCRBYPsROY3zw9JcNEs
         XA48mFZsG4/EmiZHozR2CBY6g7K/I5d/GQkaX00uPLsa85Uicn2fB9IuFiTgR4CGIVga
         g/CA==
X-Forwarded-Encrypted: i=1; AL+hErGQkZEfllADsY6wNUuW81ACV37MhKG/MmCVd3UvXkFLdc83gdMjqWVZwCopg6htVZQMRExdc/Tcej2DWlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuPEYfQfTWKAGVPuSDGsh5S+akuR8E6Msru9YQybaN8c/Ch+5G
	WTcsiSClYWgksGLbnxOe9XxgWWZwwUFl6rq+zk3SoryarRnsBQiB8odo
X-Gm-Gg: AZFdTZfVxFgwdKUaIB37pQLSbJgZuiZpl/r1zIcd3mgnWxxDE6w6ma6g1YFX4mIhQFG
	JoxWaOquW8332OVEKoMLnqP+V+iPOLC33D5Q/gdx1GJaxbuuzXc6wYqKVTULLd0YaO9yJs9y3jW
	cKAGJ/ZlTXWEV5DPHOnGe9+ZuG/lqZe+mTDPfoOrWeTZZJLgP5588RBsCBQjrvyD+sYjfYYaO3C
	mNlSqd+TC2DoTwS1bKvdy8bZVssUGCaKfbR0rg5pKhWluL+WPeLfGkAM/euIT+3dd5EHlVYgzye
	vUWTOxJXrTZ1cJbGQ6HgTVcaInER4gJ9VQG57U+Ur4FSrDL6j6v1IBReU2g4Q2ht6JFiatJcIIK
	TXVUwJf5Zm39h54qU4RA2k8BHh9eif6wiUimuclKgreAJbvOsd+y6sOX10H+fIAsTKMx2ZAtewl
	uABfoTsjjwi79emtQHPMCIlxc9XpU83EEbZNt4c2OrpS+9xlcGBlqdca1ZOHukJA6/0FVpHFj7n
	yVzieS3ldli0T6G9SG75SYLD5onlNVNLNSRhN/ysceWXydBe8VtSOoJrE3LmbRobo+CC25wAD9p
	LgYv45hsqtV9LnI0plxF4Tw+lWLrbFOFurtl8aomWUDswxQMB5M5OjjeKJrnq98vBek3fHj/Ug=
	=
X-Received: by 2002:a05:6402:550f:b0:6bc:a8dc:5503 with SMTP id 4fb4d7f45d1cf-6bcc1d0ad71mr7254315a12.13.1796701235648;
        Mon, 07 Dec 2026 19:40:35 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:34 -0800 (PST)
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
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 2/5] erspan: take the COS from the mirrored frame, not from the tunnel family
Date: Tue,  8 Dec 2026 06:40:07 +0300
Message-ID: <20261208034018.216108-2-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630153945.3146.8297999303296790417@kernel.org>
References: <20261202123613.1708463-3-littlesmilingcloud@gmail.com> <179630153945.3146.8297999303296790417@kernel.org>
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

Yes. I reproduced this on the updated net-next base d61ae230f2f0
and with the full v9 series. In a VM, tc ingress on a veth mirrored
the same QinQ frame (802.1ad over 802.1Q) to erspan and ip6erspan.
With inner VID 0x4e0, PCP 2, DEI 0 and IP DS field 0xb8, the expected
COS was 5. The base gave COS 7 on erspan and 2 on ip6erspan; v9 gave
7 and 5. Changing only inner PCP to 3 changed v9 erspan COS from 7
to 2, while ip6erspan stayed at 5. The results matched for inner
IPv4 and IPv6 and ERSPAN v1 and v2; the capture verifier checked
all 64 mirrored frames on each kernel.

The v8 commit message overstated where tc mirred leaves the network
header. On this QinQ ingress path, IPv4 erspan still derives COS from
the inner VLAN tag. The v9 2/5 message now describes that limitation;
the full series gives ip6erspan the expected COS on this path.

Thanks,
Anton
