Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504269;
	b=hILef4WiXpxnG+subZHVAAyr/zf0knS5l/1UQlRl5mPOF7Tusjqj7ZyjMifvd1+VeaBn
	 eEnZojx9qZwe38vyJ06naS/A9H0jnLqWrNxsTHRXEoA/rTTg1MDMXNqDiSfluiW+xfW5r
	 WI5DHC60/I2Zqi8q2U6ZjInbGQINN0IghU1CjkMIzS5ilKJPxDTGO0kdr8ZX1W5B8pA73
	 ixZDJ76akSU2w10gTmBxsN46zRqdp1ruFCtzPWFz/YP2hZx2K2joXV5BVKJ5rvUU8rjL5
	 IWk2toIKBjqJAmrjTNDUaCcBaFm8KHkbxIOAOjGO84wZwIePCCYsKWdBuZbbZ+J6YqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QDVUYRpgC8kiiFMH4AawbgAbF7RJkggO4ehciZ7kpRo=;
	b=yCpv4UZztcAmiVGZOUfRmYN9kNs0oMCWuGfdxP4xUbuVvsa0mUEbhgzlCCTqI3V3o0SF
	 pZz02AHA+FlgOsSUf6T7xA3d1bXz4EyrR8qldlkjvaxKqlkznH7twKMNCawUZ0UcKTFo7
	 rR3uJtkv+jEmcRUq/EIJvIFTcbn1cBMSpVKQm46/IlryRXpfJAyZby1SDw2D+RSTNpGNe
	 J601sO4COH0Qc+aOaE+hup2HuDCM9w0VDxxJ9l6z/2uZ2yCZxysyUF6sk+BbDPjkV05xq
	 Gb1bYvPdTJcAWc2QMV0IO49guYUY2om1IWFxu6NtKwLpa60NoZK5DLGH7VPj40yQahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morsemicro.com;
	spf=pass smtp.mailfrom=morsemicro.com;
	dkim=pass header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rJAME8lr;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C29606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C29606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morsemicro.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rJAME8lr
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04bea9a93so5001885ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1797504268; x=1798109068; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QDVUYRpgC8kiiFMH4AawbgAbF7RJkggO4ehciZ7kpRo=;
        b=rJAME8lrc0TNtCaaTVxLoRqL7lkm+FUinPXuXf91vDdG+mku1xbh5VTEribCSwHkOr
         QJ1kxYFjwY6zY7okJGOg0uSdO6qrOx3dRX6MPI4Mjqfw4Wu4M4XK3+9IGjo38T0EAOp5
         Ojz5hG1anVXrAlDH5YJ2v9vyGdyJ6UtIpEtZLWPHH8Jm6FnifdhMnk9IqD/HRESp2CPU
         kCK0Agor96LEuI4WgQsGoZbr2ioSRthgFsFg318Z7p3BFj9jDjJAyqsRHFYSdBIAY3K5
         T9WOZd6pCHGLLIzDPSBYzx1CJyWvfzRPj2OnG6QgxJrbyU7GAn1nqX7TuWzkCNWEHECX
         zvHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504268; x=1798109068;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDVUYRpgC8kiiFMH4AawbgAbF7RJkggO4ehciZ7kpRo=;
        b=MO0qhlQ9LclQViycnFoHZFPz/lVlJMZl5bTRI7AdqnfV+CiO/7Vqx2m/B5l84DbHQD
         xZtyswHxLiPswvkyT4dvZgPIDoq/mVbxtEHLnfnXsTFM2U0wu+EFv6cSmZhZ+hAJO1ki
         9J3m0LmLVe9z5ntQfOJEmNaqAEeZsbhYOrl0Gf+wPn5bzrMVW6LyUjaP9JjJlsKcGiXN
         gMu7j6V6zdEtupyPnue3XMzly54JStx7mRdN52VBv7RxhWqS5u3RUJVfERPbmdvj9GK3
         132gcZpBs2oT6AbmtOkSpzOnvsQtVYILVzmiYQpdcQeahJr13TV3T1L99SjHYe1bVdop
         LrFA==
X-Forwarded-Encrypted: i=1; AL+hErG902VyKT412D835RrVSRSK/m22BFw6JeqcGtPUjfZ6QkgIrqFp8eDMnxpn3dZQq5+xZ2oYod5ZUAzuwas=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS+n4EhxwkRbKKaXJ+XaAr06xbpqZfrXnu2FsH5P32kRUW1vUP
	mmRzwbpUUDLvSovjEa1HL/OUFQyNThrh/GbyWCWK4yVgc1ikNxhI4b+RB+bfkKQRu1Y=
X-Gm-Gg: AZFdTZcNe/h+U1eysB0E/iP3ig1RfhIOt+t8JoZT2CLO0ZbdApXfaiiI6kBR0SHhMt3
	cWuewjzFPbBIVKtx4C1tpyGuH/1jNF43U8VLkqDyha1PcQcyIb6+1p8tmaVyARI038LTR7p7N4F
	3JfF56cM6aQoIbs5fId2c8Ej997nXJg2DD9yYGYiGNC0BTuORK6dn3d61vqfbG/dFcIWRAE7F3Y
	4yscD/XCfEqSyTuBexmNCerpJXEUf608jG7NYFTJLyf7bPRLltr7Knjfkb/9dRZRyQsP4BXe2Nr
	xVu5MSJc/fMzjo1QE98UjZl2q0XTsRyCKrcUgjakvToDMN7K69FGgDQdZElxSoTa8OlMkoYIF3Z
	RM3hqbvk4U8maeslryhsL8TGOpF+h0QJrSah7M75+DRaXDdBpzp07TLXHP0WTGDEKeTgMFiW8V1
	ahF/gHbxYy4H5VYVP1hd7UeQzwo2pCdvUp2cuiiuEnZxTLrEZlqEkh5gHM0rtSa6xbM1uGIe2BK
	Zreb5pruqO/LTSaasQ62m4KsHLHrk3a+9gWK0pxX2QkF9jBnYmfsJb1NdpXlktwn9qHy+ScnOs9
	OB3SeNLyzjfcd9FNSl0NXFXmWSuLklTKqZdjdcdwPb34b4OcL8MFN+1x6qepvFnydZ+9SYvDlAk
	/tOTx702Nh0S/gwo=
X-Received: by 2002:a17:902:d98c:b0:2ed:3d74:b640 with SMTP id d9443c01a7336-2f548ffdb4fmr12611095ad.59.1797504267771;
        Thu, 17 Dec 2026 02:44:27 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8bc0sm71494075ad.65.2026.12.17.02.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:44:27 -0800 (PST)
Date: Thu, 17 Dec 2026 21:44:23 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Yanli Yang <yanli.yang@bedmex.com>
Cc: linux-wireless@vger.kernel.org, johannes@sipsolutions.net, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, zhirunliu@aicsemi.com, 
	dijiaxu@aicsemi.com, chunqiuliu@aicsemi.com, zilinwang@aicsemi.com, 
	cindywang@aicsemi.com, liheng.wei@bedmex.com
Subject: Re: [PATCH wireless-next v6 3/3] wifi: aic: Add the AIC8800D80 and
 D80N FullMAC driver
Message-ID: <4snt7nmheyu3uztoeutvbkmxsdx5gf6ywmuikidkum35kv6kdf@6llhm2kzasoh>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
 <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fb5b4d91ba3d889743631c34e1a3bb9a75c2bc51.1797474519.git.yanli.yang@bedmex.com>

> +	min_idx = 0;
> +	max_idx = NX_VIRT_DEV_MAX;
> +
> +	for (i = min_idx; i < max_idx; i++) {

Could use for_each_set_bit()

> +	unsigned char mac_addr[6];

nit: should be at top of scope

> +	spin_lock_bh(&aicwf_hw->scan_lock);
> +	if (aicwf_hw->scan_request || !aicwf_sdio_scan_activity_get(aicwf_hw)) {
> +		spin_unlock_bh(&aicwf_hw->scan_lock);
> +		return -EBUSY;
> +	}
> +
> +	aicwf_hw->scan_request = request;
> +	WRITE_ONCE(aicwf_hw->scanning, 1);
> +	spin_unlock_bh(&aicwf_hw->scan_lock);

There are quite a few spinlocks all over here that are all used (or
mostly used) in netdev operations / cfg80211 operations that already
have some lock held. The scan state for example is already protected
by the wiphy mutex and introducing further locks would probably just
increase issues down the line.

> +	mutex_lock(&aicwf_vif->conn_mutex);
> +	if (atomic_read(&aicwf_vif->drv_conn_state) == AICWF_DRV_STATUS_DISCONNECTED) {
> +		dev_err(&wiphy->dev, "this\n");
> +		WARN_ON(1);
> +		mutex_unlock(&aicwf_vif->conn_mutex);
> +		return -EBUSY;
> +	}

Could use guard(mutex) for all these to simplify the error handling

> +	if (idx == 0) {
> +		bss = cfg80211_get_bss(wiphy, NULL, aicwf_vif->sta.bssid,
> +				       aicwf_vif->sta.ssid, aicwf_vif->sta.ssid_len,
> +				       dev->ieee80211_ptr->conn_bss_type,
> +				       IEEE80211_PRIVACY_ANY);
> +		if (bss) {
> +			aicwf_vif->sta.capability = bss->capability;
> +			aicwf_vif->sta.b_interval = bss->beacon_interval;
> +			rcu_read_lock();
> +			ies = rcu_dereference(bss->beacon_ies);
> +			if (ies && ies->len > 0) {
> +				tim = cfg80211_find_ie(WLAN_EID_TIM,
> +						       ies->data, ies->len);
> +				if (tim && tim[1] >= 2)
> +					aicwf_vif->sta.dtim_peroid = *(tim + 3);
> +			}
> +			rcu_read_unlock();
> +			cfg80211_put_bss(wiphy, bss);
> +		}
> +		memcpy(mac, aicwf_vif->sta.bssid, ETH_ALEN);
> +		return aicwf_cfg80211_get_station(wiphy, wdev, mac, sinfo);
> +	}
> +	return -ENOENT;

nit: could do:

if (!idx)
	return -ENOENT;

bss = ...

to save you a level of indentation 

> +/*
> + *
> + */

Empty comment?

> +	mem_addr = 0x40500000;
> +
> +	if (aicwf_send_dbg_mem_read_req(aicwf_hw, mem_addr, &rd_mem_addr_cfm))
> +		return -1;
> +
> +	aicwf_hw->chip_id = (u8)(rd_mem_addr_cfm.memdata >> 16);
> +
> +	if (aicwf_send_dbg_mem_read_req(aicwf_hw, 0x00000020, &rd_mem_addr_cfm)) {
> +		dev_err(aicwf_hw->dev, "[0x00000020] rd fail\n");
> +		return -1;

Should use #defines for the magic numbers

> +	tasklet_init(&aicwf_hw->task, aicwf_task, (unsigned long)aicwf_hw);

Tasklets are deprecated, if you need something running in softirq
context you should use the BH workqueue

> +	/* set device pointer for wiphy */
> +	set_wiphy_dev(wiphy, aicwf_hw->dev);

nit: is this comment neccessary :)

> +	struct ieee80211_supported_band *band_5ghz =
> +		wiphy->bands[NL80211_BAND_5GHZ];
> +	struct ieee80211_supported_band *band_2ghz =
> +		wiphy->bands[NL80211_BAND_2GHZ];
> +
> +	int i;
> +	int nss = aicwf_hw->mod_params->nss;
> +	int mcs_map;
> +	int mcs_map_max;
> +	int bw_max;

nit: no space between declarations

> +	if (amsdu) {
> +		aicwf_rxdata_process_amsdu
> +			(aicwf_hw, skb, rxhdr->flags_vif_idx,
> +			&list); /* rxhdr not used below since skb free! */

This is some weird formatting ;)

> +void aicwf_rxdata_process_amsdu(struct aicwf_hw *aicwf_hw, struct sk_buff *skb,
> +				u8 vif_idx, struct sk_buff_head *list)
> +{
> +	unsigned int len_alligned = 0;
> +	unsigned int sublen = 0;
> +	struct sk_buff *sub_skb = NULL;
> +	struct aicwf_vif *aicwf_vif;
> +
> +	/* |amsdu sub1 | amsdu sub2 | ... */
> +	len_alligned = 0;
> +	sublen = 0;
> +	sub_skb = NULL;

You initialise these twice?

> +	while (skb->len >= ETH_HLEN) {
> +		sublen = (skb->data[12] << 8) | (skb->data[13]);

What is this doing?

> +		/* The existing conversion removes six LLC bytes. */
> +		if (sublen < 8 || sublen > skb->len - ETH_HLEN)
> +			break;
> +		if (skb->len > (sublen + 14)) {
> +			len_alligned = roundup(sublen + 14, 4);
> +		} else if (skb->len == (sublen + 14)) {
> +			len_alligned = sublen + 14;
> +		} else {
> +			dev_dbg(aicwf_hw->dev, "accroding to amsdu: this will not happen\n");
> +			break;
> +		}
> +		sub_skb = __dev_alloc_skb(sublen - 6 + 12, GFP_ATOMIC);
> +		if (!sub_skb)
> +			break;
> +		skb_put(sub_skb, sublen - 6 + 12);
> +		memcpy(sub_skb->data, skb->data, MAC_ADDR_LEN);
> +		memcpy(&sub_skb->data[6], &skb->data[6], MAC_ADDR_LEN);
> +		memcpy(&sub_skb->data[12], &skb->data[14 + 6], sublen - 6);

This whole function is very hard to understand, -6 + 12 ? 14 + 16 ?
Some #defines or atleast comments would help significantly.

lachlan
