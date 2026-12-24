Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126228;
	b=iAhByqSK6/BOvwGSqp74UHHsNirVHJ4jc3CwhUp0Fl0mX4pmoghyngIE7PvYBL3WYBph
	 6i2tOHPHj5f+IeGOahOqGjUWo9HAiOFmlEL2a9BmptVkSWmM4SnmmjQ9/9i5lz8p/kRfd
	 ERZAOPi2ENzPOmZBSJiU+r+gcGiIvKiUNLvWu6DJOqLdGDQWKadrfDhiFuEMqBlhxryna
	 bBgU3aq7gfea86njF4Dons91i9LSeHt03YQtfK/J1+w5//M/9rb64swBm2BIlbnTq8EbN
	 fq125QUXcj1miK6Hc8J3Q43ESU1ECXTu/pBnIbShsyeWUin0sUdVRM7RjLeOGvO712g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+AmWG/nkJFQMqRXVErHf51xQZ//REbWJtUlaDXWUFdk=;
	b=zszM4MDELIlacVf+fEK9wS2rE4x0Ut1Dfz2/yBE2Va1lRP4aoyfANajeaRApWMVc5bET
	 ohOJBrdVwdhnuWpo2C40RdARsOhDYuHfqIBegkiiyQ2+1n/FMILiXzMqkxE+vhVaNAUCy
	 G1i6FoJUrXquDfnm9G0LwNR+LTFT8u2ea5IFL0CLYWJDpCKmx93W4uCUvshvu3nniXWx8
	 DRPfcxUcIWc+Rdu/Q/zkrHrWAnC10ftWVFTP5eydz0yCDG1hqyRGyFi6RZXuhxCrReBOV
	 H557+g13OGvXGT8AQ+0iTVp7h2DR6tBr4h4chmCJoQj27VDr39YgW4U0DU2eZml+a/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XT4Lt/uG";
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCA3606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XT4Lt/uG
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71cb9ffaa52so310734eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126226; x=1798731026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+AmWG/nkJFQMqRXVErHf51xQZ//REbWJtUlaDXWUFdk=;
        b=XT4Lt/uG+K9B9A06KeqRT9I+oUyf9xOH81rjVAGTx/RiVix45EDohyCEPfcKbYxP79
         Vl5q4XM66GwuqlGr3lZfsHp3D3pmqr/mhIOHP2Dumsi1GsGK1gcRMTx1dRQzfdRSxdKY
         tpB7AP680Smuaygi2/WVQOR4sK0JiP6RIh/V5MD2loxnJxJKeK8RCcGKgycusO0wm8N8
         8kzXMjf6WW7iC9wb9gyCBoylM9sFx0pLmzwBhi293p/N95Ka8Js0+bHwgWwW2rpMoG6J
         fgJKvBdZhQ90gq+LLZGiGAKUqovrK+2BHAsZ7N/9Mh9lRufBb40obKNafJFkQtMtl6SL
         +rMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126226; x=1798731026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+AmWG/nkJFQMqRXVErHf51xQZ//REbWJtUlaDXWUFdk=;
        b=vqHPrjMOEdCvcpS2b4DoKb9xAY1am8LFB6h64iwFRTpaz/9GXbSoi2d7v02Sw4fGhT
         oPs60ZrWZNMd9h+3RA2KgN1bk/ABTBoAZ9Ia3SZjj8wkt2luPbG2uijlYClxmBMv9siD
         NK3i7UXz1gS2PwSaDW0SYTpk7kHYzQ+PrrdKznE6535+xgOaJEZKtfSeVH1yABYQnDso
         01uCjSUs9aCGo9h+kWtX1dv88DQbCuLNvt/xlL+03sQ+Bivqz3uChed/Dbw7Qt+c9KiL
         EC+CD44Upqk8VmqQl9WcwpUL/kfbt+zMS8USYI40NCLVP7H9PMglG1A/W60E+3qCg44/
         5vag==
X-Forwarded-Encrypted: i=1; AL+hErHThqwrumHnK5Q2mOVPqAuzwRDsloJlZROplKdr/4uyLPEy+3PLcTx9BGZr2iaxaHRmh4qHW3VfNlyNuww=@vger.kernel.org
X-Gm-Message-State: AB4q+uF63AUdVKAIJl6E1/AX/XdeGFhpJWxXRi6CUE5WW9iDpG5KnqFF
	jMOJzlB150n61Fa9PBe1BTicTk2WchkuKSeNsSBs6eQrdOjcJsEc3QxDbS6itmyisFTrUg==
X-Gm-Gg: AZFdTZdixpl/MZJjP9QyVwcI5p+oIxZD02NWScJga8WUi5WGb3YtS5JNhgDsAKuR8eV
	wkVCwuppRC2b8Ncn/0kUzy9vz4CtNpHXhqC2/HixG58P2eg6m0e/jCj8A9nQ5QiRQqtSS+rx/7a
	oBTUhAndozQuEx8fBrRGYXOnVFCYCu1/EzPYDy3+WdedRNp2bKkkYBxHvkQqJKv8HNWAifP9YMS
	+twz0vlHuGlakiCI8pYM+0UmpWKbKwrNIdSvl+NEsQia5h7v3ob5Yo8EE/ZjGpAL8M1KM+05ZmG
	B00yfyRfxj/YPjIvNGS2dQVwqL0S5SxT++nbcws5ICdM9CWt0yD+2/eyuXW9x3VKX9s03ev/HYl
	ShFFqQ1YqjENNbPVzQPJQfzDW02c+ReUX+8hTCnBi2/pPSC1M4vsUBubd7L6Q3tKEllMRI28TUT
	vt+WOdZJQEwUgctXLv07uOiAj2qYCXgExapI9ryMprK4CwB/V7A0tnuA5SjM3Fl9mezCezsF65I
	uVKASKr7czdczi9Rj5gNFxvRWyKiVZAyMoR4v/T1jsGGwlwZtTxvHPCzd04FJyxFF3BzUc1je8o
	OxPYJJvG0AJ/Vne95Xn2rbVoHjm9o3iBc1rC3tOF0yKVLSo4JX7J4epKVDHnVqbUX99V6CN03Rd
	KZwHbe/I=
X-Received: by 2002:a05:6820:a0a:b0:724:986:6018 with SMTP id 006d021491bc7-73ac7113c06mr6976841eaf.58.1798126225819;
        Thu, 24 Dec 2026 07:30:25 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm12482817eaf.7.2026.12.24.07.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:30:25 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: don't warn on a task management request from user space
Date: Thu, 24 Dec 2026 09:29:47 -0600
Message-ID: <20261224152947.580581-1-hmjm081106@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The func field of the request is copied from user space by the ioctl
handler, so WARN_ON() here can be triggered by any caller that is able
to open the device. A WARN_ON() is meant for kernel bugs, not for bad
input, and it panics the machine when panic_on_warn is set.

Drop the WARN_ON() and keep rejecting the request with -EINVAL.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_app.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_app.c b/drivers/scsi/leapraid/leapraid_app.c
index 84eef50947ae..1885e0cf0813 100644
--- a/drivers/scsi/leapraid/leapraid_app.c
+++ b/drivers/scsi/leapraid/leapraid_app.c
@@ -365,7 +365,7 @@ static int leapraid_ctl_do_command(struct leapraid_adapter *adapter,
 		}
 	}
 
-	if (WARN_ON(ctl_sp_mpi_req->func == LEAPRAID_FUNC_SCSI_TMF)) {
+	if (ctl_sp_mpi_req->func == LEAPRAID_FUNC_SCSI_TMF) {
 		rc = -EINVAL;
 		goto out_cleanup;
 	}
-- 
2.56.1

