Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796740420;
	b=bg9uWyqrXbJj/Z9+kcY14G/FP6qmqunBLOp8fnSZAm5WZfCMg1FLNn6kZ8I9npq3Q8OM
	 qZn0/915qSD3U97P1z1oIrcDbBu7uDeyUwz+rEnuyOo1MfLxHbOqUa2LM7p7r05S8Cn6w
	 Ddo62nEYXpVY/REjLzTXBqBNd0X+uf8E3wUQlmwSfB0stEICXTITcG16cXkbNskKmJotE
	 zvi+5KHcpDGpKb0qKgR8JEt4+vP05+1dMWYjXG/3PCrGdf9g+NE88hy9w1OUlglWBmLxg
	 m4xx1/fc5cocB/u97JdZwZMlZm0uJRCQGxNLwtai4dj1KTFyvnDgr2D37TKdZ5/O7sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
	b=xB9Zkm9bG36g8SKYZu/AihIs9nZI8gubD75L2/TzmUKKY8Kl55hK5AfRW3ekqnnDyiTx
	 37JotkE9htxiuxledbTeESR/wbtP2qJC+Zjp7fzhHFFQlqWsZk4FVENlgOENtMrHZLfA1
	 cYlJhWBtVD4B4jVbbTUtcNnPxkx0P331DT1SnUox97TSODXZ51nstxYIJkiCnnKX/iB0d
	 A3PuiRrKKQyNk7JOYM+hVPrjHpESs8A8Oyi3452x4scFofigA297IYyxt3039TQQY/XId
	 GTXVyhHc7sPjA5mKq0+1iX3jAFtn+4a4xrBJxI4+hKdH9DEcZEUVwS71cGQAXZsW9KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EgVwe/5q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BABE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BABE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EgVwe/5q
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c35549daeaso8050e87.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:33:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796740418; cv=none;
        d=google.com; s=arc-20260327;
        b=b3DrpQTGQbw3YwNiFiXlMxT3DkBc9m563AU2NSXMPB7SJI+vSeZrvqj/NZ+PJqfkWo
         RVx5y4Xa+Oez0ibOanQPBJcBJTuDhQNiNh0VsoznVIbK3VTDcV0xw6+oGGhldE6f/xg1
         D7pHC0EfkoOL1Y1cSL6eG0ynyOWLaE2iXvNltEG8yA/nLRv11IGCG0aTqqejNKRDloon
         HqHdGAPDiwC9agn7XEIkBrCnW+C/+ctcOTODwpihnKMmPMt8I59gZZNAzvcqEZ+FlGjM
         OcnH8TMYh6svtCZ1YZ7NWKVEZD0tPapPhFywFDQ0+DmHi8k97edxVwo2oOkuCsLFrCQH
         VSXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        fh=lbdtwmT6N2eGGSGcf6WIu8lYrUgf6801c1hBWFkCirA=;
        b=RGc7NcBcawBxFsDNO7HeTNwgAU9bVSQCMorkqydMgOre73zUQQM1EarTeeelfrZAIB
         Kw6k7tWsXkBcdz8KjqrqcuQjNhv1jcGgiHeIw5mcMhm70i+l8nNtuG4gJYwL2qn/DgM6
         AMEwFZk8J6mZOXmqfKrvztWcYpccdic+aTOaAg/WFj1h5wV9SH6Zc4eXlxbpNICUt0mC
         iJts9ApK/Q8Qbs2AY7y5JH95jylFqzcu7owLTnfupwWkVHStNQk/GRcHhQLtZhTEbhlX
         60apRhRN75ER1ZEAel68k9WRNGX53HJzjMHpNLt8n4XA4atUii1Q1U7ANZfMMFRneE9q
         2EuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796740418; x=1797345218; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        b=EgVwe/5qWRd8ninx88QxEDD85Wx8MZFml2tATZ6KMms7yOC9PvNH3aho583Acz7C6r
         IfkDhMQDqM2Oteke0TK8Ds1vWNgRoV1ijL53EVxz9DWnEc+nyLnIM3aCgYjAZ+crjpt9
         cGXSyf8hil1Pl7dJvF7UECBHfO4yz2VFexg0zsGmeNQbP4UX+Ft1AZxfEixd0mWmNGwi
         EFh6B9HaJ2ShTL7zt2DkgBU/sp1LG6vjHumyFCmn7Bgp6lzBtm4CkpSUxNNmzBtu3si4
         kv30Ft+MGOCDikGnA+BoyS5lf+bBsiyroFZMyt7zIpjGZtMBjfG4UgWhACM9GIgwIvUT
         v2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740418; x=1797345218;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2pXEMMkqzk18gR+fuo85InHWqrBGbdHZx8VSScBz9mc=;
        b=J7kIvtgeEsetCfgFM07ndeWvvqLqBS96MDqF2I+a725SibC8b/nd/AzClreOvP7kTu
         5XYr7dLvryKk1LzXCBfBzqJVkRniUe4ajzW+vZXhCqYISus9CPjOkIlZEFyKo9oT9IYn
         3ql4bPcuBysICVEzlq443+/k86diIqWerwq8yf1LCPNvlPEojLKQ7Eg7nOyKc0JO87Tn
         4VqZD+wO13BXoGnKBnZsBsNpkQ6iU9Ssj55K5oVLIVwV+ePuXs9oww5hTHflvrFSmbCb
         RaKOtr58kIUvsuBnzMyT+dYZJKkFMK2DgwhFXK3YShTWgrFdnXFgzpWAaHAtBP+nqUho
         wanQ==
X-Forwarded-Encrypted: i=1; AL+hErHtvef7PfvPi0EXOZ5R8JJ3kSrnDeUQHJ13rfkd6mnOQvkHYOIF/5NFDX6pVuEocQhkifolWRQQCxRX0Ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtbLBgOUIfA4IBu8JAWKJTM8fiVrdvmsBVn/AalIjdMFBI760Y
	XOLrKbZobitPzdFpXBiSeEkHLVAcvvblDnJeSz2x7EJZx4jUNCuM5G1Eqh+aiepYH2ygdW6tzi1
	t066rmnD3qZLthxq0C1ayD7hXyj/4rwdSqJh8eRfJ
X-Gm-Gg: AZFdTZcHv6MiC9cT76P2l0RX60x1x2MWfyhO3kJKpxYsHJDia8i5BK5tY+n8NGUUpwv
	5UTgZ5hFD8kiLUgRhotFqudIEvL0XF0+G+2eGTOm3IhgFokBTf8YMsdI/l54A6fRsZKrPtmOa3t
	wgZYDk4HbFxMDynA++t6HA/j7r74ZlNRDVpRvnKniu1sXOp/csTz4WYbmu8DlW85KnBGewvsKUh
	yT1ezHa2USHX/ZI0bdVG3W/tndmFa9Lyr3VEre0gl2s9hCzMTkukIWE9YD/eBHh5pLw7NWTCe5V
	g4C6QQe/TFc/fyNPcaJ7OD4auCxssu5pjr3RYWld+wKjroUSO+VW04knbOw3zLhb/PDZOIhJWzS
	Y2TSZnUk4LKzRiI+eHF25jlFXeZqAhNI8nFUnzQg7ESri2jCsl3l4+V0nGunbfqSPvVBEZ06NdN
	5UZA==
X-Received: by 2002:a05:6512:2c8e:b0:5c3:9b97:dd08 with SMTP id
 2adb3069b0e04-5c3a955e5bamr102185e87.0.1796740417149; Tue, 08 Dec 2026
 06:33:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026112206-lapped-unvalued-8696@gregkh> <20261122115639.2912666-1-drunkbatya.js@gmail.com>
 <awaqAnBF94n5t3sC@black.igk.intel.com>
In-Reply-To: <awaqAnBF94n5t3sC@black.igk.intel.com>
From: Kyle Tso <kyletso@google.com>
Date: Tue, 8 Dec 2026 22:33:20 +0800
X-Gm-Features: Aa3M54osDzPNg7i27igPaPV15lVIVbxjD_ttv762IH_ADUW0Ha4n740KG-lI8fk
Message-ID: <CAGZ6i=1_uR-_vFWDJx0iPe_QdWSHbACx0Ec4F5KVkbrncaf=fA@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: tcpm: fix missed frs_sourcing_vbus() call
 during FRS
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Max Andreev <drunkbatya.js@gmail.com>, Badhri Jagan Sridharan <badhri@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 22, 2026 at 11:56:38AM +0000, Max Andreev wrote:
> Since commit 0908c5aca31e ("usb: typec: tcpm: AMS and Collision
> Avoidance") the TCPC reports sourcing vbus while the port is still in
> AMS_START with FR_SWAP_SEND as the upcoming state. Because of
> _tcpm_pd_vbus_on() ignores this state, frs_sourcing_vbus() is never called
> during FRS.

Nit: "Because of _tcpm_pd_vbus_on() ignores" -> "Because _tcpm_pd_vbus_on()
ignores".

Otherwise looks good to me.

Reviewed-by: Kyle Tso <kyletso@google.com>

thanks,
Kyle
