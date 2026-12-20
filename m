Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755889;
	b=mW6hNgOfilkTiS0OmV4LluR6roRu2m+ViYqN+XQ8aGlp1IXDYGD+1E+v9UtURe8Bj4xp
	 fiQzQn1c2VPYDa2pbPHfD1b0YaMfg51DwRhtLp88vE3ejI0mZXAAvPYthR8ba6o7aondJ
	 5HsqyuTyTvakpE+z8Xdt/oFTLM1103bYKWveEBnTNvJdheAce9uhM4jz5gfNdsR3GIrQJ
	 OzcCRCZYxEDr4rz7SB/noUA9xehxDHqBYdfbihk2oLTdFtDr8aIhxOP3aNqlsSKX4Cbqy
	 FiBtdzomTK7sxIPd1cHYk/OCkJZIInYO5fETMBgSk2cG4eUxicob9K3UVPXSaxgiLGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
	b=tfhuDIuxjgnd9+bWTRXPoRx7DWuGV3ipD+Zu2NHsoL7v9sPgF+MYHlzOiFrK3Iz+5ozr
	 VP8Tn6nac+Etff+h800eM4TpUJrrGb4E6EwEptLjWZkD74xzRTzKPbREHbnH3AGWcJ3F+
	 hql8Nh7XxR4y9KbBdnY7J44zyMhXRzJkGdTApBOlJ9eGgSUOKPbDpuB9dWPHSVa6g/TMf
	 Q22/rr+tiszo3oI/hZ3I3NzBpTsYhH76UAauBvuaDw/iHvnK3CipO6+hFvW5FDFRE7DuY
	 gnO9TNFd+4zWESZoB+8ebu6prxc0tH+X/rMzdGgMa0plsuDOR2XliHyBFIxASt9SqvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=VNM7hWtG;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC9B606A68F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC9B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=VNM7hWtG
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f554371927so9304335ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755889; x=1798360689; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
        b=VNM7hWtGFrzyuZXjzdE7JODzcfhXAjW5Sd46eDqFKlVHKSnA2ioksGtfgLzNyyFc+3
         3w5elBTIWVJqwJrLsSqoDytOo1IUdMqWuDzkBi6sYeFACXfpjTrluB2VtM69QX+oKdD6
         9lH87hPvfFsb6s1nyAgR2LHy/pFHwngkCTes6JCL1IlAuSlcr6uV2tDop8v0L94RZf9g
         2MUq9KwgaBcqrIZjN/G0GoCEDLd/ulIAMzt8VTt7OR2JnhanrtoyJZ+TikZTVEJfuglD
         xUTJxZV7OBC/2Nx+/CLp6gWjgAXcWOPter82rP1SirlN27qECuo29jRsUcaaO8SeseUf
         KwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755889; x=1798360689;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uj77/mr3gyRfZ9tdeJuXFKFc/JvgX7YdK17MuphW7c4=;
        b=UGPnfvV9b4fm+hi0nGdMWRWaSWp/YAzFTVIp6C7puA6/78GbdzDhIxj7qLZD2IqUQI
         PW1I1k0WHV4QK2lypmhD5rrO4YLbSCysWew/oe1Ffx1ilshQl9D9axCDW7vxH53Ssjfv
         utuUXJFqFKhgkqV6egDz3yr7ZUKeYSd1OD/x9gNc7XY721nW3bnNtWC3hi2/WIQtEDOr
         aWLS6lNDsGAP3nWf0hgYJMUZ8P8UFw1KQhavv8wbFnU1y1VxLmLNnvGllYgI46nwU6ZA
         pwMdGB07ijWasN45WO3YXMosJsrFUHlY9+YwLxoyQZEuWj6OfatFXLYFAYGMvbE3v4VL
         DHnw==
X-Forwarded-Encrypted: i=1; AL+hErGowf+u6rM+1ERAASRNUyBKITOhsW1Dbcizrt0DFyltXqyAXo2TXCzlh13nB7UjA50wB5+C6Ugm6gUiC7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFULfgaH+jgqmDjeEESNRYpWpEe0xbNRZ38WDWSIDhzPeo/gCIf
	+q3qU7vq3dvIb/1749Kosmun0LI95RW1zsHrwoqajjR017vzXsdNGySeCEkSIxE6aDQ=
X-Gm-Gg: AZFdTZd7wUnSwuSEQ/GO/2Trd/yZzOf7KxAxGBfHSLjk9enkwM/+ZTGmk6ETfAPzrgi
	/AWHKdAyY8lbBNSRGkjF71hxP0DjZfWfgGdVN7t8BptpqAe3eOPLWuRZI9mvwXBkuiiV/8HzVJS
	t1PylrlwPmRyqU6rCm26X3S9yofklm1OdVFWcgE6vLXjGXvEIxEsbBXkSSGaZl655rgWeJ5jrp2
	u05wG0Yq5F+oERYYjLriOPQdUVmckfSctOhRLN+u7MZoFqrjGgzR8aWtZDBQ3pbzTFFW4RR2j7k
	/TQS1SBauLjzArsxliwSc1Hj5DLPGqclb+zkdeRO78jTVw2HX7gFBAD5HbKBAVibN/gp0C/oS/1
	UXD94LLodKKo/TWSppmARYQ+EQ8S+y3xHkFw9L0XUQOEVRKrI2njD02gn/5Xb8/TdqNqlOtz5UV
	dOVqmm2iWhpSJw+9yIjUYEGNCKIzcfcrzd/4eoobg7hPJezC+pYClniXHFhKNjWNQmDjhq0VjKY
	4cufREDgdvkviLiMPQ+yl8ebpSGuxdG3ftLTZld4MqaphNK1L67xvyyiTPAKZPHAB0S/eHj4tOj
	KlmSW1UpcrhcBLYYM4KrIlnuyy4KITJHMjBtn1sfWRhWUT+XZy2RxPQk1ZWyvvBcizOefsZQm0f
	tPu28mzGaHPxv26v2cJ2rZ3YjihMsN+jqazE=
X-Received: by 2002:a17:903:a90:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f58ccc28c5mr25020835ad.16.1797755888994;
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15718625ad.33.2026.12.20.00.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:08 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 09/11] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sun, 20 Dec 2026 08:38:00 +0000
Message-ID: <20261220083800.1-10-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ftgmac100_probe() initializes priv->tx_pause, priv->rx_pause, and
priv->aneg_pause to true, and ftgmac100_open() programs FCR flow
control before starting NC-SI and calling phy_start(). Commit
e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
attached a fixed PHY (ncsi_phy_status) with .pause = 0 and
.asym_pause = 0 without declaring MAC pause support. Because swphy
only sets LPA_PAUSE_CAP when state->pause is 1, the fixed PHY state
machine immediately resolved phydev->pause = 0 in
ftgmac100_adjust_link(), disabling flow control and triggering a
spurious full MAC reset during NC-SI startup.

Set .pause = 1 in ncsi_phy_status (keeping .asym_pause = 0) and call
phy_support_asym_pause() on the NC-SI fixed PHY to declare the MAC's
pause capability (matching ftgmac100_mii_probe() and
ftgmac100_probe_dt()). Fixed-link fake autoneg still resolves
symmetric pause (phydev->pause = 1, phydev->asym_pause = 0) matching
the driver defaults without a spurious reset, while asymmetric pause
can be forced directly in FCR via ethtool -A.

Fixes: e24a6c874601 ("net: ftgmac100: Get link speed and duplex for NC-SI")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/ftgmac100.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index 41b6a5e5e4dc6..565bda9328146 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -68,7 +68,7 @@ static struct fixed_phy_status ncsi_phy_status = {
 	.link = 1,
 	.speed = SPEED_100,
 	.duplex = DUPLEX_FULL,
-	.pause = 0,
+	.pause = 1,
 	.asym_pause = 0
 };
 
@@ -1887,6 +1887,8 @@ static int ftgmac100_probe_ncsi(struct net_device *netdev,
 		goto err_register_phy;
 	}
 
+	phy_support_asym_pause(phydev);
+
 	return 0;
 err_register_phy:
 	fixed_phy_unregister(phydev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

