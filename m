Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774091;
	b=HGBVx1RSdZSFKy7o5vygvQcnEh4Ugi6cf/KMo31HlVbAfn6woRyf0M0k7LCr93L2oqXO
	 +MxTU2Ka1TFYH7L6Qs/C5Vo9WlRugKPnKfiuuhfBR4z0iCTtNWTCMwdySJmE6DkaalBsT
	 FyPfQkCVaApbuG55GM89EJxDWUkeb5ftC3w58JAV+yqE+NYD5LmhYtFgpWg5Q2XUFk1kf
	 qdQxtlBwwEhiXt0W+6/hi2w45TJRj8ODESxqbQ63EQ5QMYnLjvT0PP6ia0AApd/JlvkNg
	 eZIehdaa440OxPSju9ZIvVBZJ/Dp+bsMwdGD0jC4MdXaF5NLmXLySAGhAJlg1/vVzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774091;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
	b=Z++fpT4DdvF1+3uFRT+aMxbXgdO+X8Ah3uvYPfBwX3lvGXUwQ2gzr79KV67yinQymbrx
	 SOdT3eA/Ij+rtCZqRORLKJBPBiMQ3G/1s3y5P0R/LR8Wh1S4w2yXDI9HxzuYQmHvw3Jxf
	 QBWIKiqoxK+DZHJz5yEnlMfBq0kdwzerdvsQ7tNzbahhYSNtEMSJ0k/G2Py4Nv3sGSv6w
	 M2KZwm1w12bzIo8ZPXezAVac7jVqRdKoj1EhbG4AJYVL0XKnDNkN5fBW+LTrba5lypefc
	 nxfF0uh2tpt7HgoWK42k3878PKUMcq3KHDlHc89b13uc+StxvnA9LeOpoMAQKTcxYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NexWg0Qc;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5CC7606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5CC7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=NexWg0Qc
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2086796a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:41:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774090; x=1798378890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=L/aG2pxMy3zBlBurBayMYkNGS/e79h+tO9k7CYV2GWA6qW/0DETck6Zu8ko9kEJcKD
         bIGiDGyt1M6O4Xx0J1v7zJGrpMFd+jZbHwutO2NqILeDOQf7L3bWZnnoNPwWXLEzun2T
         ZUP2ywk5VsSB6IinJiHNZLDQs4ck1qbUyBexceGsNjEIOWsFJL6XrHlGz+2UDc/fYm9W
         S22+pdMaJO1iZmlyPoiD4iEdKV8WKjXzPf+4A9CyfkIu54u5CSdlXNrjeVAYCtpW17Pa
         2b/n5wmG4/tbngVTXdoxQc3yvk2Mf0OHjiAbsQ9ljvnA4VRLn49ljc49lPgfmnsHABgi
         dubw==
X-Forwarded-Encrypted: i=1; AL+hErHQ/hStNy9R/Hfl0iUFMxW1Vomm6HhnZZgH0qaFLIN1k9wrY0XhMQMcCMe+szHw1nkXzu42wRSre5X4wak=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0+C0xj8bzQ0WP0gfoElufDTxbNci8RjACLxG+QUGKgTjJrJLT
	M5GKlPrQeW/OILYW90hGeCFoZqb2CTFKHZCDOFSC8oukm+h4N6ujxu8DnS0/XtdVLyndC3X/rtI
	RJkXoxd2xHG3Ta5lCG1V7PbfXosE/9lS3iRLK2Q/rrP2Hh9SViRAwSetFayPVkURmardRtnEkmI
	ypvV+rzqDj21R5r7TxoXMAga9zEvPCzOTKakM3fokVv1d+5DwJWAfFHwUoJR4uhffbHFJqSYlWr
	50uUy1GU4PoUvxhIWK17hg8wQ==
X-Gm-Gg: AZFdTZcg2P81gi8++P+WalTNxW+DaX4O5Ox8XAuUM77mtva7MKGAv/c57UHugPk2O8N
	eMuISeTYE+ZehzwXpwg1KdtQUtpiMSrVym6WFmRshZDRoqxECS4zfIKShwHhtUaKPvkhvT80aev
	1gz4EqNKfadHe1J0XWSUH5gQLkELA+0B+GICwQWk+S9cYeXuCDEE2DgC5VMjjevxW1cqbxIk2hP
	96+zCiIPFfKiKkvMjZGgIFWJMRipnn3bzIE+YCxAvU6/vGsZH5+nz6UwqaybF8w16WU+o30K2g4
	hl/yjemGKXVQLDT8sVIgJMqpAxwH8FMfj7JTb0SiG8BJzc5+NlZWC1g9CudN7GMRXFjQMiQpI4Z
	df4L8tl5qGKn79TU+ayuyKnSy/mQTruOST+2nlkdqhoYIjEGkwWTORtioTNQM+lek1RDaIDO7oI
	MTo+KcP7gNaejW49BN04mOPdRv2vsm14rXGEYnah+h3cQ1AmE30Q==
X-Received: by 2002:a17:90b:35cc:b0:3bb:7ff4:1e17 with SMTP id 98e67ed59e1d1-3bb7ff42a45mr423069a91.38.1797774090211;
        Sun, 20 Dec 2026 05:41:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c56ecf7sm2446758a91.5.2026.12.20.05.41.29
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso552108eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774088; x=1798378888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8YBGmo5PgqFYTxl4CWCJYj2xAyFMlsk2gxRjsqgI/s=;
        b=NexWg0QcbhY6o08qQc2sTTD8qv0T4MpxJs2NiHMWZqNITYRf7Fi925Vbnrur3x5M9u
         AjRc/twFNAXCe9/WuC9xwMNHvVxUH++s40pWj4CyWd0qrByqlAUosRvZy35kV5G5wmc9
         1U/JTTkDIpNGZvQpCKHF1heGdYCyHtnn8KBZQ=
X-Forwarded-Encrypted: i=1; AL+hErHIBPHCSpM5VVWnzrQ37ybYm2Ddw/wS+PguF1m61x60qfiuOR0A9Aax+81kRn4ZmNSTCofHtLynEeFKug8=@vger.kernel.org
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059433eec.3.1797774088324;
        Sun, 20 Dec 2026 05:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:6d08:b0:38a:b962:e61b with SMTP id 5a478bee46e88-38ab962e7f3mr1059390eec.3.1797774087533;
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org,
	Daniel Berlin <dberlin@dberlin.org>,
	Yureka Lilian <yureka@cyberchaos.dev>,
	Neal Gompa <neal@gompa.dev>
Subject: Re: [PATCH wireless-next v2 2/4] wifi: brcmfmac: Advertise HE capabilities
Date: Sun, 20 Dec 2026 14:41:12 +0100
Message-ID: <20261220134112.1913270-4-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-2-0b38e2811716@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 11:05:18 +0000, Michael Reeves wrote:
> Advertise HE capabilities for the station interface type when firmware
> indicates HE support, deriving bandwidth and MCS capabilities from the
> firmware limits and spatial chain count.

[...]

> @@ -7508,14 +7508,128 @@ static void brcmf_update_vht_cap(struct ieee80211_supported_band *band,

[...]

> +static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
> +				struct ieee80211_sband_iftype_data *data,
> +				u32 bw_cap[], u32 nchain)
> +{
> +	struct ieee80211_sta_he_cap *he_cap = &data->he_cap;
> +	struct ieee80211_he_cap_elem *elem = &he_cap->he_cap_elem;
> +	struct ieee80211_he_mcs_nss_supp *mcs = &he_cap->he_mcs_nss_supp;
> +	__le16 mcs_map = brcmf_get_mcs_map(nchain,
> +					   IEEE80211_HE_MCS_SUPPORT_0_11);
> +	bool bw160 = bw_cap[band->band] & WLC_BW_160MHZ_BIT;
> +
> +	memset(data, 0, sizeof(*data));
> +	data->types_mask = BIT(NL80211_IFTYPE_STATION);
> +	he_cap->has_he = true;
> +
> +	elem->mac_cap_info[0] = IEEE80211_HE_MAC_CAP0_HTC_HE |
> +				IEEE80211_HE_MAC_CAP0_TWT_REQ |
> +				IEEE80211_HE_MAC_CAP0_TWT_RES;
> +	elem->mac_cap_info[1] = IEEE80211_HE_MAC_CAP1_TF_MAC_PAD_DUR_16US;
> +	elem->mac_cap_info[2] = IEEE80211_HE_MAC_CAP2_BSR |
> +				IEEE80211_HE_MAC_CAP2_BCAST_TWT;
> +	elem->mac_cap_info[3] = IEEE80211_HE_MAC_CAP3_OMI_CONTROL |
> +				IEEE80211_HE_MAC_CAP3_MAX_AMPDU_LEN_EXP_EXT_1 |
> +				IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
> +	elem->mac_cap_info[4] = IEEE80211_HE_MAC_CAP4_AMSDU_IN_AMPDU;
> +
> +	elem->phy_cap_info[0] |= brcmf_he_phy_cap0(band, bw_cap);
> +	if (band->band == NL80211_BAND_2GHZ) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_40MHZ_HE_PPDU_IN_2G;
> +	} else if (bw160) {
> +		elem->phy_cap_info[8] |=
> +			IEEE80211_HE_PHY_CAP8_20MHZ_IN_160MHZ_HE_PPDU |
> +			IEEE80211_HE_PHY_CAP8_80MHZ_IN_160MHZ_HE_PPDU;
> +	}
> +	elem->phy_cap_info[1] = IEEE80211_HE_PHY_CAP1_LDPC_CODING_IN_PAYLOAD;
> +	elem->phy_cap_info[2] = IEEE80211_HE_PHY_CAP2_NDP_4x_LTF_AND_3_2US |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_FULL_MU_MIMO |
> +				IEEE80211_HE_PHY_CAP2_UL_MU_PARTIAL_MU_MIMO;
> +	elem->phy_cap_info[3] = IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_TX_QPSK |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_TX_NSS_2 |
> +				IEEE80211_HE_PHY_CAP3_DCM_MAX_CONST_RX_16_QAM |
> +				IEEE80211_HE_PHY_CAP3_SU_BEAMFORMER;
> +	elem->phy_cap_info[4] =
> +		IEEE80211_HE_PHY_CAP4_SU_BEAMFORMEE |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_ABOVE_80MHZ_4 |
> +		IEEE80211_HE_PHY_CAP4_BEAMFORMEE_MAX_STS_UNDER_80MHZ_8;
> +	elem->phy_cap_info[5] =
> +		IEEE80211_HE_PHY_CAP5_NG16_SU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_NG16_MU_FEEDBACK |
> +		IEEE80211_HE_PHY_CAP5_BEAMFORMEE_NUM_SND_DIM_UNDER_80MHZ_2;
> +	elem->phy_cap_info[6] =
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_42_SU |
> +		IEEE80211_HE_PHY_CAP6_CODEBOOK_SIZE_75_MU |
> +		IEEE80211_HE_PHY_CAP6_TRIG_SU_BEAMFORMING_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_MU_BEAMFORMING_PARTIAL_BW_FB |
> +		IEEE80211_HE_PHY_CAP6_TRIG_CQI_FB |
> +		IEEE80211_HE_PHY_CAP6_PARTIAL_BW_EXT_RANGE;
> +	elem->phy_cap_info[7] =
> +		IEEE80211_HE_PHY_CAP7_HE_SU_MU_PPDU_4XLTF_AND_08_US_GI |
> +		IEEE80211_HE_PHY_CAP7_MAX_NC_1;
> +	elem->phy_cap_info[8] |=
> +		IEEE80211_HE_PHY_CAP8_HE_ER_SU_PPDU_4XLTF_AND_08_US_GI;
> +	elem->phy_cap_info[9] =
> +		IEEE80211_HE_PHY_CAP9_TX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_1024_QAM_LESS_THAN_242_TONE_RU |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_COMP_SIGB |
> +		IEEE80211_HE_PHY_CAP9_RX_FULL_BW_SU_USING_MU_WITH_NON_COMP_SIGB;

Bandwidth and MCS are derived, but most of the advertised HE MAC/PHY feature
bits are hard-coded, including TWT, beamforming, UL MU-MIMO, DCM and feedback
capabilities. The `he` enable result alone does not establish that every
HE-capable brcmfmac firmware implements that feature set. Please derive these
bits from firmware information or restrict the table to hardware/firmware for
which the capabilities are known.

[...]

> @@ -7575,6 +7685,28 @@ static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)

[...]

> +		if (he_enable)
> +			brcmf_update_he_cap(band, &cfg->he_iftype_data[i],
> +					    bw_cap, nchain);
> +	}
> +
> +	return 0;
> +}
> +
> +static int brcmf_setup_wiphybands(struct brcmf_cfg80211_info *cfg)
> +{
> +	struct brcmf_pub *drvr = cfg->pub;
> +	u32 bw_cap[2] = { WLC_BW_20MHZ_BIT, WLC_BW_20MHZ_BIT };
> +	int err;
> +
> +	err = brcmf_setup_wiphy_caps(cfg, bw_cap);
> +	if (err)
> +		return err;
> +
> +	err = brcmf_construct_chaninfo(cfg, bw_cap);
> +	if (err) {
> +		bphy_err(drvr, "brcmf_construct_chaninfo failed (%d)\n", err);
> +		return err;
>  	}
>  
>  	return 0;

The regulatory notifier calls brcmf_setup_wiphybands(), so this reruns
brcmf_setup_wiphy_caps() and clears/repopulates the registered iftype data.
Wiphy capabilities should remain stable after registration; only the channel
state should be refreshed there.

Regards,
Arend
