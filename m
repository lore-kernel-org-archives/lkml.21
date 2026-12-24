Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139434;
	b=rlVlg5UEx476OI06plbG7mxe0kJfEzSjgc3xX2ct3SWiXZleTIlWE3Iil/jrRcP+7Lzz
	 YJe5zB8qDmkUeF+5m3XKkILbC4NpUlUHVt2QeBaRUiBUixHEuhrTmVbpHMmxAjuqGlMF3
	 FnN77KXwpvhSvnEcz3fpHOg6yheQy2fdUPrXfUsKIKmjT1HnFF7kUu+KMaTBKNgexN0/8
	 9HtmCk5Xza+ysjyY1xxwzjoIoB1TuyovzXmWXljqO1A8mi6IL1mjbD5yY1XlsLLubHox3
	 +2VSg8e1WZ7Ct52AseaG4xbz9ffDlkRJ+m25hCFeiurkrztx4chfXuUXcIwlXaktYTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KjjM1l3QjJE8WFZ//Hi11TWCGA+kn3BVZhm9IRJAmkU=;
	b=T/kM0YB/CvacBetB9evXjEJM/k0jKjIBXqmZqyG+GWP0Wk+xClxImot64d7PH3srRvlS
	 pUwNpnnm6LPlvVzY3GmA1n4+K77K0kzCSyrkA67tWPeAShrD2rIJy2ifuhrg+JSUsEifa
	 DKYHKSDoEd2lxioSu7RrYStYR/gil8LZEWJtE7CYCignRsEtXzHWCpuftsfnEY6/oVpFJ
	 vnYHXOVRmIXqzvELaxmo1vMXiaNVCj3mvWzRoMNDdBI/xruz6j9Xl8TMLWhL2f9+8qOvz
	 fDULFTTXwO+pHcjV6sOfEpV9glhn8dTPqWqDqKoj0t/zyJhUSXp+eWsp7bcgCU1ma2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ui/bQJrb";
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8CF606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ui/bQJrb
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so812743eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139433; x=1798744233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjjM1l3QjJE8WFZ//Hi11TWCGA+kn3BVZhm9IRJAmkU=;
        b=Ui/bQJrbf6qeguqVB+gyZrewkSSbLzLygvAmd97Vf9WKlEkzcEqe2dMbZHfoLabnK/
         XGCcoRXRN29X5maLzYPkQr9eI0NzpqdRHZqClW9qOu1PaZtYgk8kQorgrSAl0PLu5KU9
         g5OrUycsfwYQlqshPIeFcXvqZN6oK62qEZuyU7Pk1c6bSgmIf7fq+2EBugCfTTyk4COq
         4JQEihwEQwq6csRg1h8xw7StKT0SrKtFrstAHOoWa0NqQYaD4yLA7c70YZwVjJ4dXG1X
         udOgMX6M/EXBcyUq6JQGzAA1RW7vFbytiQ9dsiXW7Wzf+SFpQ4rNIZLVhkoBjbfiO1ZJ
         0iIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139433; x=1798744233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjjM1l3QjJE8WFZ//Hi11TWCGA+kn3BVZhm9IRJAmkU=;
        b=FYImend3y1u4lmW+ylaf0HUxf8iVEvY1CYioeVXEOuoPqkMhBI1+7qNtMEppDSv7uk
         Nq3++TD06JepWVxS/dIc7Cc4/YXt6v9yfSAFtCBLvSEVriqQbjxzdUjG14lBdahH2LwN
         ct32x8ETgEMLzNvMmEwqnJ4ElbZHA31q4tIVpDvLIQecnj3j9UfLyxJ++mSIZ3K6rkMU
         xJWY7up7BvYdUTx66ex10uUsSJv6YpZ5godypmkEOfr9LzfdY40w4ehj/UYTqfvFiZRR
         0EYPrPwjZ62URlsPRa3Y1MKqOSrt79oUtnAoeVNASo6IWH21JUAwMA9InGhNNO6Mq6cY
         1CIQ==
X-Forwarded-Encrypted: i=1; AL+hErHIghmglG9xU9YwB6P3OGjhepl/V6SAQyJMHuNwsk1/zXdNSvG4oR5KBlxpA7X/VY5PR0EOPuifgmDpnxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsCOuD8ynBnakxZR11j8R5QwJQEGe+tirK4ORm6D5U2htnpJdg
	r1Vz8Y1UjqP00r906Otwp4LwbB0KRmj1j7XV6K08HMZFYim7tR1NfDV/
X-Gm-Gg: AZFdTZd/9AMNVct5/+WkR5+2XOnmo3qeGPN/PVPvTgSSNpXj6t7ZzaJZzSqUIt97ZGU
	CeLwkk9fCaYqh8BS2zHurF1ke/6qs1MWvk2peTTozHl+uRzuwzx3yusDRZBxEJ+o5h9UQodAMTU
	uCVZSV1W/42CYChJNt7tBy0cVDldCDHtp1JovUWEuPLZJ35KhgTRSRnxUuQO9dhU/Rd1ah+GBQo
	BWfrgADAImbfUta15GCfAh1MdSgd4tUBcyiVUN2zMh+SitEHHlRphEwnUiA5ce2flmg3PfQSPLn
	KbjLIcE5cV6fEkqrH/F/hcVEPH33VsAunGANY+utTUdvYI1/EcL4rIAYLESkDXSQdm70el1Yzgw
	dhev5Iv+cqsnEU5fS6iKi+CDuoGCeFXHS4XsbK6/pBZamf3942ifrW3jCw4RQFV3etL4IfNOzie
	h6DHQljSS1N2WjRZxxmm6c72rXLijv+Zkp+xsNlnJTaQJBrxHNozqvuhykSBIF3hFpPSohpm4UN
	PxlYcdurq0GN8ju4+p3MjcHWMwVn2W1PIOFIrhgyz1P0rx30NpL/9UpIk5+Y3efsRB+tocs8Hi7
	y/8N7WjlHJGMcDZ/2KqrLoqLUsQXWqInt1G5ergSbfvBMgRE39XIkwX3SAtAKxVCodJHza3fS/M
	dU9myJlg/rkzZ8ivDkG3LGK9Y+uM=
X-Received: by 2002:a05:6820:c85:b0:737:9be3:ddc8 with SMTP id 006d021491bc7-73ac4002d18mr7574103eaf.24.1798139433271;
        Thu, 24 Dec 2026 11:10:33 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-73788b39dd2sm9362447eaf.11.2026.12.24.11.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:10:32 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: return -ENOMEM when the PHY array allocation fails
Date: Thu, 24 Dec 2026 13:09:11 -0600
Message-ID: <20261224190911.678592-1-hmjm081106@gmail.com>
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

leapraid_internal_exp_add() returns -EPERM when allocating the
expander PHY array fails. Return -ENOMEM instead, which is the error
for a failed allocation.

Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 573bccf1a4ce..fa82320b2fed 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -3766,7 +3766,7 @@ static int leapraid_internal_exp_add(struct leapraid_adapter *adapter,
 		dev_err(&adapter->pdev->dev,
 			"%s: Failed to alloc expander phy array, count=%u\n",
 			__func__, topo_node_exp->phys_num);
-		rc = -EPERM;
+		rc = -ENOMEM;
 		goto out_fail;
 	}
 
-- 
2.56.1

