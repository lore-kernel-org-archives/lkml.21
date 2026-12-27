Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359060;
	b=a1zfitouz5zvp4G3GDumgyYGpiY1nDtXfqmUPLEuP2GH3rZnVP/yTV3QXgQsNWqfDRyT
	 0TGIIuZRMqBFbYaJ64fGc/1ITxjuf7Q2o9G73MQ80CFuiF9tkYJhImjmS+uEI89WzLMg/
	 ODFNegs7EzCUymfOMA7pBH2Ks5fusddICMsi2k3qhWj8StfRR564IXlVQ5sqvDH73ufek
	 M2KrXSjH9ZcrWh3Zv1PAb0+OaCLcmV+jQGtWnjbJYukXOIbSrhwU6YLS1/jvj66LaTHnq
	 mZ2EKJ8ZHsQ6DNXRqg3onqMvGH38AQMev/hzQlOFeHZOturZOydTGrAeGnJ7fdmF9xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	b=Qf6+Szl++VEa+O2y+SLmKTVg4HAORe9/+GLkZoSDKsjtxcO2OnJfsKTRr6XVhRxzRnVq
	 q1O7Q3dD5yBg7ufJKdysL1mSwsh7zHRBtq/whffed5MnLdTdVNYbtvXCliVHkJINnneHP
	 mYcMwxZJiXVaCy8AydOC8CQeRViZvSd/6tT14P/a3dwROi+1WcWlnwhQs361YCyj99q7e
	 dR+TpAj5YyEMGR4OOCXg0bIf87ULBrlp06/oJnXfKLuvEbZ6IaWdrYnWx3xYlAkCMFgBo
	 NnfMwi2ci0wcVle5XnYXJx1jcK7ZwxnvHCjV50Uk7aq0igBGXW8sMo3spI/8n6vMh2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzGPAYl5;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC07606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzGPAYl5
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2964241b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359060; x=1798963860; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=lzGPAYl5i58d6kEj0VdQh9juGVcEh2l+S53Zwh0AECfJr11FfzG1IUdFpHZwrKORls
         hk/LYZaNDSHL38vgja2Gw6EPdmDXjWmGA9UXNBxnsOWJCABa38uIOcYVmQ406me9iBP3
         G0rVdvmv01DAjk7Vd67nEw1CTOnWmBSgkqD9oKaoYi1/IyWw4Go+ny7e9OgXD0/TeNQN
         VUQA7Vz/QLm+2vNEEBGXrSsetJiLFpsEnSnKoMwbygHUVOtjceaJJuphrPvkGO4CmljZ
         S3uPLJxXUJaanblbTXrKzyDswIiAokcHU/tVGSiptM5JixJHm320idY5rEalkkwYTC0r
         eFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359060; x=1798963860;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=s0qstLD1COxNywF5qTSTFd8czCImdX2YuRItyYuCdsS3YaZkVBtoo/K9WJWqFPmOhF
         hNUrqZxaP9cvDh6IqJle77NWjyIs52AOB0KFAqndDT+mncftJQntGDnCEkz3/6AzUPex
         bMl6Qog9PwBQpeolfckCnVdG4sR+K6Y9uRzWb/7SuYO979t2timra4ZlmhEu3gCUe7Tj
         PTIYucPBV+qs8B8vw5tq+HbK33cy7hcXW4SFccft/jFLD/gU+MZ2YoWpqyPGi+jfYWwz
         ODdO3V7UvrgdU7MOveGs4QQ8RR9N4n/t1cj05yqtqzR5fiXJiocKlMEGLeUGqWTlflhS
         lksw==
X-Forwarded-Encrypted: i=1; AL+hErG9Immhpqr/eN7azLSXxbgiUEAmXt8NboutyqHCpdwXGxjp2U83uKQHwqbyh11HBkqTSDaWnmMpUTHuPKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkXciXGfhy+OMbUvv3pIv5KBWCUHAE4mBMaHK8qK/l9t/no+j2
	Yb7D/b2JFf/wedJdi9jJ0XLlFPSCrA1n2JPARo28YJYHwe+udKbTj+cI
X-Gm-Gg: AZFdTZdOqqNXlY2gZm2FIU+VDywn6j7qvUwFk3S0VhUo3SEIkm+dZX21NbAf4Xxu2t4
	UNe0wSMrC8EOTle1sIYx+0TE5S/JNi8j5hFp6fT+pStAWuqkislzGH3dR96pR7jXT+je7buElya
	FyR1hYjfQDNyeNLkzxCOs0hJccvgbdkehHShxd1IxZ0KxrLyYBoRYUyd2xsjNrVyzYBQhSD+P/V
	+g9WuCaWziWwGuPgdUc1mdM7xcmDBJd9u4jEafYFFZuf4L8itankWaBJNtN8aOLV4kZitW2MiQq
	uVGD4exUdbTOnbQuMPXDKCvgju5OAeMi+nbrx+rTgeCkgScE5R39K3yvjYmY94AFRWxMhAaeNsP
	Q89AuwM1sEj6VFkbSLupBOXEv7Bpa0kVTtC1rAumfNqCppL45vN6lwbOOcp7b8P8CyyDXSWks/V
	MuonQ2BIO7UtAJTFZupIoL0PXqAuebFEnF4vrgkKWfSiNtry6OJnlPcZSDL7/IDlIT/0moaF3dN
	7AjqaJWDAuyrPl3uGO8iw4ToVhb5oe3rpfH3HKbm0fHuqdFiKvhBAhgsh/xXn+rmRzJw4cEGzLu
	lXi1TvBG6gYEMF7qkyukqu8NgLHMJuBWKanEsGuXF0CFdY5JrJrU7ZeoMEvUB2cAPNtkB2KwjZk
	CKH0zmw0=
X-Received: by 2002:a05:6a00:2e07:b0:8e9:6a4f:6974 with SMTP id d2e1a72fcca58-8f274dcae96mr12749031b3a.20.1798359059624;
        Sun, 27 Dec 2026 00:10:59 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm17752242b3a.31.2026.12.27.00.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:10:59 -0800 (PST)
Subject: [PATCH net v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:10:52 +0000
Message-ID: <179835905255.1311005.16515500901737978747@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
port that supports 5000baseT_Full but not 2500baseT_Full gets
I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
not supported' and returns -EOPNOTSUPP. Conversely, a port that only
supports 2500baseT would wrongly pass the 5G check.

Check for 5000baseT_Full in the 5G row.

Fixes: 7f72d923149c ("i40e: Add support for ethtool -s <interface> speed <speed in Mb>")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - No code change. Resend targeting net instead of iwl-net, as requested
      by Tony Nguyen, and collect the Reviewed-by tag.
    - v1: https://lore.kernel.org/r/179682517631.1752025.8370989447810280025@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code.
    It has not been reproduced at runtime. Compile-tested only (x86_64
    allmodconfig); not tested on real hardware.

 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6a992df06fa1..5a4d3dea3f2c 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -1185,7 +1185,7 @@ i40e_speed_to_link_speed(__u32 speed, const struct ethtool_link_ksettings *ks)
 		{SPEED_20000, I40E_LINK_SPEED_20GB,
 		 {I40E_LBIT(20000baseKR2)} },
 		{SPEED_2500, I40E_LINK_SPEED_2_5GB, {I40E_LBIT(2500baseT)} },
-		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(2500baseT)} }
+		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(5000baseT)} }
 #undef I40E_LBIT
 };
 
-- 
2.43.0

