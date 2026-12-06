Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551513;
	b=aQmY3I4z8DJXy569OCVCsAxxHlLZ8m0w8pL+ISBhg/70fh9+1XY9+rEijJOijCCZ0FDW
	 ixaAcnK6NQ/QhAX+rKdxxkhqAgcQupRityRp1lkhC6Z4eeEVGvb1fDP3n9nenluiR6DCV
	 IxDnoWv7Yg+MkOxyLP+pnAeV36wt5zihJnDWlBpvnf3Ggy0bs1AMdDzM50sh/UpGYBqaY
	 xBx7SFqjsJEmz7O1HeAXgU1+QjJ5oKtGYxL2ziu1vvI4L5vuqUJAN1+8fesjs7IuN09O7
	 R6IZo5/6B8JVx6Y40QXj3phuJ+BLAZI4xlFcbK037lbv2SnsiND4EjzfXm1zb+B3u6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nWIK+8k3dS3kk9qkSS0sYUa6JmiQeHhORYuTfxFdt94=;
	b=T26epY1BBDaQxWgIh5J4OsprT/ekuQG/CH4AWRNgEpd3GLr0Z4tpmxll7MmOdHojLXFa
	 6SsQwE4+KpvR5ELAa2IaTGgIMEpKY2/23vLjOlgyZC5WF4eZK0cQo9YcHv/g2WVSXkkmg
	 DZRyf2MBlcG+EtoGgphxd33Q4ipPBGaMQJ4vS9fvws2ZW4EDOO2gQPYJpvA934Np3OHSd
	 y10I6r56Qnlf6q5d3rOhhOQQupFgI3S8w9Crrln1hkl136722oSk/HoXdMZK3ABuPFdp4
	 fABB2oEq2i5026QZSbsCeyZzd3d53Q6pJtrQYeSusdrENm4AQEf/DVBeg/ZuTSmpnHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nn2uqFtY;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90A6606A684
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90A6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nn2uqFtY
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5255770bf8so424995466b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551511; x=1797156311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWIK+8k3dS3kk9qkSS0sYUa6JmiQeHhORYuTfxFdt94=;
        b=nn2uqFtYfPzG7R85GZP81OnT6OWey1z/Q+1yIAcGVzjWTZ9m6SiK7eNXiZDHIw32DD
         SVPGm+Voa59W5q4wGvzPwb/W08ZVgdGIrX6YRyYlpROY5SO30kXrrQZrXKNKJsjlVZ5z
         cWfJj3n25Pc+I1DGHlkX0AhHqHbPjUAOIhMNZMdNhijlXKF4GyU12yIZ6zVrhEUyB0ki
         GGF7W3go6viOxM2YsdwxJv1aQMTJ7TcV8cDaZRSlbc5iEUSSZgCNAGq7Las6RqpHGi/m
         jO+9TYjTSxeGN8779ploXpbggiMox4pUwHGKK3gU4v4w9ri8cEiOP1rjEIAr85CmPVim
         qDAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551511; x=1797156311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWIK+8k3dS3kk9qkSS0sYUa6JmiQeHhORYuTfxFdt94=;
        b=PJoWAaBac/mbGCuUV7M/HkLTQOXncmIo13kgyNdRJsbWFnwUCx63EF5GXrxxJwOnv5
         ZgXyDf9sa1bABzs7mmpfVG8dFHQyVJqfsTazKIUEB2DgPhlyL2tPb5SQfCF2DgkeMKHU
         087iQuam7rmtJuSoHAWo1PRSGtfHxD1jw/7NObAhuwNrpV+Lo8H8sKOLIju43nANbmuX
         dpLzin13I4JHSBRaP9k5xs5S+UO3V3sSMj+C9i1Hlfxp7NqttYMxoDUVAVDAVLe9SEPn
         tNVIQ8qDOuuScCvJq9CuZOaDdmUr/qsJkhvXk+p7iawP2EbgQnec6pKZZ+uuTdg43kCA
         yNxQ==
X-Forwarded-Encrypted: i=1; AL+hErFhrFRPH9dHp4I76wkeGLtpFyLtXGLaw0B8fcx1l6JdRI1YVX7Fix6ppenYOYd4J9pfAGZLinmwn4Fkpjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yS5+oSXH65g1g9QHs+aOcv6o9x3hcmjZ9K46V3OZO5Cb6FyDY
	cmVJl26XHciMW3mxA6nSI98kaYmO8SeWnGM4PcrplYzM6yhTYcASBOO0GvfSJRX7GA==
X-Gm-Gg: AZFdTZeWRr4oXlQB8p5FR++OIFojKdWuXtmNpAn57h78nsX4gDXrZZenl5cxm9En9JD
	WlMLJKJmg8ioM7x0F/dpZQjGG6y3F+ohjjtjdEXCyuGM5Xd2WSW0Zg9/SdsAZpZ2PhmnEROVxzr
	saWmnguHGA8XJ9VbrdLSgyMCeHBSPz4HfAMno77I00LNd3BhKgMewQ+J6b4xO1Ia+k2nhe35d3z
	XyDGTvC+Fo8YLe9zbwpDbAjUEdbTHw14oR/Z01uReXvwxXUKWsPbJH9ZAoHtkeR28+a+Y+lZUsc
	HPxXm4LD6VEb5UynZzzQAGCO1jCUa02qbZEgXK9q2vmdj4RBonqpYr6B1r4a6TbvyAVINg94oGy
	bxJzSAyKu4RPie1WKZpds1m6BIXxwqa6RWPUGoXNdYlZJKHK3WHqkrInQfimIGNUwvFP1EwMvZj
	RgszhpUk2h1q9Y91RhRSVU+9//kRQHVlXXeA+GaRH4r90+QkMRcdgml0BicZ5PzwcsTKyjskIZ0
	1qVqmZqGHleg3dE66q++GDNjR9mt+pe16Olx1M3y6qJeaUjgiIi280nVWO8By9EwOrVw4AKahiD
	nHzjSDAOG5N9cLU9/npXzirdBOd4VVj8sZV/kj14po9V6UuvlbxIbM9m91H8c79hssF2LJX8DAc
	uDJ8vuXXeFLvnSFQ761uGdxLngx4oy2rWP1yXGzrSlxC2TKT8NbFwAvfog8EenPh25yAcbJLMVi
	TPDMepMtdHB7CXBvVHwy/aoyZeYllZEq7tJMHZ8JBNN40sxeloHO9nL4HRr77mjrz9hlHjjFWeQ
	90FGx2A+1DT6T00i0qcpkOaG1Eb87t79Loq2xRWKDx7PynrZlb6wAD1Ri/yH+oo2AORb62SKS8G
	eHj0tSbPMxRT2wOkCw0GqkPlNHmneimrQEeJMfG4ZBMMzwwPX000RduRL3IlVkAc
X-Received: by 2002:a17:906:1991:b0:c55:5c5d:f9c8 with SMTP id a640c23a62f3a-c555c5e2256mr15143066b.0.1796551511023;
        Sun, 06 Dec 2026 02:05:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 4/7] net: dsa: keep a bridge number while another tree uses it
Date: Sun,  6 Dec 2026 11:05:01 +0100
Message-ID: <20261206100504.1409651-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

Bridge numbers are unique across all DSA trees, and a bridge spanning
ports of two trees gets one number, which both trees use.
dsa_port_bridge_destroy() puts the number when the last port of its
own tree leaves the bridge, and dsa_bridge_num_put() clears the bit
unconditionally, so the number is free while the other tree still
offloads the bridge under it. The next bridge that gets a number then
gets the same one: on a tag_8021q switch both bridges share a VLAN, on
mv88e6xxx a cross-chip PVT row, and frames of one reach the ports of
the other.

Clear the bit only when no tree offloads the bridge under that number
any more, as the put did before d3eed0e57d5d.

Fixes: d3eed0e57d5d ("net: dsa: keep the bridge_dev and bridge_num as part of the same structure")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2 (v1 6/6): Fixes d3eed0e57d5d instead of f5e165e72b29 (Sashiko,
Willem de Bruijn); correct with 1/7, which keeps the lookup from
returning 0 from an unnumbered tree.
 net/dsa/dsa.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 4e697b8926a7..c11d983d9721 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -177,10 +177,13 @@ unsigned int dsa_bridge_num_get(const struct net_device *bridge_dev, int max)
 void dsa_bridge_num_put(const struct net_device *bridge_dev,
 			unsigned int bridge_num)
 {
-	/* Since we refcount bridges, we know that when we call this function
-	 * it is no longer in use, so we can just go ahead and remove it from
-	 * the bit mask.
+	/* The bridge is no longer offloaded by the tree that calls this, but
+	 * the number is global: another tree may still offload the bridge
+	 * under it.
 	 */
+	if (dsa_bridge_num_find(bridge_dev) == bridge_num)
+		return;
+
 	clear_bit(bridge_num, &dsa_fwd_offloading_bridges);
 }
 
-- 
2.53.0

