Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007758;
	b=xPzFPPin7HsBWnS7ouu4acco4H1yL4p5VXb+TZsfUjDk3KGG/f48r0XgfNybEfzcuDdp
	 3D8FieWrIOy4+8UkOAXR57vj2KH564+9eBwabLbw+2vn6EEGwEPOVhf/2TSvR+oFXLJZ5
	 zE/POXQKQZzsf+0fyxL9yRJqi1FC+dR+tz0bvZCZ7mh3BCO5CRNoYcn2kM+N7gQXi9hnv
	 SLvFsKa0f3V8FYrbSLJ27pc5FJlX2oReIrUnZOU56YQSiiRY+dzydAsCxyVfpU1l7ItIq
	 PCz6bG4rEz0iY/NsFXD3uFohcgSYFAG0fBaQv57+tQg0VUbGrdudiuepZkn2WoMauFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
	b=bS/8suJS7cGvOWB4E1P1qWNgiVvdji0g/LO2aX67PO29D9avMu6K4cUB2gdddJyn23Cs
	 JMVEGAjjIHWs4BpdJZVEBoOGa0Qyl4cM/ZEQqEUcyhhPpxHBbKjS/Ff8zVpFDcgsLPFHF
	 kJxpXjF0uKnSFPcPKuoOHOrKzskatX1QMnwOvX82geKQbhevzLQTCSveg09QEJHJvfiWa
	 fa/81cprQs9U0LpvSyGUlq2s8u3lKOGAhal4iIAYhDzHRiO6X9IbTPXdzZSI3gligRrDp
	 MvqLTkFSAkc6xPT/3fsHaBo8sMIQZJr1KqRZ91l6Yce6kI0AWIP+yfN9qMsurZwXOXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2qd1yrn;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF6C606A6AB
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DF6C606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2qd1yrn
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70bf1671c21so523070eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007757; x=1797612557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
        b=t2qd1yrnMLFjqr5HVljjOIKwJYAQwcPzrf6eWMAZat7Z3yRgOXipPata9oj1K2jC/w
         G4mjeo9kJcFyI5fllaVcdOFpO5PjB8z7tSFi/vMKZZ//mgmvkGcP+RXL/fZHkxhMJICw
         1pFyHA1ZN/3wMwU/nr7Cs5sHYihzDjF7M3ftp2arK6WSMX9bvYL5Vx+qqAYK2JgHbcWd
         kEw63Z5MNNl3KQSN8cpCEH1/Kxs2GMuMVetXm4s9ASiyhlAw8I+L4Bd43B2iesgtfwTh
         6Tn4ZH7XAGdX9dNVWGHOCLPq1DCShKLjgaAy79+gq9zqaNEDYrdyASDRtLJdAGeXqUi2
         nQbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007757; x=1797612557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnvZAGJNwZ7WLGv03CaRnJFkU+fkxJX2w+/YfP7KDvY=;
        b=jWEAk77x4Eqt7GrAFxXOElVyDyUNqmsrMHq0Bo9whKngvlBLlEL/kEkOaBCPmTQGH7
         6sIQktn46AxplLTSWT8JgPg+w4DeJoJqUMqsF4zthJjXc2ak8rUoxDI9Hv6PaGTHPoGH
         7ATF1wx0QhTynjO+boX5z/4fv79eQ+MqEoA9BT9TwTainUGX5dK7YSoftpcs7BTSy6kc
         JvKNcb8yqoNbHT7JI9v0yVjJFOp38uqphH0GLHGML00Ub4cNMMjpMF6K9GXbJNd+k8m6
         4MgCIdtbAr/S0iT9n8er+6kaVbO1tJbyDtBR/SDSWi/Yttow3boy/Lt8m7QWrBZo861B
         Jveg==
X-Forwarded-Encrypted: i=1; AL+hErErErCpLekKRruuxvF19xlF0zhIdlzay78Ia4RC4+MTZ8GVfM7JZ4XUSUMwYhEispXc83uswNf4esT7WGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SJ1512dOeT5sgnwGrTDpLJPGklTqBCXjPGcygyfHN4dsob3RR
	3EYa0orDf5xCfK80SLtFJO3b5ZKiQq7jYaxwfrIpZjLO55AaltkvcMFf
X-Gm-Gg: AZFdTZfsq8E9EWhaVn2YqywjhZWKgJy16qp0PaYDrn+lF1N3543zwk+O4zRPpuEK1XQ
	xbS3hKFJtKo+TQ63SWYcG7o0WqDFWwxTi+r/QWLITAriDX0/mXgYVmc92uFNpR0lEZiu5kTly1t
	+YT/GtrJbow1IkPvpWQhawKCNs3zvsTi0NT8Y65iqLA3A7+/hywoBQ3FmuG5Di3Qn50EvZXzfN/
	BXv1QS0CsvhINjGK5tWmKjO9M86P8fPDoCZIcjKmFh/ZwuVcaEbvYAdub8/fWKNwD5mtrPx7PLW
	WWHMHnUGrQcmIbEd4deb64LTiQ2D0eIj09/Hs80jP8cHLHLpD/MlJi2/YhqePwDsUSYxO69C74j
	VmnLHcUXfQ8UAWpxeDwPDvN4KBsFR5u37GfaokvfivOPIAiBeRtYxndF+8o2kevkXkKG8omhCx7
	Q5T5x6MC/B82BqJDo8tivyVIvHUVD269PpYvzUREvJlQ+j/mmNmpbVCt3ru/G5p9igHHtOR58j8
	LiXHuC+SpemcopguW0vYrnvnwOUTrS9f/Bh+dWJIUpYHXGOFa2z33mLFek1AsjAfKRW3P8XbMZH
	Tl+aomyFeGaDQ5TeM8wMutPGEiai3kMAnRYY2B4PGMS+10+NmDrdebqHBVbKqfdPN+safwb+p5K
	iicsZemoH39pgo4Yhp9In5x9pxzJ/k9ATbD6wVwVnk8l4zTkBX6k0EcsM3Ei6zGMGVlWcJ9betR
	WxKmEE8+nonnkeQXwdbZok2WvBjctxPrAddteokyaNYtj9s1EQF3QUguIIr9wPkFRVr/Zy64mZz
	kw=
X-Received: by 2002:a05:6820:2214:b0:6f5:4c5c:7a72 with SMTP id 006d021491bc7-71c4cecfd58mr2412883eaf.35.1797007757272;
        Fri, 11 Dec 2026 08:49:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507906eesm2331352eaf.7.2026.12.11.08.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 17:17:56 -0700
Subject: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A PHY can count a frame with a bad FCS in its receive frame, byte and
error counters. In particular, a frame error count does not tell us how
many bytes were in the damaged frames. Describing both rx_packets and
rx_bytes as successful traffic implies a guarantee that these hardware
counters cannot provide directly.

Document that RxFrames and RxOctets may include errored traffic and that
RxErrors can overlap RxFrames. This also covers PHYs that count only
successful frames, without changing the values their drivers report.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/networking/ethtool-netlink.rst | 5 +++++
 include/linux/ethtool.h                      | 6 +++---
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index 8659761ebc69..b07b03610dbb 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1668,6 +1668,11 @@ the ``ETHTOOL_A_STATS_GROUPS`` bitset. Currently defined values are:
  ETHTOOL_STATS_PHY      phydev   Additional PHY statistics, not defined by IEEE
  ====================== ======== ===============================================
 
+In the ``phydev`` group, ``RxFrames`` and ``RxOctets`` count frames and bytes
+received by the PHY. Depending on the hardware, these counters may include
+frames that the PHY counts in ``RxErrors`` and the bytes in those frames.
+Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.
+
 Each group should have a corresponding ``ETHTOOL_A_STATS_GRP`` in the reply.
 ``ETHTOOL_A_STATS_GRP_ID`` identifies which group's statistics nest contains.
 ``ETHTOOL_A_STATS_GRP_SS_ID`` identifies the string set ID for the names of
diff --git a/include/linux/ethtool.h b/include/linux/ethtool.h
index c3a41fbd5426..746ed3a8b4b7 100644
--- a/include/linux/ethtool.h
+++ b/include/linux/ethtool.h
@@ -480,9 +480,9 @@ struct ethtool_eth_phy_stats {
 
 /**
  * struct ethtool_phy_stats - PHY-level statistics counters
- * @rx_packets: Total successfully received frames
- * @rx_bytes: Total successfully received bytes
- * @rx_errors: Total received frames with errors (e.g., CRC errors)
+ * @rx_packets: Frames received by the PHY, which may include errored frames
+ * @rx_bytes: Bytes received by the PHY, which may include bytes in errored frames
+ * @rx_errors: Frames the PHY counted as errored (e.g., due to a CRC error)
  * @tx_packets: Total successfully transmitted frames
  * @tx_bytes: Total successfully transmitted bytes
  * @tx_errors: Total transmitted frames with errors

-- 
2.53.0

