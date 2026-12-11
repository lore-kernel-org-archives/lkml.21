Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964861;
	b=3PI5lQGhkTyTGxOpSj0ySjQD1runaEiZGjdEnKsXbRTYG/G7GAM/Uaj0X0OOmxLRYOiU
	 EbfoDihXIyai1X9uG1nVT/pp4uLBdMJIkWwDsc9e8J4bdYutwk0zJB8zUM5SpGbkFPEhC
	 nixVS8wUTSOq5iSmChGuInOcnN43lCKdWZpFifzh51P0RdNRYAv8S0pVqJ7Qnfb1zdAMu
	 pbzEcqCFE5GBXK01r9fDan4BqHYicqD+G4cft3/sPqqpAq4luhE9A6OiLuiTK4qZyKKsy
	 TD9Kk36VmbXJ2INF1b0pX74dItpxgg7UqML9TgdzaQ7BUpqM1gD9Bjuf2uxApImButw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
	b=EFWbULns1HjmlMgkrjMq2D0TojlRb/XLaO79QS2R1S/thekREUe9RZ6Er94ZFn4Huo54
	 l7bYEkwzEGOvdMZmiVIKHrdwqq1DwaCD6ItBubKPZ2qTFxT8WuIFf2jdnMa+ci6yDtbrZ
	 E3ueinXXo90fL94fnPDG2E/VwUwIs3MEWzPuOexEgdL/TC0e5jMH4dy86VGwMNth49Qis
	 aL3uAWApcDiBo6rfk8+5Yt4IGYrgkPwOtsKAOzm/+EnQs6iRH+MC9Ng2ljnWRnWacjrWv
	 poHhtSETxXYoDN32oZ0fdclU1dm3V5O5FjSTbAKCkt49dJNoWEQgQfqd7XBeAP3PZKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0X5bFxp;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3A8606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0X5bFxp
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso107361a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964860; x=1797569660; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
        b=c0X5bFxpOz0qdmJRuYzOFU0Kt80pcRaZPBMS+3uVFaoCx2bhTlJNp1m/mpK/z8nsyO
         tFTYgQv2KPXKfphF182REf0PhKuUfMF+80rp1WpLtUazEJUVcWpBZrkPEEBRyCEKJrr7
         kR2XMsW2rrLjOH20EY2Omv1PeIKYSswF4+eMisI587ufBUwkZQ0T7N/E1aVhYKstkh/e
         wHQzIyd7fr2UcNf2t3Yf4NggakQfizgJQuXyS+rgtJKofWS2FFrOZkK+2LQtNEcbSFsQ
         3En8jg7oKS/PzmERR3XlCxQuecUFPcHrRCY0UPWqk0inL9jzUbMTzV1ce/RKfdSEI44G
         b1iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964860; x=1797569660;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TJQL5IFnAjyJfYH4ATBFubHbwDxI2jmm8Gm3H+XsjOw=;
        b=eq0otDgpzviIjQ9pYJtVNyZgly/iIZK8fZu0EmyAAIyaPFd1nxpBcU8FLWToKimfeq
         y0XJ9ImzgK1BqJdElVCo8LGdTNUNPp8BTd4u8AqGBN/XmbJHEzkJyNLXXeoCetgQTaAc
         i4bNBOytgs8lxDImWCPJ54xa3oQsfi2JpzWi6ZYOufUm8hN3vzmYcYdkNWZi+YzbjchI
         wKg5YOebKYjX6gAJKgnElkKEWukw7986T/p8BYAxASRCtw6RDlIEEabph8gzpO3vB9T7
         DCrWwZSZdVMN6BBC0l+Pb1zsfyW4E1RvYQ4ImfW7wFMSW9FGdgqc13T4LTtIt04AfTnm
         iLdw==
X-Forwarded-Encrypted: i=1; AL+hErEfBPcf7C6Kf2Vj5B+isRGyG8i33cJkGYW1nt3qlLZbleVb/6ckJljeWJp4K/RVgVnR1s9evWo+IVDzwj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9uGGJAVPJY6WfYf3oguKGKXhOGC2NmCsbNek/4PexVR6/lbHY
	1yTsx58OuWy+ua+dh5b8AfokMO+YaBK8OLujf7qlpgIi08iwtPnZfW9h
X-Gm-Gg: AZFdTZf5tt/0RsgLd6icCOhHX8FDgiUdv6RRODmPzg741C/cLCXrn2iYIXPL1fGdhk+
	SGrjWDrf3mmFqJhwARKXrVXcQ7InbP5QSAv7E/7AOEuxkZSxyTdmbultgmebPiCgzoiZOIS9mt7
	W1A1W4Cz7av+cnNuyni/D9gnlwmlDrAMOqUGgIZAZXpi7/nB+RZyBmaSX4BDK1x/hF00xCAm7R9
	GeNTPQF1bP/k+XZkOWx4uQ/z5rz/5H5e7dT/bk2nQDeHMBCGiho0R/foZl9OxVK2YKGN3ajaUGB
	mqTgyLWK5LwtFBlLeDQYMASQMvPmoEomURFLaqCfVuE4PPaN1Vzw9t9Gnc7iUJwOGWhyhdvW5ef
	AG2BdcTX1IsqfNR2iiPGa0ayUvpb5xeKPDpScUCRyu7d4HVtHObIK1G0bcGxj4G9p93BzNNzT4G
	H0qq/EFE8eyf6Ix2gejadv5QbG1DTVblQYVimSA0vpEJsuovxJ4LrA70KmSABu9IOt7ndFr5HaF
	+MQ8W/RmNcOuiizuHIUpjVmJ6Z4F3imRD8XdZ/9f875MbLSLQgJkCuVZG9WY4cLxnNNHRb50s6c
	mLe2HEHno7I0S46uVssDsSI+7sshzF3+53RYXSwN
X-Received: by 2002:a17:90b:584b:b0:3b7:e593:8b10 with SMTP id 98e67ed59e1d1-3b8ba6ccd33mr1056340a91.9.1796964859914;
        Thu, 10 Dec 2026 20:54:19 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf3440b4sm1317727a91.2.2026.12.10.20.54.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:54:19 -0800 (PST)
Subject: [PATCH iwl-net v2] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 04:54:13 +0000
Message-ID: <179696485370.2234001.6506571797373415653@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

i40e_get_media_type() maps PHY types to a media type but has no case for
I40E_PHY_TYPE_1000BASE_T_OPTICAL, so it falls to the default and returns
I40E_MEDIA_TYPE_UNKNOWN. When the link is up, i40e_get_settings_link_up()
reports this PHY type as 1000baseT_Full, but with an unknown media type
the port is reported as PORT_OTHER without the TP mode, and
i40e_set_link_ksettings() refuses changes with -EOPNOTSUPP while the
link is up.

Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
report I40E_MEDIA_TYPE_BASET, which matches the link-up reporting added
by the commit below.

Fixes: 48becae60f7e ("i40e: Recognize 1000Base_T_Optical phy type when link is up")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Fixes: point to 48becae60f7e, which added the link-up handling of this
      PHY type; be405eb0e47f predates the PHY type (Sashiko review).
    - Commit message: only the link-up path reports this PHY type as
      1000baseT; the PHY capability path lists it under 1000baseX_Full
      (Sashiko review). No code change.
    - v1: https://lore.kernel.org/r/179682504540.1751088.2207882516178221625@gmail.com
    
    Similar fixes:
    - 48becae60f7e i40e: Recognize 1000Base_T_Optical phy type when link is
      up (added the ethtool half for this PHY type; the media type half was
      missed)
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/i40e/i40e_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_common.c b/drivers/net/ethernet/intel/i40e/i40e_common.c
index 026b35e5a000..4182f1ece870 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_common.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_common.c
@@ -592,6 +592,7 @@ static enum i40e_media_type i40e_get_media_type(struct i40e_hw *hw)
 		break;
 	case I40E_PHY_TYPE_100BASE_TX:
 	case I40E_PHY_TYPE_1000BASE_T:
+	case I40E_PHY_TYPE_1000BASE_T_OPTICAL:
 	case I40E_PHY_TYPE_2_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_5GBASE_T_LINK_STATUS:
 	case I40E_PHY_TYPE_10GBASE_T:
-- 
2.43.0

