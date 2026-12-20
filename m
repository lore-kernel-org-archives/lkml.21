Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774088;
	b=dLrqjWIyIE3KTFTOyrTzqnQFvUYOqd5rfOh6dbHXejMgNj2GQn0VRe0z6rdmsXGGzaxp
	 il2x0mTLOPvLnJ2XtxkFQM/VUdYoPr0EvahoupJf6enqQYrOUd1JnlfOWIJiYixPeeECT
	 JHYiXam9/ITp+TyjGeyTU2oT2IJUJ8KyD1NZD3yoVQre6n/MLwHreh2TJFNkwo89uI8hD
	 c/yPmB74BW8QdJc/9tASEw2KJZrY2CJ/q02dmEB3b5D6ia3BwQTJTdHIlnB2c3hP1ygxo
	 kU8rx6fui1U4DJmPBa26h2AWOxw72rE4OAyKQNwsh+sd7uRSWAxEBs5bODTe7heJCVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774088;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
	b=nrkMTS3s/tg7W9TcF+P3CMDd3olSbBQN2kL9O4yTYqfDd7GajejPtIhEyuIefS0DFYX8
	 kvGrFHT4bwg+XtaIcqhvSB6DL90HeQ/y0wtmb0pOCEoBoEW8p83hzpexRmcn59SQgYDEb
	 F688p889BKQNVauFeX4pSh+LwXaHuUfliVTpU5LhpFKMZbGRyZgIuk6eQD5SKhrQMTzje
	 4fi+S04FGKpZHwKbEu29HkcUbE21VAvMZ4Hgx540xWU29qp97LvEAEJiE0zlUsn3F80GC
	 HRFfZNUaiFdTQ4xBJ5sfyDb2qZz5pCFgpcT5Lw05F0dJ64f/K/izsee4zNjooYyLrrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X4VvD+bA;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E82606A680
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E82606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=X4VvD+bA
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so522743a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:41:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774087; x=1798378887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=LA6YcPamQApWFvrnNhvWYtAIWZRyWKWjXMf689GpzKSbxVI5tUV2jGs1QeMRObPZ1r
         N9GeZhXU5S9iLXyHbcNhyKO8goqUzIR/eo4ubhbTLG9pKm7UM7Nw9KEg3YoSDE/LBqTW
         GQgseyNIQ5mUBl7+fKF5AIWsvNbP75n4287A9n40y5vFzJEVOCUXHiAP0MlZRnVZF9US
         PTlNAR/b0Me0Op0cw9M/SyO1BRrRYpHl9jWZeMxalyaZVbc2leaHvHTwkpoD+yIJf7r1
         FrNa4BNYruUEeaFi6b5JS+hDEAUR6UG9ldWXLw8jOUs4c33MpJTWAaDPAwJZBiTJ8H9o
         +0QQ==
X-Forwarded-Encrypted: i=1; AL+hErGIHJE2f88tkaohCjcBycHvm4ksVryuWwpXAcSd7fH9ahjtVUDYwdPZMvFnLyrdpU16rbVePNQvEcxxJHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUY9S7xUew8TCOhWWYv/FhJJhhuTtY/UEKR1BqBJBVcFnxahX1
	pRm0g6hfHXTVEy0LDqtXF/IQlaqj8/fBTIFjRmHKnUJwKF75VN20PxRqkiD1dVtL7MqsABI4M07
	b7wrlAA0HTYvy5LI00HpGBx1iXjebB/a1sK85DLFfAlrxWM84S3wg5Lp80wKNvieZp+ie31aveH
	+Nvers4c/aTTEwh8U8adE5XQm56j2sY2/dbje6bxrmM9+7alKFnA9VbrFC51CSqYOejn3qMJsAj
	AvvqjxZFWIA0lBBE23fllBjsA==
X-Gm-Gg: AZFdTZfArL2O6Gh1lq3b12zs0rYjsH74xkh71x7sOeJGtfpmbL6Mt8ZEmySL3id5wBs
	shYqNoMiJTXCG56ncgWpmvikp2xNxq6iG++aOGZ/6oA283NqEhFEhUJeXWqWnPfLAZmrobpd8Dx
	58M9dI36nWtoSHxOVqRzgVTtzrMpucgneh7XHEA58V/DLU/UZfNQhpjBf0FmibXSaX9qogf/Mzy
	n9MFow1aDcE16VW8MdKNJkvUVUXDmnFUi9+i9q8tocFt8RvJj/AJcBRUy3dybG085iby8Qqdagj
	K6rcP3LPLv2E8vGMxr/p2j/BBhtj60BpgIGsxGK9fZ8T9/fUzFg/MYjFDxM25e5zOyh12XiZIfS
	uG2sziqadw2eYuDgW1gRL0QQRiMkP8La1CaJd/97ObIciFnOFZho2BzeIzZAzuGC9VgKJZ3BFtO
	UUgTcURPB04hNlbZBEgQ1DFtdjulCxoGElnfxpHL7XBjI7Kgs=
X-Received: by 2002:a17:90b:53cb:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3b9b6a7627bmr3069794a91.60.1797774087101;
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98db4af06sm2060223a91.3.2026.12.20.05.41.26
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:41:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3639721eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797774085; x=1798378885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMz7n2aaIQihBrkxxXofrSwpWz04B15/5+2AFoHZ07s=;
        b=X4VvD+bAN2W7ZXiie5Ur0LO6TCNCj3viQhPUDnukaRzxjNssftwy2VCSQq+eswLeD5
         0bF10kxcfRtAQ8jpYXahfX88a260I9BvMhj19NmxDL2R/hRjq1GhuSIKivtYsf0CKsFp
         +Vvv0x8PwkuJJhMAe3JFX1RsS+/k4RCxxeRl0=
X-Forwarded-Encrypted: i=1; AL+hErHFDN3fEZ+vZKqjz3B1ghm8jwElOX99D6S/MqF4nMa1AcKWEq2DDyL6AWx7ptkAVdXDDvq4Tvtide64/rc=@vger.kernel.org
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858074eec.19.1797774085168;
        Sun, 20 Dec 2026 05:41:25 -0800 (PST)
X-Received: by 2002:a05:7300:6da0:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38a9cfa3699mr5858049eec.19.1797774084581;
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm6028955eec.4.2026.12.20.05.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:41:24 -0800 (PST)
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
Subject: Re: [PATCH wireless-next v2 3/4] wifi: brcmfmac: Add support for the 6 GHz band
Date: Sun, 20 Dec 2026 14:41:11 +0100
Message-ID: <20261220134112.1913270-3-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
References: <20261208-6ghz-v2-3-0b38e2811716@gmail.com>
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

On Tue, 08 Dec 2026 11:05:19 +0000, Michael Reeves wrote:
> Enable 6 GHz band support when reported by the firmware and HE is
> enabled. This includes registering 6 GHz channels, populating band
> bandwidth capabilities, adding regulatory rules, and parsing 6 GHz
> chanspecs in channel lists and scan results.

[...]

> @@ -234,7 +272,9 @@ static const struct ieee80211_regdomain brcmf_regdom = {
>  		/* IEEE 802.11a, channel 36..64 */
>  		REG_RULE(5150-10, 5350+10, 160, 6, 20, 0),
>  		/* IEEE 802.11a, channel 100..165 */
> -		REG_RULE(5470-10, 5850+10, 160, 6, 20, 0), }
> +		REG_RULE(5470 - 10, 5850 + 10, 160, 6, 20, 0),
> +		/* IEEE 802.11ax, 6 GHz */
> +		REG_RULE(5935 - 10, 7115 + 10, 160, 6, 20, 0), }
>  };

5935 MHz is 6 GHz channel 2. It is a 20 MHz-only channel and cannot be part of
a 160 MHz channel. Please give channel 2 its own rule with a 20 MHz maximum,
and start the rule allowing widths up to 160 MHz at 5955 MHz.

[...]

> @@ -7608,6 +7658,18 @@ static void brcmf_update_he_cap(struct ieee80211_supported_band *band,
>  		mcs->tx_mcs_160 = cpu_to_le16(0xffff);
>  	}
>  
> +	if (band->band == NL80211_BAND_6GHZ) {
> +		u16 capa;
> +
> +		capa = FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MIN_MPDU_START,
> +				  IEEE80211_HT_MPDU_DENSITY_8) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_AMPDU_LEN_EXP,
> +				  IEEE80211_VHT_MAX_AMPDU_1024K) |
> +		       FIELD_PREP(IEEE80211_HE_6GHZ_CAP_MAX_MPDU_LEN,
> +				  IEEE80211_VHT_CAP_MAX_MPDU_LENGTH_11454);
> +		data->he_6ghz_capa.capa = cpu_to_le16(capa);
> +	}
> +
>  	_ieee80211_set_sband_iftype_data(band, data, 1);
>  }

The SM power-save field is left at zero here, which advertises static SMPS.
Please set IEEE80211_HE_6GHZ_CAP_SM_PS from the firmware capability, or use
WLAN_HT_CAP_SM_PS_DISABLED if SMPS is not supported.

Regards,
Arend
