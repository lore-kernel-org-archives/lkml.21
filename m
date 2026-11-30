Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029380;
	b=PbxTtGpRz1gFrj3nJDT6g3JtB44QNhNyxbPMYBWceT/KR4to65Hn5ckbFbAv9K5sa9mp
	 gh8QLylq8CWnsc6CFx++2FEjYZnekEVzKTjKeMDhaIYdkMLVvS6UGigc16Pf32G4TJbiC
	 hFsqlyeG3upZOoAb5sRigqPvTSlcrfFiLBZtm+DkRPe87r3FqMmZ3gfPSSHXIGqBNvWn7
	 F8672HfAqspdmt5YT7kq+BmQTw9j+m5//Tw8kfeHx0T/jVTgxylcJ6pmSuuundK9Lll0b
	 nqcPiJ7Wt5Wn3u3SNdCSnRnwqOgo8G+TBW7dzXRPhA4cEgkBR4HnlYSDCshM71lO3Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
	b=AdaO7n5uYSje0C6182ENBUUz0HT/MbiJHtM39f7PqJrEir0jc1WbPLTLVqkBEkk/o9gM
	 apc6vFPT9j2k/3mfm+JJpv949zpdbc+huRDYTdB+4NEsuv7v6SqmByFPZY6mHXQ7Imf57
	 528KAW8mVTRQfXdyGNpLTsZTcGCS60LEuEVT1g9o5yqHg76RWs7/SIPwha7QdHKSeedXa
	 Lcj9iXIV5512yrUUIsn8OQ34Rj6LiXy/14MRfunfkrMmzKjsJcC3LYLXYUNyhz+qgvOCe
	 HSDzDfhwq2gHOwlhXX1FGRHroL8rIg7XRGb5Vgzgi7IR2/DLH7x/1h7y/9djQudUu3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SlY70Imb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cha//M7e";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E98E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E98E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SlY70Imb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cha//M7e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n3Yq1639116
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=; b=SlY70ImbYTBt+GoP
	+Q/o6SK370cg6K/rklRMIYR5v002H9g/V2xXpiJzq+jonuhQrJO0rzLVFRxMYPGk
	TRgxjEkRdfqsC/2ZwmPbT9NvWisPkiZzREXGP6Zj/ZldUOMLw7yPG/6x6jdo6QvI
	z3NVkOEDb+kCuOxq5w473u5CUuCjn0clKBGuwKfMKMbTGiuUW6rH66eB2wmGDhGe
	MNKz8Rchyw7PZnkiYYcrX7zSW6fTPF0yj8lauUOLcYLnJ/n76GiG4y+D0yZWw1yy
	WRuV7zJhANgZv7+D3huFLK7RXsxG2j2qlOtzFuSguhUQ0QvGWpiKZdEIfERoqckj
	XKX1lg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477ggty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:02:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so66540785a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:02:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029377; cv=none;
        d=google.com; s=arc-20260327;
        b=YAWKeD38gDGDSWexq9NhaQ+cJjtDjH64xPK/YeFDAr1nVKZ4xfz43AimZTZUJIbn8n
         FWw0m4677QnKxCSQ/PxoAijZEUHYBWpiVVE1gW8zBVKtlbIpyXKhOFPTxq1Nedu3PFcX
         BXbX3RNoE/3n9W9D7ccYPjGNMbefW30TwayPBJYYBOVLNseMd+SAFv3THPj7GgyQi30P
         cnWo9BF05DXCQJ99UsWDiD0HVxmGxD7sai4H79SUyeRQim/NUYjAr/tDBzEqdvurRu+q
         KmBH/U+384SrjEBnVcYYxZYj6QH5eE0wjFKXChVnEaDlf8vQtFgqFb6jP4JMNwZLZoPb
         8RKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
        fh=7hIbrHpMEnydEpERHNTHhoIJ5APHScM24UYvPMul9pY=;
        b=NNywJEogwod7TD4Lijg4eq/Q0Q43vASzsKOalXKrahxUcC00QKvA5j8M4ZBHk33tYf
         HZum5OEVRLYnXMfjX7eOw3hf/XBSMkjvGv1pf2RI1vEHq3460HkPqqrPQG+giXJNcAdV
         jS7/hw7tqNmfbjfAXPKk3wkA1VWseRS6VkbmcmiO4u8AWK+llzMo+qoW6EnONKdqmi3h
         lUVuwONJa8SOMlBz8cGbse1aVoHYLK/22sbFEwae6siwkNdAGC794osY8+8pow+gQfiN
         OET74VAkVZQcgfLwbcf9LoyWd7/+cM/X0hvFG/cE0BA9ylU4NpNjIM8W0GR1c1zMgr1O
         d7YA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029377; x=1796634177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
        b=cha//M7elFou1JeKe0mAgFTw3mueq1mcerhW4JrvERX8fAUCD6Z7qtSXlMf9DWt+zQ
         5cRnGUBE7kS+fMIOqjhfCy71WVKjaupEMdHSz1MGR0Pzk1t+vDEBen+2hbQkuiT78PwK
         OyTqSd2i3IQBSgWS8keAp+WLBsrRjEq4iASSHFMzPXrbpMrNo2S5GlKhwYBDQyuzXzer
         xPJLyI1RN/ZQ/V4nVJ1UzRa4wx6lqXU7tmi/6lq8HPMoiO8HPLP4rqe0boY+GdE9wwyu
         k89miUrdyOS/44+qNw+OW5rZYZGoeV7c9k/eDnDkytIBkcHltUletHH+AzKu/WvKydT4
         LwaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029377; x=1796634177;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Q6TC8yO5MVA38xldLM+0fP2zzsfcrLwi6xeCpUOL1Q=;
        b=u2bi3iZgD6NOxAzqd0QNnh8VyvjW2Cx/nhUMRK7oGXLo2UyX/p0hCKG0VjPPK4BwUj
         gnhrbGcjStOXBQ9O7lT8TLzZuHDjpbYL/eNqSRYPgtcOZ+SPAel5pVZDi69HgTeqgkFJ
         QsYKWBRZQGb827xrZP5pN+L1m8Qfu5rTxRTwvaOZD/eT8j6PhbQBRsh1/EI/nDsyMyCK
         ZiY91eaUmIgyck7YxBgRmYhErNugi6Qg0KRvhSOfKGvF6vqH7x30EVRQINLrw6QQw2P3
         0BkekM242DagH3/EiNiipQzSi3FmE/e+ChsumsQjFd6/87ivn8EkmwE5K/qbu33yy3bd
         7N6w==
X-Forwarded-Encrypted: i=1; AL+hErG661dy3aRePtDZZt+3gpza3obHYjtF+fzqyWurR1h5DVag8z0R6Eg1VHlJI5BE+N3vzR3hZNDT+NuOHt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qpS+oelXFMILPuu8O8F6W59kzNLuA18KN9EGddqdOeQ1oiEHP
	EeTrjueF2fmI5JPKKofl6nvdO28FkSSppXAX3KWQVvt4ItZWdlxQH7exNyAatTNNTUpyi+Xbk5Q
	0NKm9tfVgxhzP3dWf5+07T3/zoMEp7OBcu3kqK456dfXJ+DpEHWpV8rGHjDrbwuz0u0DvND9Jpp
	Zvz//l9OnX0ADnpe3JT5k+M0wu2CDzngJE9WEhO8sdC//ZJ/Hi8GYj
X-Gm-Gg: AZFdTZcIK0MPtJD7ULaUvpnwf4Np4zuh72f/YgQSkCxFZ1ROarguhyhXID1sLaVUK4U
	Y37JuXpQhzEGt7DCsC5RhdsuN6NKk8ya1exjsQA8lJzIXVvDnf4Fq/ZL347yvg9YtNho7UJk8Oi
	ZtL9D+dB+y/LLGeShWg7GRn/jHCT4pK0sDbI/xZd4vhYuPiRABRAvQkbAO8LvquJvIT0xPBHiw7
	SgDvXkny9RDF8mIz1EHVW/64BGrUY3YQVBfhrlnAJ9qq22suyK8Fbh8MLDnZyTi2vhMtLrYDsme
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr5904543485a.44.1796029377388;
        Mon, 30 Nov 2026 01:02:57 -0800 (PST)
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id
 af79cd13be357-949ba9b802cmr5904538785a.44.1796029376797; Mon, 30 Nov 2026
 01:02:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-4-vlwwwwww@gmail.com>
In-Reply-To: <20261128233157.966718-4-vlwwwwww@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:02:45 +0100
X-Gm-Features: Aa3M54pHGdgIdHr0SCK0NFKrqZgPn5TAjR4sb5y7GyyBQS_6ID9TWBhu5y92qKI
Message-ID: <CAFEp6-3-PeP3w9yviKR58OjyyQ9_OnwJfWRwqkoAkG48VRLUKg@mail.gmail.com>
Subject: Re: [PATCH ath-next 3/3] wifi: wcn36xx: enable MFP (802.11w) support
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Cl_s1q8h4gmO9NKjjqwWo0dH85PWtTpj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX33mUt/CBa+Od
 KqU6xv3IChUMjvS2W+0tFBuehYl994GdHFHpZqALhV/exWenFLP8LqsRAVzuJUDLgULW2JguF3c
 ZNsiPL+TZ/UX/6JwMRDJaV5PI7N0j7o=
X-Proofpoint-GUID: Cl_s1q8h4gmO9NKjjqwWo0dH85PWtTpj
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d3bc3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=V69l8er_4oUL9CStHoAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX0P45AVgF5qHF
 z/nUtFek+2INLLc2P1rTQnvnOjGDRbmiGEclACDVEc9ZNLgSwzh+jtM4AgwYKYKBo+vaebGRaUJ
 MbbUCvI2UfbEmkR9CNRvxBn3MJtvvaRt0r71fH+Q9MIA5Zh4w8Ab9GVP9dof0QB7ZlOMlicSc84
 E0d+qOMj89GJ+KO6VxigTkangJVVdEcozwrbF3d2rAUtgslIV0V3g6adx8fx+fn+TXv8G1IrODO
 M+Ep/xkcheKgDb5tlj5/oC9lFHJ3fmVaChBAEfUUiRMiD1C8ogKLwn5aZTfHGyT9Sqx3BJeEmbS
 cAEvMOJnt14XdRv6tl78NsJjWiAHPSc/tT0qSE9ZnJFRSJYRlWegNaUNk5GaakFeYGdncNRTJ01
 H9MeGyOzkbR6X8pwrSR4pYbaXNqIVP9nmWZcx4/uGCenXQZco7zvRHjZnRZrsMYhQH9c59eO0NF
 /5ySBEJaJ1PoHOXUnRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On Sun, Nov 29, 2026 at 12:32=E2=80=AFAM Vladimir Bely <vlwwwwww@gmail.com>=
 wrote:
>
> wcn36xx does not currently advertise IEEE80211_HW_MFP_CAPABLE or BIP
> cipher suites, which prevents connecting to networks requiring 802.11w
> Management Frame Protection (MFP), including WPA3-SAE, OWE, and
> WPA2-PSK-SHA256 with MFPR (cfg80211 rejects IGTK installation with
> -EINVAL).
>
> Enable MFP using mac80211 software crypto for protected management
> frames while keeping data frames on the hardware DPU, following the
> same pattern as ath9k, ath5k, carl9170, and rtl8xxxu:
> - Advertise IEEE80211_HW_MFP_CAPABLE and the four BIP cipher suites
>   (AES-CMAC, BIP-CMAC-256, BIP-GMAC-128, BIP-GMAC-256) in
>   wcn36xx_init_ieee80211().
> - Return -EOPNOTSUPP without logging an error for BIP ciphers in
>   wcn36xx_set_key() so mac80211 installs them as software keys.
> - Set IEEE80211_KEY_FLAG_SW_MGMT_TX on CCMP keys during SET_KEY so
>   mac80211 encrypts unicast robust management frames in software,
>   matching wcn36xx_set_tx_mgmt() which always sets bd->dpu_ne =3D 1.
>
> Note that WCN36XX_TXBD_SSN_FILL_DPU_NON_QOS in wcn36xx_set_tx_mgmt()
> does not invalidate CCMP or BIP MICs, since the 802.11 sequence number
> is masked out of CCMP AAD and excluded from BIP AAD. Using software
> crypto for low-rate management frames works uniformly across WCN36xx
> firmware versions and supports all four BIP ciphers.
>
> Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, WCN3620, firmware
> CNSS-PR-2-0-1-c8-00048) across Open, OWE, WPA2-PSK-TKIP,
> WPA2-PSK-CCMP, WPA2-PSK-SHA256 with MFPR, WPA2/WPA3-Transition (both
> PSK and SAE), and WPA3-SAE/SAE-EXT-KEY networks, including encrypted
> TX/RX Deauth and AddBA Action frames as well as broadcast BIP Deauth.
>
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/wcn36xx/main.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
>
> diff --git a/drivers/net/wireless/ath/wcn36xx/main.c b/drivers/net/wirele=
ss/ath/wcn36xx/main.c
> index f7e0a4aa8..f31a55f4e 100644
> --- a/drivers/net/wireless/ath/wcn36xx/main.c
> +++ b/drivers/net/wireless/ath/wcn36xx/main.c
> @@ -530,6 +530,13 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, =
enum set_key_cmd cmd,
>         case WLAN_CIPHER_SUITE_TKIP:
>                 vif_priv->encrypt_type =3D WCN36XX_HAL_ED_TKIP;
>                 break;
> +       case WLAN_CIPHER_SUITE_AES_CMAC:
> +       case WLAN_CIPHER_SUITE_BIP_CMAC_256:
> +       case WLAN_CIPHER_SUITE_BIP_GMAC_128:
> +       case WLAN_CIPHER_SUITE_BIP_GMAC_256:
> +               /* Handled in software by mac80211 */
> +               ret =3D -EOPNOTSUPP;
> +               goto out;
>         default:
>                 wcn36xx_err("Unsupported key type 0x%x\n",
>                               key_conf->cipher);
> @@ -539,6 +546,8 @@ static int wcn36xx_set_key(struct ieee80211_hw *hw, e=
num set_key_cmd cmd,
>
>         switch (cmd) {
>         case SET_KEY:
> +               if (key_conf->cipher =3D=3D WLAN_CIPHER_SUITE_CCMP)
> +                       key_conf->flags |=3D IEEE80211_KEY_FLAG_SW_MGMT_T=
X;
>                 if (WCN36XX_HAL_ED_TKIP =3D=3D vif_priv->encrypt_type) {
>                         /*
>                          * Supplicant is sending key in the wrong order:
> @@ -1447,6 +1456,10 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *=
wcn)
>                 WLAN_CIPHER_SUITE_WEP104,
>                 WLAN_CIPHER_SUITE_TKIP,
>                 WLAN_CIPHER_SUITE_CCMP,
> +               WLAN_CIPHER_SUITE_AES_CMAC,
> +               WLAN_CIPHER_SUITE_BIP_CMAC_256,
> +               WLAN_CIPHER_SUITE_BIP_GMAC_128,
> +               WLAN_CIPHER_SUITE_BIP_GMAC_256,
>         };
>
>         ieee80211_hw_set(wcn->hw, TIMING_BEACON_ONLY);
> @@ -1456,6 +1469,7 @@ static int wcn36xx_init_ieee80211(struct wcn36xx *w=
cn)
>         ieee80211_hw_set(wcn->hw, HAS_RATE_CONTROL);
>         ieee80211_hw_set(wcn->hw, SINGLE_SCAN_ON_ALL_BANDS);
>         ieee80211_hw_set(wcn->hw, REPORTS_TX_ACK_STATUS);
> +       ieee80211_hw_set(wcn->hw, MFP_CAPABLE);
>
>         wcn->hw->wiphy->interface_modes =3D BIT(NL80211_IFTYPE_STATION) |
>                 BIT(NL80211_IFTYPE_AP) |
> --
> 2.43.0
>
