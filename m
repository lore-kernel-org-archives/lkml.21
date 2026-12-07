Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658052;
	b=hfw/P4XdA5OX48bc/hPrY+mlLfr3ZArRZ/eOHhCIISzxa9G4C3W6CHSGoKUj9GKGlCId
	 eAcbAdJIGZBVN19KGtMyhfmwHgGHv/2WBYUY9yxF1LW9hOqykkkD5rLA8lnyA9yjVtvNy
	 /F0MOY+5Mb+9tCdG7gUjcgELcm88AzM6L/P3tIXz9LFnykV4A78l5XGslL4G9eb2SX2/z
	 8hfTT8UbXdzRBj4gC0RUPfTYDzzMN4RUndl+d5rApkeNshIaO3vbLG5FXQeU+0zbvtqFt
	 MXe6qrKKUl4EZbWpr9jh2eRZIGXg6+M51CIE5xFjGk7ydyRFftYc7EXrofTH4m9Q2dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
	b=BJcyRDJ7x97byocIY9D5NCSZoVllebqFAhL5WBIhkYzqBWyqf+PNzFUWIvHtH3B2iQKJ
	 JiKaj3UKwlLe/WF1lLI+kuAwKhUOom/Th57LanDL936p5xQCZ8gD10rKGDNy/Khalbkw7
	 hSooZScY5AdyKaaPZCvmQZyX5xsg7D8ZyDhhzxr9ED25looHAevYrj4Vr0efAkk92ltci
	 Zuc5i214JGSYAzuTvy7lIw59wBS7tjDmrnHxcfu+D/yYet9gr7/TVjA6JOOXDGatyRdsr
	 doltXL6Lc32jlV1hkVgW54vvoJRRHvrl6Ccv5iMFGkNTnZ+BUENSpSimv6xDBjZXICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6eCRv6X;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1FF606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E6eCRv6X
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0426a65e0so20162145ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658051; x=1797262851; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
        b=E6eCRv6Xt3Isi6hxm3Q2QoyaaQrNyePxCb8+HM1aJtuizCkWs6umIxHFLlTvrXjrvy
         VR2LjeuGHdNBkKuG97KuBanmiIdgcPyrMu6NrYQXBY4gtE12K1KdZh/xhYRPiT9cjJyG
         QeXZHdFtrINHQ+bob2fmR2Snb1rC88kmO4LXLpg9GoZwmISvTX//SgB/biqcp2voYfNs
         ZIXZ3Z3rn113NvVUZlgH5bjDD2dTxeqmXzvcrybLhQLkiO7MxLiroSnsoKBL1YyzECQX
         ZrbWTYdfGx/boJOwgwUb7MDMVVDH23lFbG3EXYiHLtZnsH090tYBi2em66IVkkujjTZV
         TeDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658051; x=1797262851;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/p+o3H7sv063pzpspRl8lAGqan637rVxxHIW2/M9fU=;
        b=ZdLGv/4Hw77fa9kjZNDBrsrnEvC8m/RIY2ZDI/hdMM1BCl6q52tRO5g+B5behFQZwx
         7Yeg7Qk128LkR+SSTha+B59L7PbUv1SNrCEQX21VWcooKFqui84FLcOKXUJLueWCcAdx
         S73CwSjyw3Dh8ZquYxbVkJf5Aikeo9Yq4PEgr8weDHUyc1Nicya92E34aknuZJrusfg7
         Sea10vXnlO/1uPPMSebqr2S3WgJYkc7PNDw11X1PK1d91e82b6wSqAjeIMM26WIrvrj1
         PDL+MQQ8+R9rHDO23T1QPc8KWfUoHBS2gRhtJ6hEgfw5Azq1Kgwcd81LBpmT9aonvBsz
         AVZA==
X-Forwarded-Encrypted: i=1; AL+hErFTx5YRXTeEhib9/yLpHWEc000NTMmQMKIEdwgJdOxeIv6ljU22fMdc/cbQuihQ+br0QJ/XXcvpvtHrJJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc/V++ICeHyqnbr2w7XY5E9hxBOnMuTa9N6jr2/6W/1Gd+5bee
	A0IvYynRQUw3Reb9MHsMtuc1ruVdRM06Rfy7NYFBkRk3wFKm+Cd2tV7D
X-Gm-Gg: AZFdTZfEZcYcMs9XRlOivMLTk0qpMOVRF+7i+UwLPJ/PzxBH7jYK+VoSrXfs9aZaINu
	r++JF3A8DgEPHRmUYlqvwLZIPXLLruuOBwdrPk/F15M9N7HBmKv1hWoMNQYCKfIPiPKP5tr9wg4
	rriyvL4kM8Z73wSriLnq2KdaDRQSJuRGFgpXLoQulaAkW23Vw0FWjFgNaJqPLtWQE2iTpJs/8NN
	zO6CvM2KvfWmctvBXixVmsiEssLAwhcAVW7/BfP9fMWV9gS/NvpXSHKPR+Yloqa6lur127OEjKA
	Yo6kVXG6VwLWlN/hhun917ndadTw9Zr0lp5vRb1Bu+ajJHQfBkoZ95F7QXQkSanZMFBTlOWzZ4+
	EtJyvP+TEg1fQUak9viefdusKWZngrlJRBJwFct2nYKEFdLqV7sKzm4ZuDhiqGEb6Vsh4cFktbR
	1DGY4MLYPbBG6FD56kPmHnpD+iihTYtORRTC9gppPwS2dbPnYxqjeW/+yOTckF09dMzbc8Md6MP
	M+MJichiqQamsMbzZHO/eZJy6imDXH+e4g+UPn2SdXLaM0LdtPH40hn+XTFqYHrxcx1kSeTwS5w
	Y0YT5mjb6gkSnFIc2VDQ5DdZrIUo/OyWkSicqvEA
X-Received: by 2002:a17:903:18a:b0:2f1:7196:7ef2 with SMTP id d9443c01a7336-2f1ba1a879dmr100630695ad.67.1796658050948;
        Mon, 07 Dec 2026 07:40:50 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm52850985ad.13.2026.12.07.07.40.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:40:50 -0800 (PST)
Subject: [PATCH iwl-net] ice: map 200G PHY types to a media type
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:40:44 +0000
Message-ID: <179665804477.1184304.5098156870738807181@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ice_get_media_type() translates the PHY type reported by firmware into
pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
did not add them to the phy_type_high switch here, so every 200G PHY
type falls through to ICE_MEDIA_UNKNOWN.

On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
holds one of the 200G bits, so the media type becomes unknown. As a
result ice_get_link_ksettings() reports PORT_OTHER without a media link
mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
up, so the speed and advertised modes cannot be changed.

Map the 200G PHY types the same way as their 100G counterparts: CR4 as
DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
AUI4 as DA or backplane depending on whether a cage is present. This is
the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
link speed mapping") fixed for the link speed translation.

Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): the
      same 200G types were missing from the link speed translation added by
      the same commit.
    - c1eb3b6b6868 ("ice: Report AOC PHY Types as Fiber"): AOC PHY types were
      missing from this same switch and reported as unknown.
    
 drivers/net/ethernet/intel/ice/ice_common.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_common.c b/drivers/net/ethernet/intel/ice/ice_common.c
index 90e01eb49ea2..ce51f74f2535 100644
--- a/drivers/net/ethernet/intel/ice/ice_common.c
+++ b/drivers/net/ethernet/intel/ice/ice_common.c
@@ -605,14 +605,23 @@ static enum ice_media_type ice_get_media_type(struct ice_port_info *pi)
 		switch (hw_link_info->phy_type_high) {
 		case ICE_PHY_TYPE_HIGH_100G_AUI2:
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4:
 			if (ice_is_media_cage_present(pi))
 				return ICE_MEDIA_DA;
 			fallthrough;
 		case ICE_PHY_TYPE_HIGH_100GBASE_KR2_PAM4:
+		case ICE_PHY_TYPE_HIGH_200G_KR4_PAM4:
 			return ICE_MEDIA_BACKPLANE;
 		case ICE_PHY_TYPE_HIGH_100G_CAUI2_AOC_ACC:
 		case ICE_PHY_TYPE_HIGH_100G_AUI2_AOC_ACC:
+		case ICE_PHY_TYPE_HIGH_200G_SR4:
+		case ICE_PHY_TYPE_HIGH_200G_FR4:
+		case ICE_PHY_TYPE_HIGH_200G_LR4:
+		case ICE_PHY_TYPE_HIGH_200G_DR4:
+		case ICE_PHY_TYPE_HIGH_200G_AUI4_AOC_ACC:
 			return ICE_MEDIA_FIBER;
+		case ICE_PHY_TYPE_HIGH_200G_CR4_PAM4:
+			return ICE_MEDIA_DA;
 		}
 	}
 	return ICE_MEDIA_UNKNOWN;
-- 
2.43.0

