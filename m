Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825054;
	b=CNlFFter8GrFrfdIu55JPeSE7TpIP7ZcFnl17RD6crPPSZ2243kAIWnJwR22FH+yseNQ
	 o44wlhDMoXgD03V1pzmVs8F3adnEZekoDJLX2dEJDdKCl6XyV30afBY0BIA2RVBZR/hoD
	 +9k2NGU+y+/7BUJ+4kpPyoSq6rCFoip69Uo4HAf1SHHUiUljmAffIa80dVZZKkQ9yEaNU
	 vWXaTg4rscbEtbWWrnT/OPy4/+DaoCUsqNaWf04zQDzzwPYlWSye0Jvn6jh9yfMC9oh8x
	 dOBabImF19pn2yDpyUkTsvbP3277AsIOacSK69YhCbGEFL11JflxOU27MucaHcjK7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
	b=yCPx5LNcrRyierOlEr35WarUYCfzZnEq4NQ/pfVYl9HTgCjeZI+35ns8s+pUq++CWRuK
	 rGQoxfTk9Pu/PNGD2K3GRCQWErnVRI/9Nh9DHP5XkX1u20oSxq9LfuTmP9zk2PjCZyLpL
	 7ZbcFX9C5nhQ97/BOYq8AMW8N1npovA1PS3nsYMKyLDb0Ea+H0+I0iePl8IWL9CWvNFTv
	 bpf93ErFW51Kx+vzHIDmXh/HIQUBPIG2spv+GBvfCauazN+6JyWdZ0XyM+pAFJcPMRsLh
	 5ojU6ugbhFzE8T65zDgq2XJQcQ/tpoXs7/+ZkKqF47Q/yeexnYypWBY0xNce+4H8VbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whvEhhE5;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48210606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48210606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whvEhhE5
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso549565b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825054; x=1797429854; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
        b=whvEhhE5EejcA+Rj8OqRkMIeJB/+XVq+WhqmO9Y7I6r3uf1D3sLab/E4lXbIaDTBom
         LZ18IvziLPooOcPZOjs9VMFskVSVvb5Za9kaYAn9ciYCplce8TKavUzDD6+zYiHNjKlT
         rzH2pcbqpt+NIyChEuwwJ3lSeTapsc35dNFZ4knz4qO2hdhgTQvQaaF/SdkWEAxqiMhu
         4Puwbq3H5Knko4UyGSqMBjEDiq/Sbp4lg0lejwMSQFd7KSLrmjdmzCYnoQsuMS3iW8ah
         02WQjTq6Pc+9d4zTPxJDETrDApb0PArzGZZM34kh38LbpDF3rzuV9Vu3goB3BbQg1F1p
         v92Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825054; x=1797429854;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebny8HQzSsvTjB3vbnz6anqQULvVcqLxQzVPcDfNE6g=;
        b=r4q2J/wmLwrGYyAhA7PpCWAIDFVW9OTICsyjKjx3MYHOcS74U8ZOl/MJuiK9WJ7iKL
         MFk0cA0Gz3/o0K7QOYRftOl2fYgU/mJXWSis32tKPfXnGIXrbCVh+iiG30f5diIH/oFV
         LI7Q8hxuTg+Ust8wix/Kif4WdkkVVWr/sn2DdzYYfc+n9CQg5jizEQ/b60qkfnvQSusE
         lwMoZYQR4SZzkUy7FRl2KF300EuE/wcT0j8fj7pvv+NG6DqwvjKBgP1Hc/BSac2UXG0B
         5RI3uhl9iyZYnOfBl+nHGCkw4FPSH7JzzfXITKXiBjFfSBdqD3KKM1nBw9d/CNUUFLhc
         Opng==
X-Forwarded-Encrypted: i=1; AL+hErFvYmNs934F85JnSLi4A9hJub3icaDSTZSv/mt3w/oC1em4s7CP9L2+z9TSzn4/ckmOXzCTjh6EGcvV020=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWkd12BMeIDCM18nPIa94ATAIFCKL/GHkx/OvCU+LvH6MUVsZN
	QVLi+eqY8xEQGLD9OZPFWTu2u1GaYtkm+cuzIyxR2DxPMf2p0qtwswp1
X-Gm-Gg: AZFdTZfYUwKtO4aJ9Zw+/4jAxGltF78omoI9LAosH037zML4Pc91KsUX/VUzTDOYSBg
	NhOK951QdP46uzOi6e7qfDYBd5Kb8H/j9KsRdefWy9v2du7hz02MZE0LXOOP3uoYRfnQ3ZGi2xc
	e/saD5XUHx7lovCv4Cc1XGdcUkU7I6DXN62jdjYwFjpAA9J3gA/i7mNEN5DHxBnSoC7AuwKfRmu
	mmDrWoXR7WqoNA44p6I0SuP0iAovFgnvbLFgnwgo/pP3fMPLcc7CdOFjpVPY06WbozfYmjcE0fy
	4lX3rHd9nQv81iUQKShJC85PwMWLnekm2H5unat3eKCrZcmoeiCOPPpa4+h5opVeNntY9qWekAD
	TAnlOHwYs6cQcYlWk1Tz1JRzGskINnZuEOh07EBB9ZLUxTdfw4rvR03qu9BHsnnqHYqbsAEtlqq
	SAVCcb7J/k9wN28j9j/BXt4bUcTcfywaEKP/AtNYLUMLODOFSXVqvnxkRHfF9/s1f0SOTKuZm1E
	PMVFToieXRYEKMCiaWZiyZDkGNzvcslX4wV3v0oP/fPdS3D3idR+xzK+d1VprPFEdyRae2Qk95h
	KfyewirEECrn8jfBb5/7GHvASFlHjguDoSUgdYlvhG32DMvSBhlaqF7ueokm5A==
X-Received: by 2002:a17:90b:2d88:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3b86f596c95mr2779875a91.10.1796825053528;
        Wed, 09 Dec 2026 06:04:13 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87342e483sm1964690a91.3.2026.12.09.06.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:04:12 -0800 (PST)
Subject: [PATCH iwl-net] i40e: report media type BASET for 1000BASE_T_OPTICAL
 PHYs
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Jesse Brandeburg <jbrandeb@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 14:04:05 +0000
Message-ID: <179682504540.1751088.2207882516178221625@gmail.com>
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
I40E_MEDIA_TYPE_UNKNOWN. The ethtool code handles this PHY type as
1000baseT (i40e_get_link_ksettings() and the PHY capability reporting),
but with an unknown media type the port is reported as PORT_OTHER without
the TP mode, and i40e_set_link_ksettings() refuses changes with
-EOPNOTSUPP while the link is up.

Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
report I40E_MEDIA_TYPE_BASET.

Fixes: be405eb0e47f ("i40e: get media type during link info")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

Evidence that the bug can trigger:
i40e_get_link_ksettings() -> i40e_get_settings_link_up(): phy_type 0x1D 
is handled as 1000baseT (i40e_ethtool.c:887), but hw->phy.media_type 
comes from i40e_get_media_type() (i40e_common.c:625), which returns 
UNKNOWN for it, so the port is PORT_OTHER (i40e_ethtool.c:1116-1119). 
Needs firmware reporting the 1000BASE_T_OPTICAL PHY type.

Similar fixes:
- 48becae60f7e i40e: Recognize 1000Base_T_Optical phy type when link 
is up (added the ethtool half for this PHY type; the media type half was missed)
- I40E_PHY_TYPE_SFI, also missing from the switch, is intentionally 
left alone: like XFI/SGMII it is an electrical interface type that 
the code leaves unknown.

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

