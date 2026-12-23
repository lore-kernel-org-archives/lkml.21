Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009057;
	b=jPMO7Z3l6Y3cW1/JUze+OfFPuu+5SIeKrer+2vfz+e35XOhk6ZHNc7uqZVdJYDgxwzd7
	 ggP3lPoT8itkEW5k7rfZt13MgW+4v6jC/7lzeS0RzJuNmTAgdtDVTm+VwIADfs8ceebfr
	 jmOGPoW9Ict8PC6dLgMRtyoY4u0rqVf1wX/GE+bP8tH8KFn8mZPiOg4l8A2YQZ770BvbT
	 zQugFnUiVUhjFh+myLCm0DyE+cwubRPb4Mc3ARwV1dJu2VAXe2otbGnvD3unIGelUTpQi
	 9ypETqKlr0sL8n+YNOw4tlblpJgWmty8dH8Htwrf3/YweOtYlP5E4oHrF1X2a4z7kgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
	b=VYfujSI11jRS8R4nNz+TfvW2G+uM8NN+hUTCAiLzJSZMRgSHGYV3dHvA6R0LuXENTPOy
	 LXbULQ9O+etcukOJZmLpGs0SWSSGlNu8gezsT65I0dC06v/Lpxhd9ad0NAP56XQ0T9NEW
	 QRSoHPboK79ZvgT95ryudHCnkg0+3gTjzwTMjkGpJL4gRVzK37iCTg4PjaGVJxhhH8dzW
	 0e4CZ5SXNVmKw6yY1lBJ37sdftVj/inZu1/pbWCvgI+Va/0ybHeZ3LdAPpdn2kdSvMaZT
	 sV0mQ/AgB8yIVGhnWSw5i7j/v5ices+/2baPv+Puw3F7v3J8TD5znkTs6pIaGtGdjVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDXep6Dm;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB5C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDXep6Dm
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so807318a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798009056; x=1798613856; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=pDXep6DmbHKeNmZsi6/+GVouUQyfepbXAf8FjSY3avOd6YLO2omF4Nf/ak2n3DujUe
         M4gOGv7g5DQ2e9bW3ITDYKmpLY76sgYBsmAlP7gtpv3QgYZMccc/WERxCja6w3FfzM12
         nUMcDlSR6YyXPjguGejblMy8cmUtf0FEzHsPZnCYy8+maKRnVrywuwA8UQ/VQK29v1Qi
         FZXoVay+LX/Q4m2K+sBNhR4atfcpDvYppkLz9+Jy+3ZveQ9iNcRVdkTTMvQxQ+9rEI20
         TxcZsy8rctVO1DvXOw4mNxuY+ZQyzYnDibLC4loWVguG35Ah1oI/KMtBYEAXd6GAjo75
         8PXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009056; x=1798613856;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+NlfpUcqF8d/AQTyhjrhhNh3kyYC5W2kWPYN4ZGgc8=;
        b=dM4hVJLM9GCWKl6b0XycyLp4cntdCe5sZQAIElGCIASjIvHMhGtB11ynT3P7XZZeDF
         cgGLL8eDiixj5qM2m9scviY3xjdObQQzCUVXZriF5JI3mXCxe3ENvBJwrZnf6mJUUoau
         dCL68jbxBMDGP+B0yW7Qd86rH2ORHyzntwyoIQ4HJ4tQvt0+dVZY+vPmrZp36yWfxFdg
         aZyPezF72Z+LJbEPR2+IsMxHIgmFO+SwmiNIw8iWtK4CQ5f2nGWFKCpEzCmsejLj7jNP
         zwbn+xwV+uzl4bDo6P3eZO6f5drbRjKrgoSRf2K8/mO75nygB+z/R1MnglixoN2zvrxm
         a7/w==
X-Forwarded-Encrypted: i=1; AL+hErEKway+0b8+lnr1CpNquXFS+hNoamWigpZixMSoe7lsAWsOiDgOwZterfbzqL8Vyh2yR2Ntwpu79B3nXAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ5imReZiodkiBw4KGKc3oIJodtNSlYEuTadOdup4x0lW2/HGQ
	JMsaNTuGH0xIPxrR3RKhCdqe77pXQeKIsuvxeckfciaw3tQ9sq56prsz
X-Gm-Gg: AZFdTZevZdRBenurTBsdOPv6xyqnMZjm+Hn1qYqkMk4clLcBDxur5jScx7lJTg3F2bU
	7DVS2wOafcqLtGgEYFWeskVBYJrae6jS2aOiXAfhgnvVlKGRriO131/F+HiWzgtFiWwynDPbpdM
	Sv4GjHD7RJqwfZtThgl5sAc/RH+DHj1xKd9uyp+20az1Uj2idCYwrdsLeZQR5ifP6hD5YHUIPz2
	8sGmop6ScymtXqMcIEltwJwPEKsKz1aV5BpEWnpXU9KbbniHOdw14ulq6bTFy8rRzj7r546tHW4
	t6clSwrfMJ0mN5Hf4FvzV2qaKQMzhehXRolpPRE/YWJTm+lhnhHbZ7GxOWGzKb5pD06eNodL2AP
	qgq/Sr2jS2sqCDNJNycR+lJ148VARFZFSchHKyxhWAny/CKPW0ZN8B6SqlOXDyzMs0rz8TrhXuU
	rToB8nw63IU6XCVYf9grbb/Ab8VSpCqsUo4jTKVLt5lZ9tBRxmSHZq2U1S3MfWH9trIFok2pP9g
	JAceAi765yQi7vhfNbJMNT2DhN1Y54PnoqkvTKCyO7KN1s1AkfS5KO4d5s+Vyio1ENiUsTNNDAN
	qoAHzv4I505RpldFEyNFfBtSxBnkRYK8z4xvMPcWdS1+Lz526Ah+oIiEwwCSQQ==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr3966453a91.41.1798009056213;
        Tue, 22 Dec 2026 22:57:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm16978779a91.17.2026.12.22.22.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:57:35 -0800 (PST)
Subject: [PATCH net v2] i40e: use 5000baseT in the 5G entry of i40e_speed_lut
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 06:57:29 +0000
Message-ID: <179800904977.3077066.6525293371320369516@gmail.com>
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

