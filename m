Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640276;
	b=JuPmAACuDtV0EP+z8NI+/cq0aElyRJiZ0qEbeI3K0iMtkFGhM/KK4LyHQRerVZWbUAYU
	 yE2BCyakDMS/iE0O8HMjlevyQRas5BcojRAxkJeyrtJni7N/Wp2Q9oFObq9Fgx+hJOOj+
	 Vegvbvg4TKS0WK9++An3nQKpJilPfsi6YJdKOCB0mP8ndyivMXkx2TT1UKCQtfUmTwLJg
	 +5Y+DqZ3xKjXHyYX1nMJTw+4ao+4b97AzAQKdjiVY0A98tsuAykdM9hY0YykNmFYzVtDa
	 bvt65wXRx4i+qRNJgA0krpIHRiVuzImQ9GNTrTJJlV1WdYHZeh+9a7yDYv2niqKpseg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L7yM92xrGLjZZ9SFaESwW0FU4bOBsTVv6ChAGOHsg9I=;
	b=DYlSkdmAcHCHLTkENblc6VZRRo6SWWohjpPWZDdzieRihL3/UurWoYfbJod5sTk+g7eU
	 ST9O8AIlD19Z4GP35dsMGiJZmpMaISzsq4MhWSohTUOggMiIhV/C2KM9BQHIUrvElYgsS
	 OE52m7nLefKxq6HSlcnJscXKyCI5VjoXSzHYnVAyRAch/w1uE76O9i7GmuTsr+lhz5BvX
	 xQka/dk8gmUszJNP50n+I2OeMfSm1xVq+/R5jTwOjeLx1q4six1BfZhyoHLA+TU9yXonP
	 dI4bI5jo5CWvFBD3h+GmA3jcEyo64UnqVaqIC86B+70mw9nzdEqzVLn/4pajIkM0pUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7ekgFmq;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1FA606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1FA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7ekgFmq
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so7280229eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640275; x=1798245075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7yM92xrGLjZZ9SFaESwW0FU4bOBsTVv6ChAGOHsg9I=;
        b=B7ekgFmqOC8+qjnGL50IkLPVAFQmrigcxwtiGEIRUL8zD5z+inB/3LyeI+/XfjVwhW
         7KTY3us+NZV5CdRq0ix9itWd6alzr4kYJ6WM8knezL1wIdHiGEfCKPmHbcQltCLw3vd3
         a0vIHxoEdZp7d6CBNH8ycfGPsm7+lzDR1KCY+eZoGSIESiAcBzFTBidm9cVHYED1g9AK
         1I8IhGOQabSHHvDseQsjezyOjOuvfokvwp/y284wFrPq6HGkxZAPeosDnNTQKCkpw7Uk
         UTmCd20AVxpciKhr5I+NHzZaDf7l64+kHUUhySFrjDIDGyPwm1TolntrP1PV++ggkFli
         0QJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640275; x=1798245075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L7yM92xrGLjZZ9SFaESwW0FU4bOBsTVv6ChAGOHsg9I=;
        b=1JZQw71JrQm8qn+4WDEVBooqF40Jykac/CDloa0qutl9xsxEy7sIzMaUEC80fer/kX
         mafMYqUZ1T6uQ9vNBfvxSnmFoJpIPtvzWXuD3FA6K0Q1rmghfVpAOyEGhDh0UaT6kqva
         ruu4sRFeq62OqghkfJ2f1wxIQUXKDoD0H52Y9GsZirBPLlKRfKGKke0zxDI/PeFrRR5c
         rupkD8va0l/CfR9tYwVgW1fC2t1pmzMTNrkaJDVoFctO7gBDOomvSHLjcHqT0rYgy3OR
         luwd4wuWXD62LQeKdZrjmOl4x3DLOjK9f7XkE1ExKjOfAnXAwfUow4y3DP/vxrCVZUM7
         DfAw==
X-Gm-Message-State: AB4q+uEcU7rCrWwzRfLjEZ4ZqOmhGYHeKpUVnw8vTOaN/FNTnemB0PAO
	y+zdGIWsVz4PNJRrCypJJsQqtmMgPMVIB9Wj3eTa9HXriRM71mjqXmJb
X-Gm-Gg: AZFdTZfkHEu5nVzZ1vAdk3c6zlydjQ8tPzX59GrLdyJthknx0I6p8m71Q0OLsMAitMi
	zZ+Xjry3idTyI8q0PW+YaKmU8BHTrXqy0RbWFHHIGmnw2LE1m5IcKv2nkfEi4TWvqhhmW7PZLMg
	gPpuq5XRC5n1lYGpNL7U/jaGzt5l5tMNm48QLwwXTNQdeHhVn3qM7OSHn7h3qB+UVRrbu6qk0Lk
	Yl478NVGNqgRLrkl9NsR44tdWHRviIJjnBUqStvyUDHB9ZRPaU2FpGNSf0sR//BV4pION+NE2aW
	R3hBiMDDM1djqiXC5olgqfmqrclbjAfmjv20ZdWMDgPQWGkPVAm33z7gCB6EiIEbDka9C76gHE/
	+XeBtW1nKGwDKJ0MBvKffqboOv9ZVpFa19ZzZzI059cK1RoXiS4ComnlM/X+C4Q2jnE+x8eT6fl
	YU9NECu2z1Vik9JyGb58o6GqR30uhYQ0fJ2PZswg4Efmm6ADrCdJY++LJSOcx19zAX5JyN6GRzy
	nqys35y7u0ecsvpMEwPPjopKmdxI5J4VjOu8gZL2dVMkhMPXc4z+gi7f7M4dxgZ2kkOWy0Xk7Qf
	iWuoyt2dELyJDKpTRmbhX5tbYNhyQe4JvJTS2+WuJVdwJcUSUR/XA96rBPFLbBzTK5B+uNbPacI
	=
X-Received: by 2002:a05:7300:3b1f:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38a9a0878e0mr302528eec.21.1797640275096;
        Fri, 18 Dec 2026 16:31:15 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:100c:59c0:6ebb:87f6:2351:42c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm493529eec.18.2026.12.18.16.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:31:14 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3 0/2] platform/x86: hp-wmi: fix power limit failure and introduce board specific quirks Victus 15-fb0xxx (8A3D)
Date: Sat, 19 Dec 2026 05:59:02 +0530
Message-ID: <20261219002904.13466-1-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217211602.24441-1-nonameblank007@gmail.com>
References: <20261217211602.24441-1-nonameblank007@gmail.com>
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

v3 changes:
- reflow, fix grammar and error log explanation in commit msg on ilpo's 
feedback ("platform/x86: hp-wmi: fix power limit failure for Victus 
 15-fb0xxx (8A3D)")

v2 changes:
- drop dedicated victus_s_set_ec handoff and switch to flag 
  ("platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
  (8A3D)")
- introduce a dedicated quirk table 'hp_wmi_board_quirk_params'
  ("platform/x86: hp-wmi: introduce board specific quirk params")
- rebase to review-ilpo-next '14d4d49ed486' ("platform/asus: asus-wmi:
  Cycle platform profile on Fn+F (0x9d)")

Sourav Nayak (2):
  platform/x86: hp-wmi: introduce board specific quirk params
  platform/x86: hp-wmi: fix power limit failure for Victus 15-fb0xxx
    (8A3D)

 drivers/platform/x86/hp/hp-wmi.c | 71 +++++++++++++++++++++-----------
 1 file changed, 47 insertions(+), 24 deletions(-)

-- 
2.56.1

