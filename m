Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086376;
	b=rzhoG9Sm8MSaUx9JwuOtqeeOwbtizX4E2EjNu05eCH/kM0wZ5Ef+TARxkjJfn/ixLiKP
	 ph/I+fWK7Sk5LEFFDDbg7Dg7PEaJptv2AEgo5g/5jxzm6LzgxEbNWaWzD5ko2Fpe2Z9UW
	 d58bxQSFTwpd8uRLi9leI03HUMuf7DmAJMJTKPzsnWlTUswwwwTbc4U+wKJ0F6Z68E+TL
	 MiY6h3P4RLBQQhQEUuYRWCy2Mn2oWElYHZtMhXLMbE0O4+mqGbpd/B8bxJ1dLS2ZSPRUe
	 1RsQuVOnJVwgu/8n95GkEDxBfZsRyWgOR4Zowbm94QMeJEfX1y0VW9WehrXsDaBOW0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UNxDTis/3Jg6AiOAZBOBSVLU1DbCAfHd0T6g1IszS2Y=;
	b=d9/FGv+PJFu1z8V0geyjCN6DVMBNBObs0dUOPf6VVudg7kIeeQ9mcp4ma+wV3YdoMxwc
	 sMiTbdJ+AxC+qrqGBy9vUiCEA+jvjqn8n49Sk2w9ARRXwTaPK4aT0AR8oQv+zCrnE8bGT
	 ZdJywWmVDHZz0NS1ACRUk5ViGwlcv76wd18XlF5dwjknAi1gyYmI7A3O905k39PBAcQsI
	 HhkrxM8sheFoPfiFwgP2CXpHOyPb8WVjc4Zcx/94BIpf/4Q3Gmu9TU47rx0QIz7yt03SX
	 EM9/EuO74ndzmJmpYXeaa+LuaYKEyO4K2Ct51nK11KRRUBVd3eBKsunyueEH8l/PWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjXwoXbU;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD01606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FjXwoXbU
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389b2887035so1980573eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086375; x=1797691175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNxDTis/3Jg6AiOAZBOBSVLU1DbCAfHd0T6g1IszS2Y=;
        b=FjXwoXbUvV+1sNCKcl9s4XNwe7YvxzPEAS0jgcirEMSEzT5T5nPgdGrDz6E6kfvM8O
         aHxwsFKeqLiUnMEk2KBtCJ7PNFq29x7pKpySsGAZOTcb0vb/2/AyMBXHFM9YJ00JaFj3
         p1Te34tKp0SeO3PwCXe3XKZeirDV9UUFrBTHx3yskhNzW1cAjFMNabvaEz9/sJhSulCQ
         m8JIIUs1aBX00cEb9R+GY8nUek9mSt7Erwiqiw+nTcHmWEoarP3qV0LIkcaNaftz5OAJ
         JwTaCZoc5p9pWYhUQPiLylMS8BF7q0y8qoz0ajOsnZgEUkK+ZUZVl6lys43UdJOqmQjA
         SH8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086375; x=1797691175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNxDTis/3Jg6AiOAZBOBSVLU1DbCAfHd0T6g1IszS2Y=;
        b=llKzjAg85kyo67/EGgcJsF0P8ntMJmYtyg33vQodKS8J+gwexkwWu7RWsb7GPd8u3K
         oph+iVoKHLvNoanh7WBbUnYYxNd4IQBySDXQ8eu5IAkPHdfYUsXSH+KQBDuoD6wMIdZ2
         GJKJawj/fCkE+jSvdCXQImNjC6r8lW60CenHII9egoN4XpFaermWmq2ztJvmGqv+54x9
         GJ4U0B9gICXu5Uc2qsYuOr3W9td1t8RRBLHhrjN1dwbvEsioXWwI9ohBa+83CBaixEwV
         /OvR1aRwf7YJTksm6ZpBuC+/kmt5z1DDAsIfNbJRkCyY/EGCy78NARbg6s2fgdj+NzQd
         XgTA==
X-Forwarded-Encrypted: i=1; AL+hErFi7MqmeJdoWKzv2jH2PWJWE+NK0TSeXgxx5rBFrmRM0+bjUFE9dm5wsW8D/h1xkMZJobl58hEylldGZdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3OA/r5TEm5w8Luyg7gaJLFLTYZK8mXeZWq3uWBQGi+9D4IXpA
	UjF3RAlYzVHfxshkuSR5sR31W4Y8lkDOegZfn4a3se0hcQ9R5Y1srnTf
X-Gm-Gg: AZFdTZcLjMqhOpl5nnGVBqC9Da9aLa7cJVUwoMvPL5n67kAs9upS3OnIEDSaEsntuKr
	elBooKRbJs0BVHsLBwR58MjfgXBuOM8I2nHvC6PNEF6y6hYPu/p6gwopJ60ZJKIGrH+0P1mR0aj
	VVCarpDVGie5REcam3Wq5DgqaSXlMG02x7AlJuFsE26z7y2gCtWHiPp1CBsrColeSuajzSeQ6/a
	TQxKhRt6yLZzmyP3aGBBijYfxIYBk+NIa9CxxaalBP0tQN1mawk5UFgQyet0TKdGhPB0e7ZTFG3
	wflb7wwtFMC7l+n4P8oVDMOJUANJHEKs8Dl2SGDunszM85AEH+MRDEYII83YyTXgYFFZ4s5ovPj
	EPAi9woogYwA8yvcG/759Jd+hCrI0APaCzKI9uhp2v4ZQyoPbnaG1WpuDqgal2a2BRe4q4bMnQD
	fGUwYxeBA19hBkTHMqLmpVIpaj3Ib0sHUa214It8bAtecvgUiwVM71/zM99YwXx63yI4sSculAb
	dRZc4giqr/ghbfwbpHeLlnuP2efWV47PLXarVlzqlyJ9SpnnbXMJxK5NTs6AFRY+nvpbcbthC2E
	vZ7iIP3aw24yeVLHpLYa39ATsmHqzU2EBd+V/XFNpGg1qhhRl5oD6jVA+OOHXx/lIofOuld/JZH
	gTL+rR1RxWJkjs4laI7KhrsFo
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr1283418eec.10.1797086374696;
        Sat, 12 Dec 2026 06:39:34 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:8c19:41af:a7dc:2265])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm7718257eec.9.2026.12.12.06.39.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 06:39:34 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: Christian Lamparter <chunkeey@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: p54: bound Longbow calibration copies in p54_scan()
Date: Sat, 12 Dec 2026 11:39:30 -0300
Message-Id: <20261212143930.59775-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <5d9ec49c-ed82-4119-9e5f-501662db7b1a@gmail.com>
References: <20261211125213.14026-1-joasantonio108@gmail.com> <5d9ec49c-ed82-4119-9e5f-501662db7b1a@gmail.com>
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

Hi Christian,

On 12/11/26 7:36 PM, Christian Lamparter wrote:
> How did you get 226? Is this based on p54_scan_body_longbow's
> struct p54_pa_curve_data_sample_longbow curve_data[8]? with the __le16 added
> fro the frequency?

Yes, 2 + 8 * 28. That was my mistake: I took the size from the struct
and missed that the shipped Longbow EEPROM uses 238 byte entries that
also fill unkn[6]. v1 would have refused that EEPROM, so thanks for
catching it.

> so rather than erroring out in p54_scan... Maybe change the eeprom parser to "say no"
> when a bad eeprom tries to sneak in different entry_sizes or payload_length, offset values
> for the longbow curve_data and power_limits than what is shipped inside the p54spi_eeprom.h
> and let the spill happen as before? This will cause less breakage.

Agreed, I'll send a v2 that does that: on Longbow, p54_parse_eeprom()
only accepts 26 byte power limit entries and 238 byte curve entries
with no offset, and p54_scan() stays as it is. The payload length is
already tied to entries * entry_size + offset by p54_convert_db().

One thing I noticed while looking at it again: the copies start after
the __le16 frequency but still use the full entry_size, so with the
shipped layout they write 24 + 2 and 236 + 2 bytes. The 2 extra bytes
are the frequency of the next entry (or 2 bytes past the table for
the last channel) and get overwritten by the RSSI data right after
the body. With entry_size - sizeof(__le16) both copies would fit
exactly. I left that alone in v2 to keep the behaviour unchanged, but
I can send it as a separate patch if you think it is worth it.

Thanks,
Joas
